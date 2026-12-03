#include "./PBX_Armors.zs"
#include "./PBX_Armors_Spawners.zs"
#include "./PBX_Armors_Tips.zs"

enum PBX_Armors_ArmorValues
{
    GREEN_PERCENT            = 40
    ,GREEN_AMOUNT            = 100
    
    ,BLUE_PERCENT            = 70
    ,BLUE_AMOUNT             = 200

    ,RED_PERCENT             = 90
    ,RED_AMOUNT              = 160

    ,PURPLE_PERCENT          = 90
    ,PURPLE_AMOUNT           = 140

    ,WHITE_PERCENT           = 100
    ,WHITE_AMOUNT            = 200
    ,REGEN_STRENGTH          = 8

    ,ORANGE_PERCENT          = 70
    ,ORANGE_AMOUNT           = 160

    ,YELLOW_PERCENT          = 50
    ,YELLOW_AMOUNT           = 130

    ,BLACK_PERCENT           = 70
    ,BLACK_AMOUNT            = 160

    ,DEMON_PERCENT           = 100
    ,DEMON_AMOUNT            = 200

    ,CYAN_PERCENT            = 100
    ,CYAN_AMOUNT             = 40

    ,DPURPLE_PERCENT         = 33
    ,DPURPLE_AMOUNT          = 100

    ,DRED_PERCENT            = 100
    ,DRED_AMOUNT             = 200

    ,GOLD_PERCENT            = 100
    ,GOLD_AMOUNT             = 70

    // Gray Armor values are randomized 
    // between 1 and this value below
    ,GRAY_AMOUNT             = 150

    ,LBLUE_PERCENT           = 50
    ,LBLUE_AMOUNT            = 150

    // Light Green will give the player the Guardian Armor
    // If they're below a threshold
    ,LGREEN_PERCENT          = 33
    ,LGREEN_AMOUNT           = 100
    ,GUARDIAN_HP             = 200
    ,GUARDIAN_PERCENT        = 100
    ,GUARDIAN_AMOUNT         = 200

    ,PINK_PERCENT            = 100
    ,PINK_AMOUNT             = 200
    ,STUN_FREQ               = 15    // How frequent should the debuff happens (in tics)  

}

mixin class PBX_Duration_Armors
{
    override void BeginPlay()
	{
		super.BeginPlay();
		EffectTics = getDuration(self);
	}

    private
    int getDuration(actor mActor)
	{
        if(!mActor) return 1; 
        
		name tmp;
		switch(mActor.getClassName())
		{
            // Armors
            case 'WhiteArmor_Regeneration': 	tmp = 'PBX_WhiteArmor_duration';    break;
			case 'DemonArmor_Frightener': 		tmp = 'PBX_DemonArmor_duration';    break;
			case 'CyanArmor_TimeFreezer':
			case 'CyanArmor_Haste': 	        tmp = 'PBX_CyanArmor_duration';     break;
			case 'DPurpleArmor_InfAmmo': 	    tmp = 'PBX_DPurpleArmor_duration';  break;
			case 'LGreenArmor_Invul': 	        tmp = 'PBX_LGreenArmor_duration';   break;
		}

        let c = CVar.FindCVar(tmp);
        int mResult = c ? c.GetInt() * Object.TICRATE : 1;  // So its always in seconds
        return mResult;
	}

}

class PBX_ArmorBase : PB_Armor abstract
{
    Default
    {
        PBX_ArmorBase.ArmorToken '';
        Inventory.PickupSound "ARMOR"; 
        Radius 20;
		Height 16;
        Scale 0.2; 
    }

    name mArmorToken;
    property ArmorToken : mArmorToken;

    int mDropDelay;
    bool mAlreadyPickedUp; // So you cant abuse the armor swap mechanic

    static const name ArmorInvTokens[] = { 
        'RepulsorToken'
        ,'SecondChanceToken' 
    };

    static const name ArmorBehaviors[] = { 
        'ReactiveArmorBehavior'
        ,'MagneticBehavior'
        ,'AquaticBehavior' 
    };

    private
    void clearArmorTokens(Actor toucher)
    {
        // Clear Tokens & Behaviors
        for (int i = 0; i < ArmorInvTokens.Size(); i++)
            toucher.TakeInventory(ArmorInvTokens[i], 1);

        for (int i = 0; i < ArmorBehaviors.Size(); i++)
            toucher.RemoveBehavior(ArmorBehaviors[i]);
    }

    private
    void giveArmorTokens(Actor toucher)
    {
        clearArmorTokens(toucher);
        if(mArmorToken == '' || mAlreadyPickedUp) return;

        // mArmorToken may name either an Inventory token or a Behavior
        class<Behavior> bc = (class<Behavior>)(mArmorToken);
        if(bc)
            toucher.AddBehavior(bc);
        else
            toucher.GiveInventory(mArmorToken, 1);

        mAlreadyPickedUp = true;
    }

    // Drops the armor the player is wearing (keeping its remaining amount),
    // then equips this one
    play void SwapArmor(Actor toucher)
    {
        if (!toucher || !toucher.player) return;

        // Basic checks
        let curArmor = BasicArmor(toucher.FindInventory("BasicArmor"));
        if (!curArmor || curArmor.Amount <= 0) return;

        // Check if its a pbx armor
        class<PBX_ArmorBase> dropCls = (class<PBX_ArmorBase>)(curArmor.ArmorType);
        if (!dropCls) return;

        // Spawn the current armor
        let drop = PBX_ArmorBase(Spawn(dropCls, toucher.pos + (0, 0, toucher.height * 0.5)));
        if (!drop) return;

        // Transfer the values to the spawned armor
        drop.SaveAmount       = curArmor.Amount;
        drop.SavePercent      = curArmor.SavePercent;
        drop.mDropDelay       = TICRATE; // delay is one second
        drop.mAlreadyPickedUp = true; // so the power is only granted once
        // Toss it forward
        drop.Vel     = (toucher.Vec2Angle(1.0, toucher.angle) - toucher.pos.xy, 0) * 4.0 + (0, 0, 3.0);
        drop.Vel.xy += toucher.Vel.xy;

        // Remove the equipped armor
        toucher.TakeInventory("BasicArmor", 0x7FFFFFFF);
        clearArmorTokens(toucher);

        // Try equiping the new armor
        // If it fails, give the old one back immediately
        if (CallTryPickup(toucher))
        {
            toucher.A_StartSound(PickupSound, CHAN_ITEM, CHANF_OVERLAP);
        }
        else
        {
            drop.mDropDelay = 0;
            drop.CallTryPickup(toucher);
        }
    }

    override void Tick()
    {
        Super.Tick();
        if (mDropDelay > 0) mDropDelay--;
    }

    override bool TryPickup(in out Actor toucher)
    {
        if (mDropDelay > 0) return false;

        bool pickup = Super.TryPickup(toucher);
        if(pickup)
        {
            giveArmorTokens(toucher);
        }
        return pickup;
    }

    override string PickupMessage()
    {
        return String.Format(StringTable.Localize("$PBX_ArmorPickup"), StringTable.Localize(pickupMsg),int(self.SavePercent),int(self.SaveAmount));
    }

}

// Dies when the owner has no armor left
class PBXArmorBehavior : Behavior abstract
{
    virtual void ArmorTick() {}

    override void Tick()
    {
        if (!Owner || Owner.CountInv("BasicArmor") <= 0)
        {
            Destroy();
            return;
        }
        ArmorTick();
    }
}