//////////////////////////// INJECTOR ////////////////////////////////////////////////////////////////////////////////////
extend class PBX_Injector
{
	private
	void injectWeapons(PB_EventHandler handler)
	{
//////////////////////////// Chainsaw ////////////////////////////////////////////////////////////////////////////////////
//////////////////////////// Pistol ////////////////////////////////////////////////////////////////////////////////////
//////////////////////////// Shotgun ////////////////////////////////////////////////////////////////////////////////////
		// Plasma Blaster
		if(!CheckFlag(FLAG_SHOTGUN, DisablePBX_PlasmaBlaster))
		{
			handler.InjectSpawn('PB_ShotSpawnerT2', 'PBX_PlasmaBlaster', 255, 1);
		}
		// Lever Action
		if(!CheckFlag(FLAG_SHOTGUN, DisablePBX_LeverActionRifle))
		{
			handler.InjectSpawn('PB_ShotSpawnerT1', 'PBX_Prosurv_LeverAction', 255, 1);
			handler.InjectSpawn('PB_ShotSpawnerT2', 'PBX_Prosurv_LeverAction', 255, 1);
			handler.InjectSpawn('PB_ShotSpawnerT3', 'PBX_Prosurv_LeverAction', 255, 1);
		}
		// Crossbow Ballista
		if(!CheckFlag(FLAG_SHOTGUN, DisablePBX_CrossbowBallista))
		{
			handler.InjectSpawn('PB_ShotSpawnerT1', 'PBX_Prosurv_Ballista', 255, 1);
			handler.InjectSpawn('PB_ShotSpawnerT2', 'PBX_Prosurv_Ballista', 255, 1);
		}

//////////////////////////// SSG ////////////////////////////////////////////////////////////////////////////////////
		// CSSG
		if(!CheckFlag(FLAG_SSG, DisablePBX_CSSG))
		{
			handler.InjectSpawn('PB_SSGSpawnerT3', 'PBX_CSSG', 255, 1);
			handler.InjectSpawn('PB_SSGSpawnerT4', 'PBX_CSSG', 255, 1);
		}

//////////////////////////// CHAINGUN ////////////////////////////////////////////////////////////////////////////////////
		// Battle Rifle
		if(!CheckFlag(FLAG_CHAINGUN, DisablePBX_BattleRifle))
		{
			handler.InjectSpawn('PB_MGSpawnerT1', 'PBX_BDPBattleRifle', 255, 1);
			handler.InjectSpawn('PB_MGSpawnerT2', 'PBX_BDPBattleRifle', 255, 1);
		}
		// Metal Sniper
		if(!CheckFlag(FLAG_CHAINGUN, DisablePBX_MetalSniper))
		{
			handler.InjectSpawn('PB_MGSpawnerT3', 'PBX_MetalSniper', 255, 1);
		}
		// XM21
		if(!CheckFlag(FLAG_CHAINGUN, DisablePBX_XM21))
		{
			handler.InjectSpawn('PB_MGSpawnerT4', 'PBX_XM21', 255, 1);
		}
		// Neo HMG
		if(!CheckFlag(FLAG_CHAINGUN, DisablePBX_NeoHMG))
		{
			handler.InjectSpawn('PB_MGSpawnerT3', 'PBX_NeoHMG', 255, 1);
			handler.InjectSpawn('PB_MGSpawnerT4', 'PBX_NeoHMG', 255, 1);
		}
		// Super Nailgun
		if(!CheckFlag(FLAG_CHAINGUN, DisablePBX_SuperNailgun))
		{
			handler.InjectSpawn('PB_MGSpawnerT4', 'PBX_SuperNailgun', 255, 1);
		}

//////////////////////////// ROCKETLAUNCHER ////////////////////////////////////////////////////////////////////////////////////
		// Excavator
		if(!CheckFlag(FLAG_ROCKET_LAUNCHER, DisablePBX_Excavator))
		{
			handler.InjectSpawn('PB_RLSpawnerT3', 'PBX_Excavator', 255, 1);
			handler.InjectSpawn('PB_RLSpawnerT4', 'PBX_Excavator', 255, 1);
		}
		// Paingiver
		if(!CheckFlag(FLAG_ROCKET_LAUNCHER, DisablePBX_Paingiver))
		{
			handler.InjectSpawn('PB_RLSpawnerT4', 'PBX_Paingiver', 255, 1);
		}

//////////////////////////// PLASMARIFLE ////////////////////////////////////////////////////////////////////////////////////
		// BDP Railgun
		if(!CheckFlag(FLAG_PLASMA, DisablePBX_BDPRailgun))
		{
			handler.InjectSpawn("PB_PlasSpawnerT2","PBX_BDPRailgun",255,1);
		}
		// Tesla Gun
		if(!CheckFlag(FLAG_PLASMA, DisablePBX_TeslaGun))
		{
			handler.InjectSpawn("PB_PlasSpawnerT3","PBX_TeslaGun",255,1);
		}
		// Cryo SG
		if(!CheckFlag(FLAG_PLASMA, DisablePBX_CryoSG))
		{
			handler.InjectSpawn("PB_PlasSpawnerT2","PBX_CryoSG",255,1);
		}
		// Cryo ASG
		if(!CheckFlag(FLAG_PLASMA, DisablePBX_CryoASG))
		{
			handler.InjectSpawn("PB_PlasSpawnerT4","PBX_CryoASG",255,1);
		}
		// Freeze Rifle
		if(!CheckFlag(FLAG_PLASMA, DisablePBX_FreezeRifle))
		{
			handler.InjectSpawn("PB_PlasSpawnerT2","PBX_FreezeRifle",255,1);
		}

//////////////////////////// BFG ////////////////////////////////////////////////////////////////////////////////////
		// Demon Ext
		if(!CheckFlag(FLAG_BFG, DisablePBX_DemonExt))
		{
			handler.InjectSpawn("PB_BFGSpawnerT1","PBX_DemonExt",255,1);
		}
	}

//////////////////////////// UPGRADES ////////////////////////////////////////////////////////////////////////////////////
	private
	void injectUpgrades(PB_EventHandler handler)
	{
		// CSSG Upgrades
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_CSSGUpgrades))
		{
			handler.InjectSpawn('PB_ShellboxSpawnerT3', 'WPShellsUpgrade', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT3', 'SubZeroShellsUpgrade', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT3', 'DanmakuShellsUpgrade', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT3', 'ExplosiveShellsUpgrade', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT4', 'AcidShellsUpgradePickup', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT4', 'DoomShellsUpgrade', 255, 1);
			handler.InjectSpawn('PB_ShellboxSpawnerT4', 'HellFireShellsUpgrade', 255, 1);
		}

		// Metal Sniper Upgrade
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_MetalSniperUpgrade))
		{
			handler.InjectSpawn('PB_UpgradeSpawnerT4', 'MetalSniper_Upgrade', 255, 1);
			handler.InjectSpawn('PB_MGSpawnerT4', 'MetalSniper_Upgrade', 255, 1);
		}

		// Lever Action Upgrade
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_LeverActionUpgrade))
		{
			handler.InjectSpawn('PB_ShotSpawnerT3', 'LeverAction_Upgrade', 255, 1);
			handler.InjectSpawn('PB_UpgradeSpawnerT3', 'LeverAction_Upgrade', 255, 1);
		}

		// Crossbow Ballista Upgrades
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_CrossbowBallistaUpgrade))
		{
			handler.InjectSpawn('PB_ShotSpawnerT2', 'PBX_DemonicBallistaUpgrade', 255, 1);
			handler.InjectSpawn('PB_UpgradeSpawnerT2', 'PBX_DemonicBallistaUpgrade', 255, 1);
		}

		// Excavator Upgrade
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_ExcavatorUpgrade))
		{
			handler.InjectSpawn('PB_RLSpawnerT3', 'PBX_ExcavatorUpgrade', 255, 1);
			handler.InjectSpawn('PB_UpgradeSpawnerT3', 'PBX_ExcavatorUpgrade', 255, 1);
		}

		// SGL Upgrade
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_SGLEdit))
		{
			handler.InjectSpawn('PB_UpgradeSpawnerT3', 'SGL_Upgrade', 255, 1);
			handler.InjectSpawn('PB_RLSpawnerT3', 'SGL_Upgrade', 255, 1);
		}

		// LMG Upgrade
		if(!CheckFlag(FLAG_BACKPACK, DisablePBX_LMGEdit))
		{
			handler.InjectSpawn('PB_UpgradeSpawnerT3', 'LMG_Upgrade', 255, 1);
			handler.InjectSpawn('PB_MGSpawnerT3', 'LMG_Upgrade', 255, 1);
		}
	}

}

//////////////////////////// HANDLER ////////////////////////////////////////////////////////////////////////////////////
extend class PBX_Handler
{
	bool mSecretWeaponSpawned;

	// World Loaded
    private
	void PBX_SpawnSecretWeapons()
	{
		// Only do it once
		if(mSecretWeaponSpawned) return;

		int mSpawnChance = random(1,100);
		if(mSpawnChance > PBX_CVAR_SECRET_WEAPONS_SPAWN_CHANCE) // 5% chance of spawning by default
		{
			PBXCore_Debug.PrintInt("Secrets not Spawned!, got %d",mSpawnChance);
			return;
		}

		for (int i = 0; i < level.Sectors.Size(); ++i)
		{
			if(mSecretWeaponSpawned) return;
			
			Sector CurrSec = level.Sectors[i];
			vector3 SpawnPos = (CurrSec.centerspot.x, CurrSec.centerspot.y, CurrSec.floorplane.ZAtPoint(CurrSec.centerspot));
			
			if (CurrSec.IsSecret() && !mSecretWeaponSpawned)
			{
				Actor.Spawn("PBX_SecretWeapon_Spawner", SpawnPos);
                PBXCore_Debug.Print("Secret Spawned!");
				mSecretWeaponSpawned = true;
			}			
		}
	}

	bool mWeaponsCacheSpawned;

	private
	void PBX_SpawnWeaponsCache()
	{
		// Only do it once
		if(mWeaponsCacheSpawned) return;

		int mSpawnChance = random(1,100);
		if(mSpawnChance > PBX_CVAR_WEAPONS_CACHE_SPAWN_CHANCE) // 25% chance of spawning by default
		{
			PBXCore_Debug.PrintInt("Secrets not Spawned!, got %d",mSpawnChance);
			return;
		}

		for (int i = 0; i < level.Sectors.Size(); ++i)
		{
			if(mWeaponsCacheSpawned) return;
			
			Sector CurrSec = level.Sectors[i];
			vector3 SpawnPos = (CurrSec.centerspot.x, CurrSec.centerspot.y, CurrSec.floorplane.ZAtPoint(CurrSec.centerspot));
			
			if (CurrSec.IsSecret() && !mWeaponsCacheSpawned)
			{
				Actor.Spawn("PBX_ClosedCrate", SpawnPos);
				mWeaponsCacheSpawned = true;
			}			
		}
	}

	// Check Replacement
    private
    void PBX_ReplaceWeapons(ReplaceEvent e)
    {
        switch(e.Replacee.GetClassName())
        {
            case 'PB_SuperGL':    
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_SGLEdit))
				{
					e.Replacement  = "PBX_SGLEdited";   	   
				}
				break;

            case 'PB_LMG':        
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_LMGEdit))
				{
					e.Replacement  = "PBX_LMGEdited";   	   
				}
				break;

			case 'PB_ChainsawPickup':
			case 'PB_Chainsaw':   
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_ChainsawEdit))
				{
					e.Replacement  = "PBX_ChainsawEdited";   
				}
				break;

			case 'PB_Revolver':   
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_RevDeagEdit))
				{
					e.Replacement  = "PBX_RevolverEdited";   
				}
				break;

			case 'PB_Deagle':     
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_RevDeagEdit))
				{
					e.Replacement  = "PBX_DeagleEdited";     
				}
				break;

        }
    }

	// World Thing Spawned
    private
    void PBX_ReplaceSpawnedWeapons(WorldEvent e)
    {
        if (!e || !e.thing) return;
        let act = e.Thing;

		switch(act.getClassName())
		{
			case 'PB_Chainsaw':
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_ChainsawEdit))
				{
					act.Spawn("PBX_ChainsawEdited",act.pos);
					act.Destroy();
				}
				break;

			case 'PB_Revolver':
				if(!(PBX_SPAWN_FLAGS_BACKPACK & DisablePBX_RevDeagEdit))
				{
					act.Spawn("PBX_RevolverEdited",act.pos);
					act.Destroy();
				}
				break;

			// To Do: Edited SMG
			// case 'PB_SMG':
			// 	break;

		}
    }

	// World Thing Died
    private
    void PBX_MonsterDropWeapons(WorldEvent e)
    {
        if (!e || !e.thing) return;
        let mActor = e.Thing;
		name mMonsterName = mActor.getClassName();

        // Check and Spawn
        switch(mMonsterName)
        {
            case 'PB_Cyberdemon1': case 'PB_Cyberdemon1GK': case 'PB_Cyberdemon':
			case 'PB_Annihilator': case 'PB_AnnihilatorGK':
                if(!(PBX_SPAWN_FLAGS_MONSTER_WEAPONS & DisablePBX_CyberdemonRL))
                { 
					PBXCore_Debug.PrintString("Spawning CyberdemonRL from %s", mMonsterName);
                   	actor.spawn("PBX_CyberdemonRL", mActor.pos);
                } 
                break;

			case 'PB_Mastermind': case 'PB_MastermindGK': 
			case 'PB_Demolisher': case 'PB_DemolisherGK':
                if(!(PBX_SPAWN_FLAGS_MONSTER_WEAPONS & DisablePBX_MastermindCG))
                { 
					PBXCore_Debug.PrintString("Spawning MastermindCG from %s", mMonsterName);
                   	actor.spawn("PBX_MastermindChaingun", mActor.pos);
					// Since the demolisher has two chainguns
					if(mMonsterName == 'PB_Demolisher' || mMonsterName == 'PB_DemolisherGK')
                   		actor.spawn("PBX_MastermindChaingun", mActor.pos);
                } 
                break;

        }
    }
}

//////////////////////////// CRATES ////////////////////////////////////////////////////////////////////////////////////
class PBX_ClosedCrate : switchabledecoration
{
	Default
	{
		height 19;
		radius 20;
		+noblood;
		+shootable;
		+ismonster;
		+NEVERTARGET;
		+LOOKALLAROUND;
		-thruactors;
		+solid;
		+slidesonwalls;
		+FloorClip;
		+usespecial;
		mass 1000;
		Painchance "kick", 255;
		Health 700;
		DamageFactor "Stealth", 0.0;
		DamageFactor "Use", 0.0;
		damagefactor "headkick", 0.0; 
		DamageFactor "bleedingarmor", 0.0; 
		DamageFactor "bleeding", 0.0;
		damagefactor "CrushedBodies", 0.0;
		damagefactor "Melee", 0.2;
		damagefactor "Kick", 0.2;
		damagefactor "Extremepunches", 0.6;
		damagefactor "Chainsaw", 1.5;
		damagefactor "Chaincut", 1.5;
		damagefactor "Saw", 1.5;
		damagefactor "Cut", 1.5;
		damagefactor "shotgun", 2.5;
		damagefactor "ssg", 2.5;
		damagefactor "bullet", 2.0;
		damagefactor "ExplosiveImpact", 4.0;
		Activation THINGSPEC_switch | THINGSPEC_NoDeathSpecial ;
		Scale 0.6;
		TAG "Supply Crate";
	}

	States
	{
		Spawn:
			TNT1 A 1 NoDelay A_SetAngle(random(180,-180));
		Stay:
			CHCL A 1;
			loop;
			
		Pain.Kick:
			CHCL A 1 A_FaceTarget;
			"####" "#" 0 ThrustThing(angle*256/360+128, 2, 0, 0);
			goto Open;

		Inactive:
		Active:
			CHCL A 1 ;
			"####" "#" 0 A_FaceTarget;
		Open:
			"####" "#" 0 A_SpawnItem("PBX_OpenCrate", 0);
			Stop;
			
		Death:
		DEATH.EXPLOSIVEIMPACT:
		death.stomp:
		death.trample:
		death.crush:
		death.crushedbodies:
			"####" "#" 0 A_print("\cg The crate was completely destroyed along with its content!");
			"####" "#" 0 A_SpawnItem("PBX_DestroyedCrate", 0);
			Stop;
	}
}
	
class PBX_OpenCrate : actor
{
	Default
	{
		+FloorClip;
		+LOOKALLAROUND;
		+slidesonwalls;
		+thruactors;
		+pushable;
		height 17;
		radius 30;
		Scale 0.6;
	}
  
	States
	{
		Spawn:
		See:
			CHCL A 1 A_Playsound("lootbox/open");
			CHCL A 1 A_FaceTarget;
		Survivalbox:
			CHOP A 1;
			CHOP A 1 A_SpawnItemEx("PBX_WeaponCache_Spawner",xvel:2,yvel:-2,zvel:7);
			CHOP A 5;
			CHOP A 1 A_SpawnItemEx("PBX_WeaponCache_Spawner",xvel:2,yvel:-2,zvel:7);
		Rest:
			CHOP A 1;
			loop;
  	}
}

class PBX_DestroyedCrate : actor
{
	Default
	{
		+FloorClip;
		+pushable;
		Scale 0.85;
	}

	States
	{
		Spawn:
			CHCL A 1;
			CHDD ABCDEF 4;
		Rest:
			CHDD F 0;
			CHDD F 1 A_print("\cM The crate was completely destroyed along with its content!");
			CHDD F -1;
			stop;
	}
}

class PBX_WeaponCache_Spawner : PB_WeaponSpawner
{
	Default
	{
		DropItem 'PBX_NormalRifle', 255, 1;
		DropItem 'PBX_ProSurvPSG', 255, 1;
		DropItem 'PBX_SPAS12', 255, 1;
		DropItem 'PBX_44PDW', 255, 1;
		DropItem 'PBX_MP5', 255, 1;
		DropItem 'PBX_Shotvolver', 255, 1;
	}

	override bool HandleSpawnExceptions(name toSpawn)
	{
		if(toSpawn == "PBX_NormalRifle" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_AssaultRifle))
			return false;
		if(toSpawn == "PBX_ProSurvPSG" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_PSG))
			return false;
		if(toSpawn == "PBX_SPAS12" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_SPAS12))
			return false;
		if(toSpawn == "PBX_44PDW" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_44PDW))
			return false;
		if(toSpawn == "PBX_MP5" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_MP5))
			return false;
		if(toSpawn == "PBX_Shotvolver" && (PBX_SPAWN_FLAGS_WEAPONS_CACHE & DisablePBX_Shotvolver))
			return false;
		return true;
	}

}


//////////////////////////// SECRET WEAPONS ////////////////////////////////////////////////////////////////////////////////////
class PBX_SecretWeapon_Spawner : PB_WeaponSpawner
{
	Default
	{
		DropItem 'PBX_NukeLauncher', 255, 1;
		DropItem 'PBX_HexaShotgun', 255, 1;
		DropItem 'PBX_MiniShotgun', 255, 1;
		DropItem 'PBX_EternalMinigun', 255, 1;
		DropItem 'PBX_RipperChaingun', 255, 1;
	}

	override bool HandleSpawnExceptions(name toSpawn)
	{
		if(toSpawn == "PBX_NukeLauncher" && (PBX_SPAWN_FLAGS_SECRET_WEAPONS & DisablePBX_NukeLauncher))
			return false;
		if(toSpawn == "PBX_HexaShotgun" && (PBX_SPAWN_FLAGS_SECRET_WEAPONS & DisablePBX_HexaShotgun))
			return false;
		if(toSpawn == "PBX_MiniShotgun" && (PBX_SPAWN_FLAGS_SECRET_WEAPONS & DisablePBX_MiniShotgun))
			return false;
		if(toSpawn == "PBX_EternalMinigun" && (PBX_SPAWN_FLAGS_SECRET_WEAPONS & DisablePBX_EternalChaingun))
			return false;
		if(toSpawn == "PBX_RipperChaingun" && (PBX_SPAWN_FLAGS_SECRET_WEAPONS & DisablePBX_RipperChaingun))
			return false;
		return true;
	}

	override void PostBeginPlay()
	{
		console.printf(StringTable.Localize("$PBX_SecretWeaponSpawned"));
		super.PostBeginPlay();
	}
}
