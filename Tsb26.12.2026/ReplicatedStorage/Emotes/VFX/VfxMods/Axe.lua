-- ModuleScript: Axe
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Axe

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local MeshEmit = libraryNew.MeshEmit;
local _ = script;
local script_vfx2 = script.vfx2;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
local Libraryyyy2 = require(game.ReplicatedStorage.Resources.Libraryyyy2);

function v1.HitEvent(p3) -- Line: 46
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx2 (copy), PlayTween (copy), Able (copy), TweenService (copy), PlayAttachment (copy), EFP (copy), MeshEmit (copy), FrameMarker (copy), Libraryyyy2 (copy)
    local Data = p3.Data;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 52
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(5, function() -- Line: 59
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local Victim = Data.Victim;
    local PrimaryPart2 = Victim.PrimaryPart;
    local PlayingAnimationTracks = Char.Humanoid:GetPlayingAnimationTracks();
    local u6 = nil;

    for i = 1, #PlayingAnimationTracks do
        if PlayingAnimationTracks[i].Animation.AnimationId == Data.Anim then
            u6 = PlayingAnimationTracks[i];
            break;
        end;

        local _ = i;
    end;

    local u7 = {};
    local u8 = {};
    local u9 = {};
    local u10 = {};
    local u11 = {};
    local u12 = false;
    local u13 = nil;
    (function() -- Line: 86, Name: nuts
        -- upvalues: PrimaryPart (copy), QuickFX (ref), script_vfx2 (ref), u4 (copy), u13 (ref), u12 (ref), u6 (ref), u9 (copy), u10 (copy), PlayTween (ref), u11 (copy), Able (ref), TweenService (ref), PlayAttachment (ref), u7 (copy), u8 (copy), Char (copy), EFP (ref), MeshEmit (ref), FrameMarker (ref), Libraryyyy2 (ref), Victim (copy), PrimaryPart2 (copy)
        local u14 = script.ZombieManFX:Clone();
        u14:PivotTo(PrimaryPart.CFrame);
        u14.Parent = workspace.Thrown;
        game.Debris:AddItem(u14, 8);
        local u15 = QuickFX({
            FX = script_vfx2.Spinning,
            Maid = u4._maid,
            Anchor = PrimaryPart.CFrame
        });
        local u16 = QuickFX({
            FX = script_vfx2.Rot4,
            Maid = u4._maid,
            Anchor = PrimaryPart.CFrame
        });
        local Rot = u16:FindFirstChild("Rot");
        local u17 = Rot and Rot:FindFirstChild("beams");
        local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });

        u13 = function() -- Line: 102
            -- upvalues: u12 (ref), u6 (ref), u9 (ref), u10 (ref), PlayTween (ref), NumberSequence_new_ret (copy), u11 (ref), Able (ref), u15 (copy), u16 (copy), TweenService (ref)
            if u12 then
                return false;
            end;

            if u6 and (not u6 or u6.IsPlaying) then
                return true;
            end;

            u12 = true;

            for _, v in ipairs(u9) do
                v.Enabled = false;
                game.Debris:AddItem(v, 1);
            end;

            for _, v in ipairs(u10) do
                PlayTween(v, {
                    Time = 0.15,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = NumberSequence_new_ret
                    }
                });
                game.Debris:AddItem(v, 0.15);
            end;

            task.wait(0.5);

            if u11[nil] then
                u11[nil] = nil;
                game.Debris:AddItem(nil, 0.1);
            end;

            Able({
                On = false,
                FX = u15
            });
            Able({
                On = false,
                FX = u16
            });

            if u16 then
                local v18 = {};

                for _, descendant in ipairs(u16:GetDescendants()) do
                    if descendant:IsA("Part") then
                        v18[#v18 + 1] = descendant;
                    end;
                end;

                local TweenInfo_new_ret = TweenInfo.new(0.3);

                for _, v in ipairs(v18) do
                    TweenService:Create(v, TweenInfo_new_ret, {
                        Transparency = 1
                    }):Play();
                end;
            end;

            return false;
        end;

        if u13() then
            PlayAttachment(u16);

            for _, descendant in ipairs(u15:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("ObjectValue") then
                    u7[#u7 + 1] = descendant;
                end;
            end;

            for _, descendant in ipairs(u16:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("ObjectValue") then
                    u7[#u7 + 1] = descendant;
                elseif descendant:IsA("Beam") then
                    descendant:SetAttribute("OGT", descendant.Transparency);
                    descendant.Transparency = NumberSequence_new_ret;
                    u8[#u8 + 1] = descendant;
                end;
            end;

            Able({
                On = false,
                FX = u15
            });
            Able({
                On = false,
                FX = u16
            });
            local u19 = u4._maid:give(Instance.new("NumberValue"));
            u19.Value = 1;

            for _, v in ipairs(u7) do
                if v:IsA("ParticleEmitter") then
                    v.TimeScale = u19.Value;
                else
                    v:SetAttribute("TimeScale", u19.Value);
                end;
            end;

            local u20 = tick();
            task.spawn(function() -- Line: 180
                -- upvalues: u20 (copy), u13 (ref), PrimaryPart (ref), u19 (copy), u14 (copy), u15 (copy), u16 (copy), u17 (ref), u11 (ref)
                local v21 = 0;

                while tick() - u20 < 5 and u13() do
                    local v22 = tick();

                    if v22 - v21 < 0.03333333333333333 then
                        game:GetService("RunService").Heartbeat:Wait();
                    else
                        local CFrame2 = PrimaryPart.CFrame;
                        local Position = PrimaryPart.Position;
                        local Value = u19.Value;
                        u14:PivotTo(CFrame2);
                        u15:PivotTo(CFrame2 * CFrame.new(0, -1, 0));
                        local _, v23, _ = u16:GetPivot():ToOrientation();
                        u16:PivotTo(CFrame.new(Position) * CFrame.new(0, -1.5, 0) * CFrame.Angles(0, v23 + math.rad(2 * -Value), 0));

                        if u17 then
                            u17.CFrame = u17.CFrame * CFrame.Angles(0, math.rad(-2 * Value), 0);
                        end;

                        for i, v in pairs(u11) do
                            local _, v24, _ = i:GetPivot():ToOrientation();
                            i:PivotTo(CFrame.new(Position) * CFrame.new(0, -5, 0) * CFrame.Angles(0, v24 - math.rad(v.RotSpeed.Value), 0));
                        end;

                        game:GetService("RunService").Heartbeat:Wait();
                        v21 = v22;
                    end;
                end;
            end);
            local v25 = u4._maid:give(script_vfx2.stuff:Clone());
            local v26 = Char.Axe["Circle.003"];
            local u27 = {};

            for _, child in ipairs(v25:GetChildren()) do
                child.Parent = v26;

                if child:IsA("Trail") then
                    child.Enabled = true;
                    u9[#u9 + 1] = child;
                end;

                u27[#u27 + 1] = child;
                game.Debris:AddItem(child, 6);
            end;

            task.spawn(function() -- Line: 230
                -- upvalues: Char (ref), u13 (ref), script_vfx2 (ref), EFP (ref), PlayAttachment (ref), MeshEmit (ref), Able (ref)
                local axeslamposition = Char:WaitForChild("axeslamposition", 5);

                if axeslamposition and u13() then
                    local u28 = script_vfx2.Plume:Clone();
                    task.delay(5, function() -- Line: 234
                        -- upvalues: u28 (copy)
                        if u28 and u28.Parent then
                            u28:Destroy();
                        end;
                    end);
                    local V = require(game.ReplicatedStorage.Destruction).RideMap({
                        V = axeslamposition.Value
                    }).V;
                    u28:PivotTo(typeof(V) == "CFrame" and V and V or axeslamposition.Value);
                    u28.Parent = EFP;
                    PlayAttachment(u28, nil, {
                        MeshIgnore = true
                    });
                    MeshEmit.Emit(u28);
                    Able({
                        On = true,
                        FX = u28.eh.mesh
                    });
                end;
            end);

            return FrameMarker.new({
                Framerate = 60
            }):Chain({
                [0] = function() -- Line: 250
                    -- upvalues: u13 (ref), Libraryyyy2 (ref), PrimaryPart (ref)
                    if not u13() then
                        return;
                    end;

                    Libraryyyy2.Lighting.Highlight({
                        Duration = 0.6,
                        FadeDirection = "Out",
                        InitalFillTransparency = 0.25,
                        Model = PrimaryPart.Parent,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    });
                end,

                [34] = function() -- Line: 263
                    -- upvalues: u13 (ref), Libraryyyy2 (ref), u14 (copy), PlayAttachment (ref), u15 (copy), TweenService (ref), u19 (copy)
                    if not u13() then
                        return;
                    end;

                    Libraryyyy2.Particles:Emit(u14.Swing);
                    PlayAttachment(u15);
                    TweenService:Create(u19, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                        Value = 0.3
                    }):Play();
                end,

                [52] = function() -- Line: 270
                    -- upvalues: u13 (ref), Libraryyyy2 (ref), u14 (copy), Victim (ref), PrimaryPart2 (ref), u4 (ref), u19 (copy), u7 (ref), TweenService (ref), Able (ref), u16 (copy)
                    if not u13() then
                        return;
                    end;

                    Libraryyyy2.Particles:Emit(u14.Hit);
                    Libraryyyy2.Particles:Freeze(u14.Hit.Hit, 0.15, 0.17, 0.5);
                    Libraryyyy2.Particles:Freeze(u14.Hit.Smoke, 0.4, 0.2, 0.35);
                    local Hit = u14.Hit.Hit;
                    Hit.Parent = Victim.Torso;
                    Hit.CFrame = CFrame.new();
                    game.Debris:AddItem(Hit, 3);
                    Libraryyyy2.Lighting.Highlight({
                        Duration = 1,
                        FadeDirection = "Out",
                        InitalFillTransparency = 0,
                        Model = PrimaryPart2.Parent,
                        FillColor = Color3.fromRGB(159, 29, 29),
                        OutlineColor = Color3.fromRGB(159, 29, 29),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    });
                    u4._maid:giveTask(u19.Changed:Connect(function() -- Line: 291
                        -- upvalues: u19 (ref), u7 (ref)
                        local Value = u19.Value;

                        for _, v in ipairs(u7) do
                            if v:IsA("ParticleEmitter") then
                                v.TimeScale = Value;
                            else
                                v:SetAttribute("TimeScale", Value);
                            end;
                        end;
                    end));
                    TweenService:Create(u19, TweenInfo.new(1.4, Enum.EasingStyle.Quad), {
                        Value = 1
                    }):Play();
                    Able({
                        On = true,
                        FX = u16
                    });
                end,

                [66] = function() -- Line: 306
                    -- upvalues: u13 (ref), u8 (ref), PlayTween (ref)
                    if not u13() then
                        return;
                    end;

                    TweenInfo.new(0.6, Enum.EasingStyle.Sine);

                    for _, v in ipairs(u8) do
                        PlayTween(v, {
                            Time = 0.6,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = v:GetAttribute("OGT")
                            }
                        });
                    end;
                end,

                [80] = function() -- Line: 314
                    -- upvalues: u13 (ref), Able (ref), u15 (copy), u16 (copy)
                    if not u13() then
                        return;
                    end;

                    Able({
                        On = true,
                        FX = u15
                    });
                    Able({
                        On = true,
                        FX = u16
                    });
                    task.delay(0.5, function() -- Line: 319
                        -- upvalues: u16 (ref)
                        for _, descendant in ipairs(u16:GetDescendants()) do
                            if descendant.Name == "Smoke" then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    task.delay(0.75, function() -- Line: 327
                        -- upvalues: Able (ref), u15 (ref), u16 (ref)
                        Able({
                            On = false,
                            FX = u15
                        });
                        Able({
                            On = false,
                            FX = u16
                        });
                    end);
                end,

                [90] = function() -- Line: 333
                    -- upvalues: u13 (ref), u8 (ref), PlayTween (ref), NumberSequence_new_ret (copy)
                    if not u13() then
                        return;
                    end;

                    for _, v in ipairs(u8) do
                        PlayTween(v, {
                            Time = 1,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence_new_ret
                            }
                        });
                        game.Debris:AddItem(v, 1);
                    end;
                end,

                [125] = function() -- Line: 341
                    -- upvalues: u13 (ref), u27 (copy), PlayTween (ref), NumberSequence_new_ret (copy)
                    if not u13() then
                        return;
                    end;

                    for _, v in ipairs(u27) do
                        if v:IsA("Trail") and v.Enabled == true then
                            PlayTween(v, {
                                Time = 1,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence_new_ret
                                }
                            });
                        end;
                    end;
                end,

                [132] = function() -- Line: 350
                    -- upvalues: u13 (ref), Libraryyyy2 (ref), u14 (copy)
                    if not u13() then
                        return;
                    end;

                    Libraryyyy2.Particles:Emit(u14.Up);
                end,

                [142] = function() -- Line: 355
                    -- upvalues: u13 (ref)
                    if u13() then
                    end;
                end,

                [178] = function() -- Line: 359
                    -- upvalues: u13 (ref)
                    if u13() then
                    end;
                end,

                [182] = function() -- Line: 363
                    -- upvalues: u13 (ref), Libraryyyy2 (ref), u14 (copy)
                    if not u13() then
                        return;
                    end;

                    Libraryyyy2.Particles:Emit(u14.LastSwing.Slash);
                end,

                [185] = function() -- Line: 368
                end
            });
        end;
    end)();
end;

function v1.FinisherEvent(p29) -- Line: 376
    -- upvalues: Libraryyyy2 (copy), script_vfx2 (copy)
    local Data = p29.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;
    local u30;

    if Char then
        u30 = Char.PrimaryPart;
    else
        u30 = Char;
    end;

    local u31;

    if Victim then
        u31 = Victim:FindFirstChild("Torso");
    else
        u31 = Victim;
    end;

    if not (u30 and u31) then
        return;
    end;

    local os_clock_ret = os.clock();
    local v32 = nil;

    while true do
        for _, v in ipairs(Char.Humanoid:GetPlayingAnimationTracks()) do
            if v.Animation and v.Animation.AnimationId == Data.Anim then
                v32 = v;
            end;
        end;

        if not v32 then
            task.wait();
        end;

        if v32 or os.clock() - os_clock_ret > 1 then
            if not v32 then
                return;
            end;

            local function flash(p33, p34, p35, p36) -- Line: 395
                -- upvalues: Libraryyyy2 (ref)
                Libraryyyy2.Lighting.Highlight({
                    FadeDirection = "Out",
                    Model = p33,
                    Duration = p35,
                    FillColor = p34,
                    OutlineColor = p34,
                    DepthMode = Enum.HighlightDepthMode.Occluded,
                    InitalFillTransparency = p36
                });
            end;

            local v37 = {};
            local v38 = Char:FindFirstChild("Axe") and Char.Axe:FindFirstChild("Circle.003");

            if v38 then
                local v39 = script_vfx2.stuff:Clone();

                for _, child in ipairs(v39:GetChildren()) do
                    child.Parent = v38;

                    if child:IsA("Trail") then
                        child.Enabled = true;
                    end;

                    v37[#v37 + 1] = child;
                end;

                v39:Destroy();
            end;

            local function burst() -- Line: 421
                -- upvalues: u31 (copy), Libraryyyy2 (ref), Victim (copy)
                if not u31.Parent then
                    return;
                end;

                local v40 = script.ZombieManFX.Hit.Hit:Clone();
                v40.CFrame = CFrame.new();
                v40.Parent = u31;
                Libraryyyy2.Particles:Emit(v40);
                task.delay(3, v40.Destroy, v40);
                local Color3_fromRGB_ret = Color3.fromRGB(159, 29, 29);
                Libraryyyy2.Lighting.Highlight({
                    Duration = 0.5,
                    FadeDirection = "Out",
                    InitalFillTransparency = 0.2,
                    Model = Victim,
                    FillColor = Color3_fromRGB_ret,
                    OutlineColor = Color3_fromRGB_ret,
                    DepthMode = Enum.HighlightDepthMode.Occluded
                });
            end;

            local GraveFinisherFX = game.ReplicatedStorage.Resources.Zombie:FindFirstChild("GraveFinisherFX");
            local Color3_new_ret = Color3.new(1, 1, 1);
            Libraryyyy2.Lighting.Highlight({
                Duration = 0.6,
                FadeDirection = "Out",
                InitalFillTransparency = 0.25,
                Model = Char,
                FillColor = Color3_new_ret,
                OutlineColor = Color3_new_ret,
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
            local v41 = { 58, 112, 138, 208 };
            local v42 = { { 54, "Slash" }, { 111, "Slash2" }, { 138, "Slash3" }, { 162, "Start" } };

            local function slash(p43) -- Line: 480
                -- upvalues: GraveFinisherFX (copy), u30 (copy), u31 (copy)
                local v44 = GraveFinisherFX and GraveFinisherFX:FindFirstChild(p43);

                if not (v44 and (u30.Parent and (workspace.CurrentCamera.CFrame.Position - u30.Position).Magnitude <= 400)) then
                    return;
                end;

                local u45 = v44:Clone();

                if u45:IsA("Attachment") then
                    if not u31.Parent then
                        return;
                    end;

                    u45.Parent = u31;
                else
                    u45:PivotTo(u30.CFrame);
                    u45.Parent = workspace.Thrown;
                end;

                task.delay(3, u45.Destroy, u45);
                task.spawn(function() -- Line: 492
                    -- upvalues: u45 (copy)
                    local success, result = pcall(function() -- Line: 493
                        -- upvalues: u45 (ref)
                        require(game.ReplicatedStorage.Resources.Zombie.CutThroughFX.VoidEmitter).emit(u45);
                    end);

                    if not success then
                        warn("Grave finisher effect failed:", result);
                    end;
                end);
            end;

            local function blast() -- Line: 431
                -- upvalues: u30 (copy), Char (copy)
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                local Unit = (u30.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
                local v46 = Char:FindFirstChild("Torso") or u30;
                local v47 = workspace:Raycast(v46.Position + Unit * 3, Vector3.new(0, -8, 0), RaycastParams_new_ret) or workspace:Raycast(v46.Position, Vector3.new(0, -8, 0), RaycastParams_new_ret);

                if not v47 then
                    return;
                end;

                shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v47.Position + Vector3.new(0, 0.1, 0),
                    ["end"] = Vector3.new(0, -7, 0),
                    dontcollide = game.Players:GetPlayerFromCharacter(Char),
                    nosound = true,
                    nosmoke = true
                });
                local LocalPlayer = game.Players.LocalPlayer;
                local v48 = LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode");
                local v49 = v47.Instance == workspace.Terrain and Color3.fromRGB(227, 206, 157) or v47.Instance.Color;

                for _, v in ipairs({ -155, -115, -75, -35, 35, 75, 115, 155 }) do
                    local v50 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(v))) * Unit;
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = workspace.Terrain;
                    Attachment.WorldCFrame = CFrame.lookAlong(v47.Position + v50 * 1.5 + Vector3.new(0, 0.5, 0), v50 + Vector3.new(0, 0.22, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0);
                    local v51 = game.ReplicatedStorage.Resources.UpSmoke:Clone();
                    v51.Enabled = false;
                    v51.LockedToPart = false;
                    v51.Color = ColorSequence.new(v49:Lerp(Color3.new(1, 1, 1), 0.2));
                    v51.Lifetime = NumberRange.new(0.7, 1.6);
                    v51.Speed = NumberRange.new(35, 110);
                    v51.Drag = 4;
                    v51.Acceleration = Vector3.new(0, 3, 0);
                    v51.SpreadAngle = Vector2.new(9, 9);
                    v51.Size = NumberSequence.new(1.6, 5);
                    v51.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.35, 0.5), NumberSequenceKeypoint.new(1, 1) });
                    v51.Parent = Attachment;
                    v51:Emit(v48 and 4 or 11);
                    task.delay(3, Attachment.Destroy, Attachment);
                end;
            end;

            while v32.IsPlaying and (#v41 > 0 or #v42 > 0) and os.clock() - os_clock_ret < 8 do
                if v42[1] and v32.TimePosition * 60 >= v42[1][1] then
                    slash(table.remove(v42, 1)[2]);
                end;

                if v41[1] and v32.TimePosition * 60 >= v41[1] then
                    table.remove(v41, 1);
                    burst();

                    if #v41 == 0 then
                        blast();
                    end;
                end;

                game:GetService("RunService").Heartbeat:Wait();
            end;

            for _, v in ipairs(v37) do
                if v:IsA("Trail") then
                    v.Enabled = false;
                end;

                task.delay(1, v.Destroy, v);
            end;

            return;
        end;
    end;
end;

function v1.LandEvent(p52) -- Line: 528
    -- upvalues: u2 (copy), Maid (copy)
    local u53 = setmetatable({}, u2);
    u53._maid = Maid.new();
    local u54 = false;

    local function _() -- Line: 534
        -- upvalues: u54 (ref), u53 (copy)
        if not u54 then
            u54 = true;
            u53._maid:doCleaning();
        end;
    end;

    task.delay(5, function() -- Line: 541
        -- upvalues: u54 (ref), u53 (copy)
        if not u54 then
            u54 = true;
            u53._maid:doCleaning();
        end;
    end);
    local _ = game.Workspace["Zombies Man"].User.PrimaryPart;
    local _ = game.Workspace["Zombies Man"].Victim.PrimaryPart;
end;

function v1.FirstEvent(p55) -- Line: 558
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), PlayAttachment (copy)
    local Data = p55.Data;
    local u56 = setmetatable({}, u2);
    u56._maid = Maid.new();
    local u57 = false;

    local function _() -- Line: 567
        -- upvalues: u57 (ref), u56 (copy)
        if not u57 then
            u57 = true;
            u56._maid:doCleaning();
        end;
    end;

    task.delay(5, function() -- Line: 574
        -- upvalues: u57 (ref), u56 (copy)
        if not u57 then
            u57 = true;
            u56._maid:doCleaning();
        end;
    end);
    local _ = Data.Char.PrimaryPart;
    local Pos = Data.Pos;

    if Pos then
        local v58 = QuickFX({
            FX = script.vfx2.AxeHit,
            Maid = u56._maid,
            Anchor = CFrame.new(Pos)
        });
        v58:ScaleTo(3);
        PlayAttachment(v58);
    end;
end;

function v1.SwingEvent(p59) -- Line: 592
    -- upvalues: u2 (copy), Maid (copy), PlayAttachment (copy), script_vfx2 (copy), PlayTween (copy)
    local Data = p59.Data;
    local u60 = setmetatable({}, u2);
    u60._maid = Maid.new();
    local u61 = false;

    local function _() -- Line: 601
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end;

    task.delay(5, function() -- Line: 608
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end);
    local Char = Data.Char;
    local _ = Char.PrimaryPart;
    local v62 = Char.Axe["Circle.003"];
    local u63 = u60._maid:give(script.vfx2.AxeGlint:Clone());
    u63.Parent = v62;
    task.delay(0.3, function() -- Line: 619
        -- upvalues: PlayAttachment (ref), u63 (copy)
        PlayAttachment(u63);
    end);
    local v64 = u60._maid:give(script_vfx2.stuff:Clone());
    local u65 = {};

    for _, child in pairs(v64:GetChildren()) do
        child.Parent = Char.Axe["Circle.003"];
        table.insert(u65, child);
        game.Debris:AddItem(child, 6);
    end;

    task.delay(0.4, function() -- Line: 633
        -- upvalues: u65 (copy), PlayTween (ref)
        for _, v in pairs(u65) do
            if v:IsA("Trail") and v.Enabled == true then
                PlayTween(v, {
                    Time = 1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                    }
                });
            end;
        end;
    end);
end;

return v1;