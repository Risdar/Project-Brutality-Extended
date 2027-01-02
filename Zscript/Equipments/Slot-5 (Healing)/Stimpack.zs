// Animations from LitDoom by Skadi and the LitDoom Team
// Pickup sprites by Basically_TDuy

////// DATA /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class StimpackCard : equipmentCard
{
    const EQ_SLOT = 5;
    const EQ_SCALE = 1.5;

	override void InfoFiller(out array<string> tags,out array<string> tokens,out array<string> ammotypes,out array<string>img,out array<double>sx,out array<double>sy,out array <int> slot)
	{
		tags.push("$PBX_STIMPACK_TAG");
		tokens.push("PBX_StimpackToken");
		ammotypes.push("PBX_StimpackAmmo");
		img.push("graphics/Equipments/Healing/Stimpack/StimpackIcon.png");
		sx.push(EQ_SCALE);
		sy.push(EQ_SCALE);
        slot.push(EQ_SLOT);
	}

    override int getdestSlot()
	{
		return EQ_SLOT;
	}

    override double getpriority()
	{
		return 0.5;
	}
}

class PBX_StimpackToken : PBX_Equipment 
{
	Default 
    {
		Inventory.Icon "STMPCKIC";
		PB_Equipment.AmmoType "PBX_StimpackAmmo";
		PB_Equipment.SelectString "$PBX_STIMPACK_WHEEL";
		PB_Equipment.SelectSound "misc/N_HP_pickup";
		PB_Equipment.FailString "$PBX_STIMPACK_OUT";
		PB_Equipment.FontColor "Cyan";
	}

    const REGEN_DURATION = 15; // In Seconds
    const HEAL_AMOUNT = 2;

	override void PostBeginPlay()
	{
		Super.PostBeginPlay();
		selectString = String.Format(StringTable.Localize(selectString), REGEN_DURATION);
	}

    override bool UseEquipment() 
	{
		if(owner.FindInventory("PBX_PowerRegeneration")) 
		{
			owner.A_Print("$PBX_STIMPACK_ALREADYREGEN");
			return false;
		}
		else 
		{
			Use(false);
			return true;
		}
	}
	
	States 
    {
        UseEquipment:
			DRB1 ABCDEFGHIJKLMNOP 1;
			TNT1 A 0 A_StartSound("misc/N_HP_pickup",CHAN_AUTO);
            DRB1 Q 9;
            TNT1 A 0 {
                let pwr = Powerup(GiveInventoryType("PBX_PowerRegeneration"));
                if(pwr)
                {
                    pwr.EffectTics = REGEN_DURATION * TICRATE; 
                    pwr.Strength = HEAL_AMOUNT;
                    EQ_TakeAmmo();
                }
            }
            DRB1 Z 1;
            DRB2 ABCDE 1;
			TNT1 A 0 PBX_ReThrow();
            Stop;
	}
}

////// PICKUPS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
class PBX_StimpackAmmo : PB_Ammo
{
	Default
	{
		Scale 0.8;
		Tag "$PBX_STIMPACK_TAG";
		Inventory.Amount 1;
		Inventory.MaxAmount 3;
		Inventory.PickupSound "misc/N_HP_pickup";
		Inventory.Icon "DRB2G0";
		Ammo.BackpackAmount 0;
		Ammo.BackpackMaxAmount 5;
	}
	
	override void PB_SetAmmoSprite()
	{
		sprite = GetSpriteIndex("DRB2");
		frame = 6;
	}

	override string PickupMessage()
	{
		return "$PBX_STIMPACK_PICKUP";
	}
	
	override void AttachToOwner(actor other) //we have to do this here so that cheats will give the tokens
	{
		other.GiveInventory("PBX_StimpackToken",1);
		Super.AttachToOwner(other);
	}

    States
	{
		CacheSprites:
			DRB2 A 0;
			Stop;
	}
}

////// ACTORS /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////