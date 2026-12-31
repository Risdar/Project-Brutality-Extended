//////////////////////////// GENERAL ///////////////////////////////////////////////////////////////////////////////
const WEAPON_HELPTEXT           = "PBX_TIP_FLAGS_WEAPONS";
const WEAPON_UPGRADE_HELPTEXT   = "PBX_TIP_FLAGS_UPGRADES";
const EQUIPMENTS_HELPTEXT       = "PBX_TIP_FLAGS_EQUIPMENTS";
const ARMORS_HELPTEXT           = "PBX_TIP_FLAGS_ARMORS";
const POWERUPS_HELPTEXT         = "PBX_TIP_FLAGS_POWERUPS";
const ITEMS_HELPTEXT            = "PBX_TIP_FLAGS_ITEMS";

extend class PBX_Handler
{
    static clearscope void SendTipArrayIfNeeded(Array<String> tipStrings, string cvarName, int tipFlag)
	{
        CVAR shouldSend = CVar.GetCVar("PBX_SEND_TIP");
        if(!shouldSend) return;
        bool send = shouldSend.GetBool();
        if(!send) return;

        CVar name = CVar.GetCvar(cvarName);
        if(!name) return;

		if(!PB_HelpNotificationsHandler.CheckTipEvent(tipFlag, name))
		{
			PB_HelpNotificationsHandler.PB_SendTipArray(tipStrings, cvarName, tipFlag);
		}
	}
}

//////////////////////////// ITEMS ///////////////////////////////////////////////////////////////////////////////
enum PBX_Items_TipFlags
{
	PBX_Armory_Tip_RepairKit		    = 1 << 0
	,PBX_Armory_Tip_ShoulderCannon      = 1 << 1
	,PBX_Armory_Tip_UpgradeBot         	= 1 << 2
}

//////////////////////////// WEAPONS ///////////////////////////////////////////////////////////////////////////////
enum PBX_WeaponTipFlags
{
    // SLOT 2

    // SLOT 3
    PBX_TIP_CSSG                 = 1 << 0
    ,PBX_TIP_PSG                 = 1 << 1
    // SLOT 4
    ,PBX_TIP_METALSNIPER         = 1 << 2
    // SLOT 5 
    ,PBX_TIP_NEOHMG              = 1 << 3
    ,PBX_TIP_SUPERNAILGUN        = 1 << 4
    // SLOT 6
    ,PBX_TIP_EXCAVATOR           = 1 << 5
    ,PBX_TIP_PAINGIVER           = 1 << 6
    // SLOT 7
    ,PBX_TIP_BDPRAILGUN          = 1 << 7
    // SLOT 8
    ,PBX_TIP_TESLAGUN            = 1 << 8
    // SLOT 9
    ,PBX_TIP_DEMONEXT            = 1 << 9
    // OTHERS
    ,PBX_TIP_WEAPONSCACHE        = 1 << 27
    ,PBX_TIP_COIN                = 1 << 28
    ,PBX_TIP_SCROLLZOOM          = 1 << 29
    ,PBX_TIP_MONSTERWEAPON       = 1 << 30
    ,PBX_TIP_DEMONICWEAPON       = 1 << 31
}

extend class PBX_WeaponBase
{
    action void PBX_WeaponHelpText()
	{
        // PBXCore_Debug.Print("Help Text Called");
        if(invoker.mScopedWeapon)
        {
            Array<String> tips;
            tips.Push("$PBX_ScrollZoom_Tip1");
            tips.Push(string.format(StringTable.Localize("$PBX_ScrollZoom_Tip2"),PB_HelpNotificationsHandler.PB_FormatKeybinds("pbx_zoomin"),PB_HelpNotificationsHandler.PB_FormatKeybinds("pbx_zoomout")));
            PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_SCROLLZOOM);
        }

        switch(invoker.getClassName())
        {
            default:
                break;

            // SLOT 2
            
            // SLOT 3
            case 'PBX_CSSG':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_CSSG_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+pb_specialwheel")));
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_CSSG);
                TryGiveSpecialTip(DISABLE_UPGRADE);
            }
            break;

            case 'PBX_ProSurvPSG':
            {
                Array<String> tips;
                tips.Push("$PBX_PSG_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_PSG);
            }
            break;

            // SLOT 4
            case 'PBX_MetalSniper':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_MetalSniper_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+pb_specialwheel")));
                tips.Push(string.format(StringTable.Localize("$PBX_MetalSniper_Tip2"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+ALTATTACK"), PB_HelpNotificationsHandler.PB_FormatKeybinds("+ATTACK")));
                tips.Push("$PBX_MetalSniper_Tip3");
                tips.Push("$PBX_MetalSniper_Tip4");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_METALSNIPER);
                TryGiveSpecialTip(DISABLE_UPGRADE);
            }
            break;

            // SLOT 5
            case 'PBX_NeoHMG':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_NeoHMG_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+ALTATTACK")));
                tips.Push(string.format(StringTable.Localize("$PBX_NeoHMG_Tip2"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+pb_specialwheel")));
                tips.Push(string.format(StringTable.Localize("$PBX_NeoHMG_Tip3"),PBX_NeoHMG.OVERHEAT_THRESHOLD));
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_NEOHMG);
            }
            break;
            case 'PBX_SuperNailgun':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_SuperNailgun_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+ALTATTACK"),PBX_SuperNailgun.OVERHEAT_THRESHOLD));
                tips.Push("$PBX_SuperNailgun_Tip2");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_SUPERNAILGUN);
            }
            break;

            // SLOT 6
            case 'PBX_Excavator':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_Excavator_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+ALTATTACK")));
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_EXCAVATOR);
            }
            break;
            case 'PBX_CyberdemonRL':  case 'PBX_MastermindChaingun': case 'PBX_RideableCaco':
            {
                TryGiveSpecialTip(MONSTER_WEAPON);
            }
            break;
            case 'PBX_Paingiver':
            {
                Array<String> tips;
                tips.Push("$PBX_Paingiver_Tip1");
                tips.Push("$PBX_Paingiver_Tip2");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_PAINGIVER);
            }
            break;

            // SLOT 7
            case 'PBX_BDPRailgun':
            {
                Array<String> tips;
                tips.Push(string.format(StringTable.Localize("$PBX_BDPRailgun_Tip1"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+pb_specialwheel")));
                tips.Push(string.format(StringTable.Localize("$PBX_BDPRailgun_Tip2"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+pb_specialwheel")));
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_BDPRAILGUN);
            }
            break;

            // SLOT 8
            case 'PBX_TeslaGun':
            {
                Array<String> tips;
                tips.Push("$PBX_Teslagun_Tip1");
                tips.Push("$PBX_Teslagun_Tip2");
                tips.Push(string.format(StringTable.Localize("$PBX_Teslagun_Tip3"),PB_HelpNotificationsHandler.PB_FormatKeybinds("+reload")));
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_TESLAGUN);
            }
            break;
            

            // SLOT 9
            case 'PBX_DemonExt':
            {
                Array<String> tips;
                tips.Push("$PBX_DemonExt_Tip1");
                tips.Push("$PBX_DemonExt_Tip2");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_DEMONEXT);
            }
            break;
        }
    }

    enum PBX_Weapons_SpecialTip
    {
        MONSTER_WEAPON
        ,DISABLE_UPGRADE
    }

    action void TryGiveSpecialTip(PBX_Weapons_SpecialTip whatToSend)
    {
        switch(whatToSend)
        {
            case MONSTER_WEAPON:
            {
                Array<String> tips;
                tips.Push("$PBX_MonsterWeapon1");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_MONSTERWEAPON);
            }
            break;

            case DISABLE_UPGRADE:
            {
                Array<String> tips;
                tips.Push("$PBX_DisableUpgrade");
                PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_UPGRADE_HELPTEXT, PBX_TIP_DISABLE_UPGRADE);
            }
            break;
        }
    }
}

//////////////////////////// EQUIPMENTS ///////////////////////////////////////////////////////////////////////////////
enum PBX_EquipmentTipFlags
{
    PBX_TIP_CHAOSGREN        = 1 << 0
    ,PBX_TIP_CHARGES         = 1 << 1
	,PBX_TIP_JETPACK         = 1 << 2
}

//////////////////////////// ARMORS ///////////////////////////////////////////////////////////////////////////////
enum PBX_Armors_TipFlags
{
    PBX_Armors_DemonArmorTip      = 1 < 0
    ,PBX_Armors_DarkRedArmorTip   = 1 < 1
    ,PBX_Armors_GrayArmorTip      = 1 < 2
    ,PBX_Armors_LBlueArmorTip     = 1 < 3
    ,PBX_Armors_LGreenArmorTip    = 1 < 4
    ,PBX_Armors_PinkArmorTip      = 1 < 5
}

class PBX_Armors_TipsManager : Inventory
{
	override bool HandlePickup(Inventory item)
	{
        if(!PBX_SEND_TIP) return super.HandlePickup(item);

        switch(item.getClassName())
        {
            default:
                break;

            case 'PBX_DemonArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_Demon_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_DemonArmorTip);
            }
            break;

            case 'PBX_DarkRedArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_DarkRed_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_DarkRedArmorTip);
            }
            break;

            case 'PBX_GrayArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_Gray_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_GrayArmorTip);
            }
            break;

            case 'PBX_LightBlueArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_LBlue_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_LBlueArmorTip);
            }
            break;

            case 'PBX_LightGreenArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_LGreen_Tip1");
                tips.Push(String.Format(StringTable.Localize("$PBX_Armors_LGreen_Tip2"),PBX_LGreenArmor_duration, GUARDIAN_HP, GUARDIAN_AMOUNT, GUARDIAN_PERCENT));
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_LGreenArmorTip);
            }
            break;

            case 'PBX_PinkArmor':
            {
                Array<String> tips;
                tips.Push("$PBX_Armors_Pink_Tip1");
                PBX_Handler.SendTipArrayIfNeeded(tips, ARMORS_HELPTEXT, PBX_Armors_PinkArmorTip);
            }
            break;

        }

		return super.HandlePickup(item);
	}
}

//////////////////////////// POWERUPS ///////////////////////////////////////////////////////////////////////////////
enum PBX_Powerups_TipFlags
{
	PBX_Powerups_Tip_BlackBlur			   = 1 << 0
	,PBX_Powerups_Tip_RedSoul              = 1 << 1
	,PBX_Powerups_Tip_DarkMega             = 1 << 2
	,PBX_Powerups_Tip_GoldInvul            = 1 << 3

	,PBX_Powerups_Tip_DeflectSphere        = 1 << 4
	,PBX_Powerups_Tip_LegendSphere         = 1 << 5
	,PBX_Powerups_Tip_TerrorSphere         = 1 << 6
	,PBX_Powerups_Tip_AmmoSphere           = 1 << 7
	,PBX_Powerups_Tip_GuardSphere          = 1 << 8


	,PBX_Powerups_Tip_FrostAura            = 1 << 9
	,PBX_Powerups_Tip_FireAura             = 1 << 10
	,PBX_Powerups_Tip_ElectricAura         = 1 << 11

	,PBX_Powerups_Tip_Adrenaline           = 1 << 12

}




