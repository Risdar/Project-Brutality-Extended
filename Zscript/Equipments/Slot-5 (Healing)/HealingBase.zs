#include "./MedPack.zs"
#include "./IFAK.zs"
#include "./Bandages.zs"
#include "./Stimpack.zs"
#include "./Painkillers.zs"

class PBX_HealingBase : PBX_Equipment abstract
{
	int mHealAmount;
    property HealAmount : mHealAmount;

    Default
    {
        PBX_HealingBase.HealAmount 0;
    }

    override bool UseEquipment() 
	{
		if(owner.CountInv(AmmoType) >= ammoUse && owner.player.health <= 100) 
		{
			Use(false);
			return true;
		}
		else 
		{
			owner.A_Print(owner.player.health >= 100 ? "$PBX_MEDPACK_FULL" : failString);
			return false;
		}
	}

	action void ChangeViewHeight(double h)
	{
		let pp = PlayerPawn(self);
		if (!pp || !pp.player) return;
		pp.ViewHeight = h;
		pp.player.viewheight = h;
	}

	action void HealPlayer()
	{
		GiveBody(invoker.mHealAmount,100);
		EQ_TakeAmmo();
	}

	action void LockPlayer(bool locked)
	{
		if(!player) return;

		if(locked)
		{
			player.cheats |= CF_FROZEN;
			vel.xy = player.vel = (0, 0); // stop any movement
			A_SetInventory("Kicking",1);
		}
		else
		{
			player.cheats &= ~CF_FROZEN;
			A_SetInventory("Kicking",0);
		}
	}

}