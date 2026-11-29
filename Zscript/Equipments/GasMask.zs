// Gas Mask
// From Project Survival by ThePopeOfDope
// Originally From LitDoom by Skadi and the LitDoom team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class GasMaskCard : equipmentCard
{
	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy)
	{
		tags.push("$PBX_GASMASK_TAG");
		tokens.push("PBX_GASMASKToken");
		ammotypes.push("PBX_GasMaskAmmo");
		img.push("graphics/Equipments/GasMask/GasMaskIcon.png");
		sx.push(1.0);
		sy.push(1.0);
	}
}

class PBX_GasMaskToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "SMKGRICO";
		PB_Equipment.AmmoType "PBX_GasMaskAmmo";
		PB_Equipment.SelectString "$PBX_GASMASK_WHEEL";
		PB_Equipment.SelectSound "GRNPIN";
		PB_Equipment.FailString "$PBX_GASMASK_OUT";
		PB_Equipment.FontColor "Gray";
	}

    bool mActive;
    int mTimer;

    const GAS_MASK_LAYER = 211;
    const GAS_MASK_CHAN = 88;

    override bool UseEquipment()
	{
		// Always activate so you can remove the gasmask
		Use(false);
		return true;
	}

    action state toggleGasMask()
    {
        invoker.mActive = !invoker.mActive;

        if(invoker.mActive)
        {
            A_STARTSOUND("MASKON",CHAN_WEAPON);
            return resolvestate("EquipGasMask");
        }
        else
        {
            A_stopsound(GAS_MASK_CHAN);
            A_STARTSOUND("MASKOFF",GAS_MASK_CHAN);
            A_clearoverlays(GAS_MASK_LAYER,GAS_MASK_LAYER);
            return resolvestate("RemoveGasMask");
        }
        return resolvestate(null);
    }

    action void equipGasMask()
    {
        A_overlay(GAS_MASK_LAYER,"WearingRadSuit",false);
        A_overlayflags(GAS_MASK_LAYER, PSPF_ADDBOB, false);
        A_overlayflags(GAS_MASK_LAYER, PSPF_ALPHA | PSPF_RENDERSTYLE, true);
        A_OverlayRenderstyle(GAS_MASK_LAYER,STYLE_Translucent);
        A_overlayalpha(GAS_MASK_LAYER,0.8);
        A_OverlayOffset(GAS_MASK_LAYER);
    }

    action state checkGasMask()
    {
        if(EQ_GetAmount() < 1)
        {
            A_stopsound(GAS_MASK_CHAN);
            A_STARTSOUND("MASKOFF",GAS_MASK_CHAN);
            A_Print("PBX_GASMASK_OUT");
            return resolvestate("StopGasMask");
        }
        return resolvestate(null);
    }
	
	States 
    {
        UseEquipment:
            TNT1 A 0 toggleGasMask();
            TNT1 A 0 PB_ReThrow();
            Stop;

        EquipGasMask:
            GASM ABCDEFGHIJKLMNOPQRSTUVWXYZ 1;
            G4SM ABCDEFGHIJKLMN 1;
            TNT1 A 0 equipGasMask();
            TNT1 A 0 PB_ReThrow();
            Stop;

        RemoveGasMask:
            G4SM NMLKJIHGFEDCBA 1;
            GASM ZYXWVUTSRQPONMLKJIHGFEDCBA 1;
            TNT1 A 0 PB_ReThrow();
            Stop;

        WearingRadSuit:
            TNT1 A 0 checkGasMask();
            TNT1 A 0 {
                a_startsound("GASIN1",GAS_MASK_CHAN);
                EQ_TakeAmmo();
                A_SetInventory("RadSuitEffects",1);
            }
            TNT1 A 0 checkGasMask();
            G4SM O 35;
            TNT1 A 0 {
                EQ_TakeAmmo();
                A_SetInventory("RadSuitEffects",1);
            }
            TNT1 A 0 checkGasMask();
            G4SM O 35;
            TNT1 A 0 {
                a_startsound("GASOUT1",GAS_MASK_CHAN);
                EQ_TakeAmmo();
                A_SetInventory("RadSuitEffects",1);
            }
            TNT1 A 0 checkGasMask();
            G4SM O 35;
            TNT1 A 0 {
                EQ_TakeAmmo();
                A_SetInventory("RadSuitEffects",1);
            }
            TNT1 A 0 checkGasMask();
            G4SM O 35;
            loop;

        StopGasMask:
            G4SM O 35;
            loop;
            
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_GasMaskAmmo : PB_Ammo
{
	Default
	{
		Scale 0.4;
		Tag "$PBX_GASMASK_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 100;
		Inventory.PickupSound "misc/radsuit_PickUp";
		Inventory.Icon "STNDA0";
		Ammo.BackpackAmount 1;
		Ammo.BackpackMaxAmount 100;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("STNDA0");
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_GasMaskToken",1);
		Super.AttachToOwner(other);
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class RadSuitEffects : PB_PowerupGiver  
{
    Default
    {
        Inventory.MaxAmount 0;
        Powerup.Duration -2;
        Powerup.Color "None";
        Powerup.Type "PB_PowerIronFeet";
    }
}