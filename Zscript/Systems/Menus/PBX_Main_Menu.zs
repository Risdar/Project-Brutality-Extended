// Main menu from Return to Brutal Wolfenstein

const UI_FOLDER = "Graphics/PBXUI/";

class ListMenuItemPBXTitle : ListMenuItemStaticPatch {}

class PBX_MainZfMenu : PBX_ZF_BaseMenu
{
    // Parallel arrays, buttons runs items at mItems
    private Array<PBX_ZF_Button> buttons;
    private Array<ListMenuItem> items;
    private Array<int> itemIndex;

    private Font menuFont;
    private PBX_ZF_Element panel;
    private uint openedAt;
    private uint focusedAt;

    override void init(Menu parent)
    {
        Super.init(parent);
        openedAt = MSTime();
        menuFont = Font.GetFont("PBBIG");

        let desc = ListMenuDescriptor(descriptor);
        if(!desc) return;

        let dark  = MakeBox(UI_FOLDER.."BoxDark.png");
        let mid   = MakeBox(UI_FOLDER.."BoxNormal.png");
        let hover = MakeBox(UI_FOLDER.."BoxHover.png");
        let click = MakeBox(UI_FOLDER.."BoxClick.png");
        let styler = PBX_ZF_BasicButtonStyler.create(dark, mid, click, hover, click, click, dark);

        let page = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical, spacing: 12.0);
        let list = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical, spacing: 5.0);
        int selected = -1;

        for (int i = 0; i < desc.mItems.Size(); i++)
        {
            let item = desc.mItems[i];

            if(item is 'ListMenuItemPBXTitle')
            {
                // Draw the logo
                let patch = ListMenuItemStaticPatch(item);
                page.add(PBX_ZF_Image.create(self, TexMan.GetName(patch.mTexture))
                    .inAspectRatioScaler(PBX_ZF_AspectRatioScalerMode_Fit)
                    .inSizer(width: 360.0, height: 88.0)
                );
            }
            else if(item is 'ListMenuItemTextItem')
            {
                let textItem = ListMenuItemTextItem(item);

                let label = PBX_ZF_Label.create(self, StringTable.Localize(textItem.mText)
                    ,fnt: menuFont
                    ,alignment: PBX_ZF_AlignType_Center)
                    .inSizer(width: 200.0, height: 28.0
                );

                let button = PBX_ZF_Button.create(self, label, 8.0, styler: styler)
                    .onClick(OnItemClicked
                );
                
                button.onHoverChange(OnItemHovered);

                if(i == desc.mSelectedItem)
                    selected = buttons.Size();

                buttons.Push(button);
                items.Push(item);
                itemIndex.Push(i);
                list.add(button);
            }
        }

        int n = buttons.Size();
        for (int i = 0; i < n; i++)
        {
            buttons[i].setFocusNeighbor(PBX_ZF_NavEventType_Down, buttons[(i + 1) % n]);
            buttons[i].setFocusNeighbor(PBX_ZF_NavEventType_Up, buttons[(i + n - 1) % n]);
        }
        if(n > 0)
        {
            focusDefaults[PBX_ZF_NavEventType_Down] = buttons[0];
            focusDefaults[PBX_ZF_NavEventType_Up] = buttons[n - 1];
        }

        panel = PBX_ZF_BoxImage.create(self, MakeBox(UI_FOLDER.."BoxDark.png"));
        panel.setAlpha(0.0);
        page.add(list.inPadder(all: 12.0).inBackgrounder(panel));

        // 800x600 layout, scaled to the screen, content in the top left
        setMainElem(page
            .inPadder(left: 50.0)
            .inSizer(width: 1067.0, height: 600.0, alignment: PBX_ZF_AlignType_CenterLeft)
            .inAspectRatioScaler(PBX_ZF_AspectRatioScalerMode_Fit)
        );

        if(selected >= 0)
            setFocus(buttons[selected]);
    }

    private 
    PBX_ZF_BoxTextures MakeBox(String path)
    {
        return PBX_ZF_BoxTextures.createTexturePixels(path, (7, 7), (14, 14), true, true);
    }

    static void OnItemClicked(PBX_ZF_Button caller)
    {
        let self = PBX_MainZfMenu(caller.getMenu());
        if(!self) return;

        int i = self.buttons.Find(caller);
        if(i >= self.buttons.Size()) return;

        ListMenuDescriptor(self.descriptor).mSelectedItem = self.itemIndex[i];
        Menu.MenuSound("menu/advance");
        self.items[i].Activate();
    }

    static void OnItemHovered(PBX_ZF_Element caller, bool unhovered)
    {
        if(!unhovered)
        {
            caller.getMenu().setFocus(caller);
        }
    }

    override bool setupFocusIndicator()
    {
        let box = PBX_ZF_BoxTextures.createTexturePixels(UI_FOLDER.."Focus.png", (16, 16), (16, 16), true, true);
        setFocusIndicator(PBX_ZF_BoxImage.create(self, box));
        setFocusPriority(PBX_ZF_FocusPriority_JustAboveFocused);
        return true;
    }

    override void changeFocusIndicator(PBX_ZF_Element oldFocus, PBX_ZF_Element newFocus)
    {
        if(newFocus && newFocus != oldFocus)
        {
            focusedAt = MSTime();
            S_StartSound("menu/cursor", CHAN_AUTO, CHANF_UI);
        }
    }

    override void positionFocusIndicator(Vector2 pos, Vector2 size, bool animate)
    {
        let t = 4.0;
        moveFocusIndicator(pos - (t, t), size + 2 * (t, t), animate);
    }

    override void onPreDrawer(double dt)
    {
        Super.onPreDrawer(dt);
        uint now = MSTime();

        if(panel)
        {
            panel.setAlpha(0.75 * min(1.0, (now - openedAt) / 250.0));
        }

        let focus = getFocusIndicator();
        if(focus)
        {
            double prog = min(1.0, (now - focusedAt) / 120.0);
            focus.setAlpha(prog);
            focus.getTransform().setTranslationX((prog - 1.0) * 10.0);
        }
    }
}

class PBX_MainMenu : PBX_ZF_ListMenu
{
    override void init(Menu parent, ListMenuDescriptor desc)
    {
        self.zfMenu = new("PBX_MainZfMenu");
        Super.init(parent, desc);
    }
}
