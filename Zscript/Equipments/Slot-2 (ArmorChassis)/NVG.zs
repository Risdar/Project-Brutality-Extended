// CREDITS HERE

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class NVGCard : equipmentCard
{
    const EQ_SLOT = 2;
    const EQ_SCALE = 0.4;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_NVG_TAG");
		tokens.push("PBX_NVGToken");
		ammotypes.push("PBX_NVGAmmo");
		img.push("GRAPHICS/HiResPickups/Powerups/VISR1.png");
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

class PBX_NVGToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "SMKGRICO";
		PB_Equipment.AmmoType "PBX_NVGAmmo";
		PB_Equipment.SelectString "$PBX_NVG_WHEEL";
		PB_Equipment.SelectSound "MS/Button";
		PB_Equipment.FailString "$PBX_NVG_OUT";
		PB_Equipment.FontColor "Green";
	}

    private bool mNightVisionActivated;

    action void PBX_ToggleNightVision()
    {
        invoker.mNightVisionActivated = !invoker.mNightVisionActivated;
        A_Print(invoker.mNightVisionActivated ? "$PBX_nvgOn" : "$PBX_nvgOff");
        A_SetInventory("PBX_Infrared", invoker.mNightVisionActivated);

        if(invoker.mNightVisionActivated) 
            A_StartSound("RA1IF1", CHAN_WEAPON, CHANF_OVERLAP, 1.0);

        A_SetBlend("Black",0.75,16);
    }
	
	States 
    {
        UseEquipment:
            TNT1 A 5 PBX_ToggleNightVision();
            TNT1 A 0 PBX_ReThrow();
            Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_NVGAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_NVG_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 10;
		Inventory.PickupSound "GRNPIN";
		Inventory.Icon "PV1SA0";
		Ammo.BackpackAmount 1;
		Ammo.BackpackMaxAmount 15;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("PV1S");
		frame = 0;
	}

	override string PickupMessage()
	{
		return "$PBX_NVG_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_NVGToken",1);
		Super.AttachToOwner(other);
	}

	States
	{
		CacheSprites:
			PV1S A 0;
			Stop;
	}
}

class PBX_NVGPack : CustomInventory
{
    Default
    {
		Scale 0.3;
        Inventory.Amount 1;
        Inventory.PickupMessage "$PBX_NVG_PICKUP";
		Inventory.PickupSound "GRNPIN";
		Tag "$PBX_NVG_TAG2";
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
            TNT1 A 0 A_GiveInventory("PBX_NVGAmmo",5);
            Stop;
    }
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////