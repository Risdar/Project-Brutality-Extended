// TO DO: Improve the armor prompt

// Modified from PB's execution handler
class PBX_Projector_Handler : EventHandler
{
    const CACO_GRAB_RANGE = 128.0;

    private pb_ProjScreen   mProjection;
    private pb_uiHack       mTranslator;
    private transient bool  mInitialized;
    private Font            mNameFont;

    private Actor           mArmor; // Pointer to the armor since getTarget() only gets shootable actors

//////////////////////////// HELPERS ///////////////////////////////////////////////////////////////////////////////
    private
    clearscope bool CanRideCaco(Actor a) const
    {
        if(!a || !(a is "PB_Cacodemon")) return false;
        if(!a.bIsMonster || a.bFriendly || a.bCorpse || a.health <= 0) return false;

        return Actor.InStateSequence(a.curstate, a.FindState("See"))
            || Actor.InStateSequence(a.curstate, a.FindState("Spawn"))
            || a.Target == NULL;
    }

    private
    clearscope bool CheckUseButton(PlayerInfo plr) const
    {
        return ((plr.cmd.buttons & BT_USE) && !(plr.oldbuttons & BT_USE));
    }

//////////////////////////// DRAW CACO PROMPT ///////////////////////////////////////////////////////////////////////////////
    private
    ui void drawCacoPrompt(RenderEvent event, Actor target, double distance, string label)
    {
        if(PBX_SPAWN_FLAGS_MONSTER_WEAPONS & DisablePBX_RideableCaco || distance > CACO_GRAB_RANGE) 
        {
            return;
        }

        if(CanRideCaco(target))
        {
            DrawPrompt(event, target, label);
        }
    }

    // Fires a linetrace to a cacodemon
    // if the caco is in its see or spawn state and the linetrace hits
    // it will give the rideablecaco weapons
    private
    play void checkCacoPrompt()
    {
        if(PBX_SPAWN_FLAGS_MONSTER_WEAPONS & DisablePBX_RideableCaco) return;

        for(int pn = 0; pn < MAXPLAYERS; pn++)
        {
            if(!playerInGame[pn]) continue;

            PlayerInfo player = players[pn];
            PlayerPawn mo = player.mo;
            if(!mo || mo.FindInventory("PBX_RideableCaco") || !CheckUseButton(player)) continue;

            FLineTraceData traceData;
            double viewHeight = player.viewz - mo.pos.z - mo.attackZOffset;
            bool hit = mo.LineTrace(mo.angle, CACO_GRAB_RANGE, mo.pitch, 0, viewHeight, 0, 0, traceData);
            if(!hit) continue;

            Actor dacaco = traceData.HitActor;
            if (!CanRideCaco(dacaco)) continue;

            mo.A_GiveInventory("PBX_RideableCaco", 1);
            dacaco.Destroy();
        }
    }

//////////////////////////// DRAW UPGRADE BOT PROMPT ///////////////////////////////////////////////////////////////////////////////
    private
    ui void drawUpgradeBotPrompt(RenderEvent event, Actor target, double distance, string label, PlayerInfo player)
    {
        if(!(target is "PBX_UpgradeBot") || !player || !player.mo) return;
        double range = player.mo.radius + player.mo.userange;
        if (distance > range || target.bCorpse || distance == 0) return;

        DrawPrompt(event, target, label);

        if (PBX_SEND_TIP)
        {
            Array<String> tips;
            tips.Push("$PBX_UpgradeBot_Tip1");
            PBX_Handler.SendTipArrayIfNeeded(tips, ITEMS_HELPTEXT, PBX_Armory_Tip_UpgradeBot);
        }
    }
    
//////////////////////////// DRAW ARMOR PROMPT ///////////////////////////////////////////////////////////////////////////////
    private
    ui void drawArmorPrompt(RenderEvent event, string label, double offset)
    {
        if(!mArmor) return;
        DrawPrompt(event, mArmor, label, offset);
    }

    private
    play void checkArmorPrompt()
    {
        mArmor = NULL;

        // Prompt (console player only)
        PlayerInfo cp = players[consolePlayer];
        if (cp && cp.mo)
        {
            PlayerPawn cmo = cp.mo;
            FLineTraceData armorTrace;
            double vh = cp.viewz - cmo.pos.z - cmo.attackZOffset;
            double range = cmo.radius + cmo.userange;

            if (cmo.LineTrace(cmo.angle, range, cmo.pitch, TRF_ALLACTORS, vh, 0, 0, armorTrace))
            {
                let a = PB_Armor(armorTrace.HitActor);
                if (a && checkArmorPickup(a, cmo)) mArmor = a;
            }
        }

        // Swap (every player)
        for (int pn = 0; pn < MAXPLAYERS; pn++)
        {
            if (!playerInGame[pn]) continue;

            PlayerInfo plr = players[pn];
            PlayerPawn mo = plr.mo;
            if (!mo || !CheckUseButton(plr)) continue;

            FLineTraceData td;
            double vh = plr.viewz - mo.pos.z - mo.attackZOffset;
            double range = mo.radius + mo.userange;
            if (!mo.LineTrace(mo.angle, range, mo.pitch, TRF_ALLACTORS, vh, 0, 0, td)) continue;

            let arm = PBX_ArmorBase(td.HitActor);
            if (arm && checkArmorPickup(arm, mo))
            {
                arm.SwapArmor(mo);
            }
        }
    }
    
    // Same check as the TryPickup Override
    private
    play bool checkArmorPickup(PB_Armor arm, Actor toucher)
    {
        if (!arm || !toucher || !toucher.Player) return false;

        let curArmor = BasicArmor(toucher.FindInventory("BasicArmor"));
        if (!curArmor) return false;

        int curAP = toucher.CountInv("BasicArmor");

        int newDefense = arm.SaveAmount * (arm.SavePercent / 100.f);
        int curDefense = curAP * curArmor.SavePercent;

        int defenseDelta = newDefense - curDefense;
        int amountDelta  = arm.SaveAmount - curAP;

        return (defenseDelta < 0) || (amountDelta < (arm.SaveAmount * 0.2));
    }

//////////////////////////// DRAW UPGRADE BOT PROMPT ///////////////////////////////////////////////////////////////////////////////
    private
    ui void drawWeaponsCachePrompt(RenderEvent event, Actor target, double distance, string label, PlayerInfo player, double offset)
    {
        if(!(target is "PBX_WeaponsCache") || !player || !player.mo) return;
        double range = player.mo.radius + player.mo.userange;
        if (distance > range || target.bCorpse || distance == 0) return;

        DrawPrompt(event, target, label, offset);

        if (PBX_SEND_TIP)
        {
            Array<String> tips;
            tips.Push("$PBX_WeaponsCache_Tip");
            PBX_Handler.SendTipArrayIfNeeded(tips, WEAPON_HELPTEXT, PBX_TIP_WEAPONSCACHE);
        }
    }

//////////////////////////// EVENTS ///////////////////////////////////////////////////////////////////////////////
    override void playerEntered(PlayerEvent event)
    {
        if (level.mapName == "TITLEMAP")
        {
            destroy();
            return;
        }

        if (event.playerNumber != consolePlayer) return;
        mTranslator = NULL;
    }

    // Basically anything that requires manually pressing the use button
    override void worldTick()
    {
        if(!mInitialized) initialize();

        checkArmorPrompt();
        checkCacoPrompt();
    }

    override void renderOverlay(RenderEvent event)
    {
        if (!mInitialized || automapActive || players[consolePlayer].mo == NULL)
            return;

        drawArmorPrompt(event, "$PBX_ARMORS_SWAP", offset:25.0); // Hard offset for now since the armors all have identical heigh

        Actor target = getTarget(); if (!target) return;

        PlayerInfo player = players[consolePlayer];
        double distance = player.mo.distance3D(target);

        drawUpgradeBotPrompt(event, target, distance, "$UPGRADEBOT_DISPLAY", player);
        drawCacoPrompt(event, target, distance, "$PBX_RideableCaco_Stealth");
        drawWeaponsCachePrompt(event, target, distance, "$PBX_WeaponsCache_Open", player, offset:25.0);
    }

//////////////////////////// INIT ///////////////////////////////////////////////////////////////////////////////
    private 
    void initialize()
    {
        mNameFont    = Font.FindFont("PBBOLD");
        mProjection  = new("pb_ProjScreen");
        mInitialized = true;
    }

    private 
    ui Actor getTarget()
    {
        PlayerInfo player = players[consolePlayer];
        if (player.mo == NULL) return NULL;
        return mTranslator.aimTargetWrapper(player.mo);
    }

    private 
    ui Vector2 makeDrawPos(RenderEvent event, Actor target, double offset)
    {
        PlayerInfo player = players[consolePlayer];

        mProjection.cacheResolution();
        mProjection.cacheFov(player.fov);
        mProjection.orientForRenderOverlay(event);
        mProjection.beginProjection();

        mProjection.projectWorldPos(target.pos + (0, 0, offset));

        pb_Viewport viewport;
        viewport.fromHud();

        return viewport.sceneToWindow(mProjection.projectToNormal());
    }

    private 
    ui void DrawPrompt(RenderEvent event, Actor target, string label, double offset = 0)
    {
        double ofs = offset == 0 ? target.height / 2.0 : offset;
        Vector2 centerPos = makeDrawPos(event, target, ofs);

        string ky2 = string.format("[%s]", PB_HelpNotificationsHandler.PB_FormatKeybinds("+USE"));

        int wd  = mNameFont.StringWidth(label);
        int wd2 = mNameFont.StringWidth(ky2);
        int hg  = mNameFont.getheight();

        screen.drawtext(mNameFont, font.CR_UNTRANSLATED, centerPos.x - int(wd/2) - 50,  centerPos.y + hg - 80,            label, DTA_ScaleX, 1.8, DTA_ScaleY, 1.8);
        screen.drawtext(mNameFont, font.CR_UNTRANSLATED, centerPos.x - int(wd2/2) - 15, (centerPos.y + hg - 80) + hg + 15, ky2,   DTA_ScaleX, 1.8, DTA_ScaleY, 1.8);
    }
    
}