// CREDITS HERE

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class CloakCard : equipmentCard
{
	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy)
	{
		tags.push("$PBX_CLOAK_TAG");
		tokens.push("PBX_CloakToken");
		ammotypes.push("PBX_CloakAmmo");
		img.push("graphics/Equipments/ChangeName/Equip_Smoke.png");
		sx.push(1.0);
		sy.push(1.0);
	}
}

class PBX_CloakToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "SMKGRICO";
		PB_Equipment.AmmoType "PBX_CloakAmmo";
		PB_Equipment.SelectString "$PBX_CLOAK_WHEEL";
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_CLOAK_OUT";
		PB_Equipment.FontColor "Gray";
	}

	const CLOAK_DURATION = 30; // In seconds
	const CLOAK_ENERGY_GIVE = 1; // Given every seconds
	const CLOAK_ENERGY_TAKE = 1; // Taken every seconds
	const CLOAK_CHAN = 11; // The sound channel of the cloak activation/deactivation/etc.
	const CLOAK_CHAN_LOOP = 12; // The sound channel of the cloak loop sound
	const CLOAK_MIN = 10; // Minimum energy to activate cloak
	const CLOAK_LAYER = 922;

	bool mCloakEngaged;

	action void checkCloak()
	{
		if (!player || level.isFrozen()) return;


		if(!invoker.mCloakEngaged && EQ_GetAmount() < CLOAK_DURATION)
		{
			EQ_GiveAmmo(CLOAK_ENERGY_GIVE);
			if(EQ_GetAmount() >= CLOAK_DURATION)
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
			A_SetRenderStyle(.5, STYLE_Subtract);
			A_StartSound("Sniper/CloakActive",CLOAK_CHAN,CHANF_OVERLAP,volume:5.0);
			A_StartSound("Sniper/CloakLoop",CLOAK_CHAN_LOOP,CHANF_LOOP|CHANF_OVERLAP);
			A_Print("$PBX_CLOAK_ON");
			bShadow = bCantSeek = true;
			self.player.cheats |= CF_NOTARGET;
        	A_overlay(CLOAK_LAYER,"CheckCloak",false);
			let it = ThinkerIterator.Create("Actor");
			Actor mo;
			while (mo = Actor(it.Next()))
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
					if (w) w.cloaker = self;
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
            // A_clearoverlays(CLOAK_LAYER,CLOAK_LAYER);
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
		Scale 0.4;
		Tag "$PBX_CLOAK_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 10;
		Inventory.PickupSound "GRNPIN";
		Inventory.Icon "STNDA0";
		Ammo.BackpackAmount 1;
		Ammo.BackpackMaxAmount 15;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("STND");
		frame = 0;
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
    Actor cloaker;

    override void Tick()
    {
        if(!owner || !cloaker || !cloaker.player) return;

		let cloakEQ = PBX_CloakToken(cloaker.FindInventory("PBX_CloakToken"));
		if(!cloakEQ) return;

        if(!cloakEQ.mCloakEngaged || owner.health <= 0 || owner.target)
        {
            owner.RemoveBehavior("PBX_CloakWander");
            return;
        }

        if(owner.isFrozen()) return;

        if(level.maptime % 4 == 0)
        {
            owner.A_Wander();
        }
    }
}