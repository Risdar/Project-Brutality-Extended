#include "./PBX_Player.zs"
#include "./PBX_Lightning.zs" //Lightning Library by jekyllgrim
#include "./PBX_BeamZ.zs" // BEAMZ by Lewis3k

#include "./Spawners/PBX_Spawners.zs"
#include "./PBX_Tips.zs"
#include "./HUD/PBX_HUD.zs"
#include "./PBX_Projector.zs"

// Big thanks to EmeraldCoastt and the BDP team for this
#include "./MathsNMixins/Includes.zsc"

// Gameplay
#include "./Gameplay/PBX_Keys.zs"
#include "./Gameplay/PBX_BackpackReload.zs"
#include "./Gameplay/PBX_PrevWeapon.zs"
#include "./Gameplay/PBX_DamageIndicators.zs"
#include "./Gameplay/PBX_DamageFlashes.zs"
#include "./Gameplay/PBX_HitFeedback.zs"
#include "./Gameplay/PBX_HelmetDrops.zs"
#include "./Gameplay/PBX_SmartScav.zs"

class PBX_Handler : EventHandler
{
    Override void PlayerEntered(PlayerEvent e)
    {
		GivePlayerItems(e);
    }

	private
	play void GivePlayerItems(PlayerEvent e)
	{
		// Get player pointer
        let pm = players[e.PlayerNumber].mo; 
		if(!pm) return;

		// Dont continue if its the titlemap
        if(level.MapName == "TITLEMAP") 
        {
            return;
        }

        if(PBX_CVAR_ASSAULT_RIFLE_START) 
        {
            pm.giveinventory("PBX_NormalRifle",1);
        }

		if(PBX_CVAR_CROSSBOW_START) 
        {
            pm.giveinventory("PBX_Prosurv_Ballista",1);
        }

		if(PBX_CVAR_SC_START && !PBX_COMPAT_GLORYKILL) 
        {
            pm.giveinventory("PBX_ShoulderCannon",1);
        }

        if(!pm.FindInventory("PBX_Armors_TipsManager"))
        {
            pm.giveinventory("PBX_Armors_TipsManager",1);
        }

        // Always give the backpack reload behavior
        // since the toggle code is in the behavior itself
        if(!pm.FindBehavior("PBX_BackpackReloadBehavior"))
        {
            pm.AddBehavior("PBX_BackpackReloadBehavior");
        }
	}

    // Handles the Shoulder Cannon and JetPack input
	override void NetworkProcess(ConsoleEvent e)
	{
		if(e.Player < 0 || !playeringame[e.Player]) 
		{
			return;
		}

		let pmo = players[e.Player].mo; if(!pmo) return;

		checkShoulderCannon(e,pmo);		
	}

    private
	void checkShoulderCannon(ConsoleEvent e, PlayerPawn pmo)
	{
		let cannon = PBX_ShoulderCannon(pmo.FindInventory("PBX_ShoulderCannon"));
		if(!cannon) return;

		if(e.Name ~== "PBX_UseFlameBelch")
		{
			cannon.RequestFire(PBX_ShoulderCannon.EQUIP_FLAMEBELCH);
		}
		else if(e.Name ~== "PBX_UseIceBomb")
		{
			cannon.RequestFire(PBX_ShoulderCannon.EQUIP_ICEBOMB);
		}
	}

}

// TBH I DONT KNOW HOW EXPENSIVE ALL THESE GETCVAR CALLS WILL BE
class PBX_CVAR_Handler : StaticEventHandler
{
    override void NetworkProcess(ConsoleEvent e)
	{
        PBX_ResetALLCVAR(e);
        PBX_ResetHUDCVAR(e);
        PBX_ResetWeaponsCVAR(e);
        PBX_ResetEquipmentsCVAR(e);
        PBX_ResetArmorsCVAR(e);
        PBX_ResetPowerupsCVAR(e);
        PBX_ResetItemsCVAR(e);
	}

    private 
    void PBX_ResetHUDCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetHUD")) return;

        SetCVarInt("PBXCore_HudFlags", 0, e.Player);

        // Concat magic
        static const String hudPrefixes[] =
        {
            "PBX_CVAR_HUD_WEAPON_",
            "PBX_CVAR_HUD_WEAPON_MODE_HUD_",
            "PBX_CVAR_HUD_ARMOR_"
        };

        static const String hudSuffixes[] =
        {
            "X", "Y", "SCALE", "ALPHA", "BOX_W", "BOX_H"
        };

        for (int i = 0; i < hudPrefixes.Size(); i++)
        {
            for (int j = 0; j < hudSuffixes.Size(); j++)
                ResetCVar(hudPrefixes[i]..hudSuffixes[j], e.Player);
        }
    }

    private 
    void PBX_ResetWeaponsCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetWeaponsDurations")) return;

        static const String weaponCVars[] =
        {
            "PBX_COOLDOWN_COIN",
            "PBX_CVAR_SECRET_WEAPONS_SPAWN_CHANCE",
            "PBX_COOLDOWN_MEATHOOK"
        };

        for (int i = 0; i < weaponCVars.Size(); i++)
        {
            ResetCVar(weaponCVars[i], e.Player);
        }
    }

    private 
    void PBX_ResetEquipmentsCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetEquipmentsCVARs")) return;

        static const String equipmentCVars[] =
        {
            "PBX_JetPack_FuelUse", "PBX_CVAR_NVG_HUE",
            "PBX_CVAR_NVG_SAT", "PBX_CVAR_NVG_LUM"
        };

        for (int i = 0; i < equipmentCVars.Size(); i++)
        {
            ResetCVar(equipmentCVars[i], e.Player);
        }
    }

    private 
    void PBX_ResetArmorsCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetArmorsCVARs")) return;

        static const String armorCVars[] =
        {
            "PBX_WhiteArmor_duration", "PBX_DemonArmor_duration",
            "PBX_CyanArmor_duration", "PBX_DPurpleArmor_duration",
            "PBX_LGreenArmor_duration", "PBX_PinkDebuff_duration"
        };

        for (int i = 0; i < armorCVars.Size(); i++)
        {
            ResetCVar(armorCVars[i], e.Player);
        }
    }

    private 
    void PBX_ResetPowerupsCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetPowerupsCVARs")) return;

        static const String powerupCVars[] =
        {
            "pbx_adrenaline_duration", "pbx_invistaint_duration",
            "pbx_deflect_duration", "pbx_electaura_duration",
            "pbx_goldinv_duration", "pbx_buddha_duration",
            "pbx_drain_duration", "pbx_flight_duration",
            "pbx_terror_duration", "pbx_highjump_duration",
            "pbx_infammo_duration", "pbx_protect_duration",
            "pbx_reflect_duration", "pbx_regen_duration",
            "pbx_timefreeze_duration", "pbx_taintregen_duration",
            "pbx_frostaura_duration", "pbx_fireaura_duration"
        };

        for (int i = 0; i < powerupCVars.Size(); i++)
        {
            ResetCVar(powerupCVars[i], e.Player);
        }
    }

    private 
    void PBX_ResetItemsCVAR(ConsoleEvent e)
    {
        if(!(e.Name ~== "PBX_ResetItemsCVARs")) return;

        SetCVarInt("PBX_SPAWN_FLAGS_ITEMS", 0, e.Player);

        static const String itemCVars[] =
        {
            "PBX_CVAR_SC_START", "PBX_SC_UseAmmo",
            "PBX_SC_FlameBelchAmmoUse", "PBX_SC_IceBombAmmoUse"
        };

        for (int i = 0; i < itemCVars.Size(); i++)
        {
            ResetCVar(itemCVars[i], e.Player);
        }
    }

    private 
    void ResetCVar(String cvarName, int playerNum)
	{
		CVar cv = CVar.GetCVar(cvarName, players[playerNum]);
		if(cv) 
        {
            console.printf("ResetCVAR Called");
            cv.ResetToDefault();
        }
	}

	private 
    void SetCVarInt(String cvarName, int value, int playerNum)
	{
		CVar cv = CVar.GetCVar(cvarName, players[playerNum]);
		if(cv) 
        {
            console.printf("SetCVarInt Called");
            cv.SetInt(value);
        }
	}
}

// TO DO: Seems like this doesnt work anymore lol, gotta fix it later
class PBX_PrintVersion : StaticEventHandler
{
    bool hasPrintedVersion;

    // These three Arrays are paired
    // Contains the name of classes to check
    static const string CHECKED_CLASSES[] =
    {
        "PB_BaronGK"
        ,"BehemothGasTankTargetBase"
        ,"UV_HudVisorDraw"
    };
    // Contains the name of the CVar that should be set
    static const name LOADED_CVARS[] =
    {
        'PBX_COMPAT_GLORYKILL'
        ,"PBX_COMPAT_MONSTERPACK"
        ,'PBX_COMPAT_ULTIMATEVISOR'
    };
    // What will be printed
    static const string COMPAT_STRINGS[] =
    {
        "$PBX_COMPAT_GLORYKILL"
        ,"$PBX_COMPAT_MONSTERPACK"
        ,"$PBX_COMPAT_ULTIMATEVISOR"
    };

    // When the world has been loaded (basically on the titlemap)
    // Check the existing classes and if they exist and set the CVars accordingly
    override void WorldLoaded(WorldEvent e)
    {
        if(hasPrintedVersion || e.IsSaveGame || e.IsReopen) return;
        for (int i = 0; i < CHECKED_CLASSES.Size(); i++)
        {
            bool loaded = FindClass(CHECKED_CLASSES[i]) != null;
            CVar.FindCVar(LOADED_CVARS[i]).SetBool(loaded);
        }
    }

    Override void PlayerEntered(PlayerEvent e)
    {
		PrintVersion();
    }

    override void NewGame()
    {
        hasPrintedVersion = false;
    }

    private
	void PrintVersion()
	{
		if(hasPrintedVersion) return;
        if(level.MapName == "TITLEMAP") return;

        let plr = players[consoleplayer];
        if(!plr) return;

        // Dont print the versions if the option is disabled
		bool disabled;
		let vr = CVar.GetCVar('PBX_SHOW_VERSION', plr);
		if(vr) disabled = !vr.GetBool(); 
        if(disabled) return;

        // Print the Core version
        PB_HelpNotificationsHandler.PB_SendTip("$PBX_VERSION", "PBX_EMPTY_FLAG", 0);

        // Print the other PBX Modules
        for (int i = 0; i < LOADED_CVARS.Size(); i++)
        {
            if(CVar.FindCVar(LOADED_CVARS[i]).GetBool())
                PB_HelpNotificationsHandler.PB_SendTip(COMPAT_STRINGS[i], "PBX_EMPTY_FLAG", 0);
        }

        hasPrintedVersion = true;
	}
}

// For easier testing, though you can also disable the upgrades in the backpack spawners
// and it will bypass the upgrade requirements
// to use these cheats just type "netevent <insert cheat name here>" in the console
Class PBX_Cheats_Handler : Eventhandler
{	
	override void NetworkProcess(ConsoleEvent e)
	{
		let pm = players[e.player].mo;
		if(!pm) return;
			
		if(e.Name ~== "CM_AllShells")
		{
			giveCSSGShells(pm);
		}

		if(e.Name ~== "PBX_AllUpgrades")
		{
			// Lever Action
			pm.giveinventory("LeverAction_Upgrade",1);

			// CSSG
			giveCSSGShells(pm);

			// Crossbow Ballista
			pm.giveinventory("PBX_DemonicBallistaUpgrade",1);

			// Excavator Upgrade
			pm.giveinventory("PBX_ExcavatorUpgrade",1);
			
			// Extermination Unmaker
			pm.giveinventory("ArtifactIncinerator",1);
			pm.giveinventory("ArtifactLightning",1);

            // Weapon Edits
			pm.giveinventory("SGL_Upgrade",1);
			pm.giveinventory("LMG_Upgrade",1);

			console.printf("[PBX] Gave all weapon upgrades");
		}
		
        if(e.Name ~== "PBX_AllPowerups")
		{
			pm.giveinventory("PB_PowerInvul",1);
			pm.giveinventory("PB_PowerIronFeet",1);
			pm.giveinventory("PB_PowerInvis",1);
			pm.giveinventory("PB_PowerLightAmp",1);
			pm.giveinventory("PB_PowerDoomDamage",1);
			pm.giveinventory("PB_PowerSpeed",1);

			pm.giveinventory("PBX_PowerInvisTainted",1);
			pm.giveinventory("PBX_PowerInvulTainted",1);
			pm.giveinventory("PBX_PowerTaintedRegen",1);

			pm.giveinventory("PBX_PowerDeflect",1);
			pm.giveinventory("PBX_PowerBuddha",1);
			pm.giveinventory("PBX_PowerDrain",1);
			pm.giveinventory("PBX_PowerFlight",1);
			pm.giveinventory("PBX_PowerFrightener",1);
			pm.giveinventory("PBX_PowerHighJump",1);
			pm.giveinventory("PBX_PowerInfiniteAmmo",1);
			pm.giveinventory("PBX_PowerProtection",1);
			pm.giveinventory("PBX_PowerReflection",1);
			pm.giveinventory("PBX_PowerRegeneration",1);
			pm.giveinventory("PBX_PowerTimeFreezer",1);

			pm.giveinventory("PBX_PowerElectAura",1);
			pm.giveinventory("PBX_PowerFrostAura",1);
			pm.giveinventory("PBX_PowerFireAura",1);

			console.printf("[PBX] Gave all powerups");
		}
	}

	private
	void giveCSSGShells(PlayerPawn pm)
	{
		if(!pm) return;
		pm.giveinventory("ExplosiveShellsUpgrade",1);
		pm.giveinventory("WPShellsUpgrade",1);
		pm.giveinventory("DoomShellsUpgrade",1);
		pm.giveinventory("DragonBreathUpgrade",1);
		pm.giveinventory("DanmakuUpgrade",1);
		pm.giveinventory("SubZeroUpgrade",1);
		pm.giveinventory("HellFireShellsUpgrade",1);
		pm.giveinventory("AcidShellsUpgradePickup",1);
		let minisg = PBX_MiniShotgun(pm.FindInventory("PBX_MiniShotgun"));
		if(minisg)
		{
			minisg.buildShellArray(); // So it updates
		}
	}
}

// Holds all the powerup duration, you can also check any cvar
// Call in BeginPlay()
struct PBXCore_Duration
{
	// Just in case
	static int GetByCVar(name cvr)
    {
        let c = CVar.FindCVar(cvr);
        int mResult = c ? c.GetInt() * Object.TICRATE : 1;  // So its always in seconds
        PBXCore_Debug.PrintInt("Getting CVar %d",mResult);
        return mResult;
    }

    static int GetByCVarInSeconds(name cvr)
    {
        let c = CVar.FindCVar(cvr);
        int mResult = c ? c.GetInt() : 1; // If the cvar is already in seconds
        PBXCore_Debug.PrintInt("Getting CVar in seconds %d",mResult);
        return mResult; 
    }

}

// Debuging
struct PBXCore_Debug
{
    static void Print(string st)
    {
        if(!PBX_DEBUG) return;
        console.printf(st);
    }

    static void PrintInt(string st, int mArg)
    {
        if(!PBX_DEBUG) return;
        console.printf(st,mArg);
    }

    static void PrintString(string st, string mArg)
    {
        if(!PBX_DEBUG) return;
        console.printf(st,mArg);
    }
}


// Used for pseudo animations
class PBX_AnimationBase : PBX_WeaponBase abstract
{
    Weapon savedWeapon; // what the player was holding before force switch

	Default
    {
        Weapon.SelectionOrder 999999999; // never picked by weapon-cycling
        +WEAPON.NOAUTOFIRE
        +WEAPON.NO_AUTO_SWITCH
        +WEAPON.CHEATNOTWEAPON
        +INVENTORY.UNDROPPABLE
        +INVENTORY.UNTOSSABLE
    }

	override void PostBeginPlay()
    {
        Super.PostBeginPlay();

        // Save the last weapon used so we can switch back to it
        savedWeapon = owner.player.ReadyWeapon; 

        // Force switch
        if(owner.player.readyweapon != self)
            owner.player.PendingWeapon = self;
    }
}