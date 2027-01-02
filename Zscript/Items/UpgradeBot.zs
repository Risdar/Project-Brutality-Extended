// Upgrade Bot
// From DOOM 2016 Arsenal 1.1
// XV117 - ACS, Sprites, Sprite Edits, Monsters Code, Decorate Code
// Sergeant Mark IV - D2K16 Weapon Test 2 (Used as Base)
// Tomtefar1988 - The Base Weapon Code is based on your mod, so it is also credited, some sprites from Tomtefars Extension
// mryayayify, IDDQD_1337 - Sprites Contribution
// Dracologist - DOOM 4 Weapon Forge (Code Taked for Vortex Rifle Damage Upgrades)
// Neccronixis - Original Weapon Sprites
// Doomguy5th - New Sprites, Sounds, Effects and Code Recycled for this Mod
// D4T Team - New Sprites for Revenant Hands
// Xaser - Amazing Mod-Swaping Animations from Argent 0.5.3
// Hexereticdoom - Original version of HXRTC HUD

class PBX_UpgradeBot : SwitchableDecoration
{
    bool isUsed;
    Class<Inventory> chosenUpgrade;

    Default
    {
        Radius 24;
        Height 60;
        +SOLID;
        +Friendly;
        MONSTER;
        -COUNTKILL;
        +SHOOTABLE;
        +LOOKALLAROUND;
        -THRUACTORS;
        +NOINFIGHTING;
        MaxTargetRange 120;
        +NOBLOOD;
        Mass 999999;
        Speed 0;
        Health 1000;
        +FLOATBOB;
        +NOGRAVITY;
        Tag "$UPGRADEBOT_TAG";
        Scale 1.0;
    }

    override bool Used(Actor user)
    {
        if(isUsed || health <= 0 || !user || !user.player)
            return false;

        let handler = PBX_UpgradeBotHandler.Get();
        if(!handler) return false;

        // Give backpack if there are no ugprades left
        if(!handler.HasAvailable(PlayerPawn(user)))
        {
            Dispense(user, null);
            return true;
        }

        int pnum = user.PlayerNumber();
        handler.pendingBot[pnum] = self;
        EventHandler.SendInterfaceEvent(pnum, "pbxbot_open");
        return true;
    }

    // Starts the give upgrade process
    void Dispense(Actor user, Class<Inventory> upgradeCls)
    {
        isUsed = true;
        target = user;
        chosenUpgrade = upgradeCls;
        SetStateLabel("Active");
    }

    private 
    void StartAnimation()
    {
        if(!target) return;
        let anim = UpgradeBotAnimation(target.GiveInventoryType("UpgradeBotAnimation"));
        if(anim) anim.chosenUpgrade = chosenUpgrade; // Transfers the chosen upgrade to the animation
    }

    States
    {
        Spawn:
            UABB AB 2 BRIGHT;
            Loop;

        Active:
            "####" A 0 A_ChangeFlag("Solid", 0);
            "####" A 0 A_Stop;
            "####" A 0 A_Warp(AAPTR_TARGET, -50, 0, 0, 180, WARPF_NOCHECKPOSITION | WARPF_INTERPOLATE);
            "####" A 0 StartAnimation(); // Opens the menu
            "####" ABABABAB 2 BRIGHT;
            "####" CDCDCD 2 BRIGHT;
            // Fallthrough to Death
        Death:
            PUFF A 0 A_PlaySound("player/cyborg/fist", 3);
            TNT1 A 0 A_SpawnItemEx("PLOFT2", 0, 0, 0, 0, 0, 0, 0, SXF_NOCHECKPOSITION, 0);
            EXPL AAAAAA 0 A_CustomMissile("MeleeSmoke", 0, 0, random(0, 360), 2, random(0, 360));
            TNT1 A 0 Radius_Quake(2, 6, 0, 5, 0);
            UABB E 1;
            TNT1 A 0 A_PlaySound("weapons/explode");
            TNT1 A 0 A_Scream;
            TNT1 A 0 A_NoBlocking;
            TNT1 A 0 {
                for (int i = 0; i < 5; i++)
                {
                    A_CustomMissile("MetalShard1", 5, 0, random[sfx](-10, -20), 2, random[sfx](0, 30));
                    A_CustomMissile("MetalShard2", 5, 0, random[sfx](-10, -20), 2, random[sfx](0, 30));
                    A_CustomMissile("MetalShard3", 5, 0, random[sfx](-10, -20), 2, random[sfx](0, 30));
                }
                bCorpse = true;
            }
            TNT1 AAAAAAAAA 0 A_CustomMissile("ExplosionParticleHeavy", 50, 0, random(0, 360), 2, random(0, 180));
            TNT1 AAAAAAAAAAAAAAAAAA 0 A_CustomMissile("ExplosionParticleHeavy", 50, 0, random(0, 360), 2, random(0, 360));
            TNT1 AAAAAAAAA 0 A_CustomMissile("ExplosionParticleVeryFast", 50, 0, random(0, 360), 2, random(0, 360));
            TNT1 AAAAA 0 A_CustomMissile("MediumExplosionFlames", 50, 0, random(0, 360), 2, random(0, 360));
            EXPL AAAAA 0 A_CustomMissile("ExplosionSmokeFast22", 50, 0, random(0, 360), 2, random(0, 360));
            UABB E 1 A_FaceTarget();
            TNT1 A 0 A_ChangeFlag("THRUACTORS", 1);
            TNT1 A 0 A_ChangeFlag("NOGRAVITY", 0);
            TNT1 A 0 A_ChangeFlag("FLOATBOB", 0);
            TNT1 A 0 ThrustThingZ(0, 25, 0, 1);
            UABB E 8 A_Recoil(3);
            UABB F 500;
            Stop;
    }
}

// Gather all the avaiable upgrades and handles all the logic
class PBX_UpgradeBotHandler : StaticEventHandler
{
    private Array<Class<Inventory> > cachedUpgrades; //Inventory since we're going to cast it to different classes
    PBX_UpgradeBot pendingBot[MAXPLAYERS];

    // Only do it once
    override void OnEngineInitialize()
    {
        FillArray();
    }

    private 
    void FillArray()
    {
        cachedUpgrades.Clear();

        // This is probably very expensive
        for (int i = 0; i < AllActorClasses.Size(); i++)
        {
            Class<Inventory> cls = (Class<Inventory>)(AllActorClasses[i]);

            // All of pbx base classes is already an abstract class
            if(!cls || cls.IsAbstract() || cls == 'PB_UpgradeItem' || cls == 'PB_WeaponBase')
                continue;

            // PBX_WeaponBase already inherits PB_WeaponBase
            if(!(cls is 'PB_UpgradeItem') && !(cls is 'PBX_UpgradeBase') && !(cls is 'PB_WeaponBase'))
                continue;

            // Somehow the chainsaw pickup is an upgrade item???
            if(cls is 'PB_ChainsawPickup')
                continue;

            if(cls is 'PBX_WeaponBase')
            {
                let def = PBX_WeaponBase(GetDefaultByType(cls));
                if(!def.PBX_IsAnUpgradeWeapon())
                    continue;
            }
            else if(cls is 'PB_WeaponBase')
            {
                let def = PB_WeaponBase(GetDefaultByType(cls));
                if(def.DowngradeWeapon == null)
                    continue;
            }

            cachedUpgrades.Push(cls);
        }

        PBXCore_Debug.printInt("PBX_UpgradeBotHandler: found %d upgrade item(s).", cachedUpgrades.Size());
    }

    clearscope bool IsOwned(PlayerPawn mo, Class<Inventory> upgradeCls)
    {
        // Check Weapons
        // Also checks if the weapon is a replacement upgrade
        if(upgradeCls is 'PB_WeaponBase')
        {
            return mo.CountInv(upgradeCls) > 0;
        }

        // Check Items
        // Items that uses PBX_UpgradeBase doesnt need parallel arrays
        let pbx = (Class<PBX_UpgradeBase>)(upgradeCls);
        if(pbx)
        {
            let def = GetDefaultByType(pbx);
            if(def.upgradetoken)
                return mo.CountInv(def.upgradetoken) > 0;
        }

        // Parallel Arrays, PB Upgrades only
        static const name ITEMS[] = {
            'PB_AutoshotgunUpgrade'
            ,'PB_SGMagazine'
            ,'PB_HDMRUpgrade'
            ,'PB_MinigunUpgrade'
            ,'PB_M2Upgrade'
            ,'PB_FlamethrowerUpgrade'
        };
        static const name TOKENS[] = {
            'AutoshotgunDrumMag'
            ,'DragonBreathUpgrade'
            ,'DMRUpgraded'
            ,'MinigunUpgraded'
            ,'HasLightningGunUpgrade'
            ,'FlamerUpgraded'
        };

        for (int i = 0; i < ITEMS.Size(); i++)
        {
            if(upgradeCls.GetClassName() == ITEMS[i])
                return mo.CountInv(TOKENS[i]) > 0;
        }
        return false;
    }

    // Transfers the cached upgrades into an array
    clearscope void GetAvailable(PlayerPawn mo, out Array<Class<Inventory> > result)
    {
        result.Clear();
        if(!mo) return;

        for (int i = 0; i < cachedUpgrades.Size(); i++)
        {
            if(!IsOwned(mo, cachedUpgrades[i]))
                result.Push(cachedUpgrades[i]);
        }
    }

    clearscope bool HasAvailable(PlayerPawn mo)
    {
        Array<Class<Inventory> > available;
        GetAvailable(mo, available);
        return available.Size() > 0;
    }

    // Open the menu only to the player who used the bot
    override void InterfaceProcess(ConsoleEvent e)
    {
        if(e.Name ~== "pbxbot_open")
        {
            S_StartSound("inter_perfect", CHAN_AUTO, CHANF_UI);
            Menu.SetMenu('PBX_UpgradeMenu');
        }
    }

    override void NetworkProcess(ConsoleEvent e)
    {
        // String manipulation
        Array<String> parts;
        e.Name.Split(parts, ":");
        if(parts.Size() != 2 || !(parts[0] ~== "pbxbot_pick"))
            return;

        // Reset queue
        let bot = pendingBot[e.Player];
        let mo = players[e.Player].mo;
        pendingBot[e.Player] = null;

        // If the robot is somehow destroyed in the process (how tho)
        if(!bot || !mo || bot.isUsed || bot.health <= 0 || mo.health <= 0)
            return;

        // Final check
        Class<Inventory> upgradeCls = (Class<Inventory>)(parts[1]);
        if(!upgradeCls || cachedUpgrades.Find(upgradeCls) == cachedUpgrades.Size() || IsOwned(mo, upgradeCls))
            return;

        // Give it to the player
        bot.Dispense(mo, upgradeCls);
    }

    // Easy way to get the handler pointer
    static clearscope PBX_UpgradeBotHandler Get()
    {
        return PBX_UpgradeBotHandler(StaticEventHandler.Find('PBX_UpgradeBotHandler'));
    }
}

// Plays the animation, then gives the chosen upgrade
class UpgradeBotAnimation : PBX_AnimationBase
{
    Class<Inventory> chosenUpgrade;

    States
    {
        Select:
            P2ND A 0; P3ND A 0; P4NO A 0;
            P4ND A 0; P1NO A 0;
            P2NO A 0; P3NO A 0;
            TNT1 A 0 {
                A_WeaponOffset(0, 32);
                PB_SetRoll(0);
                A_ZoomFactor(1.0);
            }
            TNT1 A 0 SetPlayerProperty(0, 1, 4);
            TNT1 A 0 A_UnsetShootable();
            TNT1 A 0 A_Stop();
            TNT1 A 0 A_SetPitch(0);
            PK4P ABCDEFGH 2;
            TNT1 A 6;
            TNT1 A 0 A_PlaySound("weapons/ultrwhoosh", 5);
            P1ND EF 1 {
                PBX_SetFistSprite('P2ND','P3ND','P4ND','P1NO','P2NO','P3NO','P4NO');
                PB_SetRoll(roll - 2);
            }
            "####" G 1;
            "####" HIJKLMNO 1 PB_SetRoll(roll - 1);
            "####" O 1;
            "####" PQ 1 PB_SetRoll(roll + 2);
            TNT1 A 0 PB_SetRoll(0);
            TNT1 A 5;
            TNT1 A 0 A_SetShootable();
            TNT1 A 0 SetPlayerProperty(0, 0, 4);
            TNT1 A 0 PBX_GiveUpgrade();
            TNT1 A 0 PBX_FinishAnimation();
            Stop;
    }

    action void PBX_SetFistSprite(
        name red, name blue, name green,
        name berserk, name berserkRed, name berserkBlue, name berserkGreen
    )
    {
        name spriteToUse;
        bool hasBerserk = invoker.OwnerHasBerserk();

        if(hasBerserk)
            spriteToUse = berserk;

        if(PB_IsVisorBlood())
        {
            switch (PB_GetVisorBlood())
            {
                case REDBLOODVISOR:   spriteToUse = hasBerserk ? berserkRed   : red;   break;
                case BLUEBLOODVISOR:  spriteToUse = hasBerserk ? berserkBlue  : blue;  break;
                case GREENBLOODVISOR: spriteToUse = hasBerserk ? berserkGreen : green; break;
            }
        }
        if(spriteToUse != "")
            A_SetWeaponSpriteEX(spriteToUse);
    }

    action void PBX_GiveUpgrade()
    {
        Class<Inventory> upgradeCls = invoker.chosenUpgrade;
        if(upgradeCls)
        {
            String upgradeName = GetDefaultByType(upgradeCls).GetTag(upgradeCls.GetClassName());
            A_Print(String.Format(StringTable.Localize("$UPGRADEBOT_GIVE"), upgradeName));
            GiveInventoryType(upgradeCls);
        }
        else
        {
            A_Print("$UPGRADEBOT_GIVEBACKPACK");
            GiveInventoryType("PB_Backpack");
        }
    }
}
