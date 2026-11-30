// TO DO: Improve the armor prompt

// Modified from PB's execution handler
class PBX_Projector_Handler : EventHandler
{
    const CACO_GRAB_RANGE = 128.0;

    private pb_ProjScreen   mProjection;
    private pb_uiHack       mTranslator;
    private transient bool  mInitialized;
    private Font            mNameFont;

    private Actor           mArmor;

//////////////////////////// HELPERS ///////////////////////////////////////////////////////////////////////////////
    clearscope bool CanRideCaco(Actor a)
    {
        if (!a || !(a is "PB_Cacodemon")) return false;
        if (!a.bIsMonster || a.bFriendly || a.bCorpse || a.health <= 0) return false;

        return Actor.InStateSequence(a.curstate, a.FindState("See"))
            || Actor.InStateSequence(a.curstate, a.FindState("Spawn"))
            || a.Target == NULL;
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

    private
    play void checkCacoPrompt()
    {
        if(PBX_SPAWN_FLAGS_MONSTER_WEAPONS & DisablePBX_RideableCaco) return;

        for(int pn = 0; pn < MAXPLAYERS; pn++)
        {
            if (!playerInGame[pn]) continue;

            PlayerInfo player = players[pn];
            PlayerPawn mo = player.mo;
            if (!mo || mo.FindInventory("PBX_RideableCaco")) continue;
            if (!(player.cmd.buttons & BT_USE)) continue;

            FLineTraceData traceData;
            double viewHeight = player.viewz - mo.pos.z - mo.attackZOffset;
            bool hit = mo.LineTrace(mo.angle, CACO_GRAB_RANGE, mo.pitch, 0, viewHeight, 0, 0, traceData);
            if (!hit) continue;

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
    ui void drawArmorPrompt(RenderEvent event, string label)
    {
        if(!mArmor) return;
        DrawPrompt(event, mArmor, label);
    }

    private
    play void checkArmorPrompt()
    {
        mArmor = NULL;

        PlayerInfo cp = players[consolePlayer];
        if (!cp || !cp.mo) return;

        PlayerPawn cmo = cp.mo;
        FLineTraceData armorTrace;
        double vh = cp.viewz - cmo.pos.z - cmo.attackZOffset;

        if (!cmo.LineTrace(cmo.angle, cmo.userange, cmo.pitch, TRF_ALLACTORS, vh, 0, 0, armorTrace))
            return;

        let arm = PB_Armor(armorTrace.HitActor);
        if (arm && checkArmorPickup(arm, cmo))
        {
            mArmor = arm;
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

    // Fires a linetrace to a cacodemon
    // if the caco is in its see or spawn state and the linetrace hits
    // it will give the rideablecaco weapons
    override void worldTick()
    {
        if(!mInitialized) initialize();

        // checkArmorPrompt();
        checkCacoPrompt();
    }

    override void renderOverlay(RenderEvent event)
    {
        if (!mInitialized || automapActive || players[consolePlayer].mo == NULL)
            return;

        // drawArmorPrompt(event, "Swap Armor");

        Actor target = getTarget();
        if (!target) return;

        PlayerInfo player = players[consolePlayer];
        double distance = player.mo.distance3D(target);

        drawUpgradeBotPrompt(event, target, distance, "$UPGRADEBOT_DISPLAY", player);
        drawCacoPrompt(event, target, distance, "$PBX_RideableCaco_Stealth");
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
    ui void DrawPrompt(RenderEvent event, Actor target, string label)
    {
        Vector2 centerPos = makeDrawPos(event, target, target.height / 2.0);

        string ky2 = string.format("[%s]", PB_HelpNotificationsHandler.PB_FormatKeybinds("+USE"));

        int wd  = mNameFont.StringWidth(label);
        int wd2 = mNameFont.StringWidth(ky2);
        int hg  = mNameFont.getheight();

        screen.drawtext(mNameFont, font.CR_UNTRANSLATED, centerPos.x - int(wd/2) - 50,  centerPos.y + hg - 80,            label, DTA_ScaleX, 1.8, DTA_ScaleY, 1.8);
        screen.drawtext(mNameFont, font.CR_UNTRANSLATED, centerPos.x - int(wd2/2) - 15, (centerPos.y + hg - 80) + hg + 15, ky2,   DTA_ScaleX, 1.8, DTA_ScaleY, 1.8);
    }
}