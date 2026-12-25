// IFAK
// Animations and Pickup Sprites from LitDoom by Skadi and the LitDoom Team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class IFAKCard : equipmentCard
{
	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_IFAK_TAG");
		tokens.push("PBX_IFAKToken");
		ammotypes.push("PBX_IFAKAmmo");
		img.push("graphics/Equipments/Healing/IFAK/IFAKIco.png");
		sx.push(0.5);
		sy.push(0.5);
        slot.push(7);
	}

    override int getdestSlot()
	{
		return 7;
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
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_IFAK_OUT";
		PB_Equipment.FontColor "Blue";
	}

	const BANDAGE_LAYER = 433;

	States 
    {
        UseEquipment:
			HE4L ABCDEFG 1;
			BADM A 0 A_StartSound("ZIPPER",CHAN_AUTO,0.7);
			HE4L HIJKLMNOPQRSTUVWXYZ 1;
			H34L ABCDEFGHIJK 1;
			TNT1 A 0 A_StartSound("DRUG1",CHAN_AUTO);
			HAL1 ABCDEFGHIJKLMNOPQRSTUVXYZ 1;
			HAL2 ABCDEFG 1;
			TNT1 A 0 A_StartSound("BANDAGE2",CHAN_AUTO);
			HAL2 HIJKL 1;
			TNT1 A 0 A_StartSound("BANDAGE4",CHAN_AUTO);
			HAL2 MNOPQRSTUV 1;
			TNT1 A 10;
			TNT1 A 0 GiveBody(50,100);
			TNT1 A 1;
			TNT1 A 0 PBX_ReThrow();
            Stop;

			// Start
		BandageR:
			TNT1 A 0 A_StartSound("BANDAGE1",CHAN_AUTO);
			TNT1 A 20;
			BND3 A 0 A_StartSound("BANDAGE3",CHAN_AUTO);
			TNT1 A 15;
			TNT1 A 1 A_setpitch(0);
			TNT1 A 1 {
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_flip, true); 
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_mirror, true);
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
			TNT1 A 0 GiveBody(50,100);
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
			TNT1 A 2 {
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_flip, false); 
				a_overlayflags(PB_WeaponBase.PSP_EQUIPMENTLAYER, pspf_mirror, false);
			}
            TNT1 A 0 PBX_ReThrow();
            Stop;

		BandageCrouch:
			TNT1 A 1  ChangeViewHeight(35);
			TNT1 A 1  ChangeViewHeight(30);
			TNT1 A 60 ChangeViewHeight(22);
			TNT1 A 1  ChangeViewHeight(30);
			TNT1 A 1  ChangeViewHeight(35);
			TNT1 A 0  ChangeViewHeight(invoker.owner.player.mo.default.ViewHeight);
			Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_IFAKAmmo : PB_Ammo
{
	Default
	{
		Scale 1.0;
		Tag "$PBX_IFAK_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 5;
		Inventory.PickupSound "ZIPPER";
		Inventory.Icon "IFAKA0";
		Ammo.BackpackAmount 1;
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
}

// class PBX_BandagePack : CustomInventory
// {
//     Default
//     {
// 		Scale 0.3;
//         Inventory.Amount 1;
//         Inventory.PickupMessage "$PBX_BANDAGE_PICKUP";
// 		Inventory.PickupSound "GRNPIN";
// 		Tag "$PBX_BANDAGE_TAG2";
//         +Inventory.AlwaysPickUp;
//         +FLOORCLIP;
//         +DONTGIB;
//     }

//     States
//     {
//         Spawn:
//             STND I -1;
//             Stop; 

//         Pickup:
//             TNT1 A 0 A_GiveInventory("PBX_IFAKAmmo",5);
//             Stop;
//     }
// }

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////