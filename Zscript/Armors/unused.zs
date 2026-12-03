    // Armor swap function but it also works for non-pbx armors
    play void SwapArmor(Actor toucher)
    {
        if (!toucher || !toucher.player) return;

        // Get the current armor amount
        let curArmor = BasicArmor(toucher.FindInventory("BasicArmor"));
        if (!curArmor || curArmor.Amount <= 0) return;

        // Cast it as an inventory so pb armor is also affected
        class<Inventory> dropCls = (class<Inventory>)(curArmor.ArmorType);
        if (!dropCls) return;

        // Save the current amount
        int dropAmt = curArmor.Amount;

        // Spawn the current armor
        let drop = Inventory(Spawn(dropCls, toucher.pos + (0, 0, toucher.height * 0.5)));
        if (!drop) return;

        // Change the spawned armor amount
        let dropArmor = BasicArmorPickup(drop);
        if (dropArmor) dropArmor.SaveAmount = dropAmt;

        // Only PBX armors get the pickup delay
        let dropPBX = PBX_ArmorBase(drop);
        if (dropPBX) 
        {
            dropPBX.mDropDelay = TICRATE;
            dropPBX.mAlreadyPickedUp = true; // So you only get the power once
        }

        drop.Vel = (toucher.Vec2Angle(1.0, toucher.angle) - toucher.pos.xy, 0) * 4.0 + (0, 0, 3.0);
        drop.Vel.xy += toucher.Vel.xy;

        // Remove the equipped armor
        // TO DO: Make the clear also remove active powerups given by armors
        toucher.TakeInventory("BasicArmor", 0x7FFFFFFF);
        clearArmorTokens(toucher);

        // Try equipping the new armor
        // if it fails, reset the delay and give the old one back
        if(CallTryPickup(toucher))
        {
            toucher.A_StartSound(PickupSound, CHAN_ITEM, CHANF_OVERLAP);
        }
        else
        {
            if (dropPBX) dropPBX.mDropDelay = 0;
            drop.CallTryPickup(toucher);
        }
    }