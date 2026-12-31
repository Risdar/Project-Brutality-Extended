// Part of the stealth code is inspired by the Phantom Veil Mod by ZAE5TT4

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class CloakCard : equipmentCard
{
    const EQ_SLOT = 2;
    const EQ_SCALE = 0.05;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_CLOAK_TAG");
		tokens.push("PBX_CloakToken");
		ammotypes.push("PBX_CloakAmmo");
		img.push("graphics/Equipments/Cloak/CloakIcon.png");
		sx.push(EQ_SCALE);
		sy.push(EQ_SCALE);
		slot.push(EQ_SLOT);
	}

    override int getdestSlot()
	{
		return EQ_SLOT;
	}

    override double getpriority()
	{
		return 0.5;
	}
}

class PBX_CloakToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "CLOAKICN";
		PB_Equipment.AmmoType "PBX_CloakAmmo";
		PB_Equipment.SelectString "$PBX_CLOAK_WHEEL";
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_CLOAK_OUT";
		PB_Equipment.FontColor "Gray";
	}

	const CLOAK_MAX_DURATION = 30; // In seconds
	const CLOAK_ENERGY_GIVE = 1; // Given every seconds
	const CLOAK_ENERGY_TAKE = 1; // Taken every seconds
	const CLOAK_CHAN = 11; // The sound channel of the cloak activation/deactivation/etc.
	const CLOAK_CHAN_LOOP = 12; // The sound channel of the cloak loop sound
	const CLOAK_MIN = 10; // Minimum energy to activate cloak
	const CLOAK_LAYER = 922;

	bool mCloakEngaged;

	action void checkCloak()
	{
		if(!player || level.isFrozen()) return;


		if(!invoker.mCloakEngaged && EQ_GetAmount() < CLOAK_MAX_DURATION)
		{
			EQ_GiveAmmo(CLOAK_ENERGY_GIVE);
			if(EQ_GetAmount() >= CLOAK_MAX_DURATION)
			{
				PBXCore_Debug.Print("Cloak Full");
				A_StartSound("Sniper/CloakFull", CLOAK_CHAN, CHANF_OVERLAP, 5, ATTN_NONE);
			}
		}
		else if(invoker.mCloakEngaged && EQ_GetAmount() > 0)
		{
			EQ_TakeAmmo(CLOAK_ENERGY_TAKE);
			if(EQ_GetAmount() < CLOAK_ENERGY_TAKE)
			{
				A_StartSound("Sniper/CloakEmpty", CLOAK_CHAN, CHANF_OVERLAP, 1, ATTN_NONE);
				invoker.mCloakEngaged = false;
				A_SetRenderStyle(1.0, STYLE_Normal);
				bShadow = bCantSeek = false;
				player.cheats &= ~CF_NOTARGET;
			}
		}
	}

	action void ToggleCloak()
	{
		// If cloak is not active and not enough energy
		if(!invoker.mCloakEngaged && EQ_GetAmount() < CLOAK_MIN)
		{
			A_StartSound("Sniper/CloakLow",CLOAK_CHAN,CHANF_OVERLAP);
			A_Print("$PBX_CLOAK_OUT");
			return;
		}

		invoker.mCloakEngaged = !invoker.mCloakEngaged;
		if(invoker.mCloakEngaged) 
		{
			A_SetRenderStyle(0.5, STYLE_Subtract);
			A_StartSound("Sniper/CloakActive",CLOAK_CHAN,CHANF_OVERLAP,volume:5.0);
			A_StartSound("Sniper/CloakLoop",CLOAK_CHAN_LOOP,CHANF_LOOP);
			A_Print("$PBX_CLOAK_ON");
			bShadow = bCantSeek = true;
			self.player.cheats |= CF_NOTARGET;
        	A_overlay(CLOAK_LAYER,"CheckCloak",false);
			let it = ThinkerIterator.Create("Actor");
			Actor mo;
			while(mo = Actor(it.Next()))
			{
				if(!mo.bIsMonster || mo.health <= 0) continue;

				bool wasHunting = mo.target == self;
				if(wasHunting)           mo.target = null;
				if(mo.LastHeard == self) mo.LastHeard = null;
				if(mo.LastEnemy == self) mo.LastEnemy = null;

				if(wasHunting)
				{
					mo.SetState(mo.SpawnState);
					let w = PBX_CloakWander(mo.AddBehavior("PBX_CloakWander"));
					if (w) w.token = invoker;
				}
			}
		}
		else
		{
			A_StopSound(CLOAK_CHAN_LOOP);
			A_SetRenderstyle(1.0, STYLE_Normal);
			A_StartSound("Sniper/CloakDisabled",CLOAK_CHAN,CHANF_OVERLAP);
			A_Print("$PBX_CLOAK_OFF");
			bShadow = bCantSeek = false;
			self.player.cheats &= ~CF_NOTARGET;
		}
	}
	
	States 
    {
        UseEquipment:
			TNT1 A 5 ToggleCloak();
            TNT1 A 0 PBX_ReThrow();
            Stop;

		CheckCloak:
			TNT1 A 35 checkCloak();
			Loop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_CloakAmmo : PB_Ammo
{
	Default
	{
		Scale 0.2;
		Tag "$PBX_CLOAK_TAG";
		Inventory.Amount PBX_CloakToken.CLOAK_MAX_DURATION;
		Inventory.MaxAmount PBX_CloakToken.CLOAK_MAX_DURATION;
		Inventory.PickupSound "ARMOR";
		Inventory.Icon "ARM3B0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount PBX_CloakToken.CLOAK_MAX_DURATION;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("ARM3");
		frame = 1;
	}

	override string PickupMessage()
	{
		return "$PBX_CLOAK_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_CloakToken",1);
		Super.AttachToOwner(other);
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_CloakWander : Behavior
{
    PBX_CloakToken token;

    override void Tick()
    {
        if(!owner || !token || owner.isFrozen()) return;

        if(!token.mCloakEngaged || owner.health <= 0 || owner.target)
        {
            owner.RemoveBehavior("PBX_CloakWander");
            return;
        }

        if(level.maptime % random(1,4) == 0)
        {
            owner.A_Wander();
			// owner.frame = random(0,1);
        }
    }
}