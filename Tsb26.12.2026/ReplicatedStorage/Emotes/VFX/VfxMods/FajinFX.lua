-- ModuleScript: FajinFX
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinFX

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
require(game.ReplicatedStorage.Utility);
require(game.ReplicatedStorage.BoatTween);
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local Thrown = game.Workspace.Thrown;

local function _(u3) -- Line: 37
    task.delay(8, function() -- Line: 38
        -- upvalues: u3 (copy)
        if u3 and u3.Parent then
            u3:Destroy();
        end;
    end);
end;

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local l_script = script;
local Vfxmodule = require(game.ReplicatedStorage.Resources.Vfxmodule);
local VFXassets = l_script.VFXassets;
local Firstbake = require(VFXassets.Firstbake);
local Thirdbake = require(VFXassets.Thirdbake);
local MESHFLIPBOOKS = require(VFXassets.MeshFlipbookstuff.MESHFLIPBOOKS);
local Charge1Ids = MESHFLIPBOOKS.Charge1Ids;
local TwirlerIDS = MESHFLIPBOOKS.TwirlerIDS;
local FajinAdditions = require(script.Parent.FajinAdditions);

local function Grounddecal(p4, p5, p6) -- Line: 62
    -- upvalues: VFXassets (copy), Thrown (copy), TweenService (copy), Debris (copy)
    local u7 = VFXassets.Groundburndecal:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u7 (copy)
        if u7 and u7.Parent then
            u7:Destroy();
        end;
    end);
    u7.CFrame = p4 * CFrame.new(0, -2.5, -40 * p6);
    u7.Size = u7.Size * p6;
    u7.Parent = Thrown;
    local v8 = {
        Transparency = 1,
        Color3 = Color3.new(0, 0, 0)
    };
    local TweenInfo_new_ret = TweenInfo.new(p5, Enum.EasingStyle.Cubic, Enum.EasingDirection.In, 0, false, 0);
    local v9 = TweenService:Create(u7.Decal, TweenInfo_new_ret, v8);
    v9:Play();
    v9.Completed:Connect(function() -- Line: 76
        -- upvalues: Debris (ref), u7 (copy)
        Debris:AddItem(u7);
    end);
end;

local function beamcres(p10, p11, p12, p13) -- Line: 81
    -- upvalues: VFXassets (copy), Thrown (copy), Vfxmodule (copy), Debris (copy)
    local u14 = VFXassets.beamcres:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u14 (copy)
        if u14 and u14.Parent then
            u14:Destroy();
        end;
    end);
    u14.CFrame = p10;
    u14.Parent = Thrown;
    Vfxmodule.beamcrescent(u14, p12, 2 * p13, 0, p11);
    Debris:AddItem(u14, p12 + 0.1);
end;

local function bodytrailfunc(p15: userdata) -- Line: 90
    -- upvalues: VFXassets (copy)
    local u16 = VFXassets.PlayerTrail.PAttach:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u16 (copy)
        if u16 and u16.Parent then
            u16:Destroy();
        end;
    end);
    u16.Parent = p15;

    return u16;
end;

local function BeamWindBeams(p17, p18, p19, p20) -- Line: 100
    -- upvalues: VFXassets (copy), Debris (copy), Thrown (copy), Vfxmodule (copy)
    local u21 = VFXassets.WindBeamFired:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u21 (copy)
        if u21 and u21.Parent then
            u21:Destroy();
        end;
    end);
    u21.CFrame = p17;
    local Model = Instance.new("Model");
    u21.Parent = Model;
    Model:ScaleTo(p19 * p20);
    Debris:AddItem(Model, 0.001);
    u21.Parent = Thrown;
    Vfxmodule.WindBeams(u21, p18);
end;

local function FiringTwirler(p22, p23) -- Line: 118
    -- upvalues: VFXassets (copy), Thrown (copy), Vfxmodule (copy), TwirlerIDS (copy)
    local u24 = VFXassets.charge:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u24 (copy)
        if u24 and u24.Parent then
            u24:Destroy();
        end;
    end);
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-360, 360);
    u24.CFrame = p22 * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 42 * p23, 0);
    u24.Mesh.Scale = u24.Mesh.Scale * p23;
    u24.Parent = Thrown;
    Vfxmodule.textureflipbook(u24.Decal, TwirlerIDS, 0.78);
end;

local function LegsEmit(p25: userdata) -- Line: 132
    -- upvalues: VFXassets (copy)
    local v26 = VFXassets.LEGVFX:Clone();
    local v27 = VFXassets.LEGVFX:Clone();
    local v28 = {};

    for _, v in pairs({ v26, v27 }) do
        task.delay(8, function() -- Line: 38
            -- upvalues: v (copy)
            if v and v.Parent then
                v:Destroy();
            end;
        end);
    end;

    local Children = v26:GetChildren();
    local Children2 = v27:GetChildren();
    local v29 = p25:FindFirstChild("Left Leg");
    local v30 = p25:FindFirstChild("Right Leg");

    for _, v in Children do
        v.Parent = v29;
        table.insert(v28, v);
    end;

    for _, v in Children2 do
        v.Parent = v30;
        table.insert(v28, v);
    end;

    return v28;
end;

local function ArmsEmit(p31: userdata, u32: any) -- Line: 164
    -- upvalues: VFXassets (copy)
    local u33 = p31:FindFirstChild("Left Arm");
    local u34 = p31:FindFirstChild("Right Arm");
    local u35 = VFXassets.ARMVFX.ARMVFX:Clone();
    local u36 = VFXassets.ARMVFX.ARMVFX:Clone();
    task.delay(8, function() -- Line: 38
        -- upvalues: u35 (copy)
        if u35 and u35.Parent then
            u35:Destroy();
        end;
    end);
    task.delay(8, function() -- Line: 38
        -- upvalues: u36 (copy)
        if u36 and u36.Parent then
            u36:Destroy();
        end;
    end);
    task.spawn(function() -- Line: 175
        -- upvalues: u35 (copy), u33 (copy), u36 (copy), u34 (copy), u32 (copy)
        u35.Parent = u33:FindFirstChild("LeftGripAttachment");
        u36.Parent = u34:FindFirstChild("RightGripAttachment");
        task.wait(u32);
        u35:GetDescendants();
        u35:GetDescendants();
        u35.Trail.Enabled = false;
        u36.Trail.Enabled = false;
    end);
end;

function v1.FirstEvent(p37) -- Line: 195
    -- upvalues: u2 (copy), Maid (copy), FajinAdditions (copy), ArmsEmit (copy), VFXassets (copy), Vfxmodule (copy), Thrown (copy), TweenService (copy), Charge1Ids (copy), Debris (copy), Firstbake (copy), LegsEmit (copy)
    local Data = p37.Data;
    local Char = Data.Char;
    local Charging = Data.Charging;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u38 = setmetatable({}, u2);
    u38._maid = Maid.new();
    local u39 = false;

    local function Clean() -- Line: 210
        -- upvalues: u39 (ref), u38 (copy)
        if not u39 then
            u39 = true;
            u38._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 220
        -- upvalues: u39 (ref), u38 (copy)
        if not u39 then
            u39 = true;
            u38._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 225, Name: FirstEvent
        -- upvalues: FajinAdditions (ref), Char (copy), Charging (copy), ArmsEmit (ref), VFXassets (ref), Vfxmodule (ref), Thrown (ref), TweenService (ref), u38 (copy), Charge1Ids (ref), Debris (ref), Firstbake (ref), LegsEmit (ref)
        task.spawn(function() -- Line: 226
            -- upvalues: FajinAdditions (ref), Char (ref), Charging (ref)
            FajinAdditions.FirstEvent({
                Char = Char,
                Charging = Charging
            });
        end);
        local u40 = nil;
        local v41 = Char;
        local HumanoidRootPart = v41:FindFirstChild("HumanoidRootPart");
        local Torso = v41:FindFirstChild("Torso");
        v41:FindFirstChildOfClass("Humanoid"):FindFirstChildOfClass("Animator");
        local u42 = true;
        ArmsEmit(v41, 1.05);
        task.delay(6, function() -- Line: 249
            -- upvalues: u40 (ref), u42 (ref)
            u40 = nil;
            u42 = nil;
        end);
        local Children = VFXassets.ChargingTrailParts:GetChildren();
        local u43 = #Children;
        local Children2 = VFXassets.BeamCrescents:GetChildren();
        local u44 = #Children2;
        local math_random = math.random;
        local math_rad = math.rad;
        local CFrame_new = CFrame.new;
        local CFrame_Angles = CFrame.Angles;
        local Vector3_new = Vector3.new;
        local TweenInfo_new = TweenInfo.new;
        local Cubic = Enum.EasingStyle.Cubic;
        local Quad = Enum.EasingStyle.Quad;
        local Circular = Enum.EasingStyle.Circular;
        local Out = Enum.EasingDirection.Out;
        local u45 = false;
        task.delay(10, function() -- Line: 272
            -- upvalues: u45 (ref)
            u45 = true;
        end);

        local function isAlive() -- Line: 276
            -- upvalues: u45 (ref), Charging (ref)
            if u45 then
                return false;
            end;

            return Charging and Charging.Parent;
        end;

        local function BezierCharge(p46, u47: any) -- Line: 283
            -- upvalues: u42 (ref), u45 (ref), Charging (ref), Children (copy), math_random (copy), u43 (copy), Vfxmodule (ref)
            local Position = p46.Position;
            task.spawn(function() -- Line: 285
                -- upvalues: u42 (ref), u45 (ref), Charging (ref), Children (ref), math_random (ref), u43 (ref), Vfxmodule (ref), Position (copy), u47 (copy)
                while u42 == true do
                    local v48;

                    if u45 then
                        v48 = false;
                    else
                        v48 = Charging and Charging.Parent;
                    end;

                    if not v48 then
                        break;
                    end;

                    local v49 = Children[math_random(1, u43)];
                    Vfxmodule.beziertrailpart(v49, Position, 0.3, 25);
                    task.wait(u47 * (math_random(100, 150) * 0.01));
                end;
            end);
        end;

        local function chargingbeams(u50, u51) -- Line: 294
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), math_random (copy), Children2 (copy), u44 (copy), CFrame_Angles (copy), math_rad (copy), CFrame_new (copy), Thrown (ref), TweenInfo_new (copy), Cubic (copy), Out (copy), TweenService (ref), Vfxmodule (ref)
            task.spawn(function() -- Line: 295
                -- upvalues: u40 (ref), u45 (ref), Charging (ref), math_random (ref), u51 (copy), Children2 (ref), u44 (ref), u50 (copy), CFrame_Angles (ref), math_rad (ref), CFrame_new (ref), Thrown (ref), TweenInfo_new (ref), Cubic (ref), Out (ref), TweenService (ref), Vfxmodule (ref)
                while u40 == true do
                    local v52;

                    if u45 then
                        v52 = false;
                    else
                        v52 = Charging and Charging.Parent;
                    end;

                    if not v52 then
                        break;
                    end;

                    if math_random(1, 2) == 2 then
                        task.wait(u51);
                    else
                        local u53 = Children2[math_random(1, u44)]:Clone();
                        task.delay(8, function() -- Line: 38
                            -- upvalues: u53 (copy)
                            if u53 and u53.Parent then
                                u53:Destroy();
                            end;
                        end);
                        u53.Transparency = 1;
                        game.Debris:AddItem(u53, 2);
                        local v54 = u50 * CFrame_Angles(math_rad((math_random(-6, 6))), math_rad((math_random(-360, 360))), (math_rad((math_random(-6, 6))))) * CFrame_new(0, -1, 0);
                        u53.CFrame = v54;
                        u53.Parent = Thrown;
                        local v55 = math_random(600, 1000) * 0.001;
                        local v56 = {
                            CFrame = v54 * CFrame_Angles(0, math_rad((math_random(-180, 180))), 0) * CFrame_new(0, math_random(150, 250) * 0.01, 0)
                        };
                        TweenService:Create(u53, TweenInfo_new(v55, Cubic, Out, 0, false, 0), v56):Play();
                        Vfxmodule.BeamScaleTween(u53, math_random(500, 700) * 0.001, v55);
                        local u57 = 0;
                        local u58 = {};

                        for _, descendant in u53:GetDescendants() do
                            if descendant:IsA("Beam") then
                                u57 = u57 + 1;
                                u58[u57] = descendant;
                            end;
                        end;

                        local v59 = v55 * 0.49;
                        local u60 = v55 * 0.49;
                        local u61 = v55 * 0.5;

                        for i = 1, u57 do
                            Vfxmodule.tweenbeamtransparency(u58[i], v59, 0.5);
                            local _ = i;
                        end;

                        task.spawn(function() -- Line: 333
                            -- upvalues: u61 (copy), u57 (ref), Vfxmodule (ref), u58 (copy), u60 (copy)
                            task.wait(u61);

                            for i = 1, u57 do
                                Vfxmodule.tweenbeamtransparency(u58[i], u60, 1);
                                local _ = i;
                            end;
                        end);
                        task.wait(u51);
                    end;
                end;
            end);
        end;

        local function Chargemeshfb1(u62, u63) -- Line: 345
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), u38 (ref), VFXassets (ref), CFrame_new (copy), Thrown (ref), math_random (copy), TweenInfo_new (copy), Quad (copy), Out (copy), TweenService (ref), CFrame_Angles (copy), math_rad (copy), Vector3_new (copy), Vfxmodule (ref), Charge1Ids (ref), Debris (ref)
            task.spawn(function() -- Line: 346
                -- upvalues: u40 (ref), u45 (ref), Charging (ref), u38 (ref), VFXassets (ref), u62 (copy), CFrame_new (ref), Thrown (ref), math_random (ref), TweenInfo_new (ref), Quad (ref), Out (ref), TweenService (ref), CFrame_Angles (ref), math_rad (ref), Vector3_new (ref), Vfxmodule (ref), Charge1Ids (ref), Debris (ref), u63 (copy)
                while u40 == true do
                    local v64;

                    if u45 then
                        v64 = false;
                    else
                        v64 = Charging and Charging.Parent;
                    end;

                    if not v64 then
                        break;
                    end;

                    local u65 = u38._maid:give(VFXassets.ChargingMeshfb:Clone());
                    task.delay(8, function() -- Line: 38
                        -- upvalues: u65 (copy)
                        if u65 and u65.Parent then
                            u65:Destroy();
                        end;
                    end);
                    local v66 = u62 * CFrame_new(0, -2.6, 0);
                    u65.CFrame = v66;
                    u65.Parent = Thrown;
                    local v67 = math_random(200, 300) * 0.01;
                    local v68 = math_random(300, 400) * 0.01;
                    local v69 = math_random(750, 1000) * 0.001;
                    local v70 = TweenInfo_new(v69, Quad, Out, 0, false, 0);
                    TweenService:Create(u65, v70, {
                        CFrame = v66 * CFrame_Angles(0, math_rad((math_random(-140, 140))), 0) * CFrame_new(0, 1.5, 0)
                    }):Play();
                    TweenService:Create(u65.Mesh, v70, {
                        Scale = Vector3_new(v67, v68, v67)
                    }):Play();
                    TweenService:Create(u65.Decal, v70, {
                        Transparency = 1
                    }):Play();
                    Vfxmodule.textureflipbook(u65.Decal, Charge1Ids, v69);
                    Debris:AddItem(u65, v69 + 0.001);
                    task.wait(u63);
                end;
            end);
        end;

        Vfxmodule.HighlightTween(v41, Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 0, 0), 0.7, 0);
        Firstbake(HumanoidRootPart.CFrame * CFrame_new(0, 17, 0), Thrown);
        local u71 = u38._maid:give(VFXassets.DashChargeEmit:Clone());
        task.delay(8, function() -- Line: 38
            -- upvalues: u71 (copy)
            if u71 and u71.Parent then
                u71:Destroy();
            end;
        end);
        u71.CFrame = HumanoidRootPart.CFrame;
        u71.Parent = Thrown;
        local Descendants = u71:GetDescendants();
        local u72 = 0;
        local u73 = {};

        for i = 1, #Descendants do
            local v74 = Descendants[i];
            local v75;

            if v74:IsA("ParticleEmitter") then
                u72 = u72 + 1;
                u73[u72] = v74;
                v75 = i;
            else
                v75 = i;
            end;
        end;

        local v76 = Vfxmodule.RaycastBelow(HumanoidRootPart.CFrame, v41:GetDescendants());

        if v76 then
            Vfxmodule.recolor(u71.Recolorable, v76.Instance.Color);
        end;

        Vfxmodule.EmitAttributes(u71);
        u40 = true;

        local function ChargingSwirl(u77, u78) -- Line: 397
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), VFXassets (ref), CFrame_Angles (copy), math_random (copy), math_rad (copy), CFrame_new (copy), Thrown (ref), TweenInfo_new (copy), Circular (copy), Out (copy), Vector3_new (copy), TweenService (ref), Debris (ref)
            task.spawn(function() -- Line: 398
                -- upvalues: u40 (ref), u45 (ref), Charging (ref), VFXassets (ref), u77 (copy), CFrame_Angles (ref), math_random (ref), math_rad (ref), CFrame_new (ref), Thrown (ref), TweenInfo_new (ref), Circular (ref), Out (ref), Vector3_new (ref), TweenService (ref), Debris (ref), u78 (copy)
                while u40 == true do
                    local v79;

                    if u45 then
                        v79 = false;
                    else
                        v79 = Charging and Charging.Parent;
                    end;

                    if not v79 then
                        break;
                    end;

                    local u80 = VFXassets.ChargingSwirl1:Clone();
                    task.delay(8, function() -- Line: 38
                        -- upvalues: u80 (copy)
                        if u80 and u80.Parent then
                            u80:Destroy();
                        end;
                    end);
                    local v81 = u77 * CFrame_Angles(0, math_rad((math_random(-360, 360))), 0) * CFrame_new(0, -2.5, 0);
                    u80.CFrame = v81;
                    u80.Parent = Thrown;
                    local v82 = math_random(400, 800) * 0.001;
                    TweenService:Create(u80, TweenInfo_new(v82, Circular, Out, 0, false, 0), {
                        Transparency = 0.4,
                        Size = Vector3_new(0, math_random(300, 500) * 0.01, 0),
                        CFrame = v81 * CFrame_Angles(math_rad((math_random(-5, 5))), math_rad((math_random(-360, 360))), (math_rad((math_random(-5, 5)))))
                    }):Play();
                    Debris:AddItem(u80, v82 + 0.05);
                    task.wait(u78);
                end;
            end);
        end;

        local CFrame2 = HumanoidRootPart.CFrame;
        local u83 = 0.25;
        task.spawn(function() -- Line: 398
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), VFXassets (ref), CFrame2 (copy), CFrame_Angles (copy), math_random (copy), math_rad (copy), CFrame_new (copy), Thrown (ref), TweenInfo_new (copy), Circular (copy), Out (copy), Vector3_new (copy), TweenService (ref), Debris (ref), u83 (copy)
            while u40 == true do
                local v84;

                if u45 then
                    v84 = false;
                else
                    v84 = Charging and Charging.Parent;
                end;

                if not v84 then
                    break;
                end;

                local u85 = VFXassets.ChargingSwirl1:Clone();
                task.delay(8, function() -- Line: 38
                    -- upvalues: u85 (copy)
                    if u85 and u85.Parent then
                        u85:Destroy();
                    end;
                end);
                local v86 = CFrame2 * CFrame_Angles(0, math_rad((math_random(-360, 360))), 0) * CFrame_new(0, -2.5, 0);
                u85.CFrame = v86;
                u85.Parent = Thrown;
                local v87 = math_random(400, 800) * 0.001;
                TweenService:Create(u85, TweenInfo_new(v87, Circular, Out, 0, false, 0), {
                    Transparency = 0.4,
                    Size = Vector3_new(0, math_random(300, 500) * 0.01, 0),
                    CFrame = v86 * CFrame_Angles(math_rad((math_random(-5, 5))), math_rad((math_random(-360, 360))), (math_rad((math_random(-5, 5)))))
                }):Play();
                Debris:AddItem(u85, v87 + 0.05);
                task.wait(u83);
            end;
        end);
        local Position = Torso.CFrame.Position;
        local u88 = 0.13;
        task.spawn(function() -- Line: 285
            -- upvalues: u42 (ref), u45 (ref), Charging (ref), Children (copy), math_random (copy), u43 (copy), Vfxmodule (ref), Position (copy), u88 (copy)
            while u42 == true do
                local v89;

                if u45 then
                    v89 = false;
                else
                    v89 = Charging and Charging.Parent;
                end;

                if not v89 then
                    break;
                end;

                local v90 = Children[math_random(1, u43)];
                Vfxmodule.beziertrailpart(v90, Position, 0.3, 25);
                task.wait(u88 * (math_random(100, 150) * 0.01));
            end;
        end);
        local CFrame3 = HumanoidRootPart.CFrame;
        local u91 = 0.22;
        task.spawn(function() -- Line: 346
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), u38 (ref), VFXassets (ref), CFrame3 (copy), CFrame_new (copy), Thrown (ref), math_random (copy), TweenInfo_new (copy), Quad (copy), Out (copy), TweenService (ref), CFrame_Angles (copy), math_rad (copy), Vector3_new (copy), Vfxmodule (ref), Charge1Ids (ref), Debris (ref), u91 (copy)
            while u40 == true do
                local v92;

                if u45 then
                    v92 = false;
                else
                    v92 = Charging and Charging.Parent;
                end;

                if not v92 then
                    break;
                end;

                local u93 = u38._maid:give(VFXassets.ChargingMeshfb:Clone());
                task.delay(8, function() -- Line: 38
                    -- upvalues: u93 (copy)
                    if u93 and u93.Parent then
                        u93:Destroy();
                    end;
                end);
                local v94 = CFrame3 * CFrame_new(0, -2.6, 0);
                u93.CFrame = v94;
                u93.Parent = Thrown;
                local v95 = math_random(200, 300) * 0.01;
                local v96 = math_random(300, 400) * 0.01;
                local v97 = math_random(750, 1000) * 0.001;
                local v98 = TweenInfo_new(v97, Quad, Out, 0, false, 0);
                TweenService:Create(u93, v98, {
                    CFrame = v94 * CFrame_Angles(0, math_rad((math_random(-140, 140))), 0) * CFrame_new(0, 1.5, 0)
                }):Play();
                TweenService:Create(u93.Mesh, v98, {
                    Scale = Vector3_new(v95, v96, v95)
                }):Play();
                TweenService:Create(u93.Decal, v98, {
                    Transparency = 1
                }):Play();
                Vfxmodule.textureflipbook(u93.Decal, Charge1Ids, v97);
                Debris:AddItem(u93, v97 + 0.001);
                task.wait(u91);
            end;
        end);
        local u99 = HumanoidRootPart.CFrame * CFrame_new(0, -2, 0);
        local u100 = 0.35;
        task.spawn(function() -- Line: 295
            -- upvalues: u40 (ref), u45 (ref), Charging (ref), math_random (copy), u100 (copy), Children2 (copy), u44 (copy), u99 (copy), CFrame_Angles (copy), math_rad (copy), CFrame_new (copy), Thrown (ref), TweenInfo_new (copy), Cubic (copy), Out (copy), TweenService (ref), Vfxmodule (ref)
            while u40 == true do
                local v101;

                if u45 then
                    v101 = false;
                else
                    v101 = Charging and Charging.Parent;
                end;

                if not v101 then
                    break;
                end;

                if math_random(1, 2) == 2 then
                    task.wait(u100);
                else
                    local u102 = Children2[math_random(1, u44)]:Clone();
                    task.delay(8, function() -- Line: 38
                        -- upvalues: u102 (copy)
                        if u102 and u102.Parent then
                            u102:Destroy();
                        end;
                    end);
                    u102.Transparency = 1;
                    game.Debris:AddItem(u102, 2);
                    local v103 = u99 * CFrame_Angles(math_rad((math_random(-6, 6))), math_rad((math_random(-360, 360))), (math_rad((math_random(-6, 6))))) * CFrame_new(0, -1, 0);
                    u102.CFrame = v103;
                    u102.Parent = Thrown;
                    local v104 = math_random(600, 1000) * 0.001;
                    local v105 = {
                        CFrame = v103 * CFrame_Angles(0, math_rad((math_random(-180, 180))), 0) * CFrame_new(0, math_random(150, 250) * 0.01, 0)
                    };
                    TweenService:Create(u102, TweenInfo_new(v104, Cubic, Out, 0, false, 0), v105):Play();
                    Vfxmodule.BeamScaleTween(u102, math_random(500, 700) * 0.001, v104);
                    local u106 = 0;
                    local u107 = {};

                    for _, descendant in u102:GetDescendants() do
                        if descendant:IsA("Beam") then
                            u106 = u106 + 1;
                            u107[u106] = descendant;
                        end;
                    end;

                    local v108 = v104 * 0.49;
                    local u109 = v104 * 0.49;
                    local u110 = v104 * 0.5;

                    for i = 1, u106 do
                        Vfxmodule.tweenbeamtransparency(u107[i], v108, 0.5);
                        local _ = i;
                    end;

                    task.spawn(function() -- Line: 333
                        -- upvalues: u110 (copy), u106 (ref), Vfxmodule (ref), u107 (copy), u109 (copy)
                        task.wait(u110);

                        for i = 1, u106 do
                            Vfxmodule.tweenbeamtransparency(u107[i], u109, 1);
                            local _ = i;
                        end;
                    end);
                    task.wait(u100);
                end;
            end;
        end);
        local u111 = LegsEmit(v41);
        local u112 = nil;

        local function finish() -- Line: 427
            -- upvalues: u112 (ref), u40 (ref), u42 (ref), u111 (ref), u73 (copy), u72 (ref)
            if not u112 then
                u112 = true;
                u40 = nil;
                u42 = nil;

                if u111 then
                    for i = 1, #u111 do
                        local v113 = u111[i];
                        local v114;

                        if v113 and v113.Parent then
                            v113:Destroy();
                            v114 = i;
                        else
                            v114 = i;
                        end;
                    end;
                end;

                if u73 then
                    for i = 1, u72 or 0 do
                        local v115 = u73[i];
                        local v116;

                        if v115 and v115.Parent then
                            v115.Enabled = false;
                            v116 = i;
                        else
                            v116 = i;
                        end;
                    end;
                end;
            end;
        end;

        task.delay(10, finish);

        if Charging then
            u38._maid:give(Charging.Destroying:Once(finish));
        end;
    end);
    wait(18);

    if not u39 then
        u39 = true;
        u38._maid:doCleaning();
    end;
end;

function v1.DashEvent(p117) -- Line: 467
    -- upvalues: u2 (copy), Maid (copy), FajinAdditions (copy), VFXassets (copy), Thrown (copy), TweenService (copy), Vfxmodule (copy)
    local Data = p117.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local Anchor = Data.Anchor;
    local u118 = setmetatable({}, u2);
    u118._maid = Maid.new();
    local u119 = false;

    local function _() -- Line: 481
        -- upvalues: u119 (ref), u118 (copy)
        if not u119 then
            u119 = true;
            u118._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 491
        -- upvalues: u119 (ref), u118 (copy)
        if not u119 then
            u119 = true;
            u118._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 496, Name: DashEvent
        -- upvalues: FajinAdditions (ref), Char (copy), u118 (copy), VFXassets (ref), Thrown (ref), TweenService (ref), PrimaryPart (copy), Anchor (copy), Vfxmodule (ref)
        task.spawn(function() -- Line: 498
            -- upvalues: FajinAdditions (ref), Char (ref)
            FajinAdditions.DashEvent({
                Char = Char
            });
        end);
        local u120 = true;

        local function Windfront(u121, u122) -- Line: 506
            -- upvalues: u120 (ref), u118 (ref), VFXassets (ref), Thrown (ref), TweenService (ref)
            task.spawn(function() -- Line: 508
                -- upvalues: u120 (ref), u118 (ref), VFXassets (ref), u121 (copy), Thrown (ref), TweenService (ref), u122 (copy)
                while u120 == true do
                    local u123 = u118._maid:give(VFXassets.WindMesh:Clone());
                    task.delay(8, function() -- Line: 38
                        -- upvalues: u123 (copy)
                        if u123 and u123.Parent then
                            u123:Destroy();
                        end;
                    end);
                    local v124 = u121.CFrame * CFrame.new(0, 0, 5) * CFrame.Angles(1.5707963267948966, 0, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-360, 360);
                    u123.CFrame = v124 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                    u123.Parent = Thrown;
                    local v125 = math.random(800, 1000) / 100;
                    local v126 = math.random(3000, 4000) / 100;
                    local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
                    local v127 = {};
                    local CFrame2 = u123.CFrame;
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret2 = math.random(-100, 100);
                    v127.CFrame = CFrame2 * CFrame_Angles2(0, math.rad(math_random_ret2), 0) * CFrame.new(0, -20, 0);
                    local v128 = {
                        Scale = Vector3.new(v125, v126, v125)
                    };
                    local v129 = TweenService:Create(u123, TweenInfo_new_ret, v127);
                    local v130 = TweenService:Create(u123.Mesh, TweenInfo_new_ret, v128);
                    local v131 = TweenService:Create(u123.Decal, TweenInfo_new_ret, {
                        Transparency = 1
                    });
                    v129:Play();
                    v130:Play();
                    v131:Play();
                    task.wait(u122);
                end;
            end);
        end;

        local u132 = PrimaryPart;
        local u133 = 0.05;
        task.spawn(function() -- Line: 508
            -- upvalues: u120 (ref), u118 (ref), VFXassets (ref), u132 (copy), Thrown (ref), TweenService (ref), u133 (copy)
            while u120 == true do
                local u134 = u118._maid:give(VFXassets.WindMesh:Clone());
                task.delay(8, function() -- Line: 38
                    -- upvalues: u134 (copy)
                    if u134 and u134.Parent then
                        u134:Destroy();
                    end;
                end);
                local v135 = u132.CFrame * CFrame.new(0, 0, 5) * CFrame.Angles(1.5707963267948966, 0, 0);
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(-360, 360);
                u134.CFrame = v135 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                u134.Parent = Thrown;
                local v136 = math.random(800, 1000) / 100;
                local v137 = math.random(3000, 4000) / 100;
                local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
                local v138 = {};
                local CFrame2 = u134.CFrame;
                local CFrame_Angles2 = CFrame.Angles;
                local math_random_ret2 = math.random(-100, 100);
                v138.CFrame = CFrame2 * CFrame_Angles2(0, math.rad(math_random_ret2), 0) * CFrame.new(0, -20, 0);
                local v139 = {
                    Scale = Vector3.new(v136, v137, v136)
                };
                local v140 = TweenService:Create(u134, TweenInfo_new_ret, v138);
                local v141 = TweenService:Create(u134.Mesh, TweenInfo_new_ret, v139);
                local v142 = TweenService:Create(u134.Decal, TweenInfo_new_ret, {
                    Transparency = 1
                });
                v140:Play();
                v141:Play();
                v142:Play();
                task.wait(u133);
            end;
        end);
        task.spawn(function() -- Line: 535
            -- upvalues: u120 (ref)
            task.wait(0.4);
            u120 = false;
        end);
        local u143 = u118._maid:give(VFXassets.DashVFX:Clone());
        task.delay(8, function() -- Line: 38
            -- upvalues: u143 (copy)
            if u143 and u143.Parent then
                u143:Destroy();
            end;
        end);
        u143.Parent = Thrown;
        u143.CFrame = Anchor;
        Vfxmodule.RaycastBelow(Anchor, Char:GetDescendants());
        Vfxmodule.EmitAttributes(u143);
        local _maid = u118._maid;
        local Torso = Char:FindFirstChild("Torso");
        local u144 = VFXassets.PlayerTrail.PAttach:Clone();
        task.delay(8, function() -- Line: 38
            -- upvalues: u144 (copy)
            if u144 and u144.Parent then
                u144:Destroy();
            end;
        end);
        u144.Parent = Torso;
        local u145 = _maid:give(u144);
        task.delay(8, function() -- Line: 38
            -- upvalues: u145 (copy)
            if u145 and u145.Parent then
                u145:Destroy();
            end;
        end);
        game.Debris:AddItem(u145, 0.8);
    end);
    wait(18);

    if not u119 then
        u119 = true;
        u118._maid:doCleaning();
    end;
end;

function v1.BlastEvent(p146) -- Line: 573
    -- upvalues: u2 (copy), Maid (copy), Thirdbake (copy), Thrown (copy), VFXassets (copy), Vfxmodule (copy), Debris (copy), BeamWindBeams (copy), FiringTwirler (copy), Grounddecal (copy)
    local Data = p146.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u147 = setmetatable({}, u2);
    u147._maid = Maid.new();
    local u148 = false;

    local function _() -- Line: 587
        -- upvalues: u148 (ref), u147 (copy)
        if not u148 then
            u148 = true;
            u147._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 597
        -- upvalues: u148 (ref), u147 (copy)
        if not u148 then
            u148 = true;
            u147._maid:doCleaning();
        end;
    end);
    local scalar = Data.scalar;
    task.spawn(function() -- Line: 604, Name: BlastEvent
        -- upvalues: PrimaryPart (copy), Thirdbake (ref), Thrown (ref), scalar (copy), VFXassets (ref), Vfxmodule (ref), Debris (ref), Char (copy), BeamWindBeams (ref), Data (ref), FiringTwirler (ref), Grounddecal (ref)
        local v149 = PrimaryPart;
        Thirdbake(v149.CFrame * CFrame.new(0, 0, -55), Thrown, scalar);
        local CFrame2 = v149.CFrame;
        local u150 = VFXassets.beamcres:Clone();
        task.delay(8, function() -- Line: 38
            -- upvalues: u150 (copy)
            if u150 and u150.Parent then
                u150:Destroy();
            end;
        end);
        u150.CFrame = CFrame2;
        u150.Parent = Thrown;
        Vfxmodule.beamcrescent(u150, 0.4, 2 * scalar, 0, -50 * scalar);
        Debris:AddItem(u150, 0.5);
        local u151 = VFXassets.FajinHIT:Clone();
        task.delay(8, function() -- Line: 38
            -- upvalues: u151 (copy)
            if u151 and u151.Parent then
                u151:Destroy();
            end;
        end);
        local v152 = Vfxmodule.RaycastBelow(v149.CFrame, Char:GetDescendants());

        if v152 then
            Vfxmodule.recolor(u151.Recolorable, v152.Instance.Color);
            Vfxmodule.recolor(u151.Smokesandstuff, v152.Instance.Color);
        end;

        u151.Parent = Thrown;
        Vfxmodule.Modelscale(u151, scalar);
        u151.CFrame = v149.CFrame * CFrame.new(0, 0, -3 * scalar);

        if Char ~= game.Players.LocalPlayer.Character then
            for _, descendant in pairs(u151:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
                    descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") / 1.35);
                end;
            end;
        end;

        Vfxmodule.EmitAttributes(u151);
        BeamWindBeams(v149.CFrame, 2, 2.5, Data.scalar);
        FiringTwirler(v149.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0), Data.scalar);
        Grounddecal(v149.CFrame, 4.1, scalar);
    end);
    wait(18);

    if not u148 then
        u148 = true;
        u147._maid:doCleaning();
    end;
end;

return v1;