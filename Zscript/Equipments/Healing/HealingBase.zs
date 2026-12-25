#include "./MedPack.zs"
#include "./IFAK.zs"
#include "./Bandages.zs"
#include "./Stimpack.zs"

class PBX_HealingBase : PBX_Equipment abstract
{
    override bool UseEquipment() 
	{
		if(owner.CountInv(AmmoType) >= ammoUse && owner.player.health < 100) 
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

	action void HealPlayer(int amt)
	{
		GiveBody(amt,100);
		EQ_TakeAmmo();
	}

	action void LockPlayer(bool locked)
	{
		if(!player) return;

		if(locked)
		{
			player.cheats |= CF_FROZEN;
			vel.xy = player.vel = (0, 0); // stop any movement
		}
		else
		{
			player.cheats &= ~CF_FROZEN;
		}
	}

}