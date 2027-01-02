class PBX_UpgradeBotZFMenu : PBX_ZF_BaseMenu
{
    // Parallel arrays, buttons picks choices
    private Array<PBX_ZF_Button> buttons;
    private Array<Class<Inventory> > choices;

    private PBX_ZF_ButtonStyler buttonStyler;
    private PBX_ZF_SliderStyler sliderStyler;

    override void init(Menu parent)
    {
        Super.init(parent);

        defaults.setStackSpacing(8.0);
        MakeStylers();

        let list = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical);
        list.add(PBX_ZF_Label.create(self, StringTable.Localize("$UPGRADEBOT_CHOOSE"), alignment: PBX_ZF_AlignType_Center));

        let handler = PBX_UpgradeBotHandler.Get();
        if(handler) handler.GetAvailable(players[consoleplayer].mo, choices); // Fill the choices array

        // Draw a button and label for everything in the array
        for (int i = 0; i < choices.Size(); i++)
        {
            String text = GetDefaultByType(choices[i]).GetTag(choices[i].GetClassName());
            let label = PBX_ZF_Label.create(self, text, alignment: PBX_ZF_AlignType_Center);
            let button = PBX_ZF_Button.create(self, label, 12.0, styler: buttonStyler).onClick(OnUpgradeClicked);
            buttons.Push(button);
            list.add(button);
        }

        let scroller = PBX_ZF_ScrollContainer.create(
            self,
            20.0,  // scrollbar width
            80.0,  // scroll per wheel notch
            list.inPadder(horz: 16.0),
            sliderStyler,
            PBX_ZF_ScrollBarMode_WhenNeeded
        );
        setMainElem(scroller.inPadder(vert: 32.0), PBX_ZF_AlignType_Center);
    }

    private 
    PBX_ZF_BoxTextures MakeBox(String path)
    {
        return PBX_ZF_BoxTextures.createTexturePixels(path, (7, 7), (14, 14), true, true);
    }

    private 
    void MakeStylers()
    {
        let dark  = MakeBox("Graphics/PBXUI/BoxDark.png");
        let mid   = MakeBox("Graphics/PBXUI/BoxNormal.png");
        let hover = MakeBox("Graphics/PBXUI/BoxHover.png");
        let click = MakeBox("Graphics/PBXUI/BoxClick.png");

        buttonStyler = PBX_ZF_BasicButtonStyler.create(
            dark, mid, click,     // off: idle, hover, click
            hover, click, click,  // on
            dark                  // disabled
        );
        sliderStyler = PBX_ZF_BasicSliderStyler.create(dark, mid, hover, click);
    }

    // What happens when a button is clicked
    static void OnUpgradeClicked(PBX_ZF_Button caller)
    {
        let self = PBX_UpgradeBotZFMenu(caller.getMenu());
        if(!self) return;

        int i = self.buttons.Find(caller);
        if(i >= self.choices.Size()) return;

        // Sends a signal to the handler to give the ugprade
        EventHandler.SendNetworkEvent("pbxbot_pick:" .. self.choices[i].GetClassName());
        self.engineMenu.Close();
    }

    override bool setupFocusIndicator()
    {
        let box = PBX_ZF_BoxTextures.createTexturePixels("Graphics/PBXUI/Focus.png", (16, 16), (16, 16), true, true);
        setFocusIndicator(PBX_ZF_BoxImage.create(self, box));
        setFocusPriority(PBX_ZF_FocusPriority_JustAboveFocused);
        return true;
    }

    override void positionFocusIndicator(Vector2 pos, Vector2 size, bool animate)
    {
        let t = 4.0;
        moveFocusIndicator(pos - (t, t), size + 2 * (t, t), animate);
    }
}

class PBX_UpgradeMenu : PBX_ZF_GenericMenu
{
    override void init(Menu parent)
    {
        self.zfMenu = new("PBX_UpgradeBotZFMenu");
        Super.init(parent);
    }
}
