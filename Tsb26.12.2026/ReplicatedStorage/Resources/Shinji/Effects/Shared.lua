-- ModuleScript: Shared
-- Path: ReplicatedStorage/Resources/Shinji/Effects/Shared

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local _ = ClientHooks.SkillButtonsFolder;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local ConsoleLockOnHandler = ClientHooks.ConsoleLockOnHandler;

return {
    ShinjiResetCD = function(p1) -- Line: 15, Name: ShinjiResetCD
        -- upvalues: ClientHooks (copy)
        ClientHooks.ResetBar("Flashstep Fury", 50);
    end,

    ShinjiNunchucks = function(p2) -- Line: 19, Name: ShinjiNunchucks
        -- upvalues: Assets (copy)
        local U = p2.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Nunchucks = require(Assets.Particles.Shinji.Nunchucks);
        local v3 = Nunchucks.Add(U);
        local D = p2.D;
        local v4 = typeof(D) ~= "number" and 0.1 or D;

        if v4 > 0 then
            task.wait(v4);
        end;

        Nunchucks.Show(v3);
    end,

    EndShinjiNunchucks = function(p5) -- Line: 35, Name: EndShinjiNunchucks
        -- upvalues: Assets (copy)
        local U = p5.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        require(Assets.Particles.Shinji.Nunchucks).End(U);
    end,

    CInvisible = function(p6) -- Line: 45, Name: CInvisible
        -- upvalues: VFXService (copy)
        VFXService.SetCharacterInvisible(p6.C);
    end,

    CVisible = function(p7) -- Line: 51, Name: CVisible
        -- upvalues: VFXService (copy)
        VFXService.SetCharacterVisible(p7.C);
    end,

    DisableLockOnFunctionality = function(p8) -- Line: 57, Name: DisableLockOnFunctionality
        -- upvalues: ConsoleLockOnHandler (copy)
        ConsoleLockOnHandler:DisableFunctionality();
    end,

    EnableLockOnFunctionality = function(p9) -- Line: 63, Name: EnableLockOnFunctionality
        -- upvalues: ConsoleLockOnHandler (copy)
        ConsoleLockOnHandler:EnableFunctionality();
    end,

    LargeBlock = function(p10) -- Line: 69, Name: LargeBlock
        -- upvalues: SFXService (copy), Assets (copy), VFXService (copy), Debris (copy)
        local On = p10.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local math_random_ret = math.random(1, 3);
        SFXService.PlaySoundInInstance(On.HumanoidRootPart, "BlockLarge" .. tostring(math_random_ret));
        local v11 = Assets.Particles.Block:Clone();
        v11.Parent = On.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v11);
        Debris.AddItem(v11, 0.4);
    end
};