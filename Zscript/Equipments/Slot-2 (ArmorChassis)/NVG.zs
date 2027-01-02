// Edited pickup sprites from PB's NVG sprite
// Some part inspired by PB Night Vision Pack (Still need to find who the author for this addon is)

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
		img.push("graphics/Equipments/NVG/NVGIcon.png");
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
		Inventory.Icon "NVGEQICO";
		PB_Equipment.AmmoType "PBX_NVGAmmo";
		PB_Equipment.SelectString "$PBX_NVG_WHEEL";
		PB_Equipment.SelectSound "MS/Button";
		PB_Equipment.FailString "$PBX_NVG_OUT";
		PB_Equipment.FontColor "Cyan";
	}

	override bool UseEquipment() 
	{
		// So you can deactivate it
        if(mActive)
        {
            Use(false);
		    return true;
        }

		if(owner.FindInventory("PB_PowerLightAmp")) 
		{
			owner.A_Print("$PBX_NVG_ALREADY");
			return false;
		}
		
		return super.UseEquipment();
	}

    private bool mActive;

    action void PBX_ToggleNightVision()
    {
        invoker.mActive = !invoker.mActive;
        A_Print(invoker.mActive ? "$PBX_NVG_ON" : "$PBX_NVG_OFF");
        A_SetInventory("PBX_Infrared", invoker.mActive);

        if(invoker.mActive)
		{
			A_StartSound("RA1IF1", CHAN_WEAPON, CHANF_OVERLAP, 1.0);
		}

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

// What gives the player Nightvision, its basically a powerup
class PBX_Infrared : PBX_PowerLightAmp  {default{Powerup.Duration 0x7FFFFFFD;}}

// I just copied the code from PB and modified the color
class PBX_PowerLightAmp : PowerTorch
{
	mixin PBX_PowerupTimer;
	float exposureadjust;
	
	Default { +INVENTORY.NOSCREENBLINK }
	
	override void InitEffect()
	{
		Super.InitEffect();
		exposureadjust = (255 - owner.player.mo.cursector.lightlevel) / 16;
	}
	
	override void DoEffect()
	{
		if(CVar.GetCVar("pb_powerup_shaders",Owner.Player).GetBool())
		{
			Super.EndEffect();
			float sectorlightlevel = (255 - owner.player.mo.cursector.lightlevel) / 16;
			
			if(exposureadjust > sectorlightlevel)
				exposureadjust = clamp(exposureadjust * 0.95,sectorlightlevel,255);
			if(exposureadjust < sectorlightlevel)
				exposureadjust = clamp(exposureadjust * 1.05,0.05,sectorlightlevel);

			vector3 hsl = (
				CVar.GetCVar("PBX_CVAR_NVG_HUE", Owner.Player).GetFloat(),
				CVar.GetCVar("PBX_CVAR_NVG_SAT", Owner.Player).GetFloat(),
				CVar.GetCVar("PBX_CVAR_NVG_LUM", Owner.Player).GetFloat()
			);
			
			Shader.SetEnabled(Owner.Player,"NightVision",true);
			Shader.SetUniform1f(Owner.Player, "NightVision", "timer", Level.time / 6.0);
			Shader.SetUniform1f(Owner.Player, "NightVision", "exposure", 1 + (exposureadjust * exposureadjust / 8.0) * CVar.GetCVar("pb_nightvision_exposure",Owner.Player).GetFloat());
			Shader.SetUniform1f(Owner.Player, "NightVision", "darken", 1);
			Shader.SetUniform3f(Owner.Player, "NightVision", "hsl", hsl);
		}
		else
		{
			Super.DoEffect();
			Shader.SetEnabled(Owner.Player,"NightVision",false);
		}
		PowerupTimer("Black");
	}
	
	override void EndEffect()
	{
		Super.EndEffect();
		if(!owner) return;
		Shader.SetEnabled(Owner.Player,"NightVision",false);
		EndBlend("Black");
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_NVGAmmo : PB_Ammo
{
	Default
	{
		// Scale 0.4;
		Tag "$PBX_NVG_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 1;
		Inventory.PickupSound "MS/Button";
		Inventory.Icon "PX1SA0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 1;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("PX1S");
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
			PX1S A 0;
			Stop;
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////