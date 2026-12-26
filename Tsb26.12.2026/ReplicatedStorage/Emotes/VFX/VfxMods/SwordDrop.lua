-- ModuleScript: SwordDrop
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SwordDrop

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local RaiseZIndex = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local MechCache = require(game.ReplicatedStorage.Resources.MechCache);
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
local _ = game.Workspace.Camera;
require(game.ReplicatedStorage.Resources.LightningModule);
require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
require(game.ReplicatedStorage.Resources.Libraryyyy2.Crater);

local function PlaceVFX(p3, p4) -- Line: 48
    p3:PivotTo(p4 * p3:GetAttribute("Offset"):Inverse());
end;

local u5 = {};
local u6 = {};

local function buildKey(p7) -- Line: 58
    return string.format("%s|%s|%s|%s", tostring(p7.lifeScale or 1), tostring(p7.rateMult or 1), tostring(p7.speedMult or 1), (tostring(p7.dragMult or 1)));
end;

local function bakeTemplate(p8, p9) -- Line: 67
    local v10 = p8:Clone();

    for _, descendant in ipairs(v10:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if p9.lifeScale and p9.lifeScale ~= 1 then
                local Lifetime = descendant.Lifetime;
                descendant.Lifetime = NumberRange.new(Lifetime.Min * p9.lifeScale, Lifetime.Max * p9.lifeScale);
            end;

            if p9.rateMult and p9.rateMult ~= 1 then
                descendant.Rate = descendant.Rate * p9.rateMult;
            end;

            if p9.speedMult and p9.speedMult ~= 1 then
                local Speed = descendant.Speed;
                descendant.Speed = NumberRange.new(Speed.Min * p9.speedMult, Speed.Max * p9.speedMult);
            end;

            if p9.dragMult and p9.dragMult ~= 1 then
                descendant.Drag = descendant.Drag * p9.dragMult;
            end;
        end;
    end;

    return v10;
end;

function u5.GetTemplate(p11, p12) -- Line: 90
    -- upvalues: u6 (copy), bakeTemplate (copy)
    local v13 = p12 or {};
    local v14 = u6[p11];

    if not v14 then
        v14 = {};
        u6[p11] = v14;
    end;

    local string_format_ret = string.format("%s|%s|%s|%s", tostring(v13.lifeScale or 1), tostring(v13.rateMult or 1), tostring(v13.speedMult or 1), (tostring(v13.dragMult or 1)));
    local v15 = v14[string_format_ret];

    if not v15 then
        v15 = bakeTemplate(p11, v13);
        v14[string_format_ret] = v15;
    end;

    return v15;
end;

function u5.Clone(p16, p17) -- Line: 106
    -- upvalues: u5 (copy)
    return u5.GetTemplate(p16, p17):Clone();
end;

local function SpringVector3(p18: number) -- Line: 113
    return {
        pos = Vector3.new(0, 0, 0),
        vel = Vector3.new(0, 0, 0),
        freq = p18,

        Step = function(p19: table, p20: vector, p21: number) -- Line: 120, Name: Step
            local v22 = p19.freq * 2 * 3.141592653589793;
            local vel = p19.vel;
            local v23 = p19.pos - p20;
            local math_exp_ret = math.exp(-v22 * p21);
            local v24 = (v23 * (1 + v22 * p21) + vel * p21) * math_exp_ret + p20;
            p19.pos = v24;
            p19.vel = (vel - v23 * (v22 * v22) * p21) * math_exp_ret;

            return v24;
        end
    };
end;

local function SpringCFrame(p25: number, u26: number) -- Line: 137
    local v39 = {
        rotVec = Vector3.new(0, 0, 0),
        rotVel = Vector3.new(0, 0, 0),
        posSpring = {
            pos = Vector3.new(0, 0, 0),
            vel = Vector3.new(0, 0, 0),
            freq = p25,

            Step = function(p27: table, p28: vector, p29: number) -- Line: 120, Name: Step
                local v30 = p27.freq * 2 * 3.141592653589793;
                local vel = p27.vel;
                local v31 = p27.pos - p28;
                local math_exp_ret = math.exp(-v30 * p29);
                local v32 = (v31 * (1 + v30 * p29) + vel * p29) * math_exp_ret + p28;
                p27.pos = v32;
                p27.vel = (vel - v31 * (v30 * v30) * p29) * math_exp_ret;

                return v32;
            end
        },
        rotSpring = {
            pos = Vector3.new(0, 0, 0),
            vel = Vector3.new(0, 0, 0),
            freq = u26,

            Step = function(p33: table, p34: vector, p35: number) -- Line: 120, Name: Step
                local v36 = p33.freq * 2 * 3.141592653589793;
                local vel = p33.vel;
                local v37 = p33.pos - p34;
                local math_exp_ret = math.exp(-v36 * p35);
                local v38 = (v37 * (1 + v36 * p35) + vel * p35) * math_exp_ret + p34;
                p33.pos = v38;
                p33.vel = (vel - v37 * (v36 * v36) * p35) * math_exp_ret;

                return v38;
            end
        }
    };

    local function cframeToRotVec(p40) -- Line: 145
        local v41, v42 = p40:ToAxisAngle();

        return v42 ~= v42 and Vector3.new(0, 0, 0) or v41 * v42;
    end;

    local function rotVecToCFrame(p43: vector) -- Line: 151
        local Magnitude = p43.Magnitude;

        if Magnitude < 1e-6 then
            return CFrame.new();
        end;

        return CFrame.fromAxisAngle(p43 / Magnitude, Magnitude);
    end;

    function v39.Step(p44: table, p45, p46, p47: number) -- Line: 157
        -- upvalues: u26 (copy)
        if not p45 then
            p44.posSpring.pos = p46.Position;
            p44.posSpring.vel = Vector3.new(0, 0, 0);
            p44.rotVec = Vector3.new(0, 0, 0);
            p44.rotVel = Vector3.new(0, 0, 0);

            return p46;
        end;

        local v48 = p44.posSpring:Step(p46.Position, p47);
        local v49, v50 = p45:ToObjectSpace(p46):ToAxisAngle();
        local v51 = v50 ~= v50 and Vector3.new(0, 0, 0) or v49 * v50;
        local v52 = u26 * 2 * 3.141592653589793;
        local v53 = p44.rotVec - v51;
        local math_exp_ret = math.exp(-v52 * p47);
        local v54 = (v53 * (1 + v52 * p47) + p44.rotVel * p47) * math_exp_ret + v51;
        local v55 = (p44.rotVel - v53 * (v52 * v52) * p47) * math_exp_ret;
        p44.rotVec = v54;
        p44.rotVel = v55;
        local Magnitude = v54.Magnitude;
        local v56;

        if Magnitude < 1e-6 then
            v56 = CFrame.new();
        else
            v56 = CFrame.fromAxisAngle(v54 / Magnitude, Magnitude);
        end;

        local v57 = p45.Rotation * v56;

        return CFrame.new(v48) * v57;
    end;

    return v39;
end;

local u58 = nil;

function v1.FallEvent(p59) -- Line: 188
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), TweenService (copy), PlayTween (copy), Random_new_ret (copy), RunService (copy), dtwait (copy), MechCache (copy), Able (copy), script_vfx (copy), PlayMesh (copy)
    local Data = p59.Data;
    local u60 = setmetatable({}, u2);
    u60._maid = Maid.new();
    local u61 = false;

    local function Clean() -- Line: 195
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end;

    task.delay(5, function() -- Line: 202
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end);
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;

    local function FirstWind() -- Line: 209
        -- upvalues: u60 (copy), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (copy), RunService (ref)
        local u62 = {};
        task.spawn(function() -- Line: 213
            -- upvalues: u60 (ref), EFP (ref), TweenService (ref), PlayTween (ref), u62 (copy), Random_new_ret (ref), PrimaryPart (ref)
            local script_Wind = script.Wind;

            local function Wind() -- Line: 216
                -- upvalues: u60 (ref), script_Wind (copy), EFP (ref), TweenService (ref), PlayTween (ref), u62 (ref), Random_new_ret (ref), PrimaryPart (ref)
                local u63 = u60._maid:give(script_Wind:Clone());
                u63.Parent = EFP;
                u63:ScaleTo(0.3);
                local v64 = u60._maid:give(Instance.new("NumberValue"));
                v64.Value = 1;
                local u65 = u60._maid:give(Instance.new("NumberValue"));
                u65.Value = u63:GetScale();
                u60._maid:giveTask(u65.Changed:Connect(function() -- Line: 226
                    -- upvalues: u63 (copy), u65 (copy)
                    u63:ScaleTo(u65.Value);
                end));
                TweenService:Create(u65, TweenInfo.new(2.8, Enum.EasingStyle.Sine), {
                    Value = 3
                }):Play();
                local u66 = {};

                for _, descendant in ipairs(u63:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        u66[#u66 + 1] = descendant;
                    end;
                end;

                for _, v in ipairs(u66) do
                    local Transparency = v.Transparency;
                    v.Transparency = NumberSequence.new(1);
                    PlayTween(v, {
                        Time = 0.7,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = Transparency
                        }
                    });
                end;

                task.delay(0.7, function() -- Line: 246
                    -- upvalues: u66 (copy), PlayTween (ref), u62 (ref), u63 (copy)
                    for _, v in ipairs(u66) do
                        PlayTween(v, {
                            Time = 0.7,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v, 0.7);
                    end;

                    task.wait(1);
                    u62[u63] = nil;
                end);
                local v67 = Random_new_ret:NextNumber(0, 360);
                u63:PivotTo(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(v67), 0) * CFrame.new(0, -20, 0) * CFrame.Angles(1.5707963267948966, 0, 0), v64.Value);
                u62[u63] = {
                    Angle = v67,
                    Strength = v64,
                    Beams = u66
                };
            end;

            for i = 1, 5 do
                Wind();
                task.wait(0.2);
                local _ = i;
            end;
        end);
        local u68 = u60._maid:give(Instance.new("NumberValue"));
        u68.Value = 0.1;
        TweenService:Create(u68, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = 2
        }):Play();
        u60._maid:giveTask(u68.Changed:Connect(function() -- Line: 270
            -- upvalues: u62 (copy), u68 (copy)
            for _, v in pairs(u62) do
                if v.Beams then
                    for _, v2 in ipairs(v.Beams) do
                        local Attribute = v2:GetAttribute("ogs");

                        if not Attribute then
                            Attribute = v2.TextureSpeed;
                            v2:SetAttribute("ogs", Attribute);
                        end;

                        v2.TextureSpeed = Attribute * u68.Value;
                    end;
                end;
            end;
        end));
        task.spawn(function() -- Line: 286
            -- upvalues: u62 (copy), PrimaryPart (ref), RunService (ref)
            local v69 = tick();

            while tick() - v69 < 4 do
                for i, v in pairs(u62) do
                    if i.Parent then
                        local Angle = v.Angle;
                        local Strength = v.Strength;
                        i:PivotTo(i:GetPivot():Lerp(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(Angle), 0) * CFrame.new(0, -20, 0) * CFrame.Angles(1.5707963267948966, 0, 0), Strength.Value));
                    end;
                end;

                RunService.RenderStepped:Wait();
            end;
        end);
    end;

    local function SecondWind() -- Line: 301
        -- upvalues: u60 (copy), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (copy), dtwait (ref)
        task.spawn(function() -- Line: 302
            -- upvalues: u60 (ref), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (ref), dtwait (ref)
            local script_Wind2 = script.Wind2;

            local function v80() -- Line: 305
                -- upvalues: u60 (ref), script_Wind2 (copy), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (ref), dtwait (ref)
                local u70 = u60._maid:give(script_Wind2:Clone());
                u70.Parent = EFP;
                u70:ScaleTo(0.3);
                local u71 = u60._maid:give(Instance.new("NumberValue"));
                u71.Value = 1;
                TweenService:Create(u71, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                    Value = 0
                }):Play();
                local u72 = u60._maid:give(Instance.new("NumberValue"));
                u72.Value = u70:GetScale();
                u60._maid:giveTask(u72.Changed:Connect(function() -- Line: 316
                    -- upvalues: u70 (copy), u72 (copy)
                    u70:ScaleTo(u72.Value);
                end));
                TweenService:Create(u72, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                    Value = 3
                }):Play();
                local u73 = {};
                local v74 = {};

                for _, descendant in ipairs(u70:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        u73[#u73 + 1] = descendant;
                    elseif descendant:isA("Attachment") and descendant.Name == "2" then
                        v74[#v74 + 1] = descendant;
                    end;
                end;

                for _, v in ipairs(u73) do
                    local Transparency = v.Transparency;
                    v.Transparency = NumberSequence.new(1);
                    PlayTween(v, {
                        Time = 0.2,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = Transparency
                        }
                    });
                    v.TextureSpeed = v.TextureSpeed * 2;
                    TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        TextureSpeed = 0.1
                    }):Play();
                end;

                task.delay(0.2, function() -- Line: 343
                    -- upvalues: u73 (copy), PlayTween (ref)
                    for _, v in ipairs(u73) do
                        PlayTween(v, {
                            Time = 0.2,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v, 0.2);
                    end;
                end);
                local u75 = Random_new_ret:NextNumber(0, 360);
                u70:PivotTo(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(u75), 0) * CFrame.new(0, -20, 0) * CFrame.Angles(1.5707963267948966, 0, 0), u71.Value);
                local u76 = u60._maid:give(Instance.new("Part"));
                u76.Anchored = true;
                u76.CanCollide = false;
                u76.Transparency = 1;
                u76.CFrame = u70:GetPivot();
                u76.Parent = u70;

                for _, v in ipairs(v74) do
                    local WorldCFrame = v.WorldCFrame;
                    v.Parent = u76;
                    v.WorldCFrame = WorldCFrame;
                end;

                local CFrame2 = u76.CFrame;
                local u77 = u60._maid:give(Instance.new("NumberValue"));
                u77.Value = 1;
                task.spawn(function() -- Line: 370
                    -- upvalues: u70 (copy), PrimaryPart (ref), u75 (copy), u72 (copy), u71 (copy), u76 (copy), CFrame2 (copy), u77 (copy), dtwait (ref)
                    local v78 = tick();

                    while tick() - v78 < 0.6000000000000001 do
                        local v79 = 0;
                        u70:PivotTo(u70:GetPivot():Lerp(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(u75), 0) * CFrame.new(0, -40 * u72.Value, 0) * CFrame.Angles(1.5707963267948966, 0, 0), u71.Value));
                        u76.CFrame = CFrame2 * CFrame.new(0, -v79, 0);
                        local _ = v79 + u77.Value;
                        dtwait(0.01);
                    end;
                end);
            end;

            for i = 1, 15 do
                v80();
                task.wait(0.1);
                local _ = i;
            end;
        end);
    end;

    task.wait(0.3);
    FirstWind();
    task.spawn(function() -- Line: 302
        -- upvalues: u60 (copy), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (copy), dtwait (ref)
        local script_Wind2 = script.Wind2;

        local function v91() -- Line: 305
            -- upvalues: u60 (ref), script_Wind2 (copy), EFP (ref), TweenService (ref), PlayTween (ref), Random_new_ret (ref), PrimaryPart (ref), dtwait (ref)
            local u81 = u60._maid:give(script_Wind2:Clone());
            u81.Parent = EFP;
            u81:ScaleTo(0.3);
            local u82 = u60._maid:give(Instance.new("NumberValue"));
            u82.Value = 1;
            TweenService:Create(u82, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Value = 0
            }):Play();
            local u83 = u60._maid:give(Instance.new("NumberValue"));
            u83.Value = u81:GetScale();
            u60._maid:giveTask(u83.Changed:Connect(function() -- Line: 316
                -- upvalues: u81 (copy), u83 (copy)
                u81:ScaleTo(u83.Value);
            end));
            TweenService:Create(u83, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                Value = 3
            }):Play();
            local u84 = {};
            local v85 = {};

            for _, descendant in ipairs(u81:GetDescendants()) do
                if descendant:IsA("Beam") then
                    u84[#u84 + 1] = descendant;
                elseif descendant:isA("Attachment") and descendant.Name == "2" then
                    v85[#v85 + 1] = descendant;
                end;
            end;

            for _, v in ipairs(u84) do
                local Transparency = v.Transparency;
                v.Transparency = NumberSequence.new(1);
                PlayTween(v, {
                    Time = 0.2,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
                v.TextureSpeed = v.TextureSpeed * 2;
                TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    TextureSpeed = 0.1
                }):Play();
            end;

            task.delay(0.2, function() -- Line: 343
                -- upvalues: u84 (copy), PlayTween (ref)
                for _, v in ipairs(u84) do
                    PlayTween(v, {
                        Time = 0.2,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(v, 0.2);
                end;
            end);
            local u86 = Random_new_ret:NextNumber(0, 360);
            u81:PivotTo(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(u86), 0) * CFrame.new(0, -20, 0) * CFrame.Angles(1.5707963267948966, 0, 0), u82.Value);
            local u87 = u60._maid:give(Instance.new("Part"));
            u87.Anchored = true;
            u87.CanCollide = false;
            u87.Transparency = 1;
            u87.CFrame = u81:GetPivot();
            u87.Parent = u81;

            for _, v in ipairs(v85) do
                local WorldCFrame = v.WorldCFrame;
                v.Parent = u87;
                v.WorldCFrame = WorldCFrame;
            end;

            local CFrame2 = u87.CFrame;
            local u88 = u60._maid:give(Instance.new("NumberValue"));
            u88.Value = 1;
            task.spawn(function() -- Line: 370
                -- upvalues: u81 (copy), PrimaryPart (ref), u86 (copy), u83 (copy), u82 (copy), u87 (copy), CFrame2 (copy), u88 (copy), dtwait (ref)
                local v89 = tick();

                while tick() - v89 < 0.6000000000000001 do
                    local v90 = 0;
                    u81:PivotTo(u81:GetPivot():Lerp(PrimaryPart.CFrame * CFrame.Angles(0, math.rad(u86), 0) * CFrame.new(0, -40 * u83.Value, 0) * CFrame.Angles(1.5707963267948966, 0, 0), u82.Value));
                    u87.CFrame = CFrame2 * CFrame.new(0, -v90, 0);
                    local _ = v90 + u88.Value;
                    dtwait(0.01);
                end;
            end);
        end;

        for i = 1, 15 do
            v91();
            task.wait(0.1);
            local _ = i;
        end;
    end);
    (function() -- Line: 393, Name: Trails
        -- upvalues: Char (copy), MechCache (ref), u60 (copy), PlayTween (ref)
        local _ = Char.Mech;
        local v92 = MechCache.Get(Char);
        local u93 = {};

        for _, child in ipairs(script.vfx.Trails:GetChildren()) do
            local v94 = v92[child.Name];

            if v94 then
                local v95 = u60._maid:give(child:Clone());
                game.Debris:AddItem(v95, 8);

                for _, child2 in ipairs(v95:GetChildren()) do
                    child2.Parent = v94;
                    task.delay(8, function() -- Line: 406
                        -- upvalues: child2 (copy)
                        if child2 and child2.Parent then
                            child2:Destroy();
                        end;
                    end);
                    u93[#u93 + 1] = child2;
                end;
            end;
        end;

        task.delay(2, function() -- Line: 417
            -- upvalues: u93 (copy), PlayTween (ref)
            for _, v in ipairs(u93) do
                if v:IsA("Trail") then
                    PlayTween(v, {
                        Time = 1,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(v, 1);
                end;
            end;
        end);
    end)();
    (function() -- Line: 429, Name: Center
        -- upvalues: u60 (copy), EFP (ref), Able (ref), TweenService (ref), script_vfx (ref), PrimaryPart (copy), Random_new_ret (ref), RunService (ref), dtwait (ref), PlayMesh (ref)
        local u96 = u60._maid:give(script.vfx.Center:Clone());
        u96.Parent = EFP;
        Able({
            On = false,
            FX = u96
        });
        local u97 = u60._maid:give(Instance.new("NumberValue"));
        u60._maid:giveTask(u97.Changed:Connect(function() -- Line: 435
            -- upvalues: u96 (copy), u97 (copy)
            u96:ScaleTo(u97.Value);
        end));
        u97.Value = 0.5;
        task.delay(0.2, function() -- Line: 440
            -- upvalues: Able (ref), u96 (copy)
            Able({
                On = true,
                FX = u96
            });
        end);
        TweenService:Create(u97, TweenInfo.new(4, Enum.EasingStyle.Sine), {
            Value = 3
        }):Play();
        local u98 = u60._maid:give(script_vfx.SmallWind:Clone());
        u98.Transparency = 1;
        local u99 = u60._maid:give(script_vfx.Fortnite:Clone());
        u99.Transparency = 1;
        TweenService:Create(u99, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
            Color = Color3.new(0, 0.615686, 1)
        }):Play();
        local u100 = u60._maid:give(script_vfx.NewNight:Clone());
        u100.Transparency = 1;
        TweenService:Create(u100, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
            Color = Color3.new(0, 0.615686, 1)
        }):Play();
        u60._maid:give(script.vfx.Disperse:Clone()).Parent = EFP;
        task.delay(0.4, function() -- Line: 460
            -- upvalues: TweenService (ref), u98 (copy), u99 (copy), u100 (copy)
            TweenService:Create(u98, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Transparency = 0.85
            }):Play();
            TweenService:Create(u99, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play();
            task.wait(0.13);
            TweenService:Create(u100, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play();
        end);
        task.delay(1.6, function() -- Line: 467
            -- upvalues: Able (ref), u96 (copy), u98 (copy), u99 (copy), u100 (copy)
            Able({
                On = false,
                FX = u96
            });
            u98:Destroy();
            u99:Destroy();
            u100:Destroy();
        end);
        u98.Parent = EFP;
        u99.Parent = EFP;
        local Size = u98.Size;
        local Size2 = u99.Size;
        local u101 = u100.Size * 1.2;
        local u102 = u60._maid:give(Instance.new("NumberValue"));
        u102.Value = 0.1;
        TweenService:Create(u102, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = 1
        }):Play();
        local u103 = u60._maid:give(Instance.new("NumberValue"));
        u103.Value = 0.5;
        TweenService:Create(u103, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = 2
        }):Play();
        task.spawn(function() -- Line: 491
            -- upvalues: u96 (copy), PrimaryPart (ref), u98 (copy), Random_new_ret (ref), Size (copy), u99 (copy), Size2 (copy), u102 (copy), u100 (copy), u101 (copy), u103 (copy), RunService (ref)
            local v104 = tick();

            while tick() - v104 < 2.2 do
                u96:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -10, 0));

                if u98 and u98.Parent then
                    local v105 = PrimaryPart.CFrame * CFrame.new(0, -10, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v106 = Random_new_ret:NextNumber(0, 360);
                    u98:PivotTo(v105 * CFrame_Angles(0, math.rad(v106), 0));
                    u98.Size = Size * Random_new_ret:NextNumber(0.8, 2) * 1.5;
                end;

                if u99 and u99.Parent then
                    local v107 = PrimaryPart.CFrame * CFrame.new(0, -4, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v108 = Random_new_ret:NextNumber(0, 360);
                    u99:PivotTo(v107 * CFrame_Angles(0, math.rad(v108), 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                    u99.Size = Size2 * Random_new_ret:NextNumber(0.8, 2) * u102.Value;
                end;

                if u100 and u100.Parent then
                    local v109 = PrimaryPart.CFrame * CFrame.new(0, 20, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v110 = Random_new_ret:NextNumber(0, 360);
                    u100:PivotTo(v109 * CFrame_Angles(0, math.rad(v110), 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                    u100.Size = u101 * Random_new_ret:NextNumber(0.8, 2) * u103.Value;
                end;

                RunService.RenderStepped:Wait();
            end;
        end);
        task.wait(0.3);
        task.spawn(function() -- Line: 517
            -- upvalues: u60 (ref), TweenService (ref), PrimaryPart (ref), dtwait (ref), EFP (ref), Able (ref)
            tick();
            local u111 = u60._maid:give(Instance.new("IntValue"));
            u111.Value = 10;
            TweenService:Create(u111, TweenInfo.new(2, Enum.EasingStyle.Quad), {
                Value = 1
            }):Play();
            local v112 = u60._maid:give(Instance.new("NumberValue"));
            v112.Value = 5;
            TweenService:Create(v112, TweenInfo.new(2, Enum.EasingStyle.Quad), {
                Value = 30
            }):Play();
            local u113 = u60._maid:give(Instance.new("NumberValue"));
            u113.Value = 115;
            local v114 = u60._maid:give(Instance.new("Model"));
            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.fromRGB(153, 245, 255);
            Highlight.OutlineTransparency = 1;
            Highlight.FillTransparency = -10;
            Highlight.Parent = v114;
            v114.Name = "Lightnings";
            v114.Parent = game.Workspace.Thrown;
            local u115 = u60._maid:give(Instance.new("PointLight"));
            u115.Brightness = 10;
            u115.Range = 0;
            u115.Color = Color3.new(0.333333, 0.635294, 1);
            u115.Shadows = false;
            TweenService:Create(u115, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Range = 20
            }):Play();
            u115.Parent = PrimaryPart;
            task.delay(1.3, function() -- Line: 552
                -- upvalues: u115 (copy)
                u115:Destroy();
            end);
            task.delay(1.5, function() -- Line: 556
                -- upvalues: u113 (copy), TweenService (ref), dtwait (ref), u111 (copy)
                u113.Value = 100;
                TweenService:Create(u113, TweenInfo.new(1, Enum.EasingStyle.Quad), {
                    Value = 260
                }):Play();
                dtwait(0.4);
                TweenService:Create(u111, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 30
                }):Play();
            end);
            local u116 = u60._maid:give(script.vfx.Disperse:Clone());
            u116.Parent = EFP;
            Able({
                On = false,
                FX = u116
            });
            task.delay(0.1, function() -- Line: 567
                -- upvalues: Able (ref), u116 (copy)
                Able({
                    On = true,
                    FX = u116
                });
                task.wait(0.6);
                Able({
                    On = false,
                    FX = u116
                });
            end);
        end);

        for i = 1, 8 do
            local v117 = script_vfx.Ring:Clone();
            v117:ScaleTo(v117:GetScale() + i / 10);
            PlayMesh({
                T = 0.8,
                Model = v117,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -30, 0) * CFrame.Angles(0, 0, 0),
                Info = TweenInfo.new(1 / i, Enum.EasingStyle.Sine)
            });

            if i > 2 then
                local v118 = script_vfx.Wind:Clone();
                v118:ScaleTo(v118:GetScale() + i / 10);
                PlayMesh({
                    T = 0.8,
                    Model = v118,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -60, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                    Info = TweenInfo.new(1 / i, Enum.EasingStyle.Sine)
                });
            end;

            task.wait(0.15);
            local _ = i;
        end;
    end)();
end;

function v1.FirstEvent(p119) -- Line: 597
    -- upvalues: u2 (copy), Maid (copy), RaiseZIndex (copy), MechCache (copy), TweenService (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), EFP (copy), PlayTween (copy), RunService (copy), Random_new_ret (copy), PlayMesh (copy), dtwait (copy)
    local Char = p119.Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local Mech = Char.Mech;
    local PrimaryPart2 = Mech.PrimaryPart;
    local u120 = setmetatable({}, u2);
    u120._maid = Maid.new();
    local u121 = false;

    local function _() -- Line: 611
        -- upvalues: u121 (ref), u120 (copy)
        if not u121 then
            u121 = true;
            u120._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 618
        -- upvalues: u121 (ref), u120 (copy)
        if not u121 then
            u121 = true;
            u120._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 622, Name: FirstEvent
        -- upvalues: u120 (copy), RaiseZIndex (ref), MechCache (ref), PrimaryPart2 (copy), TweenService (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), Able (ref), EFP (ref), Mech (ref), PlayTween (ref), RunService (ref), Random_new_ret (ref), PlayMesh (ref), PrimaryPart (copy), dtwait (ref), u121 (ref)
        local script_mrcoolfx = script.mrcoolfx;
        task.wait(0.3);
        local u122 = {};
        local u123 = u120._maid:give(script_mrcoolfx.Booster3:Clone());
        RaiseZIndex({
            Count = 10,
            FX = u123
        });
        local u124 = u120._maid:give(script_mrcoolfx.Booster:Clone());
        local u125 = u120._maid:give(script_mrcoolfx.Booster:Clone());
        u122[#u122 + 1] = u124;
        u122[#u122 + 1] = u123;
        local Waist = MechCache.Get(PrimaryPart2).Waist;
        local u126 = {};

        local function getEmitters(p127) -- Line: 669
            -- upvalues: u126 (copy)
            local v128 = u126[p127];

            if v128 then
                return v128;
            end;

            local v129 = {};

            for _, descendant in ipairs(p127:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    v129[#v129 + 1] = descendant;
                end;
            end;

            u126[p127] = v129;

            return v129;
        end;

        local u130 = {};
        local u131 = u120._maid:give(Instance.new("NumberValue"));
        local u132 = u120._maid:give(Instance.new("NumberValue"));
        u120._maid:giveTask(u132.Changed:Connect(function() -- Line: 685
            -- upvalues: u122 (copy), u132 (copy)
            for _, v in ipairs(u122) do
                if v.Name == "Wind" then
                    v:ScaleTo(u132.Value * 0.7);
                else
                    v:ScaleTo(u132.Value);
                end;
            end;
        end));
        u120._maid:giveTask(u131.Changed:Connect(function() -- Line: 694
            -- upvalues: u131 (copy), u122 (copy), getEmitters (copy), u130 (copy)
            local Value = u131.Value;

            for _, v in ipairs(u122) do
                local v133 = getEmitters(v);

                for _, v2 in ipairs(v133) do
                    local v134 = u130[v2];

                    if not v134 then
                        v134 = {
                            Speed = v2.Speed,
                            Lifetime = v2.Lifetime,
                            Rate = v2.Rate
                        };
                        u130[v2] = v134;
                    end;

                    local Speed = v134.Speed;
                    local Lifetime = v134.Lifetime;
                    v2.Speed = NumberRange.new(Speed.Min * Value, Speed.Max * Value);
                    v2.Lifetime = NumberRange.new(Lifetime.Min / Value, Lifetime.Max / Value);
                    v2.Rate = v134.Rate * Value;
                end;
            end;
        end));
        u131.Value = 1.5;
        u132.Value = 0.75;
        TweenService:Create(u132, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Value = 1.2000000000000002
        }):Play();
        local u135 = u120._maid:give(Instance.new("PointLight"));
        u135.Brightness = 1;
        u135.Color = Color3.new(1, 0.501961, 0);
        u135.Shadows = false;
        TweenService:Create(u135, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Range = 20
        }):Play();
        u135.Parent = Waist;
        game.Debris:AddItem(u135, 3);
        local Freeze = game.Players.LocalPlayer.Character:FindFirstChild("Freeze");
        local u136 = Freeze and Freeze:GetAttribute("photondive") and true or nil;
        task.delay(0.1, function() -- Line: 731
            -- upvalues: u136 (ref)
            if u136 then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 4,
                    Last = 2
                });
            end;
        end);
        task.delay(0.35, function() -- Line: 737
            -- upvalues: u136 (ref), TweenService (ref), u135 (copy), PrimaryPart2 (ref), QuickFX (ref), script_mrcoolfx (copy), u120 (ref), LifeScale (ref), PlayAttachment (ref), Able (ref)
            if u136 then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 8,
                    Last = 2
                });
            end;

            TweenService:Create(u135, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                Range = 50,
                Brightness = 5
            }):Play();
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
            local v137 = game.Workspace:Raycast(PrimaryPart2.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret);

            if not v137 then
                return;
            end;

            local _, v138, _ = PrimaryPart2.CFrame:ToOrientation();
            local v139 = QuickFX({
                FX = script_mrcoolfx.Burn,
                Maid = u120._maid,
                Anchor = CFrame.new(v137.Position) * CFrame.new(0, 7.5, 0) * CFrame.Angles(0, v138, 0)
            });
            v139:ScaleTo(v139:GetScale() * 1.5);
            LifeScale({
                Scale = 1,
                FX = v139
            });
            PlayAttachment(v139);
            local u140 = QuickFX({
                FX = script_mrcoolfx.Smoke,
                Maid = u120._maid,
                Anchor = CFrame.new(v137.Position) * CFrame.new(0, 0.75, 10) * CFrame.Angles(0, 1.5707963267948966 + v138, 0)
            });
            u140:ScaleTo(u140:GetScale() * 1.5);
            LifeScale({
                Scale = 1,
                FX = u140
            });
            local u141 = u120._maid:give(Instance.new("NumberValue"));
            u120._maid:giveTask(u141.Changed:Connect(function() -- Line: 762
                -- upvalues: u140 (copy), u141 (copy)
                u140:ScaleTo(u141.Value);
            end));
            u141.Value = 1.5;
            TweenService:Create(u141, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 3
            }):Play();
            task.delay(0.4, function() -- Line: 769
                -- upvalues: u140 (copy), TweenService (ref)
                local v142 = {};

                for _, descendant in ipairs(u140:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant.Name ~= "smog2" then
                        v142[#v142 + 1] = descendant;
                    end;
                end;

                for _, v in ipairs(v142) do
                    TweenService:Create(v, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 0.05
                    }):Play();
                end;
            end);
            task.delay(0.6, function() -- Line: 782
                -- upvalues: Able (ref), u140 (copy), PlayAttachment (ref), TweenService (ref), u141 (copy)
                Able({
                    On = false,
                    FX = u140
                });
                PlayAttachment(u140);
                task.wait(0.3);
                TweenService:Create(u141, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                    Value = 6
                }):Play();
            end);
            task.wait(0.05);
            TweenService:Create(u135, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Range = 33
            }):Play();
            TweenService:Create(u135, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Brightness = 1
            }):Play();
            task.wait(1);
            TweenService:Create(u135, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Brightness = 0
            }):Play();
        end);
        task.delay(0.4, function() -- Line: 833
            -- upvalues: TweenService (ref), u132 (copy), u131 (copy)
            TweenService:Create(u132, TweenInfo.new(0.05, Enum.EasingStyle.Bounce), {
                Value = 4.5
            }):Play();
            task.wait(0.1);
            TweenService:Create(u132, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                Value = 1.5
            }):Play();
            TweenService:Create(u131, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                Value = 2.25
            }):Play();
        end);
        Able({
            On = false,
            FX = u124
        });
        Able({
            On = false,
            FX = u125
        });
        local u143 = u120._maid:give(Instance.new("NumberValue"));
        u143.Value = 1;
        local u144 = nil;
        local u145 = nil;
        local u146 = u120._maid:give(Instance.new("NumberValue"));
        u146.Value = 0.4;
        task.delay(1, function() -- Line: 851
            -- upvalues: PrimaryPart2 (ref), QuickFX (ref), script_mrcoolfx (copy), u120 (ref), Able (ref), u124 (copy), u123 (copy), LifeScale (ref), PlayAttachment (ref), u144 (ref), EFP (ref), u145 (ref), TweenService (ref), u146 (copy), Mech (ref), MechCache (ref), PlayTween (ref), RunService (ref), Random_new_ret (ref), getEmitters (copy), u132 (copy), u125 (copy), u143 (copy), u122 (copy)
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
            local u147 = game.Workspace:Raycast(PrimaryPart2.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

            if not u147 then
                return;
            end;

            local u148 = QuickFX({
                FX = script_mrcoolfx.Round,
                Maid = u120._maid,
                Anchor = CFrame.new(u147.Position)
            });
            u148:ScaleTo(4.5);
            Able({
                On = false,
                FX = u148
            });
            Able({
                On = true,
                FX = u124
            });
            task.delay(0.2, function() -- Line: 864
                -- upvalues: Able (ref), u123 (ref), QuickFX (ref), script_mrcoolfx (ref), u120 (ref), u147 (copy), LifeScale (ref), PlayAttachment (ref), u148 (copy), u144 (ref), EFP (ref), u145 (ref), TweenService (ref), u146 (ref), Mech (ref), MechCache (ref), PlayTween (ref), RunService (ref), PrimaryPart2 (ref), Random_new_ret (ref)
                Able({
                    On = false,
                    FX = u123
                });
                local v149 = QuickFX({
                    FX = script_mrcoolfx.Jump,
                    Maid = u120._maid,
                    Anchor = CFrame.new(u147.Position) * CFrame.new(0, 10, 0) * CFrame.Angles(0, 0, 0)
                });
                LifeScale({
                    Scale = 4,
                    FX = v149
                });
                v149:ScaleTo(v149:GetScale() * 1.5);
                PlayAttachment(v149);
                Able({
                    On = true,
                    FX = u148
                });
                u144 = u120._maid:give(script.vfx.ok:Clone());
                u144:ScaleTo(1.3);
                u144.Parent = EFP;
                u145 = u120._maid:give(script.vfx.Temporary:Clone());
                u145.Parent = EFP;
                TweenService:Create(u146, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    Value = 2
                }):Play();
                task.delay(0.4, function() -- Line: 883
                    -- upvalues: u145 (ref), TweenService (ref)
                    for _, descendant in ipairs(u145:GetDescendants()) do
                        if descendant:IsA("Decal") then
                            if descendant.Name == "RED1" then
                                TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            else
                                TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;
                end);
                u120._maid:give(script.vfx.umokiguess:Clone()).Parent = EFP;

                local function Clouds() -- Line: 912
                    -- upvalues: TweenService (ref)
                    local v150 = { "Color", "Density", "Cover" };
                    local Clouds = game.Workspace.Terrain.Clouds;
                    local u151 = {};

                    for _, v in ipairs(v150) do
                        u151[v] = Clouds[v];
                    end;

                    local v152 = {};

                    for _, v in ipairs(v150) do
                        v152[v] = script.Clouds[v];
                    end;

                    TweenService:Create(Clouds, TweenInfo.new(3, Enum.EasingStyle.Sine), v152):Play();
                    task.delay(4, function() -- Line: 924
                        -- upvalues: TweenService (ref), Clouds (copy), u151 (copy)
                        TweenService:Create(Clouds, TweenInfo.new(8, Enum.EasingStyle.Sine), u151):Play();
                    end);
                end;

                (function() -- Line: 931, Name: Trails
                    -- upvalues: Mech (ref), MechCache (ref), u120 (ref), PlayTween (ref)
                    local v153 = MechCache.Get(Mech);
                    local u154 = {};

                    for _, child in ipairs(script.vfx.Trails:GetChildren()) do
                        local v155 = v153[child.Name];

                        if v155 then
                            local u156 = u120._maid:give(child:Clone());
                            task.delay(10, function() -- Line: 940
                                -- upvalues: u156 (copy)
                                if u156 and u156.Parent then
                                    u156:Destroy();
                                end;
                            end);

                            for _, child2 in ipairs(u156:GetChildren()) do
                                child2.Parent = v155;
                                task.delay(10, function() -- Line: 947
                                    -- upvalues: child2 (copy)
                                    if child2 and child2.Parent then
                                        child2:Destroy();
                                    end;
                                end);
                                u154[#u154 + 1] = child2;
                            end;
                        end;
                    end;

                    task.delay(2, function() -- Line: 958
                        -- upvalues: u154 (copy), PlayTween (ref)
                        for _, v in ipairs(u154) do
                            if v:IsA("Trail") then
                                PlayTween(v, {
                                    Time = 1,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new(1)
                                    }
                                });
                                game.Debris:AddItem(v, 1);
                            end;
                        end;
                    end);
                end)();

                local function Boostersss() -- Line: 970
                    -- upvalues: u120 (ref), script_mrcoolfx (ref), EFP (ref), MechCache (ref), Mech (ref), RunService (ref), Able (ref), TweenService (ref)
                    local u157 = u120._maid:give(script_mrcoolfx.boosters:Clone());
                    u157.Parent = EFP;
                    local v158 = MechCache.Get(Mech);
                    local v159 = {
                        ["Foot.L"] = v158["Foot.L"],
                        ["Foot.R"] = v158["Foot.R"]
                    };

                    for _, child in ipairs(script_mrcoolfx.ats:GetChildren()) do
                        local u160 = u120._maid:give(child:Clone());
                        task.delay(10, function() -- Line: 982
                            -- upvalues: u160 (copy)
                            if u160 and u160.Parent then
                                u160:Destroy();
                            end;
                        end);
                        u160.Parent = v159[u160.Name];
                        u160.Name = "Attachment";
                    end;

                    local u161 = {};
                    local u162 = {};

                    for _, child in ipairs(u157:GetChildren()) do
                        local Attribute = child:GetAttribute("Bone");

                        if v159[Attribute] then
                            local Attribute2 = child:GetAttribute("Offset");
                            local v163 = string.match(string.lower(child.Name), "foot") ~= nil;
                            u161[#u161 + 1] = {
                                Booster = child,
                                Offset = Attribute2,
                                Bone = v159[Attribute],
                                IsFoot = v163
                            };
                            u162[#u162 + 1] = child;
                        end;
                    end;

                    task.spawn(function() -- Line: 1011
                        -- upvalues: u161 (copy), RunService (ref), u157 (copy)
                        local v164 = tick();
                        local CFrame_new_ret = CFrame.new(0, 0.13, 0);

                        while tick() - v164 < 4 do
                            for _, v in ipairs(u161) do
                                if v.IsFoot then
                                    v.Booster:PivotTo(v.Bone.Attachment.WorldCFrame * CFrame_new_ret * v.Offset:Inverse());
                                else
                                    v.Booster:PivotTo(v.Bone.Attachment.WorldCFrame * v.Offset:Inverse());
                                end;
                            end;

                            RunService.RenderStepped:Wait();
                        end;

                        u157:Destroy();
                    end);
                    local v165 = {
                        ["LowerLeg.L"] = v158["LowerLeg.L"],
                        ["LowerLeg.R"] = v158["LowerLeg.R"],
                        ["Jetpack.Main"] = v158["Jetpack.Main"]
                    };

                    for _, child in ipairs(script.BoosterFolder:GetChildren()) do
                        local v166 = v165[child.Name];

                        if v166 then
                            local v167 = u120._maid:give(child:Clone());
                            v167.Parent = v166;
                            game.Debris:AddItem(v167, 7);

                            for _, child2 in ipairs(v167:GetChildren()) do
                                if child2:IsA("ParticleEmitter") then
                                    child2.LockedToPart = true;
                                end;
                            end;

                            u162[#u162 + 1] = v167;
                        end;
                    end;

                    task.delay(3, function() -- Line: 1050
                        -- upvalues: u162 (copy), Able (ref), TweenService (ref)
                        for _, v in ipairs(u162) do
                            Able({
                                On = false,
                                FX = v
                            });

                            for _, descendant in ipairs(v:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = false;
                                elseif descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
                                    TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;
                        end;
                    end);
                end;

                if Mech == game.Players.LocalPlayer.Character then
                    shared.repfire({
                        Effect = "Camshake",
                        Intensity = 12,
                        Last = 3
                    });
                end;

                local v168 = u120._maid:give(Instance.new("Model"));
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = Color3.fromRGB(153, 245, 255);
                Highlight.OutlineTransparency = 1;
                Highlight.FillTransparency = -10;
                Highlight.Parent = v168;
                Color3.new(0.34902, 0.631373, 1);
                task.spawn(function() -- Line: 1104
                    -- upvalues: u145 (ref), PrimaryPart2 (ref), Random_new_ret (ref), u146 (ref), RunService (ref)
                    local v169 = tick();

                    while tick() - v169 < 4 do
                        if u145 and u145.Parent then
                            local v170 = PrimaryPart2.CFrame * CFrame.new(0, 2, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v171 = Random_new_ret:NextNumber(0, 360);
                            u145:PivotTo(v170 * CFrame_Angles(0, math.rad(v171), 0) * CFrame.Angles(0, 0, -1.5707963267948966));
                            u145:ScaleTo(u146.Value * 1.3);
                        end;

                        RunService.RenderStepped:Wait();
                    end;
                end);

                if Rocks then
                    for _, v in ipairs(Rocks) do
                        v.Material = Enum.Material.Neon;
                        v.Color = Color3.new(1, 0.203922, 0.00392157);
                        local v172 = Random_new_ret:NextNumber(1, 2) * 3;
                        TweenService:Create(v, TweenInfo.new(v172, Enum.EasingStyle.Sine), {
                            Color = Color3.new(0, 0, 0)
                        }):Play();
                        task.delay(v172, function() -- Line: 1121
                            -- upvalues: v (copy)
                            v.Material = Enum.Material.Slate;
                        end);
                    end;
                end;
            end);
            local v173 = getEmitters(u124);

            for _, v in ipairs(v173) do
                v.Rate = v.Rate * 2;
            end;

            TweenService:Create(u132, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                Value = 3
            }):Play();

            for _, v in ipairs(v173) do
                TweenService:Create(v, TweenInfo.new(0.9, Enum.EasingStyle.Sine), {
                    TimeScale = 0.08
                }):Play();
            end;

            task.delay(0.5, function() -- Line: 1140
                -- upvalues: getEmitters (ref), u148 (copy), TweenService (ref), Able (ref)
                local v174 = getEmitters(u148);

                for _, v in ipairs(v174) do
                    TweenService:Create(v, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 0.2
                    }):Play();
                end;

                task.wait(1);
                Able({
                    On = false,
                    FX = u148
                });
            end);
            task.delay(0.5, function() -- Line: 1150
                -- upvalues: Able (ref), u125 (ref)
                Able({
                    On = true,
                    FX = u125
                });
                u125:ScaleTo(1.5);
                task.wait(0.3);
                Able({
                    On = false,
                    FX = u125
                });
            end);
            local u175 = QuickFX({
                FX = script_mrcoolfx.Wind,
                Maid = u120._maid,
                Anchor = PrimaryPart2.CFrame
            });
            u175:ScaleTo(u175:GetScale() * 1.5);
            local u176 = {};
            local v177 = {};

            for _, descendant in ipairs(u175:GetDescendants()) do
                if descendant:IsA("Beam") then
                    u176[#u176 + 1] = descendant;
                elseif descendant:IsA("Attachment") and descendant.Name == "2" then
                    v177[#v177 + 1] = descendant;
                end;
            end;

            for _, v in ipairs(u176) do
                local Transparency = v.Transparency;
                v.Transparency = NumberSequence.new(1);
                PlayTween(v, {
                    Time = 0.7,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
            end;

            for _, v in ipairs(v177) do
                TweenService:Create(v, TweenInfo.new(5, Enum.EasingStyle.Sine), {
                    CFrame = v.CFrame * CFrame.new(-40, 0, -150)
                }):Play();
            end;

            task.delay(0.7, function() -- Line: 1180
                -- upvalues: TweenService (ref), u143 (ref), u176 (copy), PlayTween (ref), LifeScale (ref), u175 (copy), getEmitters (ref), Able (ref)
                TweenService:Create(u143, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                    Value = 0.05
                }):Play();

                for _, v in ipairs(u176) do
                    if v.Parent.Parent.Parent.Parent.Name == "Model" then
                        TweenService:Create(v, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                            TextureSpeed = 0.01
                        }):Play();
                        PlayTween(v, {
                            Time = 1,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v, 1);
                    else
                        TweenService:Create(v, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            TextureSpeed = 0.01
                        }):Play();
                        PlayTween(v, {
                            Time = 0.7,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v, 0.7);
                    end;
                end;

                task.wait(0.1);
                LifeScale({
                    Scale = 3,
                    FX = u175
                });
                local v178 = getEmitters(u175);

                for _, v in ipairs(v178) do
                    TweenService:Create(v, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 0.2
                    }):Play();
                end;

                task.wait(0.2);
                Able({
                    On = false,
                    FX = u175
                });
            end);
            u122[#u122 + 1] = u175;
            task.wait(1.05);
            Able({
                On = false,
                FX = u124
            });
            Able({
                On = false,
                FX = u144
            });
        end);
        task.spawn(function() -- Line: 1210
            -- upvalues: u123 (copy), Waist (copy), u124 (copy), u132 (copy), u125 (copy), u122 (copy), u143 (copy), u144 (ref), PrimaryPart2 (ref), u120 (ref), PlayMesh (ref), PrimaryPart (ref), dtwait (ref), u121 (ref)
            local v179 = tick();
            local v180 = 0;
            local v181 = 0;

            while tick() - v179 < 4 do
                v180 = v180 + 1;
                u123:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                u124:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u132.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                u125:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u132.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));

                for _, v in ipairs(u122) do
                    if v.Name == "Wind" then
                        v:PivotTo(v:GetPivot():Lerp(Waist.Parent.WorldCFrame * CFrame.new(-4, -7 * u132.Value, 0) * CFrame.Angles(-1.5707963267948966, 0, 0), u143.Value));
                    end;
                end;

                if u144 and u144.Parent then
                    u144:PivotTo(PrimaryPart2.CFrame * CFrame.new(0, 20, 0));
                end;

                if v180 % 25 == 0 and (tick() - v179 < 2 and tick() - v179 > 1.2) then
                    v181 = v181 + 1;
                    local v182 = u120._maid:give(script.vfx.Balls:Clone());
                    v182:ScaleTo(2);
                    PlayMesh({
                        Model = v182,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -40, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                        Info = TweenInfo.new(v181 * 0.3, Enum.EasingStyle.Sine)
                    });
                end;

                dtwait(0.02);
            end;

            task.wait(6);

            if not u121 then
                u121 = true;
                u120._maid:doCleaning();
            end;
        end);
        u123.Parent = EFP;
        u124.Parent = EFP;
        u125.Parent = EFP;
    end);
    wait(10);

    if not u121 then
        u121 = true;
        u120._maid:doCleaning();
    end;
end;

function v1.SwordEvent(p183) -- Line: 1260
    -- upvalues: u2 (copy), Maid (copy), u58 (ref), MechCache (copy), RunService (copy), Random_new_ret (copy), TweenService (copy), EFP (copy), Able (copy), SpringCFrame (copy), PlayTween (copy), LifeScale (copy), QuickFX (copy), PlayAttachment (copy)
    local Char = p183.Data.Char;
    local _ = Char.PrimaryPart;
    local Mech = Char.Mech;
    local PrimaryPart = Mech.PrimaryPart;
    local u184 = setmetatable({}, u2);
    u184._maid = Maid.new();
    local u185 = false;

    local function _() -- Line: 1274
        -- upvalues: u185 (ref), u184 (copy)
        if not u185 then
            u185 = true;
            u184._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1281
        -- upvalues: u185 (ref), u184 (copy)
        if not u185 then
            u185 = true;
            u184._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1285, Name: SwordEvent
        -- upvalues: u58 (ref), Mech (ref), MechCache (ref), PrimaryPart (copy), RunService (ref), Random_new_ret (ref), u184 (copy), TweenService (ref), EFP (ref), Able (ref), SpringCFrame (ref), PlayTween (ref), LifeScale (ref), QuickFX (ref), PlayAttachment (ref)
        if u58 then
            return;
        end;

        if not u58 then
            u58 = true;
            task.delay(6, function() -- Line: 1290
                -- upvalues: u58 (ref)
                u58 = nil;
            end);
        end;

        local script_mrcoolfx = script.mrcoolfx;
        local GroupValue = Mech:FindFirstChild("GroupValue");
        local u186 = 0;
        local u187 = nil;
        local v188 = MechCache.Get(PrimaryPart);
        local u189 = v188["Middle.Finger.002.L"];
        local u190 = v188["Middle.Finger.002.R"];
        local u191 = {};
        local u192 = nil;

        local function ensureHandThingConn() -- Line: 1311
            -- upvalues: u192 (ref), RunService (ref), u191 (copy), Random_new_ret (ref), u189 (copy), u190 (copy), u184 (ref)
            if u192 then
                return;
            end;

            u192 = RunService.Heartbeat:Connect(function(p193) -- Line: 1313
                -- upvalues: u191 (ref), Random_new_ret (ref), u189 (ref), u190 (ref), u192 (ref)
                local v194 = tick();

                for i, _ in pairs(u191) do
                    if v194 - i.start >= 4 then
                        u191[i] = nil;
                    else
                        i.frameCount = i.frameCount + 1;

                        if i.frameCount % 4 == 0 then
                            i.widthScale = Random_new_ret:NextNumber(0.5, 5);

                            if v194 - i.start > 0.75 then
                                i.lengthScale = Random_new_ret:NextNumber(0.8, 1);
                            else
                                i.lengthScale = Random_new_ret:NextNumber(0.01, 1);
                            end;
                        end;

                        i.thisspin = i.thisspin + i.spinValue.Value;
                        local Magnitude = (u189.WorldCFrame.Position - u190.WorldCFrame.Position).Magnitude;
                        local v195 = CFrame.new(u189.WorldCFrame.Position, u190.WorldCFrame.Position) * CFrame.new(0, 0, -Magnitude / 2);
                        i.part.CFrame = v195;
                        i.part.Size = Vector3.new(1 * i.widthScale, 1 * i.widthScale, Magnitude * i.lengthScale) * i.scaleValue.Value;
                        local v196 = i;

                        for i2, v in pairs(i.parts) do
                            local v197 = v196.part.CFrame * CFrame.Angles(0, v.Angle, 0) * CFrame.Angles(0, math.rad(v196.thisspin), 0) * CFrame.new(0, 0, v.radius.Value);
                            v.CF = v.Spring:Step(v.CF, v197, p193);
                            i2:PivotTo(v.CF);
                        end;
                    end;
                end;

                if not next(u191) then
                    u192:Disconnect();
                    u192 = nil;
                end;
            end);
            u184._maid:giveTask(function() -- Line: 1355
                -- upvalues: u192 (ref)
                if u192 then
                    u192:Disconnect();
                    u192 = nil;
                end;
            end);
        end;

        local function HandThing() -- Line: 1363
            -- upvalues: u184 (ref), u187 (ref), u186 (ref), TweenService (ref), EFP (ref), Able (ref), SpringCFrame (ref), PlayTween (ref), u191 (copy), ensureHandThingConn (copy)
            local u198 = u184._maid:give(script.InsideBall:Clone());
            u198.Anchored = true;
            u198.CanCollide = false;
            u198.Material = Enum.Material.Neon;
            local v199 = u184._maid:give(Instance.new("Highlight"));
            v199.Parent = u198;
            v199.OutlineTransparency = 1;
            v199.DepthMode = Enum.HighlightDepthMode.Occluded;
            v199.FillTransparency = -10;
            u187 = u198;

            if u186 == 0 then
                u198.Color = Color3.fromRGB(80, 83, 255);
                TweenService:Create(u198, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Color = Color3.new(0, 0.615686, 1)
                }):Play();
                v199.FillColor = Color3.fromRGB(153, 245, 255);
            elseif u186 == 1 then
                u198.Color = Color3.fromRGB(255, 255, 255);
                TweenService:Create(u198, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Color = Color3.new(0.921569, 0.52549, 1)
                }):Play();
                v199.FillColor = Color3.fromRGB(255, 255, 255);
            elseif u186 == 2 then
                u198.Color = Color3.fromRGB(255, 255, 255);
                u198.Material = Enum.Material.Glass;
                u198.Transparency = 5;
                TweenService:Create(u198, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Color = Color3.new(0.921569, 0.52549, 1)
                }):Play();
                v199.FillColor = Color3.fromRGB(255, 255, 255);
                v199.FillTransparency = 1;
                v199.Parent = nil;
            end;

            u198.Parent = EFP;

            if u186 == 0 then
                for _, child in ipairs(script.vfx.stretch:GetChildren()) do
                    u184._maid:give(child:Clone()).Parent = u198;
                end;

                Able({
                    On = true,
                    FX = u198
                });
            end;

            local u200 = u184._maid:give(Instance.new("NumberValue"));

            if u186 == 0 then
                u200.Value = 1;
                TweenService:Create(u200, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                    Value = 2
                }):Play();
            elseif u186 == 1 then
                u200.Value = 0.5;
                TweenService:Create(u200, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                    Value = 1
                }):Play();
            elseif u186 == 2 then
                u200.Value = 1.1;
                TweenService:Create(u200, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                    Value = 2.1
                }):Play();
            end;

            task.delay(0.8, function() -- Line: 1416
                -- upvalues: Able (ref), u198 (copy), TweenService (ref), u200 (copy)
                Able({
                    On = false,
                    FX = u198
                });
                TweenService:Create(u200, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                    Value = 0.1
                }):Play();
                task.wait(0.1);
                u198.Transparency = 1;
            end);
            local u201 = {};
            task.spawn(function() -- Line: 1426
                -- upvalues: u186 (ref), u184 (ref), EFP (ref), TweenService (ref), u201 (copy), SpringCFrame (ref)
                if u186 == 0 then
                    local v202 = u184._maid:give(Instance.new("Model"));
                    v202.Parent = EFP;
                    local v203 = u184._maid:give(Instance.new("Highlight"));
                    v203.FillColor = Color3.new(0.447059, 0.34902, 1);
                    v203.FillTransparency = -3;
                    v203.DepthMode = Enum.HighlightDepthMode.Occluded;
                    v203.OutlineTransparency = 1;

                    for i = 1, 10 do
                        local v204 = u184._maid:give(script.trail:Clone());
                        local v205 = u184._maid:give(Instance.new("NumberValue"));
                        v205.Value = 21;
                        TweenService:Create(v205, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
                            Value = 11
                        }):Play();
                        u201[v204] = {
                            CF = nil,
                            Angle = 0.6283185307179586 * i,
                            Spring = SpringCFrame(8, 8),
                            radius = v205
                        };
                        v204.Parent = v202;
                        v204.Anchored = true;
                        v204.Size = Vector3.new(0, 0, 0);
                        TweenService:Create(v204, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(1, 1, 1)
                        }):Play();
                        task.wait(0.05);
                        local _ = i;
                    end;
                end;
            end);
            task.delay(1, function() -- Line: 1460
                -- upvalues: u201 (copy), TweenService (ref), PlayTween (ref)
                for i, _ in pairs(u201) do
                    TweenService:Create(i, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(0, 0, 0)
                    }):Play();

                    for _, descendant in ipairs(i:GetDescendants()) do
                        if descendant:IsA("Trail") then
                            PlayTween(descendant, {
                                Time = 0.5,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                        end;
                    end;

                    game.Debris:AddItem(i, 0.5);
                end;
            end);
            task.delay(0.5, function() -- Line: 1472
                -- upvalues: u201 (copy), TweenService (ref)
                for _, v in pairs(u201) do
                    TweenService:Create(v.radius, TweenInfo.new(1, Enum.EasingStyle.Back), {
                        Value = 0
                    }):Play();
                end;
            end);
            local v206 = u184._maid:give(Instance.new("NumberValue"));
            v206.Value = 5;
            TweenService:Create(v206, TweenInfo.new(4, Enum.EasingStyle.Back), {
                Value = 0
            }):Play();
            u191[{
                frameCount = 0,
                thisspin = 0,
                widthScale = 1,
                lengthScale = 1,
                part = u198,
                parts = u201,
                start = tick(),
                scaleValue = u200,
                spinValue = v206
            }] = true;
            ensureHandThingConn();
            u186 = u186 + 1;
        end;

        HandThing();
        HandThing();
        HandThing();
        task.wait(0.7);
        local u207 = u184._maid:give(script.vfx.Appear3:Clone());
        u207:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 9, -8));
        LifeScale({
            Scale = 0.3,
            FX = u207
        });

        for _, descendant in ipairs(u207:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.LockedToPart = true;
            end;
        end;

        u207.Parent = EFP;
        shared.vfx.emit(u207);
        PlayAttachment((QuickFX({
            FX = script.vfx.Connect,
            Maid = u184._maid,
            Anchor = PrimaryPart.CFrame
        })));
        local LocalPlayer = game.Players.LocalPlayer;
        local v208;

        if LocalPlayer:GetAttribute("S_FastMode") == true or LocalPlayer:GetAttribute("S_PotatoMode") == true then
            v208 = nil;
        else
            local v209 = u184._maid:give(Instance.new("Highlight"));
            v209.FillTransparency = -10;
            v209.DepthMode = Enum.HighlightDepthMode.Occluded;
            v209.OutlineTransparency = 1;
            v209.FillColor = Color3.fromRGB(156, 169, 255);
            local _ = Mech.Sword.Color;
            v209.Parent = Mech.Sword;
            TweenService:Create(v209, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                FillTransparency = 1
            }):Play();
            game.Debris:AddItem(v209, 1.1);
            v208 = u184._maid:give(script.vfx.Storm:Clone());
        end;

        local u210 = {};
        local v211 = u184._maid:give(script.vfx.S1:Clone());
        v211:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -30, 0));
        LifeScale({
            Scale = 1,
            FX = v211
        });
        v211.Parent = EFP;
        PlayAttachment(v211);
        local v212 = u184._maid:give(script.vfx.Blast:Clone());
        v212:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -30, 0));
        LifeScale({
            Scale = 1,
            FX = v212
        });
        v212.Parent = EFP;
        PlayAttachment(v212);
        local v213 = u184._maid:give(script.vfx.S1:Clone());
        v213:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 260, 0));
        v213:ScaleTo(70);
        LifeScale({
            Scale = 4,
            FX = v213
        });
        v213.Parent = EFP;
        PlayAttachment(v213);
        local v214 = u184._maid:give(script.vfx.GoAway:Clone());
        v214:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0));
        v214:ScaleTo(15);
        v214.Parent = EFP;
        local u215 = u184._maid:give(script.vfx.mybrainissocookedatthispoint3:Clone());
        u215:PivotTo(CFrame.new(u187.Position + Vector3.new(0, -50, 0)));
        u215:ScaleTo(7);
        u215.Parent = EFP;
        task.spawn(function() -- Line: 1585
            -- upvalues: u215 (copy)
            for _, descendant in ipairs(u215:GetDescendants()) do
                local Attribute = descendant:GetAttribute("EffectDuration");

                if Attribute then
                    descendant:SetAttribute("EffectDuration", NumberRange.new(Attribute.Min * 0.5, Attribute.Max * 0.5));
                end;
            end;

            shared.vfx.emit(u215);
        end);
        local v216 = u184._maid:give(script.vfx.Maybe:Clone());
        v216:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0));
        v216:ScaleTo(2);
        LifeScale({
            Scale = 0.5,
            FX = v216
        });
        PlayAttachment(v216);
        v216.Parent = EFP;
        local v217 = u184._maid:give(script.vfx.Pre:Clone());
        v217:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0));
        v217:ScaleTo(14);
        LifeScale({
            Scale = 1,
            FX = v217
        });
        PlayAttachment(v217);
        v217.Parent = EFP;
        local v218 = u184._maid:give(script.vfx.Sustain:Clone());
        v218:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0));
        v218:ScaleTo(5);
        PlayAttachment(v218);
        v218.Parent = EFP;
        local u219 = u184._maid:give(script.vfx.SkyBackground:Clone());
        u219:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 200, 0));
        Able({
            On = true,
            FX = u219
        });
        u219.Parent = EFP;
        task.delay(3, function() -- Line: 1630
            -- upvalues: Able (ref), u219 (copy)
            Able({
                On = false,
                FX = u219
            });
        end);

        if v208 then
            v208:PivotTo(PrimaryPart.CFrame * CFrame.Angles(0, 0, 1.5707963267948966));

            for _, descendant in ipairs(v208:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    u210[descendant] = {
                        Spin = Random_new_ret:NextNumber(0.1, 0.4)
                    };
                    local Mesh = descendant:FindFirstChild("Mesh");
                    local Decal = descendant:FindFirstChild("Decal");

                    if Mesh and Decal then
                        local Scale = Mesh.Scale;
                        Mesh.Scale = Mesh.Scale * 0.1;
                        TweenService:Create(Mesh, TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.9) * 6, Enum.EasingStyle.Sine), {
                            Scale = Scale
                        }):Play();
                        TweenService:Create(Decal, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                        local Color32 = Decal.Color3;
                        Decal.Color3 = Color3.fromRGB(8.823525, 19.90195, 25);
                        Decal.Color3 = Color3.fromRGB(200, 500, 2000);
                        TweenService:Create(Decal, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            Color3 = Color32
                        }):Play();
                    end;
                end;
            end;

            v208.Parent = EFP;
        end;

        local u220 = {};

        local function Test() -- Line: 1666
        end;

        if v208 then
            task.spawn(function() -- Line: 1710
                -- upvalues: u210 (copy), u207 (copy), PrimaryPart (ref), u220 (copy)
                local v221 = tick();

                while tick() - v221 < 4 do
                    for i, v in pairs(u210) do
                        i:PivotTo(i:GetPivot() * CFrame.Angles(math.rad(v.Spin), 0, 0));
                    end;

                    u207:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 2, -8));

                    for i, v in pairs(u220) do
                        i:PivotTo(i:GetPivot() * CFrame.Angles(0, math.rad(v.Spin), 0));
                    end;

                    task.wait(0.04);
                end;
            end);
        end;

        task.delay(0.05, function() -- Line: 1728
            -- upvalues: u207 (copy)
            for _, child in ipairs(u207.SwordAppear:GetChildren()) do
                if child.Name == "SUPER" or child.Name == "Xf2" then
                    child:Destroy();
                end;
            end;
        end);

        if GroupValue then
            GroupValue.Name = "USED";
            local Value = GroupValue.Value;
            shared.vfx.emit(Value.lightning1_Assembly.lightning1);
            task.wait(0.1);
            shared.vfx.emit(Value.lightning1_Assembly.Pre1);
            shared.vfx.emit(Value.lightning1_Assembly.Pre2);
            task.wait(0.3);
            task.wait(0.2);
            task.wait(1.1);
            local u222 = u184._maid:give(script_mrcoolfx.Grab:Clone());
            u222.Parent = EFP;
            task.spawn(function() -- Line: 1760
                -- upvalues: u222 (copy), PrimaryPart (ref), RunService (ref)
                local v223 = tick();

                while tick() - v223 < 2 do
                    local v224 = u222;
                    v224:PivotTo(PrimaryPart:GetPivot() * CFrame.new(0, -10, 0) * v224:GetAttribute("Offset"):Inverse());
                    RunService.RenderStepped:Wait();
                end;
            end);
            shared.vfx.emit(u222);
            task.wait(1.3);
            local v225 = u184._maid:give(script_mrcoolfx.XD:Clone());
            v225.Parent = Mech.Sword;
            shared.vfx.emit(v225);
            task.wait(0.3);
            shared.vfx.emit(Value.Cframe_Assembly);
        end;
    end);
    wait(10);

    if not u185 then
        u185 = true;
        u184._maid:doCleaning();
    end;
end;

function v1.BoomEvent(p226) -- Line: 1807
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), PlayAttachment (copy), u5 (copy), QuickFX (copy), TweenService (copy), Able (copy), PlayMesh (copy), Random_new_ret (copy)
    local script_mrcoolfx = script.mrcoolfx;
    local Data = p226.Data;
    local _ = Data.Origin;
    local Char = Data.Char;
    local _ = Char.PrimaryPart;
    local PrimaryPart = Char.Mech.PrimaryPart;
    local u227 = setmetatable({}, u2);
    u227._maid = Maid.new();
    local u228 = false;

    local function _() -- Line: 1823
        -- upvalues: u228 (ref), u227 (copy)
        if not u228 then
            u228 = true;
            u227._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1830
        -- upvalues: u228 (ref), u227 (copy)
        if not u228 then
            u228 = true;
            u227._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1834, Name: BoomEvent
        -- upvalues: PrimaryPart (copy), u227 (copy), EFP (ref), script_mrcoolfx (copy), PlayAttachment (ref), u5 (ref), QuickFX (ref), TweenService (ref), Able (ref), PlayMesh (ref), Random_new_ret (ref)
        local v229 = PrimaryPart.CFrame * CFrame.new(0, 0, -6);
        local u230 = u227._maid:give(Instance.new("Part"));
        u230.Parent = EFP;
        u230.Anchored = true;
        u230.CanCollide = false;
        u230.Transparency = 1;
        u230:PivotTo(v229);
        local v231 = u227._maid:give(script_mrcoolfx.LastImpact:Clone());

        for _, descendant in ipairs(v231:GetDescendants()) do
            if descendant:IsA("Model") or descendant:IsA("BasePart") then
                descendant:PivotTo(PrimaryPart:GetPivot() * CFrame.new(0, 0, 0) * descendant:GetAttribute("Offset"):Inverse());
            end;
        end;

        v231.Parent = EFP;
        PlayAttachment(v231);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        local v232 = game.Workspace:Raycast(v229.Position, Vector3.new(0, -200, 0), RaycastParams_new_ret);

        if not v232 then
            return;
        end;

        u230.CFrame = CFrame.new(v232.Position + Vector3.new(0, 1, 0));

        local function Demon() -- Line: 1932
            -- upvalues: u227 (ref), u5 (ref), QuickFX (ref), u230 (copy), TweenService (ref), PlayAttachment (ref), Able (ref)
            local v233 = u227._maid:give(Instance.new("Model"));
            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.fromRGB(30, 48, 241);
            Highlight.OutlineTransparency = 1;
            Highlight.FillTransparency = -10;
            Highlight.Parent = v233;
            v233.Name = "Lightnings";
            v233.Parent = game.Workspace.Thrown;
            local u234 = QuickFX({
                FX = u5.GetTemplate(script.vfx.Ethereal, {
                    rateMult = 2,
                    lifeScale = 0.5,
                    speedMult = 2,
                    dragMult = 2
                }),
                Maid = u227._maid,
                Anchor = u230.CFrame
            });
            u234:ScaleTo(2);
            local u235 = u227._maid:give(Instance.new("NumberValue"));
            u235.Value = 12.3;
            task.delay(0.3, function() -- Line: 1959
                -- upvalues: TweenService (ref), u235 (copy)
                TweenService:Create(u235, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                    Value = 15
                }):Play();
            end);
            PlayAttachment(u234.Part.emit);
            task.delay(0.5, function() -- Line: 1967
                -- upvalues: Able (ref), u234 (copy)
                Able({
                    On = false,
                    FX = u234
                });
            end);
            task.wait(0.6);
        end;

        local function CanEvent() -- Line: 2058
            -- upvalues: u227 (ref), u230 (copy), EFP (ref), TweenService (ref), Able (ref), PlayMesh (ref), Random_new_ret (ref)
            local script_vfx2 = script.vfx;
            task.spawn(function() -- Line: 2060
                -- upvalues: u227 (ref), script_vfx2 (copy), u230 (ref), EFP (ref), TweenService (ref), Able (ref), PlayMesh (ref), Random_new_ret (ref)
                local v236 = tick();
                local u237 = u227._maid:give(script_vfx2.center:Clone());
                u237:PivotTo(u230.CFrame);
                u237.Parent = EFP;
                local u238 = u227._maid:give(script_vfx2.bottom:Clone());
                u238:PivotTo(u230.CFrame);
                u238.Parent = EFP;
                TweenService:Create(u237.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    CFrame = u237:GetPivot() * CFrame.new(0, 100, 0)
                }):Play();
                TweenService:Create(u238.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    CFrame = u237:GetPivot() * CFrame.new(0, 42, 0)
                }):Play();
                local u239 = u227._maid:give(script_vfx2.Particles:Clone());
                u239:PivotTo(u230.CFrame);
                u239.Parent = EFP;
                task.delay(0.3, function() -- Line: 2079
                    -- upvalues: Able (ref), u237 (copy), u238 (copy), u239 (copy)
                    Able({
                        On = false,
                        FX = u237
                    });
                    Able({
                        On = false,
                        FX = u238
                    });
                    Able({
                        On = false,
                        FX = u239
                    });
                end);
                local u240 = u227._maid:give(Instance.new("NumberValue"));
                u240.Value = 0.1;
                local u241 = {};
                local v242 = 0;

                for _, descendant in ipairs(u237:GetDescendants()) do
                    if descendant:IsA("ObjectValue") and descendant:GetAttribute("MaxSize") then
                        u241[#u241 + 1] = descendant;
                    end;
                end;

                local u243 = {};

                for _, descendant in ipairs(u238:GetDescendants()) do
                    if descendant:IsA("ObjectValue") and descendant:GetAttribute("MaxSize") then
                        u243[#u243 + 1] = descendant;
                    end;
                end;

                local u244 = {};
                u227._maid:giveTask(u240.Changed:Connect(function() -- Line: 2103
                    -- upvalues: u240 (copy), u241 (copy), u244 (copy), u243 (copy), u239 (copy)
                    local Value = u240.Value;

                    for _, v in ipairs(u241) do
                        local v245 = u244[v];

                        if not v245 then
                            v245 = v:GetAttribute("MaxSize");
                            u244[v] = v245;
                        end;

                        v:SetAttribute("MaxSize", NumberRange.new(v245.Min * Value, v245.Max * Value));
                    end;

                    for _, v in ipairs(u243) do
                        local v246 = u244[v];

                        if not v246 then
                            v246 = v:GetAttribute("MaxSize");
                            u244[v] = v246;
                        end;

                        v:SetAttribute("MaxSize", NumberRange.new(v246.Min * Value, v246.Max * Value));
                    end;

                    u239:ScaleTo(Value);
                end));
                TweenService:Create(u240, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 1.5
                }):Play();

                while tick() - v236 < 0.3 do
                    v242 = v242 + 1;

                    if v242 % 10 == 0 then
                        local v247 = u227._maid:give(script_vfx2.slow:Clone());
                        v247:ScaleTo(v242 / 10 * 0.2 + 1);
                        local v248 = {
                            T = 0,
                            EndT = 0,
                            Model = v247
                        };
                        local v249 = u230.CFrame * CFrame.new(0, 50, 0) * CFrame.new(0, 20 * v247:GetScale(), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v250 = Random_new_ret:NextNumber(0, 360);
                        v248.Anchor = v249 * CFrame_Angles(0, math.rad(v250), 1.5707963267948966);
                        v248.Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine);
                        PlayMesh(v248);
                    end;

                    if v242 % 2 == 0 then
                        if tick() - v236 < 0.9 then
                            local v251 = u227._maid:give(script_vfx2.Wind2:Clone());
                            v251:ScaleTo(v242 / 10 * 2 + 1);
                            local v252 = {
                                Model = v251
                            };
                            local v253 = u230.CFrame * CFrame.new(0, 10 * v251:GetScale(), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v254 = Random_new_ret:NextNumber(0, 360);
                            v252.Anchor = v253 * CFrame_Angles(0, math.rad(v254), 1.5707963267948966);
                            v252.Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine);
                            PlayMesh(v252);
                        end;

                        local v255 = u227._maid:give(script_vfx2.Sphere:Clone());
                        v255:ScaleTo(v242 / 10 * 0.3 + 1);
                        local v256 = {
                            T = 0,
                            EndT = 0,
                            Model = v255
                        };
                        local v257 = u230.CFrame * CFrame.new(0, 10 * v255:GetScale(), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v258 = Random_new_ret:NextNumber(0, 360);
                        v256.Anchor = v257 * CFrame_Angles(0, math.rad(v258), 0);
                        v256.Info = TweenInfo.new(0.02, Enum.EasingStyle.Sine);
                        PlayMesh(v256);
                        local v259 = u227._maid:give(script_vfx2.fast:Clone());
                        v259:ScaleTo(v242 / 10 * 0.7 + 1);
                        local v260 = {
                            T = 0,
                            EndT = 0,
                            Model = v259
                        };
                        local v261 = u230.CFrame * CFrame.new(0, -50, 0) * CFrame.new(0, 1 * v259:GetScale(), 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local v262 = Random_new_ret:NextNumber(0, 360);
                        v260.Anchor = v261 * CFrame_Angles2(3.141592653589793, math.rad(v262), 0);
                        v260.Info = TweenInfo.new(0.015, Enum.EasingStyle.Sine);
                        PlayMesh(v260);
                    end;

                    task.wait(0.01);
                end;
            end);
        end;

        task.spawn(function() -- Line: 2168
            -- upvalues: u227 (ref), u230 (copy), EFP (ref), TweenService (ref), Able (ref), PlayMesh (ref), Random_new_ret (ref)
            local script_vfx2 = script.vfx;
            task.spawn(function() -- Line: 2060
                -- upvalues: u227 (ref), script_vfx2 (copy), u230 (ref), EFP (ref), TweenService (ref), Able (ref), PlayMesh (ref), Random_new_ret (ref)
                local v263 = tick();
                local u264 = u227._maid:give(script_vfx2.center:Clone());
                u264:PivotTo(u230.CFrame);
                u264.Parent = EFP;
                local u265 = u227._maid:give(script_vfx2.bottom:Clone());
                u265:PivotTo(u230.CFrame);
                u265.Parent = EFP;
                TweenService:Create(u264.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    CFrame = u264:GetPivot() * CFrame.new(0, 100, 0)
                }):Play();
                TweenService:Create(u265.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    CFrame = u264:GetPivot() * CFrame.new(0, 42, 0)
                }):Play();
                local u266 = u227._maid:give(script_vfx2.Particles:Clone());
                u266:PivotTo(u230.CFrame);
                u266.Parent = EFP;
                task.delay(0.3, function() -- Line: 2079
                    -- upvalues: Able (ref), u264 (copy), u265 (copy), u266 (copy)
                    Able({
                        On = false,
                        FX = u264
                    });
                    Able({
                        On = false,
                        FX = u265
                    });
                    Able({
                        On = false,
                        FX = u266
                    });
                end);
                local u267 = u227._maid:give(Instance.new("NumberValue"));
                u267.Value = 0.1;
                local u268 = {};
                local v269 = 0;

                for _, descendant in ipairs(u264:GetDescendants()) do
                    if descendant:IsA("ObjectValue") and descendant:GetAttribute("MaxSize") then
                        u268[#u268 + 1] = descendant;
                    end;
                end;

                local u270 = {};

                for _, descendant in ipairs(u265:GetDescendants()) do
                    if descendant:IsA("ObjectValue") and descendant:GetAttribute("MaxSize") then
                        u270[#u270 + 1] = descendant;
                    end;
                end;

                local u271 = {};
                u227._maid:giveTask(u267.Changed:Connect(function() -- Line: 2103
                    -- upvalues: u267 (copy), u268 (copy), u271 (copy), u270 (copy), u266 (copy)
                    local Value = u267.Value;

                    for _, v in ipairs(u268) do
                        local v272 = u271[v];

                        if not v272 then
                            v272 = v:GetAttribute("MaxSize");
                            u271[v] = v272;
                        end;

                        v:SetAttribute("MaxSize", NumberRange.new(v272.Min * Value, v272.Max * Value));
                    end;

                    for _, v in ipairs(u270) do
                        local v273 = u271[v];

                        if not v273 then
                            v273 = v:GetAttribute("MaxSize");
                            u271[v] = v273;
                        end;

                        v:SetAttribute("MaxSize", NumberRange.new(v273.Min * Value, v273.Max * Value));
                    end;

                    u266:ScaleTo(Value);
                end));
                TweenService:Create(u267, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 1.5
                }):Play();

                while tick() - v263 < 0.3 do
                    v269 = v269 + 1;

                    if v269 % 10 == 0 then
                        local v274 = u227._maid:give(script_vfx2.slow:Clone());
                        v274:ScaleTo(v269 / 10 * 0.2 + 1);
                        local v275 = {
                            T = 0,
                            EndT = 0,
                            Model = v274
                        };
                        local v276 = u230.CFrame * CFrame.new(0, 50, 0) * CFrame.new(0, 20 * v274:GetScale(), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v277 = Random_new_ret:NextNumber(0, 360);
                        v275.Anchor = v276 * CFrame_Angles(0, math.rad(v277), 1.5707963267948966);
                        v275.Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine);
                        PlayMesh(v275);
                    end;

                    if v269 % 2 == 0 then
                        if tick() - v263 < 0.9 then
                            local v278 = u227._maid:give(script_vfx2.Wind2:Clone());
                            v278:ScaleTo(v269 / 10 * 2 + 1);
                            local v279 = {
                                Model = v278
                            };
                            local v280 = u230.CFrame * CFrame.new(0, 10 * v278:GetScale(), 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v281 = Random_new_ret:NextNumber(0, 360);
                            v279.Anchor = v280 * CFrame_Angles(0, math.rad(v281), 1.5707963267948966);
                            v279.Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine);
                            PlayMesh(v279);
                        end;

                        local v282 = u227._maid:give(script_vfx2.Sphere:Clone());
                        v282:ScaleTo(v269 / 10 * 0.3 + 1);
                        local v283 = {
                            T = 0,
                            EndT = 0,
                            Model = v282
                        };
                        local v284 = u230.CFrame * CFrame.new(0, 10 * v282:GetScale(), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v285 = Random_new_ret:NextNumber(0, 360);
                        v283.Anchor = v284 * CFrame_Angles(0, math.rad(v285), 0);
                        v283.Info = TweenInfo.new(0.02, Enum.EasingStyle.Sine);
                        PlayMesh(v283);
                        local v286 = u227._maid:give(script_vfx2.fast:Clone());
                        v286:ScaleTo(v269 / 10 * 0.7 + 1);
                        local v287 = {
                            T = 0,
                            EndT = 0,
                            Model = v286
                        };
                        local v288 = u230.CFrame * CFrame.new(0, -50, 0) * CFrame.new(0, 1 * v286:GetScale(), 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local v289 = Random_new_ret:NextNumber(0, 360);
                        v287.Anchor = v288 * CFrame_Angles2(3.141592653589793, math.rad(v289), 0);
                        v287.Info = TweenInfo.new(0.015, Enum.EasingStyle.Sine);
                        PlayMesh(v287);
                    end;

                    task.wait(0.01);
                end;
            end);
        end);
    end);
    wait(10);

    if not u228 then
        u228 = true;
        u227._maid:doCleaning();
    end;
end;

return v1;