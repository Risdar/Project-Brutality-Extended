// CREDITS HERE

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class ChangeNameCard : equipmentCard
{
    const EQ_SLOT = 3;
    const EQ_SCALE = 0.4;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_CHANGELANG_TAG");
		tokens.push("PBX_ChangeNameToken");
		ammotypes.push("PBX_ChangeNameAmmo");
		img.push("graphics/Equipments/ChangeName/ChangeNameIcon.png");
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

class PBX_ChangeNameToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "SMKGRICO";
		PB_Equipment.AmmoType "PBX_ChangeNameAmmo";
		PB_Equipment.SelectString "$PBX_CHANGELANG_WHEEL";
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_CHANGELANG_OUT";
		PB_Equipment.FontColor "Gray";
	}
	
	States 
    {
        UseEquipment:
            STGR MLKJ 1 PB_SetRoll(roll+0.5);
		HoldEquipment:
			STGR I 1;
            TNT1 A 0 EQ_JumpIfHold();
        Release:
			STGR H 1 PB_SetRoll(roll+0.5);
            TNT1 A 0 A_StartSound("OPNGRN",CHAN_AUTO,CHANF_OVERLAP);
            STGR GFE 1 PB_SetRoll(roll+0.5);
            STGR DCB 1;
            TNT1 A 1 PB_SetRoll(roll-18.0);
			HND1 I 1 A_StartSound("THRGRN",CHAN_AUTO,CHANF_OVERLAP);
			HND1 J 1;
            TNT1 A 0 {
				A_FireProjectile("PBX_ThrownChangeName",0,0,0,0,0,0);
				EQ_TakeAmmo();
				A_FireProjectile("Alerter",0,0,0,0,0,0);
			}
			HND1 KLMNOPQ 1 PB_SetRoll(roll-5.0);
            TNT1 A 0 PBX_ReThrow();
            Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_ChangeNameAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_CHANGELANG_TAG";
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

	override string PickupMessage()
	{
		return "$PBX_CHANGELANG_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_ChangeNameToken",1);
		Super.AttachToOwner(other);
	}

	States
	{
		CacheSprites:
			BNDG B 0;
			Stop;
	}
}

class PBX_ChangeNamePack : CustomInventory
{
    Default
    {
		Scale 0.3;
        Inventory.Amount 1;
        Inventory.PickupMessage "$PBX_CHANGELANG_PICKUP";
		Inventory.PickupSound "GRNPIN";
		Tag "$PBX_CHANGELANG_TAG2";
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
            TNT1 A 0 A_GiveInventory("PBX_ChangeNameAmmo",5);
            Stop;
    }
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////