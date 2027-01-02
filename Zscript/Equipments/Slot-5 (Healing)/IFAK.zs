// IFAK
// Animations and Pickup Sprites from LitDoom by Skadi and the LitDoom Team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class IFAKCard : equipmentCard
{
    const EQ_SLOT = 5;
    const EQ_SCALE = 0.5;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_IFAK_TAG");
		tokens.push("PBX_IFAKToken");
		ammotypes.push("PBX_IFAKAmmo");
		img.push("graphics/Equipments/Healing/IFAK/IFAKIco.png");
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

class PBX_IFAKToken : PBX_HealingBase 
{
	Default 
    {
		Inventory.Icon "IFAKICN";
		PB_Equipment.AmmoType "PBX_IFAKAmmo";
		PB_Equipment.SelectString "$PBX_IFAK_WHEEL";
		PB_Equipment.SelectSound "ZIPPER";
		PB_Equipment.FailString "$PBX_IFAK_OUT";
		PB_Equipment.FontColor "Blue";
        PBX_HealingBase.HealAmount 30;
	}

	override void PostBeginPlay()
	{
		Super.PostBeginPlay();
		selectString = String.Format(StringTable.Localize(selectString), mHealAmount);
	}

	States 
    {
        UseEquipment:
			HE4L ABCDEFG 1;
			BADM A 0 A_StartSound("ZIPPER",CHAN_AUTO);
			HE4L HIJKLMNOPQRSTUVWXYZ 1;
			H34L ABCDEFGHIJK 1;
			TNT1 A 0 A_StartSound("DRUG1",CHAN_AUTO);
			HAL1 ABCDEFGHIJKLMNOPQRSTUVXYZ 1;
			HAL2 ABCDEFG 1;
			TNT1 A 0 A_StartSound("BANDAGE2",CHAN_AUTO);
			HAL2 HIJKL 1;
			TNT1 A 0 A_StartSound("BANDAGE4",CHAN_AUTO);
			HAL2 MNOPQRSTU 1;
			TNT1 A 11;
			TNT1 A 0 HealPlayer();
			TNT1 A 1;
			TNT1 A 0 PBX_ReThrow();
            Stop;

	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_IFAKAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_IFAK_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 5;
		Inventory.PickupSound "ZIPPER";
		Inventory.Icon "IFAKA0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 3;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("IFAK");
		frame = 0;
	}
	
	override string PickupMessage()
	{
		return "$PBX_IFAK_PICKUP";
	}

	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_IFAKToken",1);
		Super.AttachToOwner(other);
	}

	States
	{
		CacheSprites:
			IFAK A 0;
			Stop;
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////