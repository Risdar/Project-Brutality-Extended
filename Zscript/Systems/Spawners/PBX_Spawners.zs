#include "./PBX_Spawners_Presets.zs"
#include "./PBX_Spawners_Armors.zs"
#include "./PBX_Spawners_Equipments.zs"
#include "./PBX_Spawners_Items.zs"
#include "./PBX_Spawners_Weapons.zs"
#include "./PBX_Spawners_Powerups.zs"

const FLAG_SHOTGUN = "PBX_SPAWN_FLAGS_SHOTGUN";
const FLAG_SSG = "PBX_SPAWN_FLAGS_SSG";
const FLAG_CHAINGUN = "PBX_SPAWN_FLAGS_CHAINGUN";
const FLAG_ROCKET_LAUNCHER = "PBX_SPAWN_FLAGS_ROCKET_LAUNCHER";
const FLAG_PLASMA = "PBX_SPAWN_FLAGS_PLASMA";
const FLAG_BFG = "PBX_SPAWN_FLAGS_BFG";
const FLAG_BACKPACK = "PBX_SPAWN_FLAGS_BACKPACK";
const FLAG_ARMORS = "PBX_SPAWN_FLAGS_ARMORS";
const FLAG_EQUIPMENTS = "PBX_SPAWN_FLAGS_EQUIPMENTS";
const FLAG_ITEMS = "PBX_SPAWN_FLAGS_ITEMS";
const FLAG_POWERUPS = "PBX_SPAWN_FLAGS_POWERUPS";

enum PBX_Weapons_OthersSpawnFlags
{
////// Backpacks / Upgrades / Others /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// DisablePBX_CSSGUpgrades			        = 1 << 0 // Actually spawns on the ShellBox spawner
	// ,DisablePBX_MetalSniperUpgrade			= 1 << 1
	// ,DisablePBX_LeverActionUpgrade			= 1 << 2
	// ,DisablePBX_CrossbowBallistaUpgrade		= 1 << 3
	// ,DisablePBX_UACBackpack					= 1 << 4 // Assault Rifle + Commander's PSG
	// ,DisablePBX_ExcavatorUpgrade			= 1 << 5
	// ,DisablePBX_DemonExtArtifacts			= 1 << 6
	DisablePBX_SGLEdit					    = 1 << 7
	,DisablePBX_LMGEdit					    = 1 << 8  
	// ,DisablePBX_Shotvolver					= 1 << 10 // Spawns alongside explosive shells upgrade  
	// ,DisablePBX_SpecOpsPack					= 1 << 11
	,DisablePBX_RevDeagEdit					= 1 << 12
	,DisablePBX_ChainsawEdit				= 1 << 13

////// Monster Drops /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// SLOT 6
	,DisablePBX_CyberdemonRL			    = 1 << 0
	,DisablePBX_MastermindCG			    = 1 << 1
	,DisablePBX_RideableCaco			    = 1 << 2

////// Secret Weapons /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_EternalChaingun			    = 1 << 0
	,DisablePBX_NukeLauncher		        = 1 << 1
	,DisablePBX_HexaShotgun					= 1 << 2 
	,DisablePBX_MiniShotgun					= 1 << 3  
	,DisablePBX_RipperChaingun				= 1 << 4  
	,DisablePBX_Shotvolver			    	= 1 << 5

////// Weapons Cache /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_AssaultRifle			    = 1 << 0
	,DisablePBX_PSG			    			= 1 << 1
	,DisablePBX_SPAS12			    		= 1 << 2
	,DisablePBX_44PDW			    		= 1 << 3
	,DisablePBX_MP5			    			= 1 << 4
	,DisablePB_MP40			    			= 1 << 5
	,DisablePBX_BattleRifle					= 1 << 6

}

enum PBX_Weapons_SpawnFLags
{
////// Chainsaw Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////// Pistol Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////// Shotgun Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	DisablePBX_LeverActionRifle				= 1 << 0 // Slot 2
	,DisablePBX_PlasmaBlaster				= 1 << 1 // Slot 2
	,DisablePBX_CrossbowBallista			= 1 << 3 // Slot 4

////// SSG Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_CSSG			            = 1 << 0 // Slot 3

////// Chaingun Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// ,DisablePBX_BattleRifle					= 1 << 0 // Slot 4
	,DisablePBX_MetalSniper			        = 1 << 1 // Slot 4
	,DisablePBX_NeoHMG			        	= 1 << 2 // Slot 5
	,DisablePBX_SuperNailgun			    = 1 << 3 // Slot 5
	,DisablePBX_XM21			        	= 1 << 4 // Slot 4

////// Rocket Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_Excavator			        = 1 << 0 // Slot 6
	,DisablePBX_Paingiver			        = 1 << 1 // Slot 6

////// Plasma Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_BDPRailgun					= 1 << 0 // Slot 7
	,DisablePBX_TeslaGun					= 1 << 1 // Slot 8
	,DisablePBX_CryoSG						= 1 << 2 // Slot 3
	,DisablePBX_CryoASG						= 1 << 3 // Slot 3
	,DisablePBX_FreezeRifle					= 1 << 4 // Slot 8

////// BFG Spawns /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	,DisablePBX_DemonExt			        = 1 << 0 // Slot 9
}

enum PBX_Equipments_SpawnFlags
{
	DisableEQ_IncendiaryGrenade		= 1 << 0
	,DisableEQ_SmokeGrenade			= 1 << 1
	,DisableEQ_MedPack				= 1 << 2
	,DisableEQ_Charges				= 1 << 3
	,DisableEQ_Tripmine				= 1 << 4
	,DisableEQ_ChaosGrenade			= 1 << 5
	,DisableEQ_JetPack				= 1 << 6
	,DisableEQ_VoidGrenade			= 1 << 7
	,DisableEQ_GasMask				= 1 << 8
	,DisableEQ_Cloak				= 1 << 9
	,DisableEQ_IFAK					= 1 << 10
	,DisableEQ_Bandages				= 1 << 11
	,DisableEQ_Stimpack				= 1 << 12
	,DisableEQ_NVG					= 1 << 13
	,DisableEQ_Painkillers			= 1 << 14
}

enum PBX_Armors_SpawnFlags
{
	DisableRed			= 1 << 0
	,DisablePurple		= 1 << 1
	,DisableWhite		= 1 << 2
	,DisableOrange		= 1 << 3
	,DisableYellow		= 1 << 4
	,DisableBlack		= 1 << 5
	,DisableDemon		= 1 << 6
	,DisableCyan		= 1 << 7
	,DisableDarkPurple	= 1 << 8
	,DisableDarkRed		= 1 << 9
	,DisableGold		= 1 << 10
	,DisableGray		= 1 << 11
	,DisableLightBlue	= 1 << 12
	,DisableLightGreen	= 1 << 13
	,DisablePink		= 1 << 14
	,DisableHelmetDrop	= 1 << 15
}

enum PBX_Powerups_SpawnFlags
{
	DisableMegaBerserk			 = 1 << 0
	,DisableSuperSphere			 = 1 << 1
	,DisableUltraSphere			 = 1 << 2
	,DisableHyperSphere			 = 1 << 3
	,DisableMiniSphere			 = 1 << 4

	,DisableBlackBlur			 = 1 << 5
	,DisableDeflectSphere        = 1 << 6
	,DisableElectricAura         = 1 << 7
	,DisableGoldInvul            = 1 << 8
	,DisableLegendSPhere         = 1 << 9
	,DisableLifestealOrb         = 1 << 10
	,DisableTerrorSphere         = 1 << 11
	,DisableAmmoSphere           = 1 << 12
	,DisableGuardSphere          = 1 << 13
	,DisableRegenSphere          = 1 << 14
	,DisableTimeSphere           = 1 << 15

	,DisableRedSoul              = 1 << 16
	,DisableDarkMega             = 1 << 17

	,DisableHaste                = 1 << 18
	,DisableQuadDamage           = 1 << 19

	,DisableFrostAura            = 1 << 20
	,DisableFireAura             = 1 << 21

	,DisableFlightSphere         = 1 << 22

	,DisableAdrenaline           = 1 << 23
}

enum PBX_Items_SpawnFlags
{
	DisableRepairKit			= 1 << 0
	,DisableShoulderCannon      = 1 << 1
	,DisableUpgradeBot          = 1 << 3

}

//////////////////////////// INJECTOR ////////////////////////////////////////////////////////////////////////////////////
class PBX_Injector : PBInjector
{
	override void Init(PB_EventHandler handler)
	{
		if(PBX_MODULE_WEAPONS)
		{
			injectWeapons(handler);
		}

		if(PBX_MODULE_EQUIPMENTS)
		{
			injectEquipments(handler);
		}

		if(PBX_MODULE_ARMORS)
		{
			injectArmors(handler);
		}

		if(PBX_MODULE_POWERUPS)
		{
			injectPowerups(handler);
		}

		if(PBX_MODULE_ITEMS)
		{
			injectItems(handler);
		}
	}

//////////////////////////// HELPERS ////////////////////////////////////////////////////////////////////////////////////
	private
	bool CheckFlag(string name, int tipFlag)
	{
		let check = CVar.FindCVar(name);
		return (check.GetInt() & tipflag) == tipflag;
	}
}

//////////////////////////// HANDLER ////////////////////////////////////////////////////////////////////////////////////
extend class PBX_Handler
{
	// When player spawns/world is loaded
	override void WorldLoaded(WorldEvent e)
	{
		if(PBX_MODULE_EQUIPMENTS)
		{
			if(PBX_CVAR_SECRET_WEAPONS) PBX_SpawnSecretWeapons();
			if(PBX_CVAR_WEAPONS_CACHE) PBX_SpawnWeaponsCache();
		}
	}

	// Replace actors
	override void CheckReplacement(ReplaceEvent e) 
	{
		if(PBX_MODULE_WEAPONS) 
		{
			PBX_ReplaceWeapons(e);
		}

		if(PBX_MODULE_ARMORS)
		{
			PBX_ReplaceArmors(e);
		}

		if(PBX_CVAR_SMARTSCAV)
		{
			spawnSmartScav(e);
		}
    }

	// When something is spawned, 
	// for example, when a zombie drop an smg and you want to replace that
    override void WorldThingSpawned(WorldEvent e)
    {
		if(PBX_MODULE_WEAPONS) 
		{
			PBX_ReplaceSpawnedWeapons(e);
		}

		// if(PBX_MODULE_EQUIPMENTS)
		// {
		// 	PBX_SpawnAlongsideEquipments(e);
		// }
    }

	// Same as above but when something dies
	override void WorldThingDied(WorldEvent e)
    {
		if(PBX_MODULE_WEAPONS) 
		{
			PBX_MonsterDropWeapons(e);
		}
    }
	
}



