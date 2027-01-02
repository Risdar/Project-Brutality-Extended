class TutorialZfMenu : PBX_ZF_BaseMenu 
{
    override void init(Menu parent) 
    {
        Super.init(parent);

        self.defaults.setStackSpacing(16.0);

        let main = PBX_ZF_StackFrame.create(self, PBX_ZF_StackAxis_Vertical);
        self.setMainElem(main, PBX_ZF_AlignType_Center);

        main.add(PBX_ZF_Image.create(self, "M_DOOM"));
        main.add(PBX_ZF_Image.create(self, "M_DOOM"));
    }
}

class TutorialMenu : PBX_ZF_GenericMenu 
{
    override void init(Menu parent) 
    {
        self.zfMenu = new("TutorialZfMenu");
        Super.init(parent);
    }
}