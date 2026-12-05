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

//////////////////////////// INJECTOR ////////////////////////////////////////////////////////////////////////////////////
class PBX_Injector : PBInjector
{
	override void Init(PB_EventHandler handler)
	{
		if(PBX_MODULE_WEAPONS)
		{
			injectWeapons(handler);
			injectUpgrades(handler);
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
		if(PBX_MODULE_EQUIPMENTS && PBX_CVAR_SECRET_WEAPONS)
		{
			PBX_SpawnSecretWeapons();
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



