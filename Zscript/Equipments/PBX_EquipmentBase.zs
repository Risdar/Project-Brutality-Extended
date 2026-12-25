#include "./Grenades/IncendiaryGrenade.zs"
#include "./Grenades/ChaosGrenade.zs"
#include "./Grenades/SmokeGrenade.zs"
#include "./Healing/HealingBase.zs"
#include "./Charges/ChargesBase.zs"
#include "./Traps/Tripmine.zs"
#include "./ArmorChassis/JetPack.zs"
#include "./Grenades/VoidGrenade.zs"
#include "./ArmorChassis/GasMask.zs"
#include "./ArmorChassis/Cloak.zs"

class PBX_Equipment : PB_Equipment abstract
{
    // override bool UseEquipment()
    // {
    //     if(!owner || !self)
    //     {
    //         return false;
    //     }
    //     return super.UseEquipment();
    // }

    action void EQ_FinishAnimation()
    {
        player.SetPSprite(PSP_WEAPON, player.readyweapon.ResolveState("GoingToReady2"));
    }

    action void EQ_SetWeaponState(StateLabel st = "GoingToReady2")
    {
        let weap = PB_WeaponBase(player.readyweapon); if(!weap) return;
        A_TakeInventory("ToggleEquipment",1);
        weap.PB_SetUsingMelee(false);
        weap.PB_SetUsingEquipment(false);
        weap.A_LegOverlay(-1000, "FirstPersonLegsStand");
        weap.A_ClearReFire();
        player.SetPSprite(PSP_WEAPON, player.readyweapon.ResolveState(st));
    }

    action state EQ_JumpIfHold(StateLabel st = "HoldEquipment")
    {
        if(PressingUser1())
        {
            return resolvestate(st);
        }
        return resolvestate(null);
    }

    action int EQ_GetAmount()
    {
        return CountInv(invoker.AmmoType);
    }

    action void EQ_TakeAmmo(int amt = 1)
    {
        A_TakeInventory(invoker.AmmoType,amt,TIF_NOTAKEINFINITE);
    }

    action void EQ_GiveAmmo(int amt = 1)
    {
        A_GiveInventory(invoker.AmmoType,amt);
    }

    // For future use
    action void PBX_ReThrow()
    {
        // if(depleteAmmo && EQ_GetAmount() < 1) 
        // {
        //     self.RemoveInventory(invoker);
        // }

        PB_ReThrow();
    }
}