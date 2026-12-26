-- ModuleScript: Sky Rip
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Sky Rip

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local _ = libraryNew.LifeScale;
local _ = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(game.ReplicatedStorage.Resources.CosmicUtils.Part_Icles);

local function PlaceVFX(p3, p4) -- Line: 40
    p3:PivotTo(p4 * p3:GetAttribute("Offset"):Inverse());
end;

local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

function v1.FirstEvent(p5) -- Line: 48
    -- upvalues: u2 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), TweenService (copy), EFP (copy)
    local Data = p5.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local bind = Data.bind;
    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = false;

    local function Clean() -- Line: 62
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 69
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end);
    local u8 = nil;
    local u9 = nil;
    bind.Destroying:Once(function() -- Line: 76
        -- upvalues: u8 (ref), u9 (ref), Clean (copy)
        for _, v in pairs({ u8, u9 }) do
            if v and v.Parent then
                for _, descendant in pairs(v:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;
            end;
        end;

        task.delay(1, Clean);
    end);
    task.spawn(function() -- Line: 93, Name: FirstEvent
        -- upvalues: bind (copy), u9 (ref), QuickWeld (ref), script_vfx (ref), u6 (copy), Char (copy), u8 (ref), TweenService (ref), EFP (ref), HumanoidRootPart (copy)
        local function Xamill() -- Line: 96
            -- upvalues: bind (ref), u9 (ref), QuickWeld (ref), script_vfx (ref), u6 (ref), Char (ref), u8 (ref), TweenService (ref), EFP (ref), HumanoidRootPart (ref)
            task.wait(0.2);

            if not (bind and bind.Parent) then
                return;
            end;

            u9 = QuickWeld({
                FX = script_vfx.UserRightArm,
                Maid = u6._maid,
                P = Char["Right Arm"]
            });
            u8 = QuickWeld({
                FX = script_vfx.UserLeftArm,
                Maid = u6._maid,
                P = Char["Left Arm"]
            });

            for _, descendant in pairs(u9.Trail:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = true;
                end;
            end;

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("PointLight") then
                    TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            for _, descendant in pairs(u8.Trail:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = true;
                end;
            end;

            shared.vfx.emit(u8.Fx1, u9.Fx1);
            local u10 = u6._maid:give(script_vfx.StartUpFx:Clone());
            u10.Parent = EFP;
            task.spawn(function() -- Line: 132
                -- upvalues: u10 (copy), HumanoidRootPart (ref)
                local v11 = tick();

                while tick() - v11 < 0.6 do
                    local v12 = u10;
                    v12:PivotTo(HumanoidRootPart:GetPivot() * v12:GetAttribute("Offset"):Inverse());
                    task.wait(0.1);
                end;
            end);
            shared.vfx.emit(u10.WindBeams);
            task.wait(0.9);

            if not (bind and bind.Parent) then
                return;
            end;

            for _, descendant in pairs(u8:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;

            shared.vfx.emit(u10.Charge);
            shared.vfx.emit(u9.Fx);
            local v13 = u6._maid:give(script_vfx.ChargeN:Clone());

            for _, child in pairs(v13:GetChildren()) do
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;

            v13.Parent = EFP;

            for _, child in v13:GetChildren() do
                require(game.ReplicatedStorage.Resources.Meshh)(child);
            end;

            local Part_Icles = require(game.ReplicatedStorage.Resources.CosmicUtils.Part_Icles);
            local v14 = u6._maid:give(script_vfx.ChargeF:Clone());

            for _, child in pairs(v14:GetChildren()) do
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;

            v14.Parent = EFP;
            Part_Icles:AbsoluteEmit(v14);
            require(game.ReplicatedStorage.Resources.CosmicUtils.Part_Icles):AbsoluteEmit(u10.Charge.WindBeams);
        end;

        task.spawn(function() -- Line: 195
            -- upvalues: Xamill (copy)
            Xamill();
        end);
    end);
    wait(5);

    if not u7 then
        u7 = true;
        u6._maid:doCleaning();
    end;
end;

function v1.HitEvent(p15) -- Line: 210
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy)
    local Data = p15.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim.PrimaryPart;
    local u16 = setmetatable({}, u2);
    u16._maid = Maid.new();
    local u17 = false;

    local function _() -- Line: 225
        -- upvalues: u17 (ref), u16 (copy)
        if not u17 then
            u17 = true;
            u16._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 232
        -- upvalues: u17 (ref), u16 (copy)
        if not u17 then
            u17 = true;
            u16._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 238, Name: HitEvent
        -- upvalues: u16 (copy), script_vfx (ref), EFP (ref), HumanoidRootPart (copy), Char (copy)
        (function() -- Line: 241, Name: Dast
            -- upvalues: u16 (ref), script_vfx (ref), EFP (ref), HumanoidRootPart (ref), Char (ref)
            local v18 = u16._maid:give(script_vfx.hit1:Clone());
            v18.Parent = EFP;

            for _, child in pairs(v18:GetChildren()) do
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;

            shared.vfx.emit(v18);
            task.wait(0.2);
            local v19 = u16._maid:give(script_vfx.auraBlue:Clone());
            local auraBlue = v19.auraBlue;
            auraBlue.Part0 = Char["Right Arm"];
            auraBlue.Part1 = v19;
            auraBlue.Parent = v19;
            v19.Parent = EFP;
            shared.vfx.emit(v19);
            local v20 = u16._maid:give(script_vfx.TRAILBLUE:Clone());
            local TRAILBLUE = v20.TRAILBLUE;
            TRAILBLUE.Part0 = Char["Right Arm"];
            TRAILBLUE.Part1 = v20;
            TRAILBLUE.Parent = v20;
            v20.Parent = EFP;
            task.wait(0.1);
            local v21 = u16._maid:give(script_vfx.BeamWindfirst:Clone());
            v21:PivotTo(HumanoidRootPart:GetPivot() * v21:GetAttribute("Offset"):Inverse());
            v21.Parent = EFP;
            shared.vfx.emit(v21);

            for _, descendant in ipairs(v21:GetDescendants()) do
                if descendant:IsA("Beam") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.3), {
                        Brightness = 1
                    }):Play();
                end;
            end;

            task.wait(0.3);

            for _, descendant in ipairs(v21:GetDescendants()) do
                if descendant:IsA("Beam") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(1), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            for _, descendant in pairs(v20:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;

            task.wait(0.1);
            local v22 = u16._maid:give(script_vfx.Swirl:Clone());
            v22.Parent = EFP;

            for _, descendant in pairs(v22:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Model") then
                    descendant:PivotTo(HumanoidRootPart:GetPivot() * descendant:GetAttribute("Offset"):Inverse());
                end;
            end;

            shared.vfx.emit(v22);
            local v23 = u16._maid:give(script_vfx.auraRed:Clone());
            local auraRed = v23.auraRed;
            auraRed.Part0 = Char["Right Arm"];
            auraRed.Part1 = v23;
            auraRed.Parent = v23;
            v23.Parent = EFP;
            shared.vfx.emit(v23);
            shared.vfx.emit(v23);
            local v24 = u16._maid:give(script_vfx.TRAILRED:Clone());
            local TRAILRED = v24.TRAILRED;
            TRAILRED.Part0 = Char["Left Arm"];
            TRAILRED.Part1 = v24;
            v24.Parent = EFP;

            for _, descendant in pairs(v24:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = true;
                end;
            end;

            task.wait(0.4);
            local u25 = u16._maid:give(script_vfx.SLIDE:Clone());
            u25.Parent = EFP;

            for _, child in pairs(u25:GetChildren()) do
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;

            task.spawn(function() -- Line: 345
                -- upvalues: u25 (copy), HumanoidRootPart (ref)
                local v26 = tick();

                while tick() - v26 < 1 do
                    for _, child in pairs(u25:GetChildren()) do
                        if child.Name == "wINDSLIDE" then
                            child:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, -10) * child:GetAttribute("Offset"):Inverse());
                        end;
                    end;

                    game:GetService("RunService").RenderStepped:Wait();
                end;
            end);
            shared.vfx.emit(u25);
            task.wait(0.03);
            local v27 = u16._maid:give(script_vfx.hit2:Clone());
            v27.Parent = EFP;

            for _, child in pairs(v27:GetChildren()) do
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;

            shared.vfx.emit(v27);
            local v28 = u16._maid:give(script_vfx.BeamWind:Clone());
            v28:PivotTo(HumanoidRootPart:GetPivot() * v28:GetAttribute("Offset"):Inverse());
            v28.Parent = EFP;
            shared.vfx.emit(v28);

            for _, descendant in ipairs(v28:GetDescendants()) do
                if descendant:IsA("Beam") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.3), {
                        Brightness = 0.5
                    }):Play();
                end;
            end;

            task.wait(0.1);

            for _, descendant in ipairs(v28:GetDescendants()) do
                if descendant:IsA("Beam") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            task.wait(0.5);

            for _, descendant in pairs(v24:GetDescendants()) do
                if descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;
        end)();
    end);
    wait(10);

    if not u17 then
        u17 = true;
        u16._maid:doCleaning();
    end;
end;

function v1.UppercutEvent(p29) -- Line: 416
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy)
    local Data = p29.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim.PrimaryPart;
    local u30 = setmetatable({}, u2);
    u30._maid = Maid.new();
    local u31 = false;

    local function _() -- Line: 431
        -- upvalues: u31 (ref), u30 (copy)
        if not u31 then
            u31 = true;
            u30._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 438
        -- upvalues: u31 (ref), u30 (copy)
        if not u31 then
            u31 = true;
            u30._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 442, Name: UppercutEvent
        -- upvalues: u30 (copy), script_vfx (ref), HumanoidRootPart (copy), EFP (ref)
        local v32 = u30._maid:give(script_vfx.hit4:Clone());

        for _, child in pairs(v32:GetChildren()) do
            child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
        end;

        v32.Parent = EFP;
        shared.vfx.emit(v32);
    end);
    wait(10);

    if not u31 then
        u31 = true;
        u30._maid:doCleaning();
    end;
end;

function v1.SecondChargeEvent(p33) -- Line: 460
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy)
    local Data = p33.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local _ = Victim.PrimaryPart;
    local u34 = setmetatable({}, u2);
    u34._maid = Maid.new();
    local u35 = false;

    local function _() -- Line: 475
        -- upvalues: u35 (ref), u34 (copy)
        if not u35 then
            u35 = true;
            u34._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 482
        -- upvalues: u35 (ref), u34 (copy)
        if not u35 then
            u35 = true;
            u34._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 486, Name: SecondChargeEvent
        -- upvalues: u34 (copy), script_vfx (ref), HumanoidRootPart (copy), EFP (ref), Char (copy), Victim (copy)
        local v36 = u34._maid:give(script_vfx.Jump:Clone());
        v36:PivotTo(HumanoidRootPart:GetPivot() * v36:GetAttribute("Offset"):Inverse());
        v36.Parent = EFP;
        shared.vfx.emit(v36);
        task.wait(0.05);
        local v37 = u34._maid:give(script_vfx.Pre:Clone());

        for _, child in pairs(v37:GetChildren()) do
            child:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, 7) * child:GetAttribute("Offset"):Inverse());
        end;

        v37.Parent = EFP;
        shared.vfx.emit(v37);
        task.spawn(function() -- Line: 504
            -- upvalues: Char (ref), Victim (ref)
            task.wait(0.4);
            shared.repfire({
                Effect = "JustMod",
                Mod = "Sky Rip",
                Event = "BurstEvent",
                Char = Char,
                Victim = Victim
            });
        end);
    end);
    wait(10);

    if not u35 then
        u35 = true;
        u34._maid:doCleaning();
    end;
end;

function v1.BurstEvent(p38) -- Line: 524
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), TweenService (copy)
    local Data = p38.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim.PrimaryPart;
    local u39 = setmetatable({}, u2);
    u39._maid = Maid.new();
    local u40 = false;

    local function _() -- Line: 539
        -- upvalues: u40 (ref), u39 (copy)
        if not u40 then
            u40 = true;
            u39._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 546
        -- upvalues: u40 (ref), u39 (copy)
        if not u40 then
            u40 = true;
            u39._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 550, Name: BurstEvent
        -- upvalues: u39 (copy), script_vfx (ref), HumanoidRootPart (copy), EFP (ref), Char (copy), TweenService (ref)
        local v41 = u39._maid:give(script_vfx.orangeCharge:Clone());

        for _, descendant in pairs(v41:GetDescendants()) do
            if descendant:IsA("Model") or descendant:IsA("BasePart") then
                descendant:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, 0) * descendant:GetAttribute("Offset"):Inverse());
            end;
        end;

        v41.Parent = EFP;
        local Weld = Instance.new("Weld");
        Weld.Part0 = Char["Left Arm"];
        Weld.Part1 = v41.ChargeOrangeEmit1;
        Weld.Parent = v41.ChargeOrangeEmit1;
        shared.vfx.emit(v41.ChargeOrangeEmit1);
        task.wait(0.01);
        local Weld2 = Instance.new("Weld");
        Weld2.Part0 = Char["Left Arm"];
        Weld2.Part1 = v41.ChargeOrange;
        Weld2.Parent = v41.ChargeOrange;
        shared.vfx.emit(v41);
        task.wait(0.55);
        local v42 = u39._maid:give(script_vfx.PreDash:Clone());
        v42:PivotTo(HumanoidRootPart:GetPivot() * v42:GetAttribute("Offset"):Inverse());

        for _, child in pairs(v42:GetChildren()) do
            if child:IsA("Model") then
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;
        end;

        v42.Parent = EFP;
        shared.vfx.emit(v42);
        task.wait(0.2);
        local v43 = u39._maid:give(script_vfx.Dashflame:Clone());

        for _, descendant in pairs(v43:GetDescendants()) do
            if descendant:IsA("Model") or descendant:IsA("BasePart") then
                descendant:PivotTo(HumanoidRootPart:GetPivot() * descendant:GetAttribute("Offset"):Inverse());
            end;
        end;

        v43.Parent = EFP;
        shared.vfx.emit(v43);
        local Cframe1 = v43.Cframe1;
        TweenService:Create(Cframe1, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            CFrame = Cframe1.CFrame * CFrame.new(0, 0, -120)
        }):Play();
        task.wait(0.1);
        local v44 = u39._maid:give(script_vfx.Dash2:Clone());

        for _, child in pairs(v44:GetChildren()) do
            if child:IsA("Model") or child:IsA("BasePart") then
                child:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, 0) * child:GetAttribute("Offset"):Inverse());
            end;
        end;

        v44.Parent = EFP;
        shared.vfx.emit(v44);
    end);
    wait(10);

    if not u40 then
        u40 = true;
        u39._maid:doCleaning();
    end;
end;

function v1.FinalLandEvent(p45) -- Line: 625
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy)
    local Data = p45.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim.PrimaryPart;
    local u46 = setmetatable({}, u2);
    u46._maid = Maid.new();
    local u47 = false;

    local function _() -- Line: 640
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 647
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 651, Name: FinalLandEvent
        -- upvalues: u46 (copy), script_vfx (ref), HumanoidRootPart (copy), EFP (ref), Char (copy)
        local v48 = u46._maid:give(script_vfx.Last1:Clone());

        for _, child in pairs(v48:GetChildren()) do
            if child:IsA("Model") or child:IsA("BasePart") then
                child:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, 0) * child:GetAttribute("Offset"):Inverse());
            end;
        end;

        v48.Parent = EFP;
        local Weld = Instance.new("Weld");
        Weld.Part0 = Char["Left Arm"];
        Weld.Part1 = v48.ChargeOrangeEmit1;
        Weld.Parent = v48.ChargeOrangeEmit1;
        shared.vfx.emit(v48);
        task.wait(0.13);
        local v49 = u46._maid:give(script_vfx.PRe1:Clone());
        v49:PivotTo(HumanoidRootPart:GetPivot() * v49:GetAttribute("Offset"):Inverse());
        v49.Parent = EFP;
        shared.vfx.emit(v49);
        local v50 = u46._maid:give(script_vfx.PRe2:Clone());
        v50:PivotTo(HumanoidRootPart:GetPivot() * v50:GetAttribute("Offset"):Inverse());
        v50.Parent = EFP;
        shared.vfx.emit(v50);
    end);
    wait(10);

    if not u47 then
        u47 = true;
        u46._maid:doCleaning();
    end;
end;

function v1.BlastEvent(p51) -- Line: 690
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), TweenService (copy)
    local Data = p51.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim.PrimaryPart;
    local u52 = setmetatable({}, u2);
    u52._maid = Maid.new();
    local u53 = false;

    local function _() -- Line: 705
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 712
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 716, Name: BlastEvent
        -- upvalues: u52 (copy), script_vfx (ref), EFP (ref), VFXCoreEmitter (ref), Char (copy), HumanoidRootPart (copy), TweenService (ref)
        local v54 = u52._maid:give(script_vfx:WaitForChild("SkyRippingFist_CframeTest MeshEmitter"):Clone());
        v54.Parent = EFP;
        local u55 = VFXCoreEmitter.new(v54);
        u52._maid:giveTask(function() -- Line: 722
            -- upvalues: u55 (copy)
            u55:Destroy();
        end);
        u55:SetAnchor(Char.PrimaryPart.CFrame * CFrame.new(0, 0, -10));
        u55:Play();
        u55:SetTime(10.2);
        local v56 = u52._maid:give(script_vfx.Wind2:Clone());
        v56:PivotTo(HumanoidRootPart:GetPivot() * v56:GetAttribute("Offset"):Inverse());
        v56.Parent = EFP;
        shared.vfx.emit(v56);
        task.delay(0.01, function() -- Line: 738
            -- upvalues: u52 (ref), script_vfx (ref), HumanoidRootPart (ref), EFP (ref), Char (ref), TweenService (ref)
            local v57 = u52._maid:give(script_vfx.LastImpact:Clone());

            for _, descendant in pairs(v57:GetDescendants()) do
                if descendant:IsA("Model") or descendant:IsA("BasePart") then
                    descendant:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, 0, 0) * descendant:GetAttribute("Offset"):Inverse());
                end;
            end;

            v57.Parent = EFP;
            local v58 = u52._maid:give(Instance.new("Weld"));
            v58.Part0 = Char["Left Arm"];
            v58.Part1 = v57.FireHand;
            v58.Parent = v57.FireHand;
            shared.vfx.emit(v57);
            local v59 = u52._maid:give(script_vfx.WindDash2:Clone());
            v59:PivotTo(HumanoidRootPart:GetPivot() * v59:GetAttribute("Offset"):Inverse());
            v59.Parent = EFP;
            shared.vfx.emit(v59);
            local v60 = {};

            for _, descendant in v59:GetDescendants() do
                if descendant:IsA("Beam") then
                    table.insert(v60, descendant);
                end;
            end;

            for i = 1, #v60 do
                TweenService:Create(v60[i], TweenInfo.new(0.5), {
                    Brightness = 1
                }):Play();
                local _ = i;
            end;

            task.wait(1.5);

            for i = 1, #v60 do
                TweenService:Create(v60[i], TweenInfo.new(0.5), {
                    Brightness = 0
                }):Play();
                local _ = i;
            end;
        end);
        local v61 = {};

        for _, descendant in v56:GetDescendants() do
            if descendant:IsA("Beam") then
                table.insert(v61, descendant);
            end;
        end;

        for i = 1, #v61 do
            TweenService:Create(v61[i], TweenInfo.new(0.5), {
                Brightness = 1
            }):Play();
            local _ = i;
        end;

        task.wait(0.1);

        for i = 1, #v61 do
            TweenService:Create(v61[i], TweenInfo.new(1), {
                Brightness = 0
            }):Play();
            local _ = i;
        end;
    end);
    wait(10);

    if not u53 then
        u53 = true;
        u52._maid:doCleaning();
    end;
end;

return v1;