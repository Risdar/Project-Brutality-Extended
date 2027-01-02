// Door Opening Animation from Brutal Doom Arthur's Edition

class KeyHandler : EventHandler
{
    override void WorldLinePreActivated(WorldEvent e)
    {
        if(!(e.thing is "PBX_PlayerPawn") || e.activatedLine.special != 13 || !PBX_CVAR_KEY_ANIMATIONS) return;
        
        let playerBase = PBX_PlayerPawn(e.thing); if(!playerBase) return;
        bool lock;

        // Ensure curDoor is only set if it's not already set to the same line
        if(e.activatedLine && playerBase.curDoor != e.activatedLine)
        {
            playerBase.curDoor = e.activatedLine;
            switch (e.activatedLine.args[3])
            {
                case 1:
                    if(UseKey(e, "PB_RedCard", "NTM_OpenRed"))
                        lock = true;
                    break;
                case 2:
                    if(UseKey(e, "PB_BlueCard", "NTM_OpenBlue"))
                        lock = true;
                    break;
                case 3:
                    if(UseKey(e, "PB_YellowCard", "NTM_OpenYellow"))
                        lock = true;
                    break;
                case 4:
                    if(UseKey(e, "PB_RedSkull", "NTM_SkullRed"))
                        lock = true;
                    break;
                case 5:
                    if(UseKey(e, "PB_BlueSkull", "NTM_SkullBlue"))
                        lock = true;
                    break;
                case 6:
                    if(UseKey(e, "PB_YellowSkull", "NTM_SkullYellow"))
                        lock = true;
                    break;
                case 129:
                    if(UseKey(e, "PB_RedCard", "NTM_OpenRed"))
                        lock = true;
                    else if(UseKey(e, "PB_RedSkull", "NTM_SkullRed"))
                        lock = true;
                    break;
                case 130:
                    if(UseKey(e, "PB_BlueCard", "NTM_OpenBlue"))
                        lock = true;
                    else if(UseKey(e, "PB_BlueSkull", "NTM_SkullBlue"))
                        lock = true;
                    break;
                case 131:
                    if(UseKey(e, "PB_YellowCard", "NTM_OpenYellow"))
                        lock = true;
                    else if(UseKey(e, "PB_YellowSkull", "NTM_SkullYellow"))
                        lock = true;
                    break;
            }
        }

        // Handle door locking logic
        if(lock)
        {
            playerBase.doorTics = PBX_KeyBase.ANIMATION_DURATION;
            e.shouldActivate = false;
        }
        
    }

    private
    bool UseKey(WorldEvent e, Class<Key> keyItem, string keyAnimName)
    {
        Actor p = e.thing;
        if(p.FindInventory(keyItem) && !p.FindInventory(keyAnimName))
        {
            p.A_GiveInventory(keyAnimName, 1);
            return true;
        }
        return false;
    }
}

class PBX_KeyBase : PBX_AnimationBase abstract
{
    Name keySprite;
    Name keyLight;
    Sound keySound;

    property KeySprite: keySprite;
    property KeyLight: keyLight;
    property KeySound: keySound;

    Default
    {
        self.KeySprite "";
        self.KeyLight "";
        self.KeySound "";
    }

    const KEY_CHAN = 866; // The sound channel
    const ANIMATION_DURATION = 15; // In tics

    States
    {
        LoadSprites:
            NRKE A 0; NYKE A 0; NBKE A 0;
            NRSK A 0; NYSK A 0; NBSK A 0;
            Stop;

        Select:
            TNT1 A 0 {
                A_weaponoffset(0,32);
                A_AttachLightDef('NTMKeyLight', invoker.keyLight);
                bGHOST = true;
            }
            NRKE A 0 A_SetWeaponSpriteEx(invoker.keySprite);
            "####" A 5;
            "####" B 0 A_StartSound(invoker.keySound, KEY_CHAN, CHANF_OVERLAP);
            "####" B 10;
            TNT1 A 0 {
                bGHOST = false;
                A_RemoveLight('NTMKeyLight');

                player.PendingWeapon = invoker.savedWeapon ? invoker.savedWeapon : player.mo.BestWeapon(null);
                self.RemoveInventory(invoker);
                invoker.Destroy();
            }
            Stop;

    }
}

class NTM_OpenRed : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NRKE";
        PBX_KeyBase.KeyLight "RedFlickerLight";
        PBX_KeyBase.KeySound "PickUps/keycard";
    }
}

class NTM_OpenYellow : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NYKE";
        PBX_KeyBase.KeyLight "YellowFlickerLight";
        PBX_KeyBase.KeySound "PickUps/keycard";
    }
}

class NTM_OpenBlue : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NBKE";
        PBX_KeyBase.KeyLight "BlueFlickerLight";
        PBX_KeyBase.KeySound "PickUps/keycard";
    }
}

class NTM_SkullRed : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NRSK";
        PBX_KeyBase.KeyLight "RedFlickerLight";
        PBX_KeyBase.KeySound "PickUps/skullkey";
    }
}

class NTM_SkullYellow : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NYSK";
        PBX_KeyBase.KeyLight "YellowFlickerLight";
        PBX_KeyBase.KeySound "PickUps/skullkey";
    }
}

class NTM_SkullBlue : PBX_KeyBase
{
    Default
    {
        PBX_KeyBase.KeySprite "NBSK";
        PBX_KeyBase.KeyLight "BlueFlickerLight";
        PBX_KeyBase.KeySound "PickUps/skullkey";
    }
}