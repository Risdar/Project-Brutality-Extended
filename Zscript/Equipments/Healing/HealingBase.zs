#include "./MedPack.zs"
#include "./IFAK.zs"

class PBX_HealingBase : PBX_Equipment abstract
{
	action void ChangeViewHeight(double h)
	{
		let pp = PlayerPawn(self);
		if (!pp || !pp.player) return;
		pp.ViewHeight = h;
		pp.player.viewheight = h;
	}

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
}