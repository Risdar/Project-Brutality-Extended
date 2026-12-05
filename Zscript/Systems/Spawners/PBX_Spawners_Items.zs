enum PBX_Items_SpawnFlags
{
	DisableRepairKit			= 1 << 0
	,DisableShoulderCannon      = 1 << 1
	,DisableUpgradeBot          = 1 << 3
	,DisableSmartScav           = 1 << 4

}

extend class PBX_Injector
{
    private
    void injectItems(PB_EventHandler handler)
    {
        if(!CheckFlag(FLAG_ITEMS,DisableRepairKit))
        {
            handler.InjectSpawn('PB_PackSpawnerT1', 'PBX_RepairKit', 255, 1);
            handler.InjectSpawn('PB_PackSpawnerT2', 'PBX_RepairKit', 255, 1);
        }

        if(!CheckFlag(FLAG_ITEMS,DisableShoulderCannon) && !PBX_COMPAT_GLORYKILL)
        {
            handler.InjectSpawn('PB_PackSpawnerT2', 'PBX_ShoulderCannon', 255, 1);
            handler.InjectSpawn('PB_PackSpawnerT3', 'PBX_ShoulderCannon', 255, 1);
        }

        if(!CheckFlag(FLAG_ITEMS,DisableUpgradeBot))
        {
            handler.InjectSpawn('PB_UpgradeSpawnerT2', 'PBX_UpgradeBot', 255, 1);
            handler.InjectSpawn('PB_UpgradeSpawnerT3', 'PBX_UpgradeBot', 255, 1);
        }
    }
}