// Bandages
// Animations and Pickup Sprites from LitDoom by Skadi and the LitDoom Team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class BandagesCard : equipmentCard
{
    const EQ_SLOT = 5;
    const EQ_SCALE = 0.6;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_BANDAGES_TAG");
		tokens.push("PBX_BandagesToken");
		ammotypes.push("PBX_BandagesAmmo");
		img.push("graphics/Equipments/Healing/Bandages/BandagesIcon.png");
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

class PBX_BandagesToken : PBX_HealingBase 
{
	Default 
    {
		Inventory.Icon "BNDGICON";
		PB_Equipment.AmmoType "PBX_BandagesAmmo";
		PB_Equipment.SelectString "$PBX_BANDAGES_WHEEL";
		PB_Equipment.SelectSound "BANDAGE2";
		PB_Equipment.FailString "$PBX_BANDAGES_OUT";
		PB_Equipment.FontColor "White";
        PBX_HealingBase.HealAmount 10;
	}
	
	const BANDAGE_LAYER = 433;

	override void PostBeginPlay()
	{
		Super.PostBeginPlay();
		selectString = String.Format(StringTable.Localize(selectString), mHealAmount);
	}

	States 
    {
        UseEquipment:
            TNT1 A 0 A_JumpIf(player.health > 50,"BandageWrists");
			TNT1 A 0 LockPlayer(true);
        BandageLegs:
            TNT1 A 0 A_ClearOverlays(PB_WeaponBase.PSP_FIRSPERSONLEGS, PB_WeaponBase.PSP_FIRSPERSONLEGS);
            TNT1 A 0 A_StartSound("BANDAGE1",CHAN_AUTO,CHANF_OVERLAP);
			BND3 A 0 A_StartSound("BANDAGE3",CHAN_AUTO);
			TNT1 A 15;
			TNT1 A 1 A_setpitch(0);
			TNT1 A 1 {
                int n = random[sfx](0,1);
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_flip, n); 
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_mirror, n);
			}
			TNT1 A 1 A_Overlay(BANDAGE_LAYER, "BandageCrouch");
			TNT1 A 5 A_setpitch(10, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(20, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(30, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(40, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(50, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(60, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(70, SPF_INTERPOLATE);
			BND3 A 2 A_setpitch(80, SPF_INTERPOLATE);
			BND3 A 1 A_StartSound("BANDAGE4",CHAN_AUTO);
			BND3 B 1 A_setangle(angle+10, SPF_INTERPOLATE);
			BND3 CDEFGHIJKLMNOPQRSTUV 1;
			BND3 A 0 A_StartSound("BANDAGE2",CHAN_AUTO);
			BND3 XYZ 1 ;
			BND4 ABCDEFGH 1;
			BND4 H 4;
			TNT1 A 0 HealPlayer();
			BND4 I 1 A_setpitch(75, SPF_INTERPOLATE);
			BND4 J 1 A_setpitch(70, SPF_INTERPOLATE);
			BND4 K 1 A_setpitch(65, SPF_INTERPOLATE);
			BND4 L 1 A_setpitch(60, SPF_INTERPOLATE);
			BND4 M 1 A_setpitch(55, SPF_INTERPOLATE);
			BND4 N 1 A_setpitch(50, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(45, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(40, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(35, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(30, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(20, SPF_INTERPOLATE);
			TNT1 A 1 A_setpitch(10, SPF_INTERPOLATE);
			TNT1 A 1 A_setangle(angle-10, SPF_INTERPOLATE);
			TNT1 A 2;
			TNT1 A 0 LockPlayer(false);
        FinishHealing:
			TNT1 A 0 PBX_ReThrow();
            Stop;

        BandageWrists:
            TNT1 A 8;
			BND3 A 1 A_StartSound("BANDAGE4",CHAN_AUTO);
            TNT1 A 1 {
                int n = random[sfx](0,1);
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_flip, n); 
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_mirror, n);
			}
            BND1 ABCDEFGHIJ 1;
            BND1 KLMNOPQR 1;
			BND3 A 0 A_StartSound("BANDAGE2",CHAN_AUTO);
            BND1 STUVXYZ 1;
            BND2 ABCDE 1;
            BND2 FGHIJK 3;
			TNT1 A 0 HealPlayer();
            BND2 KK 10;
            BND2 LMNO 1;
            TNT1 A 15;
            goto FinishHealing;

		BandageCrouch:
			TNT1 A 1 ChangeViewHeight(35);
			TNT1 A 1 ChangeViewHeight(30);
			TNT1 A 60 ChangeViewHeight(22);
			TNT1 A 1 ChangeViewHeight(30);
			TNT1 A 1 ChangeViewHeight(35);
			TNT1 A 0 ChangeViewHeight(invoker.owner.player.mo.default.ViewHeight);
			Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_BandagesAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_BANDAGES_TAG";
		Inventory.Amount 3;
		Inventory.MaxAmount 5;
		Inventory.PickupSound "BANDAGE2";
		Inventory.Icon "BNDGB0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 10;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("BNDG");
		frame = 1;
	}

	override string PickupMessage()
	{
		return "$PBX_BANDAGES_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_BandagesToken",1);
		Super.AttachToOwner(other);
	}

    States
	{
		CacheSprites:
			BNDG B 0;
			Stop;
	}
}

class PBX_BandagesPack : CustomInventory
{
    Default
    {
		Scale 0.3;
        Inventory.Amount 1;
        Inventory.PickupMessage "$PBX_BANDAGES_PICKUP";
		Inventory.PickupSound "GRNPIN";
		Tag "$PBX_BANDAGES_TAG2";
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
            TNT1 A 0 A_GiveInventory("PBX_BandagesAmmo",5);
            Stop;
    }
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////