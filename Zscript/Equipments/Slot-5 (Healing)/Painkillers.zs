// Animations and Pickup Sprites from LitDoom by Skadi and the LitDoom Team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PainkillerCard : equipmentCard
{
    const EQ_SLOT = 5;
    const EQ_SCALE = 0.4;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_PAINKILLER_TAG");
		tokens.push("PBX_PainkillerToken");
		ammotypes.push("PBX_PainkillerAmmo");
		img.push("graphics/Equipments/Healing/Painkiller/PainkillerIcon.png");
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

class PBX_PainkillerToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "PA1NKICO";
		PB_Equipment.AmmoType "PBX_PainkillerAmmo";
		PB_Equipment.SelectString "$PBX_PAINKILLER_WHEEL";
		PB_Equipment.SelectSound "misc/N_HP_pickup";
		PB_Equipment.FailString "$PBX_PAINKILLER_OUT";
		PB_Equipment.FontColor "Blue";
	}

	const DMG_REDUCTION_DURATION = 12; // In Seconds

	override void PostBeginPlay()
	{
		Super.PostBeginPlay();
		selectString = String.Format(StringTable.Localize(selectString), DMG_REDUCTION_DURATION);
	}
	
	States 
    {
        UseEquipment:
            RPR1 A 0 A_StartSound("PEELZ",CHAN_7, CHANF_OVERLAP, 0.5);
			PEEL ABCDEFGHIJKLMMMMMMMNOPQRSSSSTUVWXYZ 1;
			PE3L ABCDEFGHIJKLMNOPQRSTUVWXYZ 1;
			P3EL ABCDEFGHHHHHHNOPQRSTUVWXYZ 1;
			TNT1 A 0 {
				let pwr = Powerup(GiveInventoryType("PBX_PowerProtection"));
                if(pwr)
                {
					// pwr.Colormap = -1;
                    pwr.EffectTics = DMG_REDUCTION_DURATION * TICRATE; 
                    pwr.Damagefactor = 0.9;
                    EQ_TakeAmmo();
                }
			}
			P33L ABCDEFGHIJKLMNOP 1;
			TNT1 A 10;
            TNT1 A 0 PBX_ReThrow();
            Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_PainkillerAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_PAINKILLER_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 10;
		Inventory.PickupSound "PEELZ";
		Inventory.Icon "SMBSB0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 15;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("SMBS");
		frame = 1;
	}

	override string PickupMessage()
	{
		return "$PBX_PAINKILLER_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_PainkillerToken",1);
		Super.AttachToOwner(other);
	}

	States
	{
		CacheSprites:
			SMBS B 0;
			Stop;
	}
}

class PBX_PainkillerPack : CustomInventory
{
    Default
    {
		Scale 0.3;
        Inventory.Amount 1;
        Inventory.PickupMessage "$PBX_PAINKILLER_PICKUP";
		Inventory.PickupSound "GRNPIN";
		Tag "$PBX_PAINKILLER_TAG2";
        +Inventory.AlwaysPickUp;
        +FLOORCLIP;
        +DONTGIB;
    }

    States
    {
        Spawn:
            STND I -1;
            Stop; 

        Pickup:
            TNT1 A 0 A_GiveInventory("PBX_PainkillerAmmo",5);
            Stop;
    }
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////