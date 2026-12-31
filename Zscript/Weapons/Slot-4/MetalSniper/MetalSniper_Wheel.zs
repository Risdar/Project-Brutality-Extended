Class MetalSniperWheel : wheelinfocontainer
{
	mixin PBX_GenericSpecialWheel;

	override int GetSPCount(actor requester)
	{
		int result = 8; // Close Wheel (1) + Secondary Modes (2) + Laser (1) + Toggle Ammo Type (1) + Scope Wheel (3)
		if(PBX_CheckADS()) result = result-3; // Hide the secondary modes and toggle ammo type
		return result;
	}
	
	override void GetSpecials(in out array <PB_SpecialWheel_Mode> spw, actor requester)
	{
		if(!spw || !requester)
			return;

		PBX_InitializeWheel(spw,requester,scale:(0.7, 0.7));
		let weap = PBX_MetalSniper(mWeap); if(!weap) return;
		
		// Only show these when the player is not zooming in
		if(!PBX_CheckADS())
		{
			// Aim Mode and Grenade Mode
			PBX_AddWheel(spw, img:"MetalSniper/ADSAlt",		alias:"$PBX_MetalSniper_AimMode",	token:"MS_Select_AimMode");
			PBX_AddWheel(spw, img:"MetalSniper/GrenadeAlt",	alias:"$PBX_MetalSniper_GrenMode",	token:"MS_Select_GrenMode");

			// Resonance Ammo Toggle
			mIconScale = (1.0, 1.0);
			if(weap && weap.resonanceAmmoLoaded)
			{
				PBX_AddWheel(spw, img:"MetalSniper/StandardAlt",	alias:"$PBX_MetalSniper_Standard",	token:"MS_Select_Resonance");
			}
			else
			{
				PBX_AddWheel(spw, img:"MetalSniper/ResonanceAlt",	alias:"$PBX_MetalSniper_Resonance",	token:"MS_Select_Resonance");
			}
		}
		
		// Scope Wheel
		PBX_GenericWheel(spw,"MetalSniper");
	}
}
