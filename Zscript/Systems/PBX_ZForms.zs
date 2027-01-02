class PBX_UpgradeBotZFMenu : PBX_ZF_BaseMenu
{
    const COLUMNS = 4;
    const CELL_W = 120;
    const ICON_H = 64;
    const NAME_H = 44;
    const NAME_SCALE = 0.8;

    const UI_FOLDER = "Graphics/PBXUI/";

    // Parallel arrays, buttons picks choices
    private Array<PBX_ZF_Button> buttons;
    private Array<Class<Inventory> > choices;

    private PBX_ZF_ButtonStyler buttonStyler;
    private PBX_ZF_SliderStyler sliderStyler;

    override void init(Menu parent)
    {
        Super.init(parent);

        defaults.setStackSpacing(4.0);
        MakeStylers();

        let handler = PBX_UpgradeBotHandler.Get();
        if(handler) handler.GetAvailable(players[consoleplayer].mo, choices);

        let page = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical, spacing: 12.0);
        page.add(PBX_ZF_Label.create(self, StringTable.Localize("$UPGRADEBOT_CHOOSE"), alignment: PBX_ZF_AlignType_Center));

        // Create the columns
        int columns = clamp(choices.Size(), 1, COLUMNS);
        let grid = PBX_ZF_GridFrame.create(self, columns, horzSpacing: 8.0, vertSpacing: 8.0);
        for (int i = 0; i < choices.Size(); i++)
        {
            let button = MakeCell(choices[i]);
            buttons.Push(button);
            grid.add(button);
        }

        page.add(grid);

        let scroller = PBX_ZF_ScrollContainer.create(
            self,
            16.0,  // scrollbar width
            60.0,  // scroll per wheel notch
            page.inPadder(horz: 16.0),
            sliderStyler,
            PBX_ZF_ScrollBarMode_WhenNeeded
        );

        // Lay out at 640 x 480 and scale to the screen
        setMainElem(
            scroller
            .inPadder(vert: 16.0)
            .inSizer(width: 640.0, height: 480.0)
            .inAspectRatioScaler(PBX_ZF_AspectRatioScalerMode_Fit),
            PBX_ZF_AlignType_Center
        );
    }

    // Once cell consists of an icon on top and a name at the bottom
    private 
    PBX_ZF_Button MakeCell(Class<Inventory> cls)
    {
        let cell = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical);

        String icon = GetIconName(cls);
        if(icon != "")
        {
            cell.add(
                PBX_ZF_Image.create(self, icon)
                    .inAspectRatioScaler(PBX_ZF_AspectRatioScalerMode_Fit)
                    .inSizer(width: CELL_W, height: ICON_H)
            );
        }
        else
        {
            // Keeps the name at the bottom when there is no picture
            cell.add(PBX_ZF_Label.create(self, "?", alignment: PBX_ZF_AlignType_Center).inSizer(width: CELL_W, height: ICON_H));
        }

        String text = GetDefaultByType(cls).GetTag(cls.GetClassName());
        cell.add(PBX_ZF_Label.create(self, text, alignment: PBX_ZF_AlignType_Center, textScale: NAME_SCALE)
            .inSizer(width: CELL_W, height: NAME_H)
        );

        let button = PBX_ZF_Button.create(self, cell, 8.0, styler: buttonStyler).onClick(OnUpgradeClicked);
        button.onHoverChange(OnUpgradeHovered);
        return button;
    }

    // Get the upgrade icons
    private 
    String GetIconName(Class<Inventory> cls)
    {
        let def = GetDefaultByType(cls);
        TextureID tex = def.AltHudIcon;

        if(!tex.IsValid())
            tex = def.Icon;

        if(!tex.IsValid())
        {
            State st = def.SpawnState;
            for (int i = 0; st && i < 16; i++, st = st.NextState)
            {
                if(st.Tics == 0) // Skip one frame so those with voxels are skipped
                    continue;

                TextureID spawnTex = st.GetSpriteTexture(0);
                if(spawnTex.IsValid() && TexMan.GetName(spawnTex).Left(4) != "TNT1")
                {
                    tex = spawnTex;
                    break;
                }
            }
        }

        return tex.IsValid() ? TexMan.GetName(tex) : "";
    }

    private 
    PBX_ZF_BoxTextures MakeBox(String path)
    {
        return PBX_ZF_BoxTextures.createTexturePixels(path, (7, 7), (14, 14), true, true);
    }

    private 
    void MakeStylers()
    {
        let dark  = MakeBox(UI_FOLDER.."BoxDark.png");
        let mid   = MakeBox(UI_FOLDER.."BoxNormal.png");
        let hover = MakeBox(UI_FOLDER.."BoxHover.png");
        let click = MakeBox(UI_FOLDER.."BoxClick.png");

        buttonStyler = PBX_ZF_BasicButtonStyler.create(
            dark, mid, click,     // off: idle, hover, click
            hover, click, click,  // on
            dark                  // disabled
        );
        sliderStyler = PBX_ZF_BasicSliderStyler.create(dark, mid, hover, click);
    }

    // Called when an upgrade is clicked
    static void OnUpgradeClicked(PBX_ZF_Button caller)
    {
        let self = PBX_UpgradeBotZFMenu(caller.getMenu());
        if(!self)
            return;

        int i = self.buttons.Find(caller);
        if(i >= self.choices.Size())
            return;

        // Sends a command to the handler
        EventHandler.SendNetworkEvent("pbxbot_pick:" .. self.choices[i].GetClassName());
        S_StartSound("inter_endmap", CHAN_AUTO, CHANF_UI);
        self.engineMenu.Close();
    }

    static void OnUpgradeHovered(PBX_ZF_Element caller, bool unhovered)
    {
        if (!unhovered)
        {
            S_StartSound("inter_maxkills", CHAN_AUTO, CHANF_UI);
        }
    }

    override bool setupFocusIndicator()
    {
        let box = PBX_ZF_BoxTextures.createTexturePixels(
            UI_FOLDER.."Focus.png", (16, 16), (16, 16), true, true
        );
        setFocusIndicator(PBX_ZF_BoxImage.create(self, box));
        setFocusPriority(PBX_ZF_FocusPriority_JustAboveFocused);
        return true;
    }

    override void positionFocusIndicator(Vector2 pos, Vector2 size, bool animate)
    {
        let t = 4.0;
        moveFocusIndicator(pos - (t, t), size + 2 * (t, t), animate);
    }

    override void changeFocusIndicator(PBX_ZF_Element oldFocus, PBX_ZF_Element newFocus)
    {
        let button = PBX_ZF_Button(newFocus);
        if (button && newFocus != oldFocus && buttons.Find(button) < buttons.Size())
        {
            S_StartSound("inter_maxkills", CHAN_AUTO, CHANF_UI);
        }
    }
}

// Bridge between the engine menu system and ZForms
class PBX_UpgradeMenu : PBX_ZF_GenericMenu
{
    override void init(Menu parent)
    {
        self.zfMenu = new("PBX_UpgradeBotZFMenu");
        Super.init(parent);
    }
}
