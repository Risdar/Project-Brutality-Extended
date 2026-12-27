#include "./IncendiaryGrenade.zs"
#include "./ChaosGrenade.zs"
#include "./SmokeGrenade.zs"
#include "./VoidGrenade.zs"

class PBX_GrenadesBase : PBX_Equipment abstract
{
    class<PBX_ThrownGrenade> mThrownType;
    property ThrownType : mThrownType;

    Default
    {
        PBX_GrenadesBase.ThrownType "";
    }

    int mCookTime;
    int mNextBeep;

    const DEFAULT_FUSE = 3 * TICRATE;

    action void GR_StartCook()
    {
        invoker.mCookTime = 0;
        invoker.mNextBeep = 0;
    }

    action state GR_CheckCooked()
    {
        let def = GetDefaultByType(invoker.mThrownType);
        double fuse = def.fuseLength;
        invoker.mCookTime++;

        if(invoker.mCookTime >= fuse)
        {
            let g = PBX_ThrownGrenade(Spawn(invoker.mThrownType, pos + (0, 0, height / 2)));
            if (g)
            {
                g.target = self;
                g.Detonate();
            }
            EQ_TakeAmmo();
            A_FireProjectile("Alerter");
            return ResolveState("GrenadeExplode");
        }

        if(invoker.mCookTime >= invoker.mNextBeep)
        {
            A_StartSound(def.grenadeBeepSound, CHAN_AUTO);

            double delay = max(0.1 + 0.9 * ((fuse - invoker.mCookTime) / fuse), 0.15);
            invoker.mNextBeep = invoker.mCookTime + int(delay * def.beepDelay);
        }

        return EQ_JumpIfHold();
    }

    action void GR_Throw(double zofs = 0, double pitchofs = 0)
    {
        let [a, b] = A_FireProjectile(invoker.mThrownType, spawnheight: zofs, pitch: pitchofs);
        let g = PBX_ThrownGrenade(b);
        if (g) g.SetCooked(invoker.mCookTime, invoker.mNextBeep);

        EQ_TakeAmmo();
        A_FireProjectile("Alerter");
    }

    States
    {
        GrenadeExplode:
            TNT1 A 15;
            TNT1 A 0 PBX_ReThrow();
            Stop;
    }
}

class PBX_ThrownGrenade : PB_ThrownGrenade abstract
{
    string explosionActor;
	property ExplosionActor : explosionActor;

    Default
    {
        PBX_ThrownGrenade.ExplosionActor "";
    }

    void SetCooked(int cooked, int nextBeep)
    {
        grenadeTicks = cooked;
        nextBeepTime = nextBeep;
    }

    void Detonate()
    {
        wentKaput = true;
        SetStateLabel("Explode");
    }
}