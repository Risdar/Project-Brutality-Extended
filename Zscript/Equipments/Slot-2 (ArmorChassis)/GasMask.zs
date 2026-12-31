// Gas Mask
// Originally From LitDoom by Skadi and the LitDoom team

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class GasMaskCard : equipmentCard
{
    const EQ_SLOT = 2;
    const EQ_SCALE = 1.0;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_GASMASK_TAG");
		tokens.push("PBX_GASMASKToken");
		ammotypes.push("PBX_GasMaskAmmo");
		img.push("graphics/Equipments/GasMask/GasMaskIcon.png");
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

class PBX_GasMaskToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "GASMAICO";
		PB_Equipment.AmmoType "PBX_GasMaskAmmo";
		PB_Equipment.SelectString "$PBX_GASMASK_WHEEL";
		PB_Equipment.SelectSound "misc/radsuit_PickUp";
		PB_Equipment.FailString "$PBX_GASMASK_OUT";
		PB_Equipment.FontColor "Blue";
	}

    bool mActive;
    int mTimer;

    const GAS_MASK_LAYER = 211;
    const GAS_MASK_CHAN = 88;

    override bool UseEquipment()
	{
        // So you can unequip it
        if(mActive)
        {
            Use(false);
		    return true;
        }

        // If the player already have a radsuit
        if(owner.FindInventory("PB_PowerIronFeet"))
        {
            owner.A_Print("$PBX_GASMASK_ALREADYSUIT");
		    return false;
        }
        
		return super.UseEquipment();
	}

    action state toggleGasMask()
    {
        invoker.mActive = !invoker.mActive;
        A_SetInventory("PBX_RadSuitEffects",invoker.mActive);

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
		if (!player || level.isFrozen()) 
        {
            return resolvestate(null);
        }
        
        if(EQ_GetAmount() < 1)
        {
            // invoker.mActive = false;
            A_SetInventory("PBX_RadSuitEffects",0); // Disable the effect only
            A_stopsound(GAS_MASK_CHAN);
            A_STARTSOUND("MASKOFF",GAS_MASK_CHAN);
            A_Print("$PBX_GASMASK_OUT");
            return resolvestate("EmptyGasMask");
        }
        return resolvestate(null);
    }
	
	States 
    {
        UseEquipment:
            TNT1 A 0 toggleGasMask();
            TNT1 A 0 PBX_ReThrow();
            Stop;

        EquipGasMask:
            GASM ABCDEFGHIJKLMNOPQRSTUVWXYZ 1;
            G4SM ABCDEFGHIJKLMN 1;
            TNT1 A 0 equipGasMask();
            TNT1 A 0 PBX_ReThrow();
            Stop;

        RemoveGasMask:
            G4SM NMLKJIHGFEDCBA 1;
            GASM ZYXWVUTSRQPONMLKJIHGFEDCBA 1;
            TNT1 A 0 PBX_ReThrow();
            Stop;

        WearingRadSuit:
            TNT1 A 0 checkGasMask();
            TNT1 A 0 {
                a_startsound("GASIN1",GAS_MASK_CHAN);
                EQ_TakeAmmo();
                return checkGasMask();
            }
            G4SM O 35;
            TNT1 A 0 {
                EQ_TakeAmmo();
                return checkGasMask();
            }
            G4SM O 35;
            TNT1 A 0 {
                a_startsound("GASOUT1",GAS_MASK_CHAN);
                EQ_TakeAmmo();
                return checkGasMask();
            }
            G4SM O 35;
            TNT1 A 0 {
                EQ_TakeAmmo();
                return checkGasMask();
            }
            G4SM O 35;
            loop;

        EmptyGasMask:
            G4SM O 35;
            loop;
            
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_GasMaskAmmo : PB_Ammo
{
	Default
	{
		Scale 0.9;
		Tag "$PBX_GASMASK_TAG";
		Inventory.Amount 60;
		Inventory.MaxAmount 60;
		Inventory.PickupSound "misc/radsuit_PickUp";
		Inventory.Icon "G4SMP0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 60;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("G4SM");
        frame = 15;
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_GasMaskToken",1);
		Super.AttachToOwner(other);
	}

    override string PickupMessage()
	{
		return "$PBX_GASMASK_PICKUP";
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_RadSuitEffects : PB_PowerIronFeet  {default{Powerup.Duration -1800;}}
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