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

extend class PBX_Injector
{
    private
    void injectArmors(PB_EventHandler handler)
    {
        // Red 0
        if(!CheckFlag(FLAG_ARMORS,DisableRed))
		{
			handler.InjectSpawn('PB_BlueSpawnerT2', 'PBX_RedArmor', 255, 1);
			handler.InjectSpawn('PB_BlueSpawnerT3', 'PBX_RedArmor', 255, 1);
		}

		// Purple 1
        if(!CheckFlag(FLAG_ARMORS,DisablePurple))
		{
			handler.InjectSpawn('PB_GreenSpawnerT3', 'PBX_PurpleArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT4', 'PBX_PurpleArmor', 255, 1);
		}

		// White 2
        if(!CheckFlag(FLAG_ARMORS,DisableWhite))
		{
			handler.InjectSpawn('PB_BlueSpawnerT1', 'PBX_WhiteArmor', 255, 1);
		}

		// Orange 3
        if(!CheckFlag(FLAG_ARMORS,DisableOrange))
		{
			handler.InjectSpawn('PB_BlueSpawnerT1', 'PBX_OrangeArmor', 255, 1);
		}

		// Yellow 4
        if(!CheckFlag(FLAG_ARMORS,DisableYellow))
		{
			handler.InjectSpawn('PB_GreenSpawnerT2', 'PBX_YellowArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT3', 'PBX_YellowArmor', 255, 1);
		}

		// Black 5
        if(!CheckFlag(FLAG_ARMORS,DisableBlack))
		{
			handler.InjectSpawn('PB_BlueSpawnerT1', 'PBX_BlackArmor', 255, 1);
			handler.InjectSpawn('PB_BlueSpawnerT2', 'PBX_BlackArmor', 255, 1);
		}
		
		// Demon 6
        if(!CheckFlag(FLAG_ARMORS,DisableDemon))
		{
			handler.InjectSpawn('PB_BlueSpawnerT3', 'PBX_DemonArmor', 255, 1);
			handler.InjectSpawn('PB_BlueSpawnerT4', 'PBX_DemonArmor', 255, 1);
		}

		// Cyan 7
        if(!CheckFlag(FLAG_ARMORS,DisableCyan))
		{
			handler.InjectSpawn('PB_BlueSpawnerT3', 'PBX_CyanArmor', 255, 1);
			handler.InjectSpawn('PB_BlueSpawnerT4', 'PBX_CyanArmor', 255, 1);
		}

		// Dark Purple 8
        if(!CheckFlag(FLAG_ARMORS,DisableDarkPurple))
		{
			handler.InjectSpawn('PB_GreenSpawnerT4', 'PBX_DarkPurpleArmor', 255, 1);
		}

		// Dark Red 9
        if(!CheckFlag(FLAG_ARMORS,DisableDarkRed))
		{
			handler.InjectSpawn('PB_BlueSpawnerT4', 'PBX_DarkRedArmor', 255, 1);
		}
		
		// Gold 10
        if(!CheckFlag(FLAG_ARMORS,DisableGold))
		{
			handler.InjectSpawn('PB_GreenSpawnerT4', 'PBX_GoldArmor', 255, 1);
		}

		// Gray 11
        if(!CheckFlag(FLAG_ARMORS,DisableGray))
		{
			handler.InjectSpawn('PB_GreenSpawnerT1', 'PBX_GrayArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT2', 'PBX_GrayArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT3', 'PBX_GrayArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT4', 'PBX_GrayArmor', 255, 1);
		}

		// Light Blue 12
        if(!CheckFlag(FLAG_ARMORS,DisableLightBlue))
		{
			handler.InjectSpawn('PB_GreenSpawnerT2', 'PBX_LightBlueArmor', 255, 1);
			handler.InjectSpawn('PB_GreenSpawnerT3', 'PBX_LightBlueArmor', 255, 1);
		}

		// Light Green 13
        if(!CheckFlag(FLAG_ARMORS,DisableLightGreen))
		{
			handler.InjectSpawn('PB_BlueSpawnerT4', 'PBX_LightGreenArmor', 255, 1);
		}

		// Pink 14
        if(!CheckFlag(FLAG_ARMORS,DisablePink))
		{
			handler.InjectSpawn('PB_BlueSpawnerT2', 'PBX_PinkArmor', 255, 1);
		}
    }
}

extend class PBX_Handler
{
	private
	void PBX_ReplaceArmors(ReplaceEvent e)
	{
		switch(e.Replacee.GetClassName())
        {
            case 'PB_GreenArmor':  e.Replacement  = "PBX_GreenArmor";  break;
            case 'PB_BlueArmor':   e.Replacement  = "PBX_BlueArmor";   break;
        }
	}
}