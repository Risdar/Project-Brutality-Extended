// Void Grenade from Project Survival by ThePopeOfDope
// The sprites are probably from Litdoom but edited

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class VoidGrenCard : equipmentCard
{
    const EQ_SLOT = 1;
    const EQ_SCALE = 1.0;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_VOIDGREN_TAG");
		tokens.push("PBX_VoidGrenadeToken");
		ammotypes.push("PBX_VoidGrenadeAmmo");
		img.push("graphics/Equipments/VoidGrenade/VoidGrenadeIcon.png");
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

class PBX_VoidGrenadeToken : PBX_GrenadesBase 
{
	Default 
    {
		Inventory.Icon "VOIDGRNC";
		PB_Equipment.AmmoType "PBX_VoidGrenadeAmmo";
		PB_Equipment.SelectString "$PBX_VOIDGREN_WHEEL";
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_VOIDGREN_OUT";
		PB_Equipment.FontColor "Purple";
        PBX_GrenadesBase.ThrownType "PBX_ThrownVoidGrenade";
	}
	
	States 
    {
        UseEquipment:
            TNT1 A 0 GR_StartCook();
            VGRN NOPQ 1;
			TNT1 A 0 A_StartSound("grenade/arm/void",CHAN_AUTO);
        HoldEquipment:
            VGRN Q 1;
            TNT1 A 0 GR_CheckCooked();
        Release:
			VGRN VWXCD 1;
			GRTH OPQ 1 A_StartSound("THRGRN",CHAN_AUTO);
			GRTH Q 1;
			TNT1 A 0 GR_Throw();
			GRTH RSTU 1;
            TNT1 A 0 PBX_ReThrow();
            Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_VoidGrenadeAmmo : PB_Ammo
{
	Default
	{
		Scale 0.45;
		Tag "$PBX_VOIDGREN_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 1;
		Inventory.PickupSound "GRNPIN";
		Inventory.Icon "VGR1G0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 3;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("VGR1");
		frame = 2;
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_VoidGrenadeToken",1);
		Super.AttachToOwner(other);
	}

}


////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_ThrownVoidGrenade : PBX_ThrownGrenade 
{
    Default
    {
        PB_ThrownGrenade.FuseLength TICRATE * 3; // 3 Seconds
		PB_ThrownGrenade.GrenadeExplosionParams 0, 0;
		PB_ThrownGrenade.FlareActorName 'PBX_GrenadeWarningFlare_Purple';
		PB_ThrownGrenade.BeepDelay 8;
		PB_ThrownGrenade.GrenadeBeepSound "grenade/beep/void";
        DeathSound "grenade/beep/void";
        Scale 0.2;
    }

    private
    void spawnBlackHole()
    {
        A_SpawnItem("BlackHoleSingularity",0,0,0);
		A_CustomMissile("PurpleShockWave", 0, 0, random (0, 360), 2, random (0, 360));
		A_CustomMissile("PurpleShockWave_Flat", 0, 0, random (0, 360), 2, random (0, 360));
		A_StopSound(CHAN_5);
		A_StartSound("weapons/bh_app", CHAN_5);
        A_SpawnItemEx ("PB_BlackHole",0,0,0,0,0,0,0,SXF_SETTARGET);
    }

    States 
    {
        Spawn:
            TNT1 A 0 A_SpawnItemEx("PurpleFlareSmall",0,0,0,0,0,0,0,SXF_NOCHECKPOSITION,0);
            VGR1 ABCDEFA 2 Light("BlackholeBall");
            Loop;

        Death:
            TNT1 A 0 A_SpawnItemEx("PurpleFlareSmall",0,0,0,0,0,0,0,SXF_NOCHECKPOSITION,0);
            VGR1 E 14 Light("BlackholeBall");
            Loop;
            
        Explode:
            TNT1 A 0 spawnBlackHole();
            Stop;

    }
}