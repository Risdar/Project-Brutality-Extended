extend class PBX_Injector
{
//////////////////////////// EQUIPMENTS ////////////////////////////////////////////////////////////////////////////////////
	private
	void injectEquipments(PB_EventHandler handler)
	{
		// Incendiary Grenade
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_IncendiaryGrenade))
		{
			handler.InjectSpawn('PB_RocketSpawnerT1', 'PB_IncendiaryGrenadeAmmo', 255, 1);
			handler.InjectSpawn('PB_RocketSpawnerT2', 'PB_IncendiaryGrenadeAmmo', 255, 1);
		}

		// Smoke Grenade
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_SmokeGrenade))
		{
			handler.InjectSpawn('PB_RocketBoxSpawnerT3', 'PBX_SmokeGrenadePack', 255, 1);
		}

		// Med Pack
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_MedPack))
		{
			handler.InjectSpawn('PB_MediSpawnerT2', 'PBX_MedPackAmmo', 255, 1);
			handler.InjectSpawn('PB_MediSpawnerT3', 'PBX_MedPackAmmo', 255, 1);
		}

        // Charges
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_Charges))
		{
			handler.InjectSpawn('PB_RocketSpawnerT1', 'PBX_AcidChargeAmmo', 255, 1);
			handler.InjectSpawn('PB_RocketSpawnerT2', 'PBX_LaserChargeAmmo', 255, 1);
			handler.InjectSpawn('PB_RocketSpawnerT3', 'PBX_SwarmChargeAmmo', 255, 1);
			handler.InjectSpawn('PB_RocketBoxSpawnerT3', 'PBX_ChargesPack', 255, 1);
		}

		// Tripmine
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_Tripmine))
		{
			handler.InjectSpawn('PB_RocketSpawnerT1', 'PBX_TripmineAmmo', 255, 1);
		}
		
		// Chaos Grenades
		if(!CheckFlag(FLAG_EQUIPMENTS, DisableEQ_ChaosGrenade))
		{
			handler.InjectSpawn('PB_RocketSpawnerT4', 'PBX_ChaosGrenadeAmmo', 255, 1);
		}

		// Jet Pack
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_JetPack))
        {
            handler.InjectSpawn('PB_PackSpawnerT3', 'PBX_Jetpack', 255, 1);
        }

		// Void Grenades
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_VoidGrenade))
        {
            handler.InjectSpawn('PB_CellSpawnerT3', 'PBX_VoidGrenadeAmmo', 255, 1);
        }

		// Gas Mask
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_VoidGrenade))
        {
            handler.InjectSpawn('PB_RadSuitSpawnerT1', 'PBX_GasMaskAmmo', 255, 1);
        }

		// Cloak
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_Cloak))
        {
            handler.InjectSpawn('PB_BlurSpawnerT3', 'PBX_CloakAmmo', 255, 1);
        }

		// IFAK
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_IFAK))
        {
            handler.InjectSpawn('PB_StimSpawnerT2', 'PBX_IFAKAmmo', 255, 1);
        }

		// Bandages
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_Bandages))
        {
            handler.InjectSpawn('PB_StimSpawnerT1', 'PBX_BandagesAmmo', 255, 1);
        }

		// Stimpacks
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_Stimpack))
        {
            handler.InjectSpawn('PB_StimSpawnerT1', 'PBX_StimpackAmmo', 255, 1);
        }

		// NVG
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_NVG))
        {
            handler.InjectSpawn('PB_InfraRedSpawnerT3', 'PBX_NVGAmmo', 255, 1);
        }

		// Painkillers
		if(!CheckFlag(FLAG_EQUIPMENTS,DisableEQ_Painkillers))
        {
            handler.InjectSpawn('PB_StimSpawnerT1', 'PBX_PainkillerAmmo', 255, 1);
        }
	}
}

// I'll save it for later
// extend class PBX_Handler
// {
// 	// World Thing Spawned
// 	private
// 	void PBX_SpawnAlongsideEquipments(WorldEvent e)
// 	{
// 		if (!e || !e.thing) return;
//         let act = e.Thing;

// 		switch(act.getClassName())
// 		{
// 			case 'PB_RadSuit':
// 				if(!(PBX_SPAWN_FLAGS_EQUIPMENTS & DisableEQ_GasMask) && random(1,10) <= 3) // 30% chance of spawning alongside the RadSuit
// 				{
// 					act.Spawn("PBX_GasMaskAmmo",act.pos);
// 				}
// 				break;

			
// 		}
// 	}
// }

