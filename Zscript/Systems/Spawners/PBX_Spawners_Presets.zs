//////////////////////////// PRESETS ////////////////////////////////////////////////////////////////////////////////////
// Big thanks to Vortex for the spawner code
// go check his website here https://planetzdoom.com/
class PBX_SpawnPresets
{
	const ALL_ENABLED  = 0;
	const ALL_DISABLED = -1;

//////////////////////////// ADD MORE HERE ////////////////////////////////////////////////////////////////////////////////////
	static void Apply(Name preset)
	{
		switch (preset)
		{
			case 'EnableAll':  SetEverything(true);  break;
			case 'DisableAll': SetEverything(false); break;
			case 'PBPlus':     PBPlus();             break;
		}
	}

	private 
	static void PBPlus()
	{
		SetEverything(false);
		SetBool('PBX_MODULE_WEAPONS', true);
		SetGameplay(true);
		ClearFlags('PBX_SPAWN_FLAGS_BACKPACK', DisablePBX_SGLEdit);
		ClearFlags('PBX_SPAWN_FLAGS_BACKPACK', DisablePBX_LMGEdit);
		ClearFlags('PBX_SPAWN_FLAGS_BACKPACK', DisablePBX_RevDeagEdit);
		ClearFlags('PBX_SPAWN_FLAGS_BACKPACK', DisablePBX_ChainsawEdit);
	}

//////////////////////////// SET MULTIPLE ////////////////////////////////////////////////////////////////////////////////////
	private 
	static void SetEverything(bool enable)
	{
		int flags = enable ? ALL_ENABLED : ALL_DISABLED;

		SetWeapons(flags);
		SetBool('PBX_CVAR_SECRET_WEAPONS',   enable);
		SetBool('PBX_CVAR_WEAPONS_CACHE',    enable);

		SetInt('PBX_SPAWN_FLAGS_EQUIPMENTS', flags);

		SetInt('PBX_SPAWN_FLAGS_ARMORS',     flags);

		SetInt('PBX_SPAWN_FLAGS_POWERUPS',   flags);
		
		SetInt('PBX_SPAWN_FLAGS_ITEMS',      flags);

		SetModules(enable);
		SetGameplay(enable);
	}

	private 
	static void SetWeapons(int flags)
	{
		SetInt('PBX_SPAWN_FLAGS_CHAINSAW',         flags);
		SetInt('PBX_SPAWN_FLAGS_PISTOL',           flags);
		SetInt('PBX_SPAWN_FLAGS_SHOTGUN',          flags);
		SetInt('PBX_SPAWN_FLAGS_SSG',              flags);
		SetInt('PBX_SPAWN_FLAGS_CHAINGUN',         flags);
		SetInt('PBX_SPAWN_FLAGS_ROCKET_LAUNCHER',  flags);
		SetInt('PBX_SPAWN_FLAGS_PLASMA',           flags);
		SetInt('PBX_SPAWN_FLAGS_BFG',              flags);
		SetInt('PBX_SPAWN_FLAGS_SECRET_WEAPONS',   flags);
		SetInt('PBX_SPAWN_FLAGS_MONSTER_WEAPONS',  flags);
		SetInt('PBX_SPAWN_FLAGS_BACKPACK',         flags);
		SetInt('PBX_SPAWN_FLAGS_WEAPONS_CACHE',    flags);
	}

	private 
	static void SetModules(bool on)
	{
		SetBool('PBX_MODULE_WEAPONS',    on);
		SetBool('PBX_MODULE_EQUIPMENTS', on);
		SetBool('PBX_MODULE_ARMORS',     on);
		SetBool('PBX_MODULE_POWERUPS',   on);
		SetBool('PBX_MODULE_ITEMS',      on);
	}

	private 
	static void SetGameplay(bool on)
	{
		SetBool('PBX_CVAR_SMARTSCAV',   on);
		SetBool('PBX_CVAR_HELMETDROPS', on);
		SetBool('PBX_CVAR_BCKPR',       on);
		SetBool('PBX_CVAR_DD',          on);
		SetInt('OuchFlashDuration', on ? 5 : 0);
	}

//////////////////////////// HELPERS ////////////////////////////////////////////////////////////////////////////////////
	private 
	static void SetInt(Name cvarName, int value)
	{
		let cv = CVar.FindCVar(cvarName);
		if (cv) cv.SetInt(value);
	}

	private 
	static void SetBool(Name cvarName, bool value)
	{
		let cv = CVar.FindCVar(cvarName);
		if (cv) cv.SetBool(value);
	}

	private 
	static void ClearFlags(Name cvarName, int bits)
	{
		let cv = CVar.FindCVar(cvarName);
		if (cv) cv.SetInt(cv.GetInt() & ~bits);
	}

	private 
	static void SetFlags(Name cvarName, int bits)
	{
		let cv = CVar.FindCVar(cvarName);
		if (cv) cv.SetInt(cv.GetInt() | bits);
	}
}

//////////////////////////// MENU CLASS ////////////////////////////////////////////////////////////////////////////////////
class OptionMenuItemSpawnPreset : OptionMenuItemSubmenu
{
    String mPrompt;

    OptionMenuItemSpawnPreset Init(String label, Name preset, String prompt = "")
    {
        Super.Init(label, preset);
        mPrompt = prompt;
        return self;
    }

    override bool Activate()
    {
        String msg = StringTable.Localize(mPrompt.Length() > 0 ? mPrompt : "$SAFEMESSAGE");
        String lbl = StringTable.Localize(mLabel);

        Menu.StartMessage(String.Format("%s\n\n%s", lbl, msg), 0);
        return true;
    }

    override bool MenuEvent(int mkey, bool fromcontroller)
    {
        if (mkey == Menu.MKEY_MBYes)
        {
            Menu.MenuSound("menu/choose");
            PBX_SpawnPresets.Apply(mAction);
            return true;
        }
        return Super.MenuEvent(mkey, fromcontroller);
    }
}