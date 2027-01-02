//////////////////////////// CVAR CONTROL ////////////////////////////////////////////////////////////////////////////////////
class OptionMenuItemPBXReset : OptionMenuItemSafeCommand
{
    override bool MenuEvent(int mkey, bool fromcontroller)
    {
        if(mkey != Menu.MKEY_MBYes)
            return Super.MenuEvent(mkey, fromcontroller);

        if(mAction == 'PBX_ResetAll')                       ResetAll();
        else if(mAction == 'PBX_ResetHUD')                  ResetHUD();
        else if(mAction == 'PBX_ResetWeaponsCVARs')         ResetWeapons();
        else if(mAction == 'PBX_ResetEquipmentsCVARs')      ResetEquipments();
        else if(mAction == 'PBX_ResetArmorsCVARs')          ResetArmors();
        else if(mAction == 'PBX_ResetPowerupsCVARs')        ResetPowerups();
        else if(mAction == 'PBX_ResetItemsCVARs')           ResetItems();
        else if(mAction == 'PBX_ResetToolTips')             ResetTooltips();

        return true;
    }

//////////////////////////// ADD MORE HERE ////////////////////////////////////////////////////////////////////////////////////
    private
    void ResetTooltips()
    {
        SetCVarInt("pb_helpflags", 0);
        SetCVarInt("PBX_TIP_FLAGS_WEAPONS", 0);
        SetCVarInt("PBX_TIP_FLAGS_UPGRADES", 0);
        SetCVarInt("PBX_TIP_FLAGS_EQUIPMENTS", 0);
        SetCVarInt("PBX_TIP_FLAGS_ARMORS", 0);
        SetCVarInt("PBX_TIP_FLAGS_POWERUPS", 0);
        SetCVarInt("PBX_TIP_FLAGS_ITEMS", 0);
    }

    private 
    void ResetAll()
    {
        ResetHUD();
        ResetWeapons();
        ResetEquipments();
        ResetArmors();
        ResetPowerups();
        ResetItems();
    }

    private 
    void ResetHUD()
    {
        SetCVarInt("PBXCore_HudFlags", 0);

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
                ResetCVar(hudPrefixes[i] .. hudSuffixes[j]);
        }
    }

    private 
    void ResetWeapons()
    {
        static const String weaponCVars[] =
        {
            "PBX_COOLDOWN_COIN",
            "PBX_CVAR_SECRET_WEAPONS_SPAWN_CHANCE",
            "PBX_COOLDOWN_MEATHOOK"
        };

        for (int i = 0; i < weaponCVars.Size(); i++)
            ResetCVar(weaponCVars[i]);
    }

    private 
    void ResetEquipments()
    {
        static const String equipmentCVars[] =
        {
            "PBX_JetPack_FuelUse", "PBX_CVAR_NVG_HUE",
            "PBX_CVAR_NVG_SAT", "PBX_CVAR_NVG_LUM"
        };

        for (int i = 0; i < equipmentCVars.Size(); i++)
            ResetCVar(equipmentCVars[i]);
    }

    private 
    void ResetArmors()
    {
        static const String armorCVars[] =
        {
            "PBX_WhiteArmor_duration", "PBX_DemonArmor_duration",
            "PBX_CyanArmor_duration", "PBX_DPurpleArmor_duration",
            "PBX_LGreenArmor_duration", "PBX_PinkDebuff_duration"
        };

        for (int i = 0; i < armorCVars.Size(); i++)
            ResetCVar(armorCVars[i]);
    }

    private 
    void ResetPowerups()
    {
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
            ResetCVar(powerupCVars[i]);
    }

    private 
    void ResetItems()
    {
        SetCVarInt("PBX_SPAWN_FLAGS_ITEMS", 0);

        static const String itemCVars[] =
        {
            "PBX_CVAR_SC_START", "PBX_SC_UseAmmo",
            "PBX_SC_FlameBelchAmmoUse", "PBX_SC_IceBombAmmoUse"
        };

        for (int i = 0; i < itemCVars.Size(); i++)
            ResetCVar(itemCVars[i]);
    }

//////////////////////////// HELPERS ////////////////////////////////////////////////////////////////////////////////////
    private 
    void ResetCVar(String cvarName)
    {
        CVar cv = CVar.FindCVar(cvarName);
        if(cv) cv.ResetToDefault();
    }

    private 
    void SetCVarInt(String cvarName, int value)
    {
        CVar cv = CVar.FindCVar(cvarName);
        if(cv) cv.SetInt(value);
    }
}
