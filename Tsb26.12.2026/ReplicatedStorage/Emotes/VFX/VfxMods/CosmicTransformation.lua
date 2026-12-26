-- ModuleScript: CosmicTransformation
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/CosmicTransformation

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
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
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
game:GetService("CollectionService");
local CosmicAura = require(game.ReplicatedStorage.Resources.CosmicMods.CosmicAura);
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
local BeamLightning = require(game.ReplicatedStorage.Resources.CosmicMods.BeamLightning);
local ObjectService = require(game.ReplicatedStorage.Resources.CosmicMods.ObjectService);
local LoopService = require(game.ReplicatedStorage.Resources.CosmicMods.LoopService);

local function _(p3, p4, p5) -- Line: 41
    return p3 + (p4 - p3) * p5;
end;

local u6 = nil;

function v1.Transform(p7) -- Line: 47
    -- upvalues: libraryNew (copy), u6 (ref), u2 (copy), Maid (copy), CosmicAura (copy), VFXCoreEmitter (copy), PlayTween (copy), QuickFX (copy), TweenService (copy), Random_new_ret (copy), dtwait (copy), PlayMesh (copy), Able (copy), LifeScale (copy), PlayAttachment (copy), RaiseZIndex (copy), ObjectService (copy), BeamLightning (copy), LoopService (copy)
    local Data = p7.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;
    local EFP = libraryNew.EFP;
    local u8 = workspace.CurrentCamera or game.Workspace.Camera;
    local u9 = false;
    game:GetService("UserInputService");
    tick();
    local _ = u8 and u8.CameraType;

    local function diagPath(p10) -- Line: 61
    end;

    local function diagCamera() -- Line: 74
    end;

    local function diag(p11, p12) -- Line: 91
    end;

    local function diagTraceback(p13) -- Line: 107
    end;

    if Char ~= game.Players.LocalPlayer.Character then
        task.spawn(function() -- Line: 119
            -- upvalues: Char (copy)
            require(script.Parent.OutsideV2).FirstEvent({
                Char = Char
            });
        end);
        task.wait(0.3);

        if not u6 then
            u6 = true;
            task.delay(15, function() -- Line: 125
                -- upvalues: u6 (ref)
                u6 = nil;
            end);
            require(script.Parent.OutsideV2).StormEvent({
                Char = Char
            });
        end;

        return;
    end;

    local u14 = setmetatable({}, u2);
    u14._maid = Maid.new();
    local u15 = false;

    local function Clean() -- Line: 138
        -- upvalues: u15 (ref), u14 (copy)
        if not u15 then
            u15 = true;
            u14._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 145
        -- upvalues: u15 (ref), u14 (copy)
        if not u15 then
            u15 = true;
            u14._maid:doCleaning();
        end;
    end);
    tick();
    local u16 = Data.music:Clone();
    task.delay(120, function() -- Line: 151
        -- upvalues: u16 (copy)
        if u16 and u16.Parent then
            u16:Destroy();
        end;
    end);
    local TimePosition = Data.music.TimePosition;
    Data.music:Destroy();
    Humanoid.Died:Once(function() -- Line: 159
        -- upvalues: u16 (copy)
        game:GetService("TweenService"):Create(u16, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 0
        }):Play();
    end);
    u16.Parent = game.Players.LocalPlayer.PlayerGui;
    u16.TimePosition = TimePosition;
    u16.RollOffMaxDistance = 200;
    u16.RollOffMode = Enum.RollOffMode.LinearSquare;
    u16:Play();
    local u17 = {};

    local function transformStillValid(p18) -- Line: 195
        -- upvalues: Humanoid (copy), Char (copy)
        local v19 = p18 and p18.Parent;

        if v19 then
            if Humanoid.Health > 0 then
                v19 = Char == game.Players.LocalPlayer.Character;
            else
                v19 = false;
            end;
        end;

        return v19;
    end;

    tick();

    local function check(p20) -- Line: 200
    end;

    local function u22(p21) -- Line: 204
        -- upvalues: u9 (ref), Char (copy)
        if p21 == 0 then
            for _, descendant in pairs(workspace.Map:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 0;
                end;
            end;

            return;
        end;

        u9 = true;

        for _, descendant in pairs(workspace.Thrown:GetDescendants()) do
            if tostring(descendant) == "Debris" and (descendant:IsA("BasePart") and (Char.PrimaryPart.Position - descendant.Position).Magnitude <= 170) then
                descendant.CFrame = CFrame.new(40000, 40000, 40000);
            end;
        end;

        for _, descendant in pairs(workspace.Map:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;

    local u23 = nil;
    local u24 = require(Char.CharacterHandler:FindFirstChild("AnimationPlayer") or Char.CharacterHandler:WaitForChild("AnimationPlayer"));

    local function u26(p25) -- Line: 244
        -- upvalues: u24 (copy), Char (copy)
        return u24.playAnimation(game.FindFirstChild(Char, "Humanoid"), p25);
    end;

    local function Transform() -- Line: 249
        -- upvalues: HumanoidRootPart (copy), EFP (ref), libraryNew (ref), Char (copy), Char (copy), u17 (copy), CosmicAura (ref), u16 (copy), u22 (copy), VFXCoreEmitter (ref), u26 (copy), PlayTween (ref), u2 (ref), Maid (ref), QuickFX (ref), TweenService (ref), Random_new_ret (ref), dtwait (ref), u8 (copy), Humanoid (copy), u8 (copy), PlayMesh (ref), u23 (ref), Able (ref), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), ObjectService (ref), BeamLightning (ref), LoopService (ref)
        local Cosmic = game.ReplicatedStorage.Resources.Cosmic;
        local TweenService2 = game:GetService("TweenService");
        local TweenService3 = game:GetService("TweenService");
        HumanoidRootPart.Velocity = Vector3.new(0, 0, 0);
        local vfx = Cosmic.vfx;
        local u27 = true;
        local Folder = Instance.new("Folder");
        Folder.Name = "CosmicRigs";
        Folder.Parent = EFP;
        local Folder2 = Instance.new("Folder");
        Folder2.Parent = EFP;
        Folder2.Name = "CosmicEffects";
        EFP = Folder2;
        task.delay(33, function() -- Line: 274
            -- upvalues: EFP (ref), Folder2 (copy), libraryNew (ref)
            if EFP == Folder2 then
                EFP = libraryNew.EFP;
            end;

            if Folder2 and Folder2.Parent then
                Folder2:Destroy();
            end;
        end);
        local Clouds = game.Workspace.Terrain:FindFirstChild("Clouds");

        if Clouds then
            Clouds.Enabled = false;
        end;

        local u28 = Cosmic.Camrig:Clone();
        u28.Parent = Folder;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        local v29 = game.workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -10000, 0), RaycastParams_new_ret);
        local u30 = HumanoidRootPart.Position.Y - HumanoidRootPart.Size.Y * 1.5;

        if v29 then
            u30 = v29.Position.Y;
        end;

        local CFrame2 = HumanoidRootPart.CFrame;
        local _, v31, _ = Char:GetPivot():ToOrientation();
        local u32 = CFrame.new(HumanoidRootPart.Position.X, u30 + HumanoidRootPart.Size.Y * 1.5, HumanoidRootPart.Position.Z) * CFrame.Angles(0, v31, 0);
        Char:PivotTo(u32 * CFrame.new(13, 1442.5, 883));
        local u33 = Cosmic.SceneRig:Clone();
        u33:PivotTo(HumanoidRootPart.CFrame * u33:GetAttribute("Offset"):Inverse());
        u33.Parent = Folder;
        table.insert(u17, u33);
        local u34 = Cosmic.GOD:Clone();
        local Humanoid2 = u34.Humanoid;
        local _ = u34.HumanoidRootPart;
        u34.Parent = Folder;
        u34:PivotTo(HumanoidRootPart.CFrame * u34:GetAttribute("Offset"):Inverse());
        local u35 = nil;
        CosmicAura.Off({
            Char = Char
        });
        local shared_sfx_ret = shared.sfx({
            SoundId = "rbxassetid://90822795706347",
            Volume = 2.5,
            Parent = workspace
        });
        shared_sfx_ret:Play();
        u16:Play();
        TweenService3:Create(u16, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 5
        }):Play();
        TweenService3:Create(shared_sfx_ret, TweenInfo.new(9.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 5
        }):Play();
        local u36 = u28.AnimationController:LoadAnimation(script.FallSequence.SecondCamera);
        u22(1);
        workspace:SetAttribute("MapInvis", true);

        local function Sequence1() -- Line: 350
            -- upvalues: vfx (copy), VFXCoreEmitter (ref), u28 (copy), HumanoidRootPart (ref), u26 (ref), Humanoid2 (copy), EFP (ref), u17 (ref), PlayTween (ref), TweenService3 (copy), u27 (ref), u2 (ref), Maid (ref), QuickFX (ref), u34 (copy), TweenService (ref), Random_new_ret (ref), dtwait (ref), u8 (ref), u35 (ref), Humanoid (ref), Char (ref), TweenService2 (copy), Clouds (copy), Folder (copy), u32 (ref), u30 (ref), Char (ref)
            local FOV = require(script["1st Sequence"].FOV);
            local CFrameValue = Instance.new("CFrameValue");
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local sequence1 = vfx.sequence1;
            local u37 = VFXCoreEmitter.new(sequence1.ohyea);
            u37:Play();
            u37:AddLighting();
            u28:PivotTo(HumanoidRootPart.CFrame * u28:GetAttribute("Offset"):Inverse());
            local u38 = u26(107114358965793);
            local u39 = u28.AnimationController:LoadAnimation(script["1st Sequence"].Cam);
            local u40 = Humanoid2:LoadAnimation(script["1st Sequence"].GOD);
            task.delay(8, function() -- Line: 375
                -- upvalues: u37 (copy)
                u37:Destroy();
            end);
            local u41 = nil;

            for _, child in pairs(sequence1.room:GetChildren()) do
                local u42 = child:Clone();

                if child.Name == "auraLIGHT2" then
                    task.delay(2, function() -- Line: 382
                        -- upvalues: u41 (ref), u42 (copy), HumanoidRootPart (ref), child (copy), EFP (ref)
                        if not u41 then
                            u42:PivotTo(HumanoidRootPart.CFrame * child:GetAttribute("Offset"):Inverse());
                            u42.Parent = EFP;
                        end;
                    end);
                else
                    u42:PivotTo(HumanoidRootPart.CFrame * child:GetAttribute("Offset"):Inverse());
                    u42.Parent = EFP;
                end;

                table.insert(u17, u42);
                task.delay(4.2, function() -- Line: 394
                    -- upvalues: u42 (copy), PlayTween (ref)
                    for _, descendant in pairs(u42:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 1,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                            game.Debris:AddItem(descendant, 1);
                        end;
                    end;
                end);
            end;

            local u43 = {};
            u38:Play();
            u39:Play();
            u40:Play();
            shared.SetCore(false, 3);
            table.insert(u43, u38);
            table.insert(u43, u39);
            table.insert(u43, u40);
            local u44 = 0;

            for _, v in pairs(u43) do
                v.TimePosition = 0;
            end;

            (function() -- Line: 424, Name: ScreenCover
                -- upvalues: TweenService3 (ref)
                local ScreenGui = Instance.new("ScreenGui");
                ScreenGui.IgnoreGuiInset = true;
                game.Debris:AddItem(ScreenGui, 8);
                ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
                local Frame = Instance.new("Frame");
                Frame.Parent = ScreenGui;
                Frame.Size = UDim2.new(1, 0, 1, 0);
                Frame.BackgroundColor3 = Color3.new(0, 0, 0);
                TweenService3:Create(Frame, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                    BackgroundTransparency = 1
                }):Play();
            end)();

            local function Stop() -- Line: 438
                -- upvalues: u38 (copy), u39 (copy), u40 (copy), u41 (ref)
                u38:Stop();
                u39:Stop();
                u40:Stop();
                u41 = true;
            end;

            if not u27 then
                u27 = true;
                u38:Stop();
                u39:Stop();
                u40:Stop();
                u41 = true;
            end;

            local v58 = {
                look = function() -- Line: 457
                    -- upvalues: u17 (ref), u2 (ref), Maid (ref), vfx (ref), QuickFX (ref), u34 (ref), TweenService (ref), Random_new_ret (ref), dtwait (ref)
                    for _, v in pairs(u17) do
                        if typeof(v) ~= "RBXScriptConnection" and (v.Name == "auraLIGHT" or v.Name == "auraLIGHT2") then
                            for _, descendant in pairs(v:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end;
                    end;

                    (function() -- Line: 472, Name: New
                        -- upvalues: u2 (ref), Maid (ref), vfx (ref), QuickFX (ref), u34 (ref), TweenService (ref), Random_new_ret (ref), dtwait (ref)
                        game.Lighting.ClockTime = 0;
                        local u45 = setmetatable({}, u2);
                        u45._maid = Maid.new();
                        local u46 = false;

                        local function _() -- Line: 479
                            -- upvalues: u46 (ref), u45 (copy)
                            if not u46 then
                                u46 = true;
                                u45._maid:doCleaning();
                            end;
                        end;

                        task.delay(15, function() -- Line: 486
                            -- upvalues: u46 (ref), u45 (copy)
                            if not u46 then
                                u46 = true;
                                u45._maid:doCleaning();
                            end;
                        end);
                        local sequence12 = vfx.sequence1;
                        local u47 = QuickFX({
                            FX = sequence12.CrackModel3,
                            Maid = u45._maid,
                            Anchor = u34:GetPivot() * sequence12.CrackModel3:GetAttribute("Offset"):Inverse() * CFrame.new(0, 0, -2.5)
                        });
                        game.Debris:AddItem(u47, 2);
                        local u48 = u45._maid:give(Instance.new("NumberValue"));
                        u48.Value = -0.1;
                        TweenService:Create(u48, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Value = 1
                        }):Play();
                        local u49 = tick();
                        local Pivot = u47:GetPivot();
                        local u50 = u45._maid:give(Instance.new("NumberValue"));
                        u50.Value = 0;
                        TweenService:Create(u50, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Value = 1
                        }):Play();
                        local u51 = { "PillarsOfCreation1", "PillarsOfCreation2", "PillarsOfCreation3", "PillarsOfCreation4", "GasCloud" };

                        for _, descendant in pairs(u47:GetDescendants()) do
                            if descendant:IsA("PointLight") then
                                descendant.Color = Color3.new(0.635294, 0.454902, 1);
                                TweenService:Create(descendant, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
                                    Color = Color3.new(1, 0, 0)
                                }):Play();
                            end;
                        end;

                        task.spawn(function() -- Line: 521
                            -- upvalues: u49 (copy), u47 (copy), u48 (copy), u51 (copy), Random_new_ret (ref), dtwait (ref), Pivot (copy), u50 (copy)
                            local v52 = {};

                            while tick() - u49 < 2 do
                                for _, descendant in pairs(u47:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        local Mesh = descendant:FindFirstChild("Mesh");

                                        if Mesh then
                                            Mesh.Scale = Mesh.Scale + Vector3.new(u48.Value, 0, 0);
                                        elseif table.find(u51, descendant.Name) then
                                            local v53 = descendant.CFrame:ToObjectSpace(u47:GetPivot());
                                            local v54 = v52[descendant];

                                            if not v54 then
                                                v54 = Random_new_ret:NextNumber(0.5, 1);
                                                v52[descendant] = v54;
                                            end;

                                            descendant.CFrame = u47:GetPivot() * CFrame.new(0, -u48.Value * v54, 0) * v53:Inverse();
                                        elseif descendant.Name == "BallGl" then
                                            local v55 = u48.Value * 0.5;
                                            descendant.Size = descendant.Size + Vector3.new(v55, v55, v55 * 1);
                                        else
                                            descendant.Size = descendant.Size + Vector3.new(-u48.Value, u48.Value, -u48.Value);
                                        end;
                                    end;

                                    if descendant:IsA("Texture") and (not table.find(u51, descendant.Parent.Name) and descendant.Parent.Name == "CrackModel") then
                                        descendant.StudsPerTileU = descendant.StudsPerTileU + u48.Value;
                                        descendant.StudsPerTileV = descendant.StudsPerTileV + u48.Value;
                                        descendant.Parent.CFrame = descendant.Parent.CFrame * CFrame.Angles(0, math.rad(u48.Value) * 0.6, 0);
                                    end;
                                end;

                                dtwait(0.01);
                                u47:PivotTo(Pivot * CFrame.new(Random_new_ret:NextNumber(-u50.Value, u50.Value), Random_new_ret:NextNumber(-u50.Value, u50.Value), Random_new_ret:NextNumber(-u50.Value, u50.Value)));
                            end;
                        end);
                    end)();
                end,

                hand = function() -- Line: 574
                    -- upvalues: u43 (copy), FOV (ref), sequence1 (copy), EFP (ref), u8 (ref), VFXCoreEmitter (ref), u17 (ref), u37 (copy), u38 (copy), u39 (copy), u41 (ref), u35 (ref)
                    task.delay(0.6, function() -- Line: 576
                        -- upvalues: u43 (ref), FOV (ref)
                        for _, v in pairs(u43) do
                            v:AdjustSpeed(0);
                        end;

                        FOV = nil;
                    end);
                    task.wait(0.8);
                    local ScreenGui = Instance.new("ScreenGui");
                    ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
                    game.Debris:AddItem(ScreenGui, 15);
                    ScreenGui.IgnoreGuiInset = true;
                    local Frame = Instance.new("Frame");
                    Frame.Size = UDim2.new(1, 0, 1, 0);
                    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
                    Frame.Parent = ScreenGui;
                    game.Lighting.ClockTime = 0;
                    local v56 = sequence1["Ehhhidk MeshEmitter"]:Clone();
                    v56.Parent = EFP;
                    u8.CFrame = CFrame.new(0, 100000, 0);
                    VFXCoreEmitter.new(v56):SetAnchor(u8.CFrame * v56:GetAttribute("Offset"):Inverse());
                    local v57 = sequence1.Preload2:Clone();
                    v57.Parent = game.Players.LocalPlayer.PlayerGui;
                    game.Debris:AddItem(v57, 15);
                    table.insert(u17, v57);
                    task.wait(1);
                    u37:Stop();
                    u37:Destroy();
                    u38:Stop();
                    u39:Stop();
                    task.delay(0.3, function() -- Line: 616
                        -- upvalues: Frame (copy)
                        game:GetService("TweenService"):Create(Frame, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            BackgroundTransparency = 1
                        }):Play();
                    end);
                    u41 = true;
                    u35();
                end
            };
            local u59 = tick();

            for i, v in pairs(v58) do
                local u60 = nil;
                u60 = u38:GetMarkerReachedSignal(i):Connect(function() -- Line: 629
                    -- upvalues: u59 (copy), u60 (ref), v (copy)
                    if tick() - u59 > 13 then
                        return u60:Disconnect();
                    end;

                    return v();
                end);
                table.insert(u17, u60);
            end;

            task.spawn(function() -- Line: 642
                -- upvalues: TweenService3 (ref), u41 (ref), u28 (ref), Humanoid (ref), Char (ref), u44 (ref), u8 (ref), CFrameValue (copy), FOV (ref), NumberValue (copy), TweenService2 (ref), u38 (copy), u39 (copy), u40 (copy), Clouds (ref), Folder (ref), u32 (ref), u30 (ref), Char (ref), HumanoidRootPart (ref)
                local u61 = {};
                local NumberValue2 = Instance.new("NumberValue");
                game.Debris:AddItem(NumberValue2, 22);
                NumberValue2.Value = 0.1;
                TweenService3:Create(NumberValue2, TweenInfo.new(u61.LerpTime or 3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Value = 0.5
                }):Play();
                local u62 = false;
                local u63 = false;
                local u64 = nil;
                u64 = game:GetService("RunService").RenderStepped:Connect(function(p65) -- Line: 656
                    -- upvalues: u41 (ref), u28 (ref), Humanoid (ref), Char (ref), u62 (ref), u63 (ref), u44 (ref), u8 (ref), CFrameValue (ref), FOV (ref), u61 (copy), NumberValue2 (copy), NumberValue (ref), TweenService2 (ref), u64 (ref), u38 (ref), u39 (ref), u40 (ref), Clouds (ref), Folder (ref), u32 (ref), u30 (ref), Char (ref), HumanoidRootPart (ref)
                    local v66 = not u41;

                    if v66 then
                        local v67 = u28;
                        local v68 = v67 and v67.Parent;

                        if v68 then
                            if Humanoid.Health > 0 then
                                v68 = Char == game.Players.LocalPlayer.Character;
                            else
                                v68 = false;
                            end;
                        end;

                        v66 = not v68;
                    end;

                    if u41 then
                        u64:Disconnect();
                        u38:Stop();
                        u39:Stop();
                        u40:Stop();
                        u41 = true;

                        if v66 then
                            for _, descendant in pairs(workspace.Map:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.LocalTransparencyModifier = 0;
                                end;
                            end;

                            workspace:SetAttribute("MapInvis", nil);

                            if Clouds then
                                Clouds.Enabled = true;
                            end;

                            shared.SetCore(true, 3);
                            Folder:Destroy();
                            shared.smoothout(u8.CFrame);

                            if u32 and (u30 and (Char and (Char.Parent and Char:GetPivot().Position.Y < u30 - 25))) then
                                Char:PivotTo(u32);
                                HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            end;
                        end;
                    else
                        local v69 = u28;
                        local v70 = v69 and v69.Parent;

                        if v70 then
                            if Humanoid.Health > 0 then
                                v70 = Char == game.Players.LocalPlayer.Character;
                            else
                                v70 = false;
                            end;
                        end;

                        if v70 then
                            if not u62 then
                                u62 = true;
                            end;

                            if p65 > 0.08 and not u63 then
                                u63 = true;
                            end;

                            u44 = u44 + p65 * 60;
                            local math_ceil_ret = math.ceil(u44);
                            local v71 = tonumber(math_ceil_ret);

                            if u8.CameraType ~= Enum.CameraType.Scriptable then
                                u8.CameraType = Enum.CameraType.Scriptable;
                            end;

                            u8.CFrame = u28.Cam.CFrame * CFrameValue.Value + Vector3.new(0, 0, 0);

                            if FOV and not u41 then
                                local v72 = FOV;

                                if type(FOV) == "table" then
                                    local v73 = FOV[v71];

                                    if v73 == nil then
                                        v72 = nil;
                                    elseif u61.NoLerp or u61.NoLerpAfter and NumberValue2.Value == 0.5 then
                                        u8.FieldOfView = tonumber(v73);
                                        v72 = nil;
                                    else
                                        local FieldOfView = u8.FieldOfView;
                                        u8.FieldOfView = FieldOfView + (tonumber(v73) * NumberValue.Value - FieldOfView) * 0.25;
                                        v72 = nil;
                                    end;
                                end;

                                if v72 then
                                    v72 = v72:FindFirstChild((tostring(v71)));
                                end;

                                if v72 then
                                    local v74;

                                    if v72:IsA("NumberValue") then
                                        v74 = v72;
                                    else
                                        v74 = v72.Values:FindFirstChildOfClass("NumberValue");
                                    end;

                                    if u61.NoLerp or u61.NoLerpAfter and NumberValue2.Value == 0.5 then
                                        u8.FieldOfView = tonumber(v74.Value);

                                        return;
                                    end;

                                    local Eases = v72:FindFirstChild("Eases");

                                    if not Eases then
                                        local FieldOfView = u8.FieldOfView;
                                        u8.FieldOfView = FieldOfView + (tonumber(v74.Value) * NumberValue.Value - FieldOfView) * 0.25;

                                        return;
                                    end;

                                    local Params = Eases:FindFirstChild("Params");
                                    local v75;

                                    if Params then
                                        v75 = Params:FindFirstChild("Direction");
                                    else
                                        v75 = Params;
                                    end;

                                    if Params then
                                        Params = Params:FindFirstChild("Type");
                                    end;

                                    local v76 = v75 and v75.Value or "In";
                                    local v77 = Params and Params.Value or "Linear";
                                    local Value = game:GetService("TweenService"):GetValue(0.35, Enum.EasingStyle[v77], Enum.EasingDirection[v76]);
                                    TweenService2:Create(u8, TweenInfo.new(Value), {});
                                    u8.FieldOfView = u8.FieldOfView + (tonumber(v74.Value) - u8.FieldOfView) * Value * NumberValue.Value;
                                end;
                            end;
                        else
                            u64:Disconnect();
                            u38:Stop();
                            u39:Stop();
                            u40:Stop();
                            u41 = true;

                            if v66 then
                                for _, descendant in pairs(workspace.Map:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        descendant.LocalTransparencyModifier = 0;
                                    end;
                                end;

                                workspace:SetAttribute("MapInvis", nil);

                                if Clouds then
                                    Clouds.Enabled = true;
                                end;

                                shared.SetCore(true, 3);
                                Folder:Destroy();
                                shared.smoothout(u8.CFrame);

                                if u32 and (u30 and (Char and (Char.Parent and Char:GetPivot().Position.Y < u30 - 25))) then
                                    Char:PivotTo(u32);
                                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                end;
                            end;
                        end;
                    end;
                end);
            end);
        end;

        u35 = function() -- Line: 759, Name: FallSequence
            -- upvalues: vfx (copy), u28 (copy), HumanoidRootPart (ref), u26 (ref), u33 (copy), Cosmic (copy), Folder (copy), u17 (ref), TweenService3 (copy), u16 (ref), Humanoid (ref), u36 (copy), u8 (ref), u8 (ref), Clouds (copy), u32 (ref), u30 (ref), Char (ref), EFP (ref), VFXCoreEmitter (ref), PlayMesh (ref), dtwait (ref), u27 (ref), u22 (ref), CosmicAura (ref), u23 (ref), u2 (ref), Maid (ref), TweenService (ref), QuickFX (ref), Able (ref), PlayTween (ref), LifeScale (ref), PlayAttachment (ref), Random_new_ret (ref), CFrame2 (copy), RaiseZIndex (ref), ObjectService (ref), BeamLightning (ref), LoopService (ref), Folder2 (copy), Char (ref), TweenService2 (copy)
            local FallSequence = vfx.FallSequence;
            local FOV = require(script.FallSequence.FOV);
            u28:PivotTo(HumanoidRootPart.CFrame * u28:GetAttribute("Offset"):Inverse() * CFrame.new(0, 0, 0));
            local u78 = u26(99080785512879);
            local u79 = u28.AnimationController:LoadAnimation(script.FallSequence.Cam);
            local v80 = u33.AnimationController:LoadAnimation(script.FallSequence.Scene);
            local v81 = Cosmic.Meshs:Clone();
            v81:PivotTo(HumanoidRootPart.CFrame * v81:GetAttribute("Offset"):Inverse());
            v81.Parent = Folder;
            table.insert(u17, v81);
            local v82 = {};
            u78:Play();
            u79:Play();
            v80:Play();
            local CFrameValue = Instance.new("CFrameValue");
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            table.insert(u17, CFrameValue);
            table.insert(u17, NumberValue);
            table.insert(v82, u78);
            table.insert(v82, u79);
            table.insert(v82, v80);
            local u83 = 1492;

            for _, v in pairs(v82) do
                v.TimePosition = 24.866666666666667;
            end;

            local function ScreenCover() -- Line: 814
                -- upvalues: TweenService3 (ref)
                local ScreenGui = Instance.new("ScreenGui");
                ScreenGui.IgnoreGuiInset = true;
                ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
                game.Debris:AddItem(ScreenGui, 15);
                local Frame = Instance.new("Frame");
                Frame.Parent = ScreenGui;
                Frame.Size = UDim2.new(1, 0, 1, 0);
                Frame.BackgroundColor3 = Color3.new(0, 0, 0);
                TweenService3:Create(Frame, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                    BackgroundTransparency = 1
                }):Play();
            end;

            local u84 = false;

            local function u85() -- Line: 827
                -- upvalues: u84 (ref), u78 (copy), TweenService3 (ref), u16 (ref), Humanoid (ref), HumanoidRootPart (ref), u17 (ref), u79 (copy), u36 (ref), u8 (ref), u8 (ref), Clouds (ref), Folder (ref), u32 (ref), u30 (ref), Char (ref)
                if u84 then
                    return;
                end;

                u84 = true;
                u78:Stop();
                local CollectionService = game:GetService("CollectionService");
                task.delay(0, function() -- Line: 833
                    -- upvalues: TweenService3 (ref), u16 (ref), Humanoid (ref), HumanoidRootPart (ref), CollectionService (copy)
                    game.Players.LocalPlayer:GetAttribute("S_UltMusic");
                    TweenService3:Create(u16, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Volume = 2.35
                    }):Play();
                    Humanoid.Died:Once(function() -- Line: 841
                        -- upvalues: TweenService3 (ref), u16 (ref)
                        TweenService3:Create(u16, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 0
                        }):Play();
                    end);
                    task.wait(1);
                    shared.repfire({
                        Effect = "Music Transition",
                        Vol = true,
                        Theme = u16,
                        Root = HumanoidRootPart
                    });
                    CollectionService:AddTag(u16, "UltimateMusic");
                end);

                for _, v in pairs(u17) do
                    if typeof(v) == "RBXScriptConnection" then
                        v:Disconnect();
                    else
                        v:Destroy();
                    end;
                end;

                u79:Stop();
                u36:Stop();
                shared.smoothout(u8.CFrame);
                shared.SetCore(true, 3);
                task.delay(0.85, function() -- Line: 878
                    -- upvalues: u8 (ref)
                    game:GetService("TweenService"):Create(u8, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                    }):Play();
                end);

                if workspace:GetAttribute("MapInvis") then
                    for _, descendant in pairs(workspace.Map:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.LocalTransparencyModifier = 0;
                        end;
                    end;

                    workspace:SetAttribute("MapInvis", nil);
                end;

                if Clouds then
                    Clouds.Enabled = true;
                end;

                Folder:Destroy();

                if u32 and (u30 and (Char and (Char.Parent and Char:GetPivot().Position.Y < u30 - 25))) then
                    Char:PivotTo(u32);
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                end;
            end;

            local function GodFlesh() -- Line: 907
                -- upvalues: FallSequence (copy), EFP (ref), u17 (ref), VFXCoreEmitter (ref), u78 (copy), Char (ref), HumanoidRootPart (ref), PlayMesh (ref), dtwait (ref)
                local u86 = FallSequence.JustCCS:Clone();
                u86.Parent = EFP;
                table.insert(u17, u86);
                local u87 = VFXCoreEmitter.new(u86);
                u87:SetTime(24.866666666666667);
                u87:SetTime(u78.TimePosition);
                u87:Play();
                task.delay(3, function() -- Line: 919
                    -- upvalues: u87 (copy), u86 (copy)
                    u87:Destroy();
                    u86:Destroy();
                end);
                table.insert(u17, u87);
                local v88 = {};

                for _, child in pairs(FallSequence.Dast1:GetChildren()) do
                    if child:IsA("Part") then
                        local v89 = child:Clone();
                        game.Debris:AddItem(v89, 10);
                        v89:PivotTo(Char:GetPivot() * v89:GetAttribute("Offset"):Inverse());
                        v89.Parent = EFP;
                        v88[v89.Name] = v89;
                    end;
                end;

                for _, descendant in pairs(v88.Line:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                local u90 = FallSequence.Dast1.Attachment:Clone();
                game.Debris:AddItem(u90, 10);
                u90.Parent = Char.Torso;
                table.insert(u17, u90);

                for _, descendant in pairs(u90:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                task.delay(3, function() -- Line: 955
                    -- upvalues: u90 (copy)
                    for _, descendant in pairs(u90:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                task.spawn(function() -- Line: 963
                    -- upvalues: FallSequence (ref), HumanoidRootPart (ref), PlayMesh (ref), Char (ref), dtwait (ref)
                    local v91 = tick();

                    while tick() - v91 < 3 do
                        local v92 = FallSequence.FallWind:Clone();
                        v92:ScaleTo(0.5);
                        local v93, v94, v95 = HumanoidRootPart.CFrame:ToOrientation();
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Model = v92,
                            Anchor = CFrame.new(Char.Torso.Position) * CFrame.Angles(v93, v94, v95) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                        });
                        dtwait(0.1);
                    end;
                end);
            end;

            if u27 then
                task.delay(3.3, function() -- Line: 987
                end);
            else
                u27 = true;
                u85();
            end;

            local function inside() -- Line: 993
                -- upvalues: u22 (ref), u17 (ref), NumberValue (copy), TweenService3 (ref), Char (ref), u83 (ref), FOV (ref), u28 (ref), CosmicAura (ref), Clouds (ref), EFP (ref), u78 (copy), u79 (copy), u26 (ref), u32 (ref), HumanoidRootPart (ref), u36 (ref), u85 (copy), u23 (ref), u2 (ref), Maid (ref), vfx (ref), VFXCoreEmitter (ref), TweenService (ref), QuickFX (ref), Able (ref), PlayTween (ref), LifeScale (ref), PlayAttachment (ref), Random_new_ret (ref), dtwait (ref), CFrame2 (ref), PlayMesh (ref)
                u22(1);
                workspace:SetAttribute("MapInvis", true);
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                ColorCorrectionEffect.Parent = game.Lighting;
                ColorCorrectionEffect.Brightness = 1;
                table.insert(u17, ColorCorrectionEffect);
                NumberValue.Value = 0.8;
                TweenService3:Create(NumberValue, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    Value = 1.4
                }):Play();
                local u96 = Char;
                u83 = 1850;
                FOV = require(script.FallSequence.FOVBeam);
                u28:PivotTo(u28:GetPivot() * CFrame.new(0, -17, 0));
                CosmicAura.On({
                    Char = Char
                });

                if Clouds then
                    Clouds.Enabled = true;
                end;

                local MainBeam = EFP:FindFirstChild("MainBeam");

                if MainBeam then
                    MainBeam:SetAttribute("Done", true);
                end;

                for _, child in pairs(EFP:GetChildren()) do
                    if child.Name ~= "CosmicAura" then
                        child:Destroy();
                    end;
                end;

                local v97 = {};
                u78:Stop();
                u79:Stop();
                local v98 = u26(80897999245441);
                Char:PivotTo(u32);
                HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                v98:Play();
                u36:Play();
                table.insert(v97, v98);
                table.insert(v97, u36);

                for _, v in pairs(v97) do
                    v.TimePosition = 30.833333333333332;
                end;

                u36:GetMarkerReachedSignal("end"):Connect(function() -- Line: 1060
                    -- upvalues: u36 (ref), u85 (ref), u23 (ref)
                    u36:Stop();
                    u85();
                    u23 = true;
                end);
                TweenService3:Create(ColorCorrectionEffect, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    Brightness = 0
                }):Play();
                local u99 = setmetatable({}, u2);
                u99._maid = Maid.new();
                local u100 = false;

                local function _() -- Line: 1080
                    -- upvalues: u100 (ref), u99 (copy)
                    if not u100 then
                        u100 = true;
                        u99._maid:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 1087
                    -- upvalues: u100 (ref), u99 (copy)
                    if not u100 then
                        u100 = true;
                        u99._maid:doCleaning();
                    end;
                end);
                local beam = vfx.beam;
                VFXCoreEmitter.new(beam["AfterBeam MeshEmitter"]):Play();

                for i, v in pairs({
                    fall = function() -- Line: 1099
                        -- upvalues: vfx (ref), u96 (copy), u99 (copy), TweenService (ref), QuickFX (ref), Able (ref), PlayTween (ref), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref)
                        for _, descendant in pairs(workspace.Map:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.LocalTransparencyModifier = 0;
                            end;
                        end;

                        workspace:SetAttribute("MapInvis", nil);
                        task.spawn(function() -- Line: 1103, Name: FallEvent
                            -- upvalues: vfx (ref), u96 (ref), u99 (ref), TweenService (ref), QuickFX (ref), Able (ref), PlayTween (ref), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref)
                            local fallvfx = vfx.fallvfx;
                            require(script.Parent.CosmicLandbubble):Attack(u96);
                            task.wait(0.1);
                            local v101 = u99._maid:give(Instance.new("Highlight"));
                            v101.FillTransparency = 0;
                            v101.OutlineTransparency = 1;
                            v101.FillColor = Color3.fromRGB(255, 255, 255);
                            v101.Parent = u96;
                            TweenService:Create(v101, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                FillTransparency = 1
                            }):Play();
                            local u102 = QuickFX({
                                FX = fallvfx.portal2,
                                Maid = u99._maid,
                                Anchor = u96:GetPivot() * fallvfx.portal2:GetAttribute("Offset"):Inverse() * CFrame.new(0, 1, -9)
                            });
                            local u103 = u99._maid:give(Instance.new("NumberValue"));
                            u99._maid:giveTask(u103.Changed:Connect(function() -- Line: 1122
                                -- upvalues: u102 (copy), u103 (copy)
                                u102:ScaleTo(u103.Value);
                            end));
                            u102:ScaleTo(0.01);
                            TweenService:Create(u103, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 1.5
                            }):Play();
                            u103.Value = u102:GetScale();

                            for _, descendant in pairs(u102:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    local Lifetime = descendant.Lifetime;
                                    descendant.Lifetime = NumberRange.new(Lifetime.Min / 3, Lifetime.Max / 3);
                                    descendant.Rate = descendant.Rate * 3;
                                elseif descendant:IsA("Beam") then
                                    descendant.TextureSpeed = descendant.TextureSpeed * 3;
                                end;
                            end;

                            task.delay(0.6, function() -- Line: 1141
                                -- upvalues: Able (ref), u102 (copy), PlayTween (ref), TweenService (ref)
                                Able({
                                    On = false,
                                    FX = u102
                                });

                                for _, descendant in pairs(u102:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        PlayTween(descendant, {
                                            Time = 0.35,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new(1)
                                            }
                                        });
                                    elseif descendant:IsA("PointLight") then
                                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Range = 0
                                        }):Play();
                                    end;
                                end;
                            end);
                            task.spawn(function() -- Line: 1152
                                -- upvalues: fallvfx (copy), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (ref)
                                local u104 = fallvfx["mr cool additions MeshEmitter1"]:Clone();
                                u104.Name = "1";
                                u104.Parent = EFP;
                                game.Debris:AddItem(u104, 10);
                                local u105 = VFXCoreEmitter.new(u104);
                                u105:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(0, 24, -2) * CFrame.Angles(0, 0, 0));
                                u105:SetScale(0.2);
                                u105:SetTime(3.18);
                                u105:SetSpeed(0.5);
                                u105:Play();
                                u105:OnCompleted(function() -- Line: 1171
                                    -- upvalues: u104 (copy), u105 (copy)
                                    u104:Destroy();
                                    u105:Destroy();
                                end);
                                task.delay(1, function() -- Line: 1176
                                    -- upvalues: u105 (copy)
                                    u105:SetSpeed(1.8);
                                end);
                                local u106 = fallvfx["mr cool additions MeshEmitter1"]:Clone();
                                u106.Name = "1";
                                u106.Parent = EFP;
                                game.Debris:AddItem(u106, 10);
                                local u107 = VFXCoreEmitter.new(u106);
                                u107:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(-2, 24, -2) * CFrame.new(0, 0, 20) * CFrame.Angles(0, 2.007128639793479, 0));
                                u107:SetScale(0.2);
                                u107:SetTime(3.18);
                                u107:SetSpeed(0.5);
                                u107:Play();
                                u107:OnCompleted(function() -- Line: 1196
                                    -- upvalues: u106 (copy), u107 (copy)
                                    u106:Destroy();
                                    u107:Destroy();
                                end);
                                task.delay(0.5, function() -- Line: 1201
                                    -- upvalues: u107 (copy), u106 (copy)
                                    u107:Destroy();
                                    u106:Destroy();
                                end);
                            end);
                            task.wait(0.5);
                            task.spawn(function() -- Line: 1211
                                -- upvalues: fallvfx (copy), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (ref)
                                local u108 = fallvfx["mr cool additions MeshEmitter1"]:Clone();
                                u108.Parent = EFP;
                                game.Debris:AddItem(u108, 10);
                                local u109 = VFXCoreEmitter.new(u108);
                                u109:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(0, -0.6000000000000001, -2));
                                u109:SetScale(0.020000000000000004);
                                u109:SetTime(2);
                                u109:Play();
                                u109:OnCompleted(function() -- Line: 1230
                                    -- upvalues: u108 (copy), u109 (copy)
                                    u108:Destroy();
                                    u109:Destroy();
                                end);
                                local u110 = fallvfx["mr cool additions MeshEmitter1"]:Clone();
                                u110.Parent = EFP;
                                game.Debris:AddItem(u110, 10);
                                local u111 = VFXCoreEmitter.new(u110);
                                u111:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(0, 24, -2));
                                u111:SetScale(0.2);
                                u111:SetTime(2.5);
                                u111:SetSpeed(1);
                                u111:Play();
                                u111:OnCompleted(function() -- Line: 1250
                                    -- upvalues: u110 (copy), u111 (copy)
                                    u110:Destroy();
                                    u111:Destroy();
                                end);
                            end);
                            local u112 = nil;
                            task.delay(0.1, function() -- Line: 1262
                                -- upvalues: u112 (ref), QuickFX (ref), fallvfx (copy), u99 (ref), HumanoidRootPart (ref)
                                u112 = QuickFX({
                                    FX = fallvfx.flooraura,
                                    Maid = u99._maid,
                                    Anchor = HumanoidRootPart.CFrame * fallvfx.flooraura:GetAttribute("Offset"):Inverse()
                                });
                                u112:ScaleTo(3);

                                for _, descendant in pairs(u112:GetDescendants()) do
                                    if descendant:IsA("PointLight") then
                                        descendant.Range = 13;
                                        descendant.Color = Color3.new(0.85098, 0, 1);
                                    end;
                                end;
                            end);
                            task.delay(3.5, function() -- Line: 1281
                                -- upvalues: u112 (ref), TweenService (ref)
                                for _, descendant in pairs(u112:GetDescendants()) do
                                    if descendant:IsA("PointLight") then
                                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Brightness = 0
                                        }):Play();
                                    end;
                                end;
                            end);
                            local v113 = QuickFX({
                                FX = fallvfx.balls,
                                Maid = u99._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                            });
                            LifeScale({
                                Scale = 0.1,
                                FX = v113.Part.Attachment
                            });
                            LifeScale({
                                Scale = 1,
                                FX = v113.Part.Hit9
                            });
                            v113:ScaleTo(1.3);

                            for _, descendant in pairs(v113:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    local Attribute = descendant:GetAttribute("EmitCount");

                                    if Attribute then
                                        descendant:Emit(Attribute);
                                    end;
                                end;
                            end;

                            task.delay(1.5, function() -- Line: 1320
                                -- upvalues: u112 (ref)
                                for _, descendant in pairs(u112:GetDescendants()) do
                                    if descendant.Name == "up" then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                task.wait(1.5);

                                for _, descendant in pairs(u112:GetDescendants()) do
                                    if string.match(string.lower(descendant.Name), "specs") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                            task.delay(4, function() -- Line: 1339
                                -- upvalues: Able (ref), u112 (ref), PlayAttachment (ref)
                                Able({
                                    On = false,
                                    FX = u112
                                });
                                PlayAttachment(u112);
                                task.wait(0.15);
                            end);
                            local u114 = QuickFX({
                                FX = fallvfx.Side,
                                Maid = u99._maid,
                                Anchor = HumanoidRootPart.CFrame * fallvfx.Side:GetAttribute("Offset"):Inverse()
                            });
                            u114:ScaleTo(2);
                            task.delay(0.1, function() -- Line: 1360
                                -- upvalues: Able (ref), u114 (copy), PlayTween (ref)
                                Able({
                                    On = false,
                                    FX = u114
                                });

                                for _, descendant in pairs(u114:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        PlayTween(descendant, {
                                            Time = 1,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new(1)
                                            }
                                        });
                                    end;
                                end;
                            end);
                        end);
                    end,

                    omg = function() -- Line: 1376
                        -- upvalues: vfx (ref), EFP (ref), u99 (copy), u96 (copy), HumanoidRootPart (ref)
                        local fallvfx = vfx.fallvfx;
                        task.spawn(function() -- Line: 1379, Name: OmgEvent
                            -- upvalues: EFP (ref), fallvfx (copy), u99 (ref), u96 (ref), HumanoidRootPart (ref)
                            (function() -- Line: 1380, Name: Effect
                                -- upvalues: EFP (ref), fallvfx (ref), u99 (ref), u96 (ref), HumanoidRootPart (ref)
                                game:GetService("RunService");
                                game:GetService("ReplicatedStorage");
                                game:GetService("TweenService");
                                local u115 = require(game.ReplicatedStorage.Resources.CosmicMods.GroundCrack).new(fallvfx.CrackModel:Clone(), CFrame.new(0, 0, 0));
                                local v116 = u115.Model:GetExtentsSize().X / 2 - 5;
                                local v117 = u115.Model:GetExtentsSize().Z / 2 - 5;
                                u115:setSize((Vector3.new(v116, 0.1, v117)));
                                u115.SurfaceGui.ClipsDescendants = false;
                                local _ = u115.Model:GetPivot() * CFrame.new(0, 4, 0) * CFrame.Angles(0.6108652381980153, 0, 0) * CFrame.new(0, 2, 0);
                                local u118 = u99._maid:give(game.StarterPlayer.StarterCharacter:Clone());
                                u118.Parent = u115.Viewport.WorldModel;
                                local u119 = {};
                                local u120 = {};

                                for _, child in pairs(u118:GetChildren()) do
                                    if child.Name == "TEMPLATE" then
                                        child:Destroy();
                                    end;
                                end;

                                local success, result = pcall(function() -- Line: 1444
                                    return game.Players:GetHumanoidDescriptionFromUserId(game.Players.LocalPlayer.UserId);
                                end);

                                if success and result then
                                    pcall(function() -- Line: 1448
                                        -- upvalues: u118 (ref), result (copy)
                                        u118.Humanoid:ApplyDescription(result);
                                    end);
                                end;

                                task.delay(4, function() -- Line: 1460
                                    -- upvalues: u115 (copy), u118 (ref), u120 (copy)
                                    u115:Destroy();

                                    if u118 then
                                        u118:Destroy();
                                    end;

                                    for _, v in pairs(u120) do
                                        v:Destroy();
                                    end;
                                end);
                                task.spawn(function() -- Line: 1472
                                    -- upvalues: u115 (copy), u96 (ref), u99 (ref), fallvfx (ref), EFP (ref), u120 (copy), HumanoidRootPart (ref), u118 (ref), u119 (copy)
                                    u115:setSize(Vector3.new(11.6, 2.4, 11.6));
                                    u115.Model:ScaleTo(24.72);

                                    local function MirrorPartName(p121: string) -- Line: 1487
                                        if p121:find("^Left ") then
                                            return p121:gsub("^Left ", "Right ");
                                        end;

                                        if p121:find("^Right ") then
                                            return p121:gsub("^Right ", "Left ");
                                        end;

                                        return p121;
                                    end;

                                    local v122 = {
                                        ["Right Arm"] = "Right Shoulder",
                                        ["Left Arm"] = "Left Shoulder",
                                        ["Right Leg"] = "Right Hip",
                                        ["Left Leg"] = "Left Hip",
                                        Head = "Neck",
                                        Torso = "RootJoint"
                                    };

                                    local function MirrorCFrame(p123) -- Line: 1496
                                        local Position = p123.Position;
                                        local RightVector = p123.RightVector;
                                        local UpVector = p123.UpVector;
                                        local v124 = -p123.LookVector;

                                        local function reflect(p125: vector) -- Line: 1503
                                            return Vector3.new(-p125.X, p125.Y, p125.Z);
                                        end;

                                        local v126 = -Vector3.new(-RightVector.X, RightVector.Y, RightVector.Z);
                                        local Vector3_new_ret = Vector3.new(-UpVector.X, UpVector.Y, UpVector.Z);
                                        local Vector3_new_ret2 = Vector3.new(-v124.X, v124.Y, v124.Z);
                                        local Vector3_new_ret3 = Vector3.new(-Position.X, Position.Y, Position.Z);

                                        return CFrame.fromMatrix(Vector3_new_ret3, v126, Vector3_new_ret, Vector3_new_ret2);
                                    end;

                                    for _, v in pairs({ "Right Leg", "Left Leg" }) do
                                        local v127 = u96:FindFirstChild(v);

                                        if v127 then
                                            local v128 = u99._maid:give(fallvfx.step:Clone());
                                            v128.Parent = EFP;
                                            u120[v127] = v128;
                                        end;
                                    end;

                                    local v129 = tick();

                                    while tick() - v129 < 30 and (u115 and (u115.Model and u115.Model.Parent)) do
                                        u115:setCFrame(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 2.07, -3) * CFrame.Angles(0, 0, 0));

                                        if u118 and u118.Parent then
                                            u118:PivotTo(HumanoidRootPart:GetPivot() * CFrame.new(0, HumanoidRootPart.Size.Y * -3, 0) * CFrame.Angles(3.141592653589793, 3.141592653589793, 0));

                                            for i, v in pairs(u120) do
                                                if i and (v and v.Parent) then
                                                    local v130 = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.475, 0);
                                                    v:PivotTo(CFrame.new(i.Position.X, v130.Position.Y, i.Position.Z));
                                                end;
                                            end;

                                            for _, child in pairs(u118:GetChildren()) do
                                                if child:IsA("BasePart") then
                                                    local v131 = v122[child.Name];

                                                    if v131 then
                                                        local v132 = u118:FindFirstChild("Torso") and u118.Torso:FindFirstChild(v131) or u118:FindFirstChild("HumanoidRootPart") and u118.HumanoidRootPart:FindFirstChild(v131);

                                                        if v132 then
                                                            v132.C0 = CFrame.new();
                                                            local Name = child.Name;

                                                            if Name:find("^Left ") then
                                                                Name = Name:gsub("^Left ", "Right ");
                                                            elseif Name:find("^Right ") then
                                                                Name = Name:gsub("^Right ", "Left ");
                                                            end;

                                                            local v133 = u96:FindFirstChild(Name or child.Name);

                                                            if v133 then
                                                                if child.Name == "Torso" then
                                                                    v132.C1 = MirrorCFrame((v133.CFrame:ToObjectSpace(u96.HumanoidRootPart.CFrame)));
                                                                else
                                                                    v132.C1 = MirrorCFrame((v133.CFrame:ToObjectSpace(u96.Torso.CFrame)));
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;

                                        for _, child in pairs(u115.Model:GetChildren()) do
                                            if child.Name == "untitled" then
                                                child:PivotTo(child:GetPivot() * CFrame.Angles(0, 0.0005235987755982988, 0));
                                            end;
                                        end;

                                        for i, v in pairs(u119) do
                                            v.Total = v.Total + v.Spin.Value;
                                            i:PivotTo(u115.Model:GetPivot() * CFrame.new(0, 5 - tonumber(i.Name) * 0.3, 0) * CFrame.Angles(0.08726646259971647, 0, 0) * CFrame.new(0, 2, 0) * CFrame.Angles(0, v.angle + math.rad(v.Total), 0) * CFrame.new(0, 0, v.Distance) * CFrame.Angles(1.5707963267948966, 0, 3.141592653589793));
                                        end;

                                        game:GetService("RunService").Heartbeat:Wait();
                                    end;
                                end);
                            end)();
                        end);
                    end,

                    step = function() -- Line: 1605
                        -- upvalues: TweenService3 (ref), vfx (ref), u99 (copy), QuickFX (ref), HumanoidRootPart (ref), PlayAttachment (ref), EFP (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                        task.spawn(function() -- Line: 1606, Name: LegEvent
                            -- upvalues: TweenService3 (ref), vfx (ref), u99 (ref), QuickFX (ref), HumanoidRootPart (ref), PlayAttachment (ref), EFP (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                            for _, child in pairs(game.Lighting:GetChildren()) do
                                if child.Name == "CosmicField" then
                                    TweenService3:Create(child, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        NearIntensity = 0,
                                        FarIntensity = 0
                                    }):Play();
                                end;
                            end;

                            local fallvfx = vfx.fallvfx;
                            local u134 = u99._maid:give(fallvfx["dragon trail"]:Clone());
                            local u135 = {};
                            task.delay(0.5, function() -- Line: 1622
                                -- upvalues: QuickFX (ref), fallvfx (copy), u99 (ref), HumanoidRootPart (ref), PlayAttachment (ref)
                                PlayAttachment((QuickFX({
                                    FX = fallvfx.leg,
                                    Maid = u99._maid,
                                    Anchor = HumanoidRootPart.CFrame * fallvfx.leg:GetAttribute("Offset"):Inverse()
                                })));
                            end);
                            local u136 = u99._maid:give(Instance.new("CFrameValue"));
                            u136.Value = CFrame.new(0, -0.5, 0);
                            local u137 = u99._maid:give(Instance.new("NumberValue"));
                            u137.Value = 5;
                            local u138 = u99._maid:give(Instance.new("NumberValue"));
                            u138.Value = 1;
                            task.delay(0.5, function() -- Line: 1637
                                -- upvalues: u135 (copy), u134 (copy), u138 (copy), u137 (copy), u136 (copy)
                                u135[u134] = {
                                    total = -60,
                                    distance = u138,
                                    Spin = u137,
                                    Offset = u136
                                };
                            end);
                            task.spawn(function() -- Line: 1642
                                -- upvalues: u99 (ref), EFP (ref), HumanoidRootPart (ref), Random_new_ret (ref), TweenService (ref)
                                task.wait(0.5);
                                local v139 = u99._maid:give(Instance.new("Model"));
                                v139.Name = "legparts";
                                v139.Parent = EFP;
                                local v140 = u99._maid:give(Instance.new("Highlight"));
                                v140.FillTransparency = 1;
                                v140.DepthMode = Enum.HighlightDepthMode.Occluded;
                                v140.Parent = v139;

                                for i = 1, 15 do
                                    local v141 = HumanoidRootPart.CFrame * CFrame.new(
                                        0.187666506,
                                        1.98115647,
                                        2.03225183,
                                        0.977235913,
                                        -0.141425863,
                                        -0.158140242,
                                        0.134847969,
                                        0.989520073,
                                        -0.0516338125,
                                        0.163785294,
                                        0.0291335285,
                                        0.986065447
                                    ):Inverse() * CFrame.new(Random_new_ret:NextNumber(-1, 1), 0, Random_new_ret:NextNumber(-1, 1));
                                    local RaycastParams_new_ret2 = RaycastParams.new();
                                    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                                    RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
                                    local v142 = game.Workspace:Raycast(v141.Position, Vector3.new(0, -20, 0), RaycastParams_new_ret2);
                                    local v143;

                                    if v142 then
                                        local u144 = u99._maid:give(Instance.new("Part"));
                                        u144.Material = v142.Material;
                                        u144.Color = v142.Instance.Color;
                                        u144.Anchored = true;
                                        u144.Name = "Idek2";
                                        u144.CanCollide = false;
                                        u144.Size = Vector3.new(0, 0, 0);
                                        local v145 = Random_new_ret:NextNumber(0.03, 0.1);
                                        TweenService:Create(u144, TweenInfo.new(Random_new_ret:NextNumber(0.05, 0.1), Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(v145, v145, v145)
                                        }):Play();
                                        u144.CanCollide = false;
                                        local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(0.5, 2), Enum.EasingStyle.Sine);
                                        local v146 = {};
                                        local CFrame_new = CFrame.new;
                                        local Position = v142.Position;
                                        local v147 = Random_new_ret:NextNumber(0.5, 1.5);
                                        v146.CFrame = CFrame_new(Position + Vector3.new(0, v147, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4));
                                        TweenService:Create(u144, TweenInfo_new_ret, v146):Play();
                                        task.delay(0.1, function() -- Line: 1677
                                            -- upvalues: TweenService (ref), u144 (copy), Random_new_ret (ref)
                                            TweenService:Create(u144, TweenInfo.new(Random_new_ret:NextNumber(0.5, 1.5), Enum.EasingStyle.Sine), {
                                                Size = Vector3.new(0, 0, 0)
                                            }):Play();
                                        end);
                                        u144.CFrame = CFrame.new(v142.Position + Vector3.new(0, -u144.Size.Y, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4));
                                        u144.Parent = v139;
                                        v143 = i;
                                    else
                                        v143 = i;
                                    end;
                                end;
                            end);
                            task.wait(0.1);
                            local v148 = u99._maid:give(fallvfx["dragon trail2"]:Clone());
                            v148.Parent = EFP;
                            local v149 = u99._maid:give(Instance.new("CFrameValue"));
                            v149.Value = CFrame.new(0, -1, 0);
                            TweenService:Create(v149, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                Value = CFrame.new(0, 1, 0)
                            }):Play();
                            local v150 = u99._maid:give(Instance.new("NumberValue"));
                            v150.Value = 4;
                            local v151 = u99._maid:give(Instance.new("NumberValue"));
                            v151.Value = 0.6;
                            TweenService:Create(v151, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = 1
                            }):Play();
                            u135[v148] = {
                                total = 0,
                                distance = v151,
                                Spin = v150,
                                Offset = v149
                            };
                            v148:ScaleTo(0.7);
                            local v152 = u99._maid:give(fallvfx["dragon trail2"]:Clone());
                            v152.Parent = EFP;
                            local v153 = u99._maid:give(Instance.new("CFrameValue"));
                            v153.Value = CFrame.new(0, -1, 0);
                            TweenService:Create(v153, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                Value = CFrame.new(0, 3, 0)
                            }):Play();
                            local v154 = u99._maid:give(Instance.new("NumberValue"));
                            v154.Value = 6;
                            local v155 = u99._maid:give(Instance.new("NumberValue"));
                            v155.Value = 1.6;
                            TweenService:Create(v155, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = 2
                            }):Play();
                            u135[v152] = {
                                total = -60,
                                distance = v155,
                                Spin = v154,
                                Offset = v153
                            };
                            v152:ScaleTo(0.3);

                            for i = 1, 4 do
                                local u156 = u99._maid:give(fallvfx["dragon trail2"]:Clone());
                                u156.Parent = EFP;
                                local u157 = u99._maid:give(Instance.new("CFrameValue"));
                                u157.Value = CFrame.new(0, -1, 0);
                                TweenService:Create(u157, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                    Value = CFrame.new(0, i + 3, 0)
                                }):Play();
                                local u158 = u99._maid:give(Instance.new("NumberValue"));
                                u158.Value = 6 - i;
                                local u159 = u99._maid:give(Instance.new("NumberValue"));
                                u159.Value = 1.6;
                                TweenService:Create(u159, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                    Value = i + 5
                                }):Play();
                                task.delay(0.5, function() -- Line: 1736
                                    -- upvalues: u135 (copy), u156 (copy), u159 (copy), u158 (copy), u157 (copy), i (copy)
                                    u135[u156] = {
                                        total = -60,
                                        distance = u159,
                                        Spin = u158,
                                        Offset = u157
                                    };
                                    u156:ScaleTo(i + 1);
                                end);
                                local _ = i;
                            end;

                            task.spawn(function() -- Line: 1745
                                -- upvalues: u135 (copy), HumanoidRootPart (ref), EFP (ref), dtwait (ref)
                                local v160 = tick();

                                while tick() - v160 < 2.5 do
                                    for i, v in pairs(u135) do
                                        v.total = v.total + v.Spin.Value;
                                        local _ = v.ogpivot;
                                        i:PivotTo(HumanoidRootPart.CFrame * CFrame.new(
                                            0.187666506,
                                            1.98115647,
                                            2.03225183,
                                            0.977235913,
                                            -0.141425863,
                                            -0.158140242,
                                            0.134847969,
                                            0.989520073,
                                            -0.0516338125,
                                            0.163785294,
                                            0.0291335285,
                                            0.986065447
                                        ):Inverse() * v.Offset.Value * CFrame.Angles(0, math.rad(v.total), 0) * CFrame.new(0, 0, v.distance.Value));
                                        i.Parent = EFP;
                                    end;

                                    dtwait(0.01);
                                end;
                            end);
                        end);
                    end
                }) do
                    local v161 = v98:GetMarkerReachedSignal(i):Connect(v);
                    u99._maid:give(v161);
                end;

                task.spawn(function() -- Line: 1781, Name: FirstEvent
                    -- upvalues: QuickFX (ref), beam (copy), u99 (copy), u96 (copy), PlayTween (ref), dtwait (ref), TweenService (ref), CFrame2 (ref), Random_new_ret (ref), PlayMesh (ref), Able (ref), EFP (ref), u2 (ref), Maid (ref)
                    local function WindBeams() -- Line: 1786
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), PlayTween (ref), dtwait (ref)
                        task.delay(0.7, function() -- Line: 1787
                            -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), PlayTween (ref), dtwait (ref)
                            local v162 = QuickFX({
                                FX = beam["wind beams"],
                                Maid = u99._maid,
                                Anchor = u96:GetPivot() * CFrame.new(0, 47, 0)
                            });

                            for _, descendant in pairs(v162:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    local Transparency = descendant.Transparency;
                                    descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                    PlayTween(descendant, {
                                        Time = 0.8,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = Transparency
                                        }
                                    });
                                end;
                            end;

                            dtwait(0.9);

                            for _, descendant in pairs(v162:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.9,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.9);
                                end;
                            end;
                        end);
                    end;

                    local function WindStuff() -- Line: 1809
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref), dtwait (ref)
                        local u163 = QuickFX({
                            FX = beam.Test,
                            Maid = u99._maid,
                            Anchor = u96:GetPivot() * CFrame.new(0, 47, 0)
                        });
                        game.Debris:AddItem(u163, 3.8);
                        local u164 = u99._maid:give(Instance.new("NumberValue"));
                        u99._maid:giveTask(u164.Changed:Connect(function() -- Line: 1817
                            -- upvalues: u163 (copy), u164 (copy)
                            u163:ScaleTo(u164.Value);
                        end));
                        local u165 = u99._maid:give(Instance.new("NumberValue"));
                        u165.Value = 15;
                        TweenService:Create(u165, TweenInfo.new(1.4, Enum.EasingStyle.Sine), {
                            Value = 3
                        }):Play();
                        u163:ScaleTo(0.1);
                        u164.Value = u163:GetScale();
                        TweenService:Create(u164, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            Value = 3
                        }):Play();
                        task.spawn(function() -- Line: 1838
                            -- upvalues: u163 (copy), u165 (copy), dtwait (ref)
                            local v166 = tick();
                            local Pivot = u163:GetPivot();
                            local v167 = 0;

                            while tick() - v166 < 3 do
                                v167 = v167 + 1;

                                for i, child in pairs(u163:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        child.CFrame = child.CFrame * CFrame.Angles(0, math.rad(i) * u165.Value, 0);
                                    end;
                                end;

                                u163:PivotTo(Pivot * CFrame.new(0, v167 * 0.1, 0));
                                dtwait(0.01);
                            end;
                        end);
                    end;

                    local function Main() -- Line: 1857
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref), dtwait (ref)
                        task.spawn(function() -- Line: 1858
                            -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref), dtwait (ref)
                            local v168 = QuickFX({
                                FX = beam.Cubes2,
                                Maid = u99._maid,
                                Anchor = u96:GetPivot() * beam.Cubes:GetAttribute("Offset"):Inverse() * CFrame.Angles(0, 0, 0)
                            });
                            v168:ScaleTo(2);
                            game.Debris:AddItem(v168, 3.8);
                            local v169 = QuickFX({
                                FX = beam.RoomReal22,
                                Maid = u99._maid,
                                Anchor = u96:GetPivot() * beam.Cubes:GetAttribute("Offset"):Inverse()
                            });
                            v169:ScaleTo(2.5);
                            game.Debris:AddItem(v169, 3.8);

                            for _, descendant in pairs(v169:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Texture") then
                                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;

                            task.delay(3.8, function() -- Line: 1877
                            end);
                            local v170 = tick();
                            local v171 = 0;

                            while tick() - v170 < 3 do
                                v171 = v171 + 1;
                                v169:PivotTo(v169:GetPivot() * CFrame.Angles(0, 0, 0.0017453292519943296));
                                dtwait(0.01);
                            end;
                        end);
                    end;

                    local function White() -- Line: 1896
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref)
                        task.spawn(function() -- Line: 1897
                            -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref)
                            local v172 = QuickFX({
                                FX = beam.RoomReal2,
                                Maid = u99._maid,
                                Anchor = u96:GetPivot() * beam.Cubes:GetAttribute("Offset"):Inverse()
                            });
                            v172:ScaleTo(2.5);
                            game.Debris:AddItem(v172, 3.8);
                            local Highlight = Instance.new("Highlight");
                            Highlight.Parent = v172;
                            Highlight.FillColor = Color3.new(1, 1, 1);
                            Highlight.FillTransparency = 0;
                            Highlight.OutlineTransparency = 1;
                            local v173 = u99._maid:give(Instance.new("Highlight"));
                            v173.Parent = u96;
                            v173.FillColor = Color3.new(1, 1, 1);
                            v173.FillTransparency = 0.999;
                            v173.OutlineTransparency = 1;

                            for _, descendant in pairs(v172:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Texture") then
                                    descendant.Transparency = 0;
                                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;
                        end);
                    end;

                    local function Beams() -- Line: 1967
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), TweenService (ref), PlayTween (ref), CFrame2 (ref)
                        local function CloudBeam(p174) -- Line: 1968
                            -- upvalues: QuickFX (ref), beam (ref), u99 (ref), TweenService (ref), PlayTween (ref)
                            local v175 = QuickFX({
                                FX = beam.CloudBeam,
                                Maid = u99._maid,
                                Anchor = p174
                            });
                            v175:ScaleTo(0.2);

                            for _, descendant in pairs(v175:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    local TextureSpeed = descendant.TextureSpeed;
                                    descendant.FaceCamera = true;
                                    local Transparency = descendant.Transparency;
                                    descendant.Width0 = descendant.Width0 * 2;
                                    descendant.Width1 = descendant.Width1 * 2;
                                    descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                    TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                                        TextureSpeed = TextureSpeed * -295
                                    }):Play();
                                    task.delay(0.15, function() -- Line: 1985
                                        -- upvalues: PlayTween (ref), descendant (copy), Transparency (copy)
                                        PlayTween(descendant, {
                                            Time = 0.15,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = Transparency
                                            }
                                        });
                                    end);
                                end;
                            end;

                            game.Debris:AddItem(v175, 3);
                        end;

                        task.delay(0.3, function() -- Line: 1997
                            -- upvalues: CloudBeam (copy), CFrame2 (ref)
                            CloudBeam(CFrame2 * CFrame.new(
                                -51,
                                7.93533087,
                                1.0231297,
                                -4.37113883e-8,
                                1,
                                4.37113883e-8,
                                1,
                                4.37113918e-8,
                                -4.37113847e-8,
                                -4.37113883e-8,
                                4.37113847e-8,
                                -1
                            ):Inverse());
                            CloudBeam(CFrame2 * CFrame.new(
                                -51,
                                -9.0646677,
                                31.0231304,
                                -4.37113883e-8,
                                1,
                                4.37113883e-8,
                                1,
                                4.37113918e-8,
                                -4.37113847e-8,
                                -4.37113883e-8,
                                4.37113847e-8,
                                -1
                            ):Inverse());
                            CloudBeam(CFrame2 * CFrame.new(
                                -51,
                                -1.02313006,
                                -22.0646687,
                                -4.37113883e-8,
                                1,
                                4.37113883e-8,
                                0,
                                -4.37113883e-8,
                                1,
                                1,
                                4.37113883e-8,
                                1.91068547e-15
                            ):Inverse());
                            CloudBeam(CFrame2 * CFrame.new(
                                51,
                                -41.0231285,
                                -18.0646687,
                                -4.37113883e-8,
                                1,
                                4.37113883e-8,
                                0,
                                -4.37113883e-8,
                                1,
                                1,
                                4.37113883e-8,
                                1.91068547e-15
                            ):Inverse());
                        end);
                    end;

                    local function Rift() -- Line: 2009
                        -- upvalues: beam (ref)
                        task.delay(0.7, function() -- Line: 2010
                            -- upvalues: beam (ref)
                            require(beam.AuraStuff.Rift):Create(CFrame.new(0, 85, 0), Color3.fromRGB(112, 145, 255), 1, 2);
                        end);
                    end;

                    local function Long() -- Line: 2016
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref), PlayTween (ref)
                        local u176 = QuickFX({
                            FX = beam.Long4,
                            Maid = u99._maid,
                            Anchor = u96:GetPivot() * CFrame.new(0, 40, 0)
                        });
                        u176:ScaleTo(4);

                        for _, descendant in pairs(u176:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Brightness = 1;
                                local v177 = descendant.Width0 * 41;
                                local v178 = descendant.Width1 * 11;
                                descendant.Width0 = 0;
                                descendant.Width1 = 0;
                                descendant.TextureSpeed = descendant.TextureSpeed * -1;
                                TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                    TextureSpeed = -8,
                                    Width0 = v177,
                                    Width1 = v178
                                }):Play();
                            end;
                        end;

                        task.delay(0.45, function() -- Line: 2036
                            -- upvalues: u176 (copy), PlayTween (ref)
                            for _, descendant in pairs(u176:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.5,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.5);
                                end;
                            end;
                        end);
                        game.Debris:AddItem(u176, 3);
                        local u179 = QuickFX({
                            FX = beam.Kick2,
                            Maid = u99._maid,
                            Anchor = u96:GetPivot() * CFrame.new(0, 10, 0)
                        });
                        u179:ScaleTo(35);
                        game.Debris:AddItem(u179, 3.8);
                        local u180 = u99._maid:give(Instance.new("NumberValue"));
                        u99._maid:giveTask(u180.Changed:Connect(function() -- Line: 2053
                            -- upvalues: u179 (copy), u180 (copy)
                            u179:ScaleTo(u180.Value);
                        end));
                        local u181 = {};

                        for _, descendant in pairs(u179:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.TextureSpeed = descendant.TextureSpeed * 0.8;
                                local Transparency = descendant.Transparency;
                                descendant.Width0 = descendant.Width0 * 2;
                                descendant.Width1 = descendant.Width1 * 2;
                                descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                u181[descendant] = Transparency;
                            end;
                        end;

                        u180.Value = 0.1;
                        task.delay(0.45, function() -- Line: 2073
                            -- upvalues: u181 (copy), PlayTween (ref), TweenService (ref), u180 (copy)
                            for i, v in pairs(u181) do
                                PlayTween(i, {
                                    Time = 0.15,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = v
                                    }
                                });
                            end;

                            TweenService:Create(u180, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 25
                            }):Play();
                            task.wait(2.7);

                            for i, _ in pairs(u181) do
                                PlayTween(i, {
                                    Time = 0.35,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(i, 0.35);
                            end;
                        end);
                    end;

                    local function Meshes() -- Line: 2089
                        -- upvalues: u99 (ref), TweenService (ref), u96 (ref), beam (ref), Random_new_ret (ref), PlayMesh (ref), dtwait (ref)
                        task.spawn(function() -- Line: 2092
                            -- upvalues: u99 (ref), TweenService (ref), u96 (ref), beam (ref), Random_new_ret (ref), PlayMesh (ref), dtwait (ref)
                            local v182 = tick();
                            local v183 = u99._maid:give(Instance.new("NumberValue"));
                            v183.Value = 60;
                            TweenService:Create(v183, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 10
                            }):Play();
                            local v184 = 0;

                            while tick() - v182 < 3.5999999999999996 do
                                v184 = v184 + 1;
                                local v185 = u96:GetPivot() * CFrame.new(0, v183.Value, 0);

                                if v184 % 5 == 0 then
                                    local v186 = beam.Test2:Clone();
                                    v186:ScaleTo(Random_new_ret:NextNumber(3, 4));
                                    local v187 = {
                                        EndT = 1,
                                        Model = v186
                                    };
                                    local v188 = v185 * CFrame.Angles(3.141592653589793, 0, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v189 = Random_new_ret:NextNumber(-360, 360);
                                    v187.Anchor = v188 * CFrame_Angles(0, math.rad(v189), 0);
                                    v187.Info = TweenInfo.new(0.1, Enum.EasingStyle.Quad);
                                    PlayMesh(v187);
                                end;

                                dtwait(0.01);
                            end;
                        end);
                    end;

                    local function Aura() -- Line: 2124
                        -- upvalues: u99 (ref), beam (ref), u96 (ref), Able (ref), EFP (ref), TweenService (ref)
                        local function OldAura() -- Line: 2126
                            -- upvalues: u99 (ref), beam (ref), u96 (ref), Able (ref)
                            local v190 = u99._maid:give(beam["ki aura"]:Clone());
                            v190:ScaleTo(6);
                            local u191 = {};

                            for _, child in pairs(v190:GetChildren()) do
                                local v192 = u96:FindFirstChild(child.Name);

                                if v192 then
                                    for _, child2 in pairs(child:GetChildren()) do
                                        u99._maid:give(child2);
                                        child2.Parent = v192;
                                        table.insert(u191, child2);
                                    end;
                                end;
                            end;

                            task.delay(0.5, function() -- Line: 2141
                                -- upvalues: u191 (copy), Able (ref)
                                for _, v in pairs(u191) do
                                    if v:IsA("ParticleEmitter") then
                                        v.Enabled = false;
                                    else
                                        Able({
                                            On = false,
                                            FX = v
                                        });
                                    end;
                                end;
                            end);
                            v190:Destroy();
                            task.delay(3, function() -- Line: 2152
                                -- upvalues: u191 (copy)
                                for _, v in pairs(u191) do
                                    v:Destroy();
                                end;
                            end);
                        end;

                        local u193 = u96;
                        local v194 = u96;
                        local HumanoidRootPart2 = v194.HumanoidRootPart;
                        local HumanoidRootPart3 = u96.HumanoidRootPart;
                        local AuraStuff = beam.AuraStuff;
                        local Head = v194:WaitForChild("Head");
                        local v195 = v194:WaitForChild("Left Arm");
                        local v196 = v194:WaitForChild("Right Arm");
                        local v197 = v194:WaitForChild("Left Leg");
                        local v198 = v194:WaitForChild("Right Leg");
                        local Torso = v194:WaitForChild("Torso");
                        local u199 = {};
                        local u200 = {};
                        local u201 = {};
                        local modules = game:GetService("ReplicatedStorage"):WaitForChild("modules");
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        local BoatTween = require(modules.BoatTween);
                        local Flipbook = require(modules.Flipbook);
                        local Folder3 = Instance.new("Folder");
                        Folder3.Name = "VFXContainer" .. u96.Name .. script.Name;
                        Folder3.Parent = EFP;
                        local Attachment = Instance.new("Attachment");
                        Attachment.Name = "BeamAttachment";
                        Attachment.Parent = HumanoidRootPart2;
                        local AlignPosition = Instance.new("AlignPosition");
                        AlignPosition.Name = "FreezePositionConstraint";
                        AlignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment;
                        AlignPosition.RigidityEnabled = true;
                        AlignPosition.Attachment0 = Attachment;
                        AlignPosition.Enabled = false;
                        AlignPosition.Parent = HumanoidRootPart2;
                        local AlignOrientation = Instance.new("AlignOrientation");
                        AlignOrientation.Name = "FreezeRotationConstraint";
                        AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
                        AlignOrientation.RigidityEnabled = true;
                        AlignOrientation.Attachment0 = Attachment;
                        AlignOrientation.Parent = HumanoidRootPart2;
                        RaycastParams.new().FilterType = Enum.RaycastFilterType.Include;

                        local function shakeCam(p202) -- Line: 2210
                            -- upvalues: workspace_CurrentCamera (copy)
                            local v203 = workspace_CurrentCamera;
                            v203.CFrame = v203.CFrame * p202;
                        end;

                        local function emitparticles(p204, u205) -- Line: 2216
                            -- upvalues: TweenService (ref), BoatTween (copy)
                            for _, descendant in ipairs(p204:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    task.spawn(function() -- Line: 2219
                                        -- upvalues: descendant (copy)
                                        local v206 = descendant:GetAttribute("EmitDelay") or 0;
                                        local v207 = descendant:GetAttribute("EmitCount") or 0;

                                        if not descendant:GetAttribute("EmitDuration") or descendant:GetAttribute("EmitDuration") <= 0 then
                                            task.wait(v206);
                                            descendant:Emit(v207);

                                            return;
                                        end;

                                        descendant.Enabled = true;
                                        task.wait(descendant:GetAttribute("EmitDuration"));
                                        descendant.Enabled = false;
                                    end);
                                elseif descendant:IsA("PointLight") and descendant.Name == "SpecialLight" then
                                    task.spawn(function() -- Line: 2233
                                        -- upvalues: descendant (copy), TweenService (ref)
                                        descendant.Enabled = true;
                                        local Attribute = descendant:GetAttribute("Brightness");
                                        local Attribute2 = descendant:GetAttribute("Range");
                                        local Attribute3 = descendant:GetAttribute("Tween");
                                        TweenService:Create(descendant, TweenInfo.new(Attribute3, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                            Brightness = Attribute,
                                            Range = Attribute2
                                        }):Play();
                                    end);
                                elseif descendant:IsA("Beam") then
                                    task.spawn(function() -- Line: 2244
                                        -- upvalues: descendant (copy), u205 (copy), BoatTween (ref)
                                        local Attribute = descendant:GetAttribute("EmitDuration");
                                        local v208 = descendant:GetAttribute("EmitDelay") or 0;
                                        local _ = descendant.Width0 * u205;
                                        local _ = descendant.Width1 * u205;
                                        task.wait(v208);
                                        local Transparency = descendant.Transparency;
                                        descendant.Transparency = NumberSequence.new(1);
                                        descendant.Enabled = true;
                                        local u209 = BoatTween:Create(descendant, {
                                            EasingStyle = "Sine",
                                            EasingDirection = "In",
                                            Time = Attribute / 2,
                                            Goal = {
                                                Transparency = Transparency
                                            }
                                        });
                                        u209:Play();
                                        u209.Completed:Connect(function() -- Line: 2268
                                            -- upvalues: u209 (copy)
                                            u209:Destroy();
                                        end);
                                        task.delay(0.5, function() -- Line: 2270
                                            -- upvalues: BoatTween (ref), descendant (ref)
                                            local u210 = BoatTween:Create(descendant, {
                                                Time = 0.5,
                                                EasingStyle = "Sine",
                                                EasingDirection = "In",
                                                Goal = {
                                                    Transparency = NumberSequence.new(1)
                                                }
                                            });
                                            u210:Play();
                                            u210.Completed:Connect(function() -- Line: 2282
                                                -- upvalues: u210 (copy)
                                                u210:Destroy();
                                            end);
                                        end);
                                    end);
                                end;
                            end;
                        end;

                        local TweenService4 = game:GetService("TweenService");
                        local u211 = {};

                        local function captureBeamTransparency(p212) -- Line: 2302
                            -- upvalues: u211 (copy)
                            local v213 = {};

                            for _, v in ipairs(p212.Transparency.Keypoints) do
                                table.insert(v213, {
                                    Time = v.Time,
                                    Value = v.Value
                                });
                            end;

                            u211[p212] = v213;
                        end;

                        local function lerpTransparency(p214, p215, p216) -- Line: 2310
                            local v217 = {};

                            for i, v in ipairs(p214) do
                                table.insert(v217, NumberSequenceKeypoint.new(v.Time, v.Value + (p215[i].Value - v.Value) * p216));
                            end;

                            return NumberSequence.new(v217);
                        end;

                        local function fadeBeam(u218, u219) -- Line: 2320
                            -- upvalues: u211 (copy), captureBeamTransparency (copy), lerpTransparency (copy)
                            if not u211[u218] then
                                captureBeamTransparency(u218);
                            end;

                            task.spawn(function() -- Line: 2325
                                -- upvalues: u218 (copy), u211 (ref), u219 (copy), lerpTransparency (ref)
                                local os_clock_ret = os.clock();
                                local v220 = {};
                                local v221 = 0;

                                for _, v in ipairs(u218.Transparency.Keypoints) do
                                    table.insert(v220, {
                                        Time = v.Time,
                                        Value = v.Value
                                    });
                                end;

                                local v222 = {};

                                for _, v in ipairs(u211[u218]) do
                                    table.insert(v222, {
                                        Time = v.Time,
                                        Value = u219 and v.Value or 1
                                    });
                                end;

                                u218.Enabled = true;

                                if u219 then
                                    local v223 = {};

                                    for _, v in ipairs(u211[u218]) do
                                        table.insert(v223, NumberSequenceKeypoint.new(v.Time, 1));
                                    end;

                                    u218.Transparency = NumberSequence.new(v223);
                                    v220 = {};

                                    for _, v in ipairs(u218.Transparency.Keypoints) do
                                        table.insert(v220, {
                                            Time = v.Time,
                                            Value = v.Value
                                        });
                                    end;
                                end;

                                while v221 < 0.25 do
                                    v221 = os.clock() - os_clock_ret;
                                    u218.Transparency = lerpTransparency(v220, v222, (math.clamp(v221 / 0.25, 0, 1)));
                                    task.wait();
                                end;

                                local v224 = {};

                                for _, v in ipairs(v222) do
                                    table.insert(v224, NumberSequenceKeypoint.new(v.Time, v.Value));
                                end;

                                u218.Transparency = NumberSequence.new(v224);

                                if not u219 then
                                    u218.Enabled = false;
                                end;
                            end);
                        end;

                        local function disableparticles(p225) -- Line: 2393
                            -- upvalues: u211 (copy), captureBeamTransparency (copy), lerpTransparency (copy)
                            for _, descendant in ipairs(p225:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                    descendant.Enabled = false;
                                elseif descendant:IsA("Beam") then
                                    if not u211[descendant] then
                                        captureBeamTransparency(descendant);
                                    end;

                                    local u226 = false;
                                    task.spawn(function() -- Line: 2325
                                        -- upvalues: descendant (copy), u211 (ref), u226 (copy), lerpTransparency (ref)
                                        local os_clock_ret = os.clock();
                                        local v227 = {};
                                        local v228 = 0;

                                        for _, v in ipairs(descendant.Transparency.Keypoints) do
                                            table.insert(v227, {
                                                Time = v.Time,
                                                Value = v.Value
                                            });
                                        end;

                                        local v229 = {};

                                        for _, v in ipairs(u211[descendant]) do
                                            table.insert(v229, {
                                                Time = v.Time,
                                                Value = u226 and v.Value or 1
                                            });
                                        end;

                                        descendant.Enabled = true;

                                        if u226 then
                                            local v230 = {};

                                            for _, v in ipairs(u211[descendant]) do
                                                table.insert(v230, NumberSequenceKeypoint.new(v.Time, 1));
                                            end;

                                            descendant.Transparency = NumberSequence.new(v230);
                                            v227 = {};

                                            for _, v in ipairs(descendant.Transparency.Keypoints) do
                                                table.insert(v227, {
                                                    Time = v.Time,
                                                    Value = v.Value
                                                });
                                            end;
                                        end;

                                        while v228 < 0.25 do
                                            v228 = os.clock() - os_clock_ret;
                                            descendant.Transparency = lerpTransparency(v227, v229, (math.clamp(v228 / 0.25, 0, 1)));
                                            task.wait();
                                        end;

                                        local v231 = {};

                                        for _, v in ipairs(v229) do
                                            table.insert(v231, NumberSequenceKeypoint.new(v.Time, v.Value));
                                        end;

                                        descendant.Transparency = NumberSequence.new(v231);

                                        if not u226 then
                                            descendant.Enabled = false;
                                        end;
                                    end);
                                end;
                            end;
                        end;

                        local function weld(p232, p233) -- Line: 2403
                            -- upvalues: u199 (copy)
                            p233.CFrame = p232.CFrame;
                            local WeldConstraint = Instance.new("WeldConstraint");
                            WeldConstraint.Part0 = p232;
                            WeldConstraint.Part1 = p233;
                            WeldConstraint.Parent = p232;
                            table.insert(u199, WeldConstraint);

                            return WeldConstraint;
                        end;

                        local function decal(p234) -- Line: 2416
                            -- upvalues: AuraStuff (copy), u99 (ref), TweenService4 (copy), Flipbook (copy), u200 (copy)
                            for _, child in ipairs(AuraStuff.Texture:GetChildren()) do
                                local v235 = u99._maid:give(child:Clone());
                                v235.Parent = p234;
                                TweenService4:Create(v235, TweenInfo.new(1), {
                                    Transparency = 0.15
                                }):Play();
                                Flipbook.animate(v235, false, 90, 2);
                                table.insert(u200, v235);
                            end;
                        end;

                        local function winds(u236, u237) -- Line: 2427
                            -- upvalues: AuraStuff (copy), Flipbook (copy), BoatTween (copy), TweenService4 (copy), u201 (copy)
                            for i = 1, 8 do
                                task.spawn(function() -- Line: 2429
                                    -- upvalues: AuraStuff (ref), u236 (copy), u237 (copy), Flipbook (ref), BoatTween (ref), TweenService4 (ref), u201 (ref)
                                    local v238 = math.random() * 1 + 0.5;
                                    local v239 = math.random() * 1 + 0.7;
                                    local u240 = AuraStuff.Wind:Clone();
                                    u240.Parent = u236;
                                    u240.CFrame = u237 * CFrame.fromEulerAnglesXYZ(0, math.random(-360, 360), 0);
                                    u240.Mesh.Scale = u240.Mesh.Scale * v239;
                                    Flipbook.animate(u240.Decal, false, math.random(30, 60), 1);
                                    local u241 = BoatTween:Create(u240.Mesh, {
                                        EasingStyle = "Sine",
                                        EasingDirection = "In",
                                        Time = v238,
                                        Goal = {
                                            Scale = Vector3.new(14, 7, 14) * v239,
                                            Offset = Vector3.new(0, 5, 0) * v239
                                        }
                                    });
                                    u241:Play();
                                    u241.Completed:Connect(function() -- Line: 2449
                                        -- upvalues: u241 (copy)
                                        u241:Destroy();
                                    end);
                                    TweenService4:Create(u240.Decal, TweenInfo.new(v238, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, true), {
                                        Transparency = 0
                                    }):Play();
                                    local u242 = nil;
                                    local u243 = tick();
                                    table.insert(u201, u242);
                                    u242 = game:GetService("RunService").Heartbeat:Connect(function(p244) -- Line: 2457
                                        -- upvalues: u243 (copy), u240 (copy), u242 (ref)
                                        local v245 = (tick() - u243) / 3;
                                        local math_clamp_ret = math.clamp(v245, 0, 1);
                                        local CFrame_Angles_ret = CFrame.Angles(0, math.rad(100 * p244 * 1), 0);
                                        u240.CFrame = CFrame.new(u240.Position) * ((u240.CFrame - u240.CFrame.Position) * CFrame_Angles_ret);

                                        if math_clamp_ret >= 1 and u242 then
                                            u242:Disconnect();
                                        end;
                                    end);
                                end);
                                local _ = i;
                            end;
                        end;

                        local function windbeam(p246, p247) -- Line: 2476
                            -- upvalues: AuraStuff (copy), emitparticles (copy)
                            local Random_new_ret2 = Random.new();
                            local v248;

                            if Random_new_ret2:NextNumber() <= 0.7 then
                                v248 = AuraStuff.windbeam.windbeam1;
                            else
                                v248 = AuraStuff.windbeam.windbeam2;
                            end;

                            local v249;

                            if v248 == AuraStuff.windbeam.windbeam1 then
                                local v250 = Random_new_ret2:NextNumber(1.3, 2) * 10 + 0.5;
                                v249 = math.floor(v250) / 10;
                            else
                                local v251 = Random_new_ret2:NextNumber(1, 1.5) * 10 + 0.5;
                                v249 = math.floor(v251) / 10;
                            end;

                            AuraStuff.windbeam:ScaleTo(v249);
                            local v252 = v248:Clone();
                            v252.Parent = p246;
                            local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
                            local math_random_ret = math.random(-360, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-360, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-360, 360);
                            v252.CFrame = p247 * CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            emitparticles(v252, 3);
                        end;

                        local function windmesh(p253, p254) -- Line: 2512
                            -- upvalues: AuraStuff (copy), Flipbook (copy), BoatTween (copy)
                            local v255 = Random.new():NextNumber(1, 2) * 10 + 0.5;
                            local v256 = math.floor(v255) / 10;
                            local v257 = AuraStuff.Mesh:Clone();
                            v257.Parent = p253;
                            local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
                            local math_random_ret = math.random(-360, 360);
                            v257.CFrame = p254 * CFrame_fromEulerAnglesXYZ(0, math.rad(math_random_ret), 0);
                            Flipbook.animate(v257.d1, false, 30, 1);
                            local u258 = BoatTween:Create(v257.Mesh, {
                                EasingStyle = "Linear",
                                EasingDirection = "In",
                                Time = 0.3 * v256,
                                Goal = {
                                    Scale = Vector3.new(15 * v256, 8, 15 * v256)
                                }
                            });
                            u258:Play();
                            u258.Completed:Connect(function() -- Line: 2538
                                -- upvalues: u258 (copy)
                                u258:Destroy();
                            end);
                        end;

                        u193:SetAttribute("VFXFolderName", Folder3.Name);
                        AlignPosition.Position = HumanoidRootPart2.Position;
                        AlignOrientation.CFrame = HumanoidRootPart2.CFrame;
                        AlignPosition.Enabled = true;
                        AlignOrientation.Enabled = true;
                        local u259 = u99._maid:give(AuraStuff.Aura:Clone());
                        u259.Name = "Aura";
                        u259.Parent = u96;
                        local Head2 = u259.Head;
                        Head2.CFrame = Head.CFrame;
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Part0 = Head;
                        WeldConstraint.Part1 = Head2;
                        WeldConstraint.Parent = Head;
                        table.insert(u199, WeldConstraint);
                        local v260 = u259["Left Arm"];
                        v260.CFrame = v195.CFrame;
                        local WeldConstraint2 = Instance.new("WeldConstraint");
                        WeldConstraint2.Part0 = v195;
                        WeldConstraint2.Part1 = v260;
                        WeldConstraint2.Parent = v195;
                        table.insert(u199, WeldConstraint2);
                        local v261 = u259["Left Leg"];
                        v261.CFrame = v197.CFrame;
                        local WeldConstraint3 = Instance.new("WeldConstraint");
                        WeldConstraint3.Part0 = v197;
                        WeldConstraint3.Part1 = v261;
                        WeldConstraint3.Parent = v197;
                        table.insert(u199, WeldConstraint3);
                        local v262 = u259["Right Arm"];
                        v262.CFrame = v196.CFrame;
                        local WeldConstraint4 = Instance.new("WeldConstraint");
                        WeldConstraint4.Part0 = v196;
                        WeldConstraint4.Part1 = v262;
                        WeldConstraint4.Parent = v196;
                        table.insert(u199, WeldConstraint4);
                        local v263 = u259["Right Leg"];
                        v263.CFrame = v198.CFrame;
                        local WeldConstraint5 = Instance.new("WeldConstraint");
                        WeldConstraint5.Part0 = v198;
                        WeldConstraint5.Part1 = v263;
                        WeldConstraint5.Parent = v198;
                        table.insert(u199, WeldConstraint5);
                        local Torso2 = u259.Torso;
                        Torso2.CFrame = Torso.CFrame;
                        local WeldConstraint6 = Instance.new("WeldConstraint");
                        WeldConstraint6.Part0 = Torso;
                        WeldConstraint6.Part1 = Torso2;
                        WeldConstraint6.Parent = Torso;
                        table.insert(u199, WeldConstraint6);
                        local Aura = u259.Aura;
                        Aura.CFrame = HumanoidRootPart3.CFrame;
                        local WeldConstraint7 = Instance.new("WeldConstraint");
                        WeldConstraint7.Part0 = HumanoidRootPart3;
                        WeldConstraint7.Part1 = Aura;
                        WeldConstraint7.Parent = HumanoidRootPart3;
                        table.insert(u199, WeldConstraint7);
                        (function(p264) -- Line: 2383, Name: enableparticles
                            -- upvalues: u211 (copy), captureBeamTransparency (copy), lerpTransparency (copy)
                            for _, descendant in ipairs(p264:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                    descendant.Enabled = true;
                                elseif descendant:IsA("Beam") then
                                    if not u211[descendant] then
                                        captureBeamTransparency(descendant);
                                    end;

                                    local u265 = true;
                                    task.spawn(function() -- Line: 2325
                                        -- upvalues: descendant (copy), u211 (ref), u265 (copy), lerpTransparency (ref)
                                        local os_clock_ret = os.clock();
                                        local v266 = {};
                                        local v267 = 0;

                                        for _, v in ipairs(descendant.Transparency.Keypoints) do
                                            table.insert(v266, {
                                                Time = v.Time,
                                                Value = v.Value
                                            });
                                        end;

                                        local v268 = {};

                                        for _, v in ipairs(u211[descendant]) do
                                            table.insert(v268, {
                                                Time = v.Time,
                                                Value = u265 and v.Value or 1
                                            });
                                        end;

                                        descendant.Enabled = true;

                                        if u265 then
                                            local v269 = {};

                                            for _, v in ipairs(u211[descendant]) do
                                                table.insert(v269, NumberSequenceKeypoint.new(v.Time, 1));
                                            end;

                                            descendant.Transparency = NumberSequence.new(v269);
                                            v266 = {};

                                            for _, v in ipairs(descendant.Transparency.Keypoints) do
                                                table.insert(v266, {
                                                    Time = v.Time,
                                                    Value = v.Value
                                                });
                                            end;
                                        end;

                                        while v267 < 0.25 do
                                            v267 = os.clock() - os_clock_ret;
                                            descendant.Transparency = lerpTransparency(v266, v268, (math.clamp(v267 / 0.25, 0, 1)));
                                            task.wait();
                                        end;

                                        local v270 = {};

                                        for _, v in ipairs(v268) do
                                            table.insert(v270, NumberSequenceKeypoint.new(v.Time, v.Value));
                                        end;

                                        descendant.Transparency = NumberSequence.new(v270);

                                        if not u265 then
                                            descendant.Enabled = false;
                                        end;
                                    end);
                                end;
                            end;
                        end)(u259);
                        local v271 = {};
                        local v272 = {};

                        for _, descendant in ipairs(u259:GetDescendants()) do
                            if descendant.Name == "Constellation" then
                                table.insert(v271, {
                                    Attachment = descendant,
                                    BasePosition = descendant.Position
                                });
                            end;
                        end;

                        local v273 = u99._maid:give(AuraStuff.Highlight:Clone());
                        v273.Parent = u96;
                        table.insert(v272, v273);
                        TweenService:Create(v273, TweenInfo.new(1), {
                            OutlineTransparency = 0
                        }):Play();
                        task.spawn(function() -- Line: 2601
                            -- upvalues: u193 (copy), decal (copy), TweenService (ref), u259 (copy)
                            local v274 = {};
                            local v275 = {};
                            local v276 = {};

                            for _, descendant in ipairs(u193:GetDescendants()) do
                                if descendant:IsA("Part") and descendant.Parent.Name ~= "Aura" then
                                    local Name = descendant.Name;

                                    if Name == "Left Leg" or Name == "Right Leg" then
                                        table.insert(v274, descendant);
                                    elseif Name == "Left Arm" or (Name == "Right Arm" or Name == "Torso") then
                                        table.insert(v275, descendant);
                                    elseif Name == "Head" then
                                        table.insert(v276, descendant);
                                    end;
                                elseif descendant:IsA("Accessory") then
                                    local v277 = descendant:FindFirstChildWhichIsA("Attachment", true);

                                    if v277 then
                                        local v278 = v277.Name:lower();

                                        if v278:find("leg") then
                                            table.insert(v274, descendant.Handle);
                                        elseif v278:find("torso") or (v278:find("body") or (v278:find("arm") or (v278:find("shoulder") or v278:find("back")))) then
                                            table.insert(v275, descendant.Handle);
                                        elseif v278:find("head") or (v278:find("face") or (v278:find("hat") or v278:find("hair"))) then
                                            table.insert(v276, descendant.Handle);
                                        end;
                                    end;
                                end;
                            end;

                            local function decalParts(p279) -- Line: 2632
                                -- upvalues: decal (ref)
                                for _, v in ipairs(p279) do
                                    decal(v);
                                end;
                            end;

                            TweenService:Create(u259.Head.eyes, TweenInfo.new(0.5), {
                                Transparency = 0
                            }):Play();
                        end);
                    end;

                    local function Trails() -- Line: 2648
                        -- upvalues: CFrame2 (ref), beam (ref), EFP (ref), u99 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                        task.spawn(function() -- Line: 2649
                            -- upvalues: CFrame2 (ref), beam (ref), EFP (ref), u99 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                            local u280 = {};
                            local u281 = CFrame2 * CFrame.new(0, -20, 0);
                            task.spawn(function() -- Line: 2655
                                -- upvalues: beam (ref), EFP (ref), u99 (ref), Random_new_ret (ref), u281 (copy), TweenService (ref), u280 (copy)
                                for i = 1, 20 do
                                    local _ = i;

                                    for i2 = 1, 1 do
                                        local u282 = beam.Part3:Clone();
                                        u282.Name = "Idek3";
                                        u282.Anchored = true;
                                        u282.CanCollide = false;
                                        u282.Shape = Enum.PartType.Ball;
                                        u282.Material = Enum.Material.Neon;
                                        u282.Parent = EFP;
                                        u282.Color = Color3.fromRGB(255, 255, 255);
                                        u99._maid:give(u282);
                                        local v283 = Random_new_ret:NextNumber(0.2, 0.4) * 4;
                                        u282.Size = Vector3.new(v283, v283, v283);
                                        u282.CFrame = u281 * CFrame.new(Random_new_ret:NextNumber(-20, 20), Random_new_ret:NextNumber(-20, 0), Random_new_ret:NextNumber(-20, 20));
                                        local u284 = Random_new_ret:NextNumber(2, 3);
                                        local v285 = u99._maid:give(Instance.new("NumberValue"));
                                        v285.Value = Random_new_ret:NextNumber(10, 45);
                                        TweenService:Create(u282, TweenInfo.new(u284, Enum.EasingStyle.Sine), {
                                            Size = u282.Size * 1.5
                                        }):Play();
                                        task.delay(u284, function() -- Line: 2680
                                            -- upvalues: TweenService (ref), u282 (copy), u284 (copy)
                                            TweenService:Create(u282, TweenInfo.new(u284, Enum.EasingStyle.Sine), {
                                                Size = Vector3.new(0, 0, 0)
                                            }):Play();
                                        end);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(0, 360);
                                        local math_rad_ret = math.rad(math_random_ret);
                                        local math_random_ret2 = math.random(0, 360);
                                        local math_rad_ret2 = math.rad(math_random_ret2);
                                        local math_random_ret3 = math.random(0, 360);
                                        u280[u282] = {
                                            Range = v285,
                                            Orientation = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))),
                                            Speed = Random_new_ret:NextNumber(0.1, 1) * 0.1,
                                            Rise = Random_new_ret:NextNumber(0.05, 0.3) * 28
                                        };
                                        local _ = i2;
                                    end;

                                    task.wait(0.03);
                                end;
                            end);
                            local v286 = tick();
                            local v287 = 0;

                            while tick() - v286 < 3.9 do
                                v287 = v287 + 1;

                                for i, v in pairs(u280) do
                                    local _ = v.Range;
                                    i.CFrame = i.CFrame * CFrame.new(0, v.Rise, 0);
                                end;

                                dtwait(0.01);
                            end;
                        end);
                    end;

                    local function Cylinder() -- Line: 2708
                        -- upvalues: beam (ref), PlayMesh (ref), u96 (ref)
                        local v288 = beam.Cylinder:Clone();
                        v288:ScaleTo(2);
                        PlayMesh({
                            EndT = 0,
                            Model = v288,
                            Anchor = u96:GetPivot() * CFrame.new(0, 44, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
                        });
                    end;

                    task.spawn(function() -- Line: 1858
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), u96 (ref), TweenService (ref), dtwait (ref)
                        local v289 = QuickFX({
                            FX = beam.Cubes2,
                            Maid = u99._maid,
                            Anchor = u96:GetPivot() * beam.Cubes:GetAttribute("Offset"):Inverse() * CFrame.Angles(0, 0, 0)
                        });
                        v289:ScaleTo(2);
                        game.Debris:AddItem(v289, 3.8);
                        local v290 = QuickFX({
                            FX = beam.RoomReal22,
                            Maid = u99._maid,
                            Anchor = u96:GetPivot() * beam.Cubes:GetAttribute("Offset"):Inverse()
                        });
                        v290:ScaleTo(2.5);
                        game.Debris:AddItem(v290, 3.8);

                        for _, descendant in pairs(v290:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Texture") then
                                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;

                        task.delay(3.8, function() -- Line: 1877
                        end);
                        local v291 = tick();
                        local v292 = 0;

                        while tick() - v291 < 3 do
                            v292 = v292 + 1;
                            v290:PivotTo(v290:GetPivot() * CFrame.Angles(0, 0, 0.0017453292519943296));
                            dtwait(0.01);
                        end;
                    end);

                    local function u295(p293) -- Line: 1968
                        -- upvalues: QuickFX (ref), beam (ref), u99 (ref), TweenService (ref), PlayTween (ref)
                        local v294 = QuickFX({
                            FX = beam.CloudBeam,
                            Maid = u99._maid,
                            Anchor = p293
                        });
                        v294:ScaleTo(0.2);

                        for _, descendant in pairs(v294:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                local TextureSpeed = descendant.TextureSpeed;
                                descendant.FaceCamera = true;
                                local Transparency = descendant.Transparency;
                                descendant.Width0 = descendant.Width0 * 2;
                                descendant.Width1 = descendant.Width1 * 2;
                                descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                                    TextureSpeed = TextureSpeed * -295
                                }):Play();
                                task.delay(0.15, function() -- Line: 1985
                                    -- upvalues: PlayTween (ref), descendant (copy), Transparency (copy)
                                    PlayTween(descendant, {
                                        Time = 0.15,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = Transparency
                                        }
                                    });
                                end);
                            end;
                        end;

                        game.Debris:AddItem(v294, 3);
                    end;

                    task.delay(0.3, function() -- Line: 1997
                        -- upvalues: u295 (copy), CFrame2 (ref)
                        u295(CFrame2 * CFrame.new(
                            -51,
                            7.93533087,
                            1.0231297,
                            -4.37113883e-8,
                            1,
                            4.37113883e-8,
                            1,
                            4.37113918e-8,
                            -4.37113847e-8,
                            -4.37113883e-8,
                            4.37113847e-8,
                            -1
                        ):Inverse());
                        u295(CFrame2 * CFrame.new(
                            -51,
                            -9.0646677,
                            31.0231304,
                            -4.37113883e-8,
                            1,
                            4.37113883e-8,
                            1,
                            4.37113918e-8,
                            -4.37113847e-8,
                            -4.37113883e-8,
                            4.37113847e-8,
                            -1
                        ):Inverse());
                        u295(CFrame2 * CFrame.new(
                            -51,
                            -1.02313006,
                            -22.0646687,
                            -4.37113883e-8,
                            1,
                            4.37113883e-8,
                            0,
                            -4.37113883e-8,
                            1,
                            1,
                            4.37113883e-8,
                            1.91068547e-15
                        ):Inverse());
                        u295(CFrame2 * CFrame.new(
                            51,
                            -41.0231285,
                            -18.0646687,
                            -4.37113883e-8,
                            1,
                            4.37113883e-8,
                            0,
                            -4.37113883e-8,
                            1,
                            1,
                            4.37113883e-8,
                            1.91068547e-15
                        ):Inverse());
                    end);
                    Long();
                    task.spawn(function() -- Line: 2649
                        -- upvalues: CFrame2 (ref), beam (ref), EFP (ref), u99 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                        local u296 = {};
                        local u297 = CFrame2 * CFrame.new(0, -20, 0);
                        task.spawn(function() -- Line: 2655
                            -- upvalues: beam (ref), EFP (ref), u99 (ref), Random_new_ret (ref), u297 (copy), TweenService (ref), u296 (copy)
                            for i = 1, 20 do
                                local _ = i;

                                for i2 = 1, 1 do
                                    local u298 = beam.Part3:Clone();
                                    u298.Name = "Idek3";
                                    u298.Anchored = true;
                                    u298.CanCollide = false;
                                    u298.Shape = Enum.PartType.Ball;
                                    u298.Material = Enum.Material.Neon;
                                    u298.Parent = EFP;
                                    u298.Color = Color3.fromRGB(255, 255, 255);
                                    u99._maid:give(u298);
                                    local v299 = Random_new_ret:NextNumber(0.2, 0.4) * 4;
                                    u298.Size = Vector3.new(v299, v299, v299);
                                    u298.CFrame = u297 * CFrame.new(Random_new_ret:NextNumber(-20, 20), Random_new_ret:NextNumber(-20, 0), Random_new_ret:NextNumber(-20, 20));
                                    local u300 = Random_new_ret:NextNumber(2, 3);
                                    local v301 = u99._maid:give(Instance.new("NumberValue"));
                                    v301.Value = Random_new_ret:NextNumber(10, 45);
                                    TweenService:Create(u298, TweenInfo.new(u300, Enum.EasingStyle.Sine), {
                                        Size = u298.Size * 1.5
                                    }):Play();
                                    task.delay(u300, function() -- Line: 2680
                                        -- upvalues: TweenService (ref), u298 (copy), u300 (copy)
                                        TweenService:Create(u298, TweenInfo.new(u300, Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(0, 0, 0)
                                        }):Play();
                                    end);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(0, 360);
                                    u296[u298] = {
                                        Range = v301,
                                        Orientation = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))),
                                        Speed = Random_new_ret:NextNumber(0.1, 1) * 0.1,
                                        Rise = Random_new_ret:NextNumber(0.05, 0.3) * 28
                                    };
                                    local _ = i2;
                                end;

                                task.wait(0.03);
                            end;
                        end);
                        local v302 = tick();
                        local v303 = 0;

                        while tick() - v302 < 3.9 do
                            v303 = v303 + 1;

                            for i, v in pairs(u296) do
                                local _ = v.Range;
                                i.CFrame = i.CFrame * CFrame.new(0, v.Rise, 0);
                            end;

                            dtwait(0.01);
                        end;
                    end);
                    task.spawn(function() -- Line: 2092
                        -- upvalues: u99 (ref), TweenService (ref), u96 (ref), beam (ref), Random_new_ret (ref), PlayMesh (ref), dtwait (ref)
                        local v304 = tick();
                        local v305 = u99._maid:give(Instance.new("NumberValue"));
                        v305.Value = 60;
                        TweenService:Create(v305, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Value = 10
                        }):Play();
                        local v306 = 0;

                        while tick() - v304 < 3.5999999999999996 do
                            v306 = v306 + 1;
                            local v307 = u96:GetPivot() * CFrame.new(0, v305.Value, 0);

                            if v306 % 5 == 0 then
                                local v308 = beam.Test2:Clone();
                                v308:ScaleTo(Random_new_ret:NextNumber(3, 4));
                                local v309 = {
                                    EndT = 1,
                                    Model = v308
                                };
                                local v310 = v307 * CFrame.Angles(3.141592653589793, 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v311 = Random_new_ret:NextNumber(-360, 360);
                                v309.Anchor = v310 * CFrame_Angles(0, math.rad(v311), 0);
                                v309.Info = TweenInfo.new(0.1, Enum.EasingStyle.Quad);
                                PlayMesh(v309);
                            end;

                            dtwait(0.01);
                        end;
                    end);

                    local function Cracks() -- Line: 2728
                        -- upvalues: u99 (ref), QuickFX (ref), beam (ref), u96 (ref), TweenService (ref), dtwait (ref)
                        task.wait(0.1);
                        local u312 = u99._maid:give(Instance.new("NumberValue"));
                        local u313 = QuickFX({
                            FX = beam.ScreenCracks,
                            Maid = u99._maid,
                            Anchor = u96.Torso.CFrame
                        });
                        game.Debris:AddItem(u313, 3);
                        u312.Value = u313:GetScale();
                        u99._maid:giveTask(u312.Changed:Connect(function() -- Line: 2736
                            -- upvalues: u313 (copy), u312 (copy)
                            u313:ScaleTo(u312.Value);
                        end));
                        TweenService:Create(u312, TweenInfo.new(1.3, Enum.EasingStyle.Sine), {
                            Value = 0.01
                        }):Play();
                        task.spawn(function() -- Line: 2741
                            -- upvalues: u313 (copy), dtwait (ref)
                            local v314 = tick();

                            while tick() - v314 < 3 do
                                u313:PivotTo(u313:GetPivot() * CFrame.Angles(0, 0.08726646259971647, 0));
                                dtwait(0.01);
                            end;
                        end);
                    end;

                    local function Tornado(u315) -- Line: 2757
                        -- upvalues: u2 (ref), Maid (ref), EFP (ref), TweenService (ref), Random_new_ret (ref), dtwait (ref)
                        local vfx2 = game.Workspace.AllStuff.Tornado.vfx;
                        task.spawn(function() -- Line: 2761
                            -- upvalues: u2 (ref), Maid (ref), u315 (copy), EFP (ref), vfx2 (copy), TweenService (ref), Random_new_ret (ref), dtwait (ref)
                            local v316 = tick();
                            local v317 = 0;
                            local v318 = {};
                            local u319 = setmetatable({}, u2);
                            u319._maid = Maid.new();
                            local u320 = false;

                            local function _() -- Line: 2772
                                -- upvalues: u320 (ref), u319 (copy)
                                if not u320 then
                                    u320 = true;
                                    u319._maid:doCleaning();
                                end;
                            end;

                            task.delay(15, function() -- Line: 2779
                                -- upvalues: u320 (ref), u319 (copy)
                                if not u320 then
                                    u320 = true;
                                    u319._maid:doCleaning();
                                end;
                            end);
                            local v321 = u319._maid:give(Instance.new("Part"));
                            v321.CanCollide = false;
                            v321.Name = "Pivot";
                            v321.CFrame = u315.CFrame * CFrame.new(0, 20, 0);
                            v321.Anchored = true;
                            v321.Transparency = 1;
                            v321.Parent = EFP;
                            local v322 = u319._maid:give(vfx2.Inner:Clone());
                            local PointLight = Instance.new("PointLight");
                            PointLight.Brightness = 5;
                            PointLight.Color = Color3.fromRGB(255, 111, 44);
                            PointLight.Range = 25;
                            PointLight.Parent = v321;
                            local v323 = u319._maid:give(Instance.new("NumberValue"));
                            v323.Value = 8;
                            TweenService:Create(v323, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 1
                            }):Play();
                            local v324 = u319._maid:give(Instance.new("NumberValue"));
                            v324.Value = 11;
                            TweenService:Create(v324, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 65
                            }):Play();
                            local u325 = u319._maid:give(Instance.new("NumberValue"));
                            u325.Value = 0.1;
                            TweenService:Create(u325, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 4.6
                            }):Play();
                            local v326 = u319._maid:give(Instance.new("NumberValue"));
                            v326.Value = 6;
                            TweenService:Create(v326, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 12
                            }):Play();
                            local v327 = u319._maid:give(Instance.new("NumberValue"));
                            v327.Value = 0;
                            TweenService:Create(v327, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Value = 0.05
                            }):Play();
                            local v328 = u319._maid:give(Instance.new("NumberValue"));
                            v328.Value = 3;
                            TweenService:Create(v328, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 0.1
                            }):Play();

                            while tick() - v316 < 1 do
                                v317 = v317 + 1;

                                if v317 % 1 == 0 then
                                    local u329 = u319._maid:give(vfx2.New:Clone());
                                    local Color32 = u329.PrimaryPart.Decal.Color3;
                                    local Value = v328.Value;
                                    u329.PrimaryPart.Decal.Color3 = Color3.fromRGB(855 * Value, 170 * Value, 50 * Value);
                                    local v330, _, _ = CFrame.new(v321.Position, u315.CFrame * CFrame.new(0, v324.Value, 0).Position):ToOrientation();
                                    local v331 = v330 * v327.Value;
                                    u329:PivotTo(v321.CFrame * CFrame.Angles(v331, 0, 0));
                                    u329.Parent = EFP;
                                    TweenService:Create(u329.PrimaryPart.Decal, TweenInfo.new(0.6000000000000001, Enum.EasingStyle.Sine), {
                                        Color3 = Color32
                                    }):Play();
                                    local u332 = u319._maid:give(Instance.new("NumberValue"));
                                    u332.Value = 0.2;
                                    TweenService:Create(u332, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                                        Value = 1 * Random_new_ret:NextNumber(1, 1.5)
                                    }):Play();
                                    local v333 = u319._maid:give(Instance.new("NumberValue"));
                                    v333.Value = 0;
                                    TweenService:Create(v333, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                                        Value = 1
                                    }):Play();
                                    local v334 = u319._maid:give(Instance.new("NumberValue"));
                                    v334.Value = 15;
                                    TweenService:Create(v334, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                        Value = 1
                                    }):Play();
                                    u319._maid:giveTask(u332.Changed:Connect(function() -- Line: 2866
                                        -- upvalues: u329 (copy), u332 (copy), u325 (copy)
                                        u329:ScaleTo(u332.Value * u325.Value);
                                    end));
                                    v318[u329] = {
                                        Scale = u332,
                                        Rot = Random_new_ret:NextNumber(0, 360),
                                        Progress = v333,
                                        Original = u329:GetPivot(),
                                        SpinSpeed = v334,
                                        Angle = v331
                                    };
                                end;

                                local _ = v317 % 5 == 0;

                                for i, v in pairs(v318) do
                                    local _ = (i:GetPivot().Position - u315.CFrame.Position).Magnitude;
                                    local Progress = v.Progress;
                                    i:PivotTo(v.Original:Lerp(u315.CFrame * CFrame.new(0, v324.Value, 0), Progress.Value) * CFrame.Angles(0, v.Rot, 0) * CFrame.Angles(v.Angle, math.rad(v.SpinSpeed.Value * v317), 0));

                                    if v.Progress.Value >= 1 then
                                        i:Destroy();
                                        v318[i] = nil;
                                    end;
                                end;

                                v321:PivotTo(u315.CFrame * CFrame.Angles(0, math.rad(v326.Value * v317), 0) * CFrame.new(0, 0, v323.Value));
                                local v335 = Random_new_ret:NextNumber(1.2, 2.4);
                                v322:PivotTo(CFrame.new(v321.Position, u315.CFrame * CFrame.new(0, v324.Value, 0).Position) * CFrame.Angles(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(math.rad(v326.Value * v317 * 3), 0, 0) * CFrame.new(v324.Value * 0.3, 0, 0));
                                v322:ScaleTo(math.clamp(u325.Value, 0.01, (1 / 0)) * v335);
                                dtwait(0.001);
                            end;

                            if not u320 then
                                u320 = true;
                                u319._maid:doCleaning();
                            end;
                        end);
                    end;

                    local Pivot = u96:GetPivot();
                    local v336 = u99._maid:give(Instance.new("Part"));
                    v336.Anchored = true;
                    v336.CanCollide = false;
                    v336.Name = "Anchor2";
                    v336.Transparency = 1;
                    v336.CFrame = Pivot * CFrame.new(0, 20, 0);
                    v336.Parent = EFP;
                end);
            end;

            local function Thebeam() -- Line: 2931
                -- upvalues: u2 (ref), Maid (ref), TweenService3 (ref), CFrameValue (copy), NumberValue (copy), u28 (ref), Char (ref), TweenService (ref), vfx (ref), Cosmic (ref), HumanoidRootPart (ref), EFP (ref)
                local u337 = setmetatable({}, u2);
                u337._maid = Maid.new();
                local u338 = false;

                local function _() -- Line: 2937
                    -- upvalues: u338 (ref), u337 (copy)
                    if not u338 then
                        u338 = true;
                        u337._maid:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 2944
                    -- upvalues: u338 (ref), u337 (copy)
                    if not u338 then
                        u338 = true;
                        u337._maid:doCleaning();
                    end;
                end);
                task.spawn(function() -- Line: 2949, Name: FirstEvent
                    -- upvalues: TweenService3 (ref), CFrameValue (ref), NumberValue (ref), u28 (ref), u337 (copy), Char (ref), TweenService (ref), vfx (ref), Cosmic (ref), HumanoidRootPart (ref), EFP (ref)
                    task.delay(0.3, function() -- Line: 2951
                        -- upvalues: TweenService3 (ref), CFrameValue (ref), NumberValue (ref), u28 (ref)
                        TweenService3:Create(CFrameValue, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Value = CFrame.Angles(-0.4363323129985824, 0, 0.2617993877991494)
                        }):Play();
                        TweenService3:Create(NumberValue, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Value = 1.3
                        }):Play();
                        task.wait(0.3);
                        TweenService3:Create(u28.PrimaryPart, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            CFrame = u28.PrimaryPart.CFrame * CFrame.new(0, 50, 0)
                        }):Play();
                    end);
                    task.delay(0.55, function() -- Line: 2958
                        -- upvalues: TweenService3 (ref), CFrameValue (ref), NumberValue (ref)
                        TweenService3:Create(CFrameValue, TweenInfo.new(2.5, Enum.EasingStyle.Quad), {
                            Value = CFrame.Angles(0, 0, 0)
                        }):Play();
                        TweenService3:Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Quad), {
                            Value = 1
                        }):Play();
                    end);
                    local u339 = u337._maid:give(Instance.new("Highlight"));
                    u339.Parent = Char;
                    u339.FillColor = Color3.new(0, 0, 0);
                    u339.FillTransparency = 0;
                    u339.OutlineTransparency = 1;
                    task.delay(1, function() -- Line: 2970
                        -- upvalues: TweenService (ref), u339 (copy)
                        TweenService:Create(u339, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            FillTransparency = 1
                        }):Play();
                        game.Debris:AddItem(u339, 3);
                    end);
                    game:GetService("ReplicatedStorage");
                    game:GetService("UserInputService");
                    local TweenService4 = game:GetService("TweenService");
                    local Debris = game:GetService("Debris");
                    local RunService = game:GetService("RunService");
                    local VFX = vfx.VFX;
                    local MeshFlipbookConfig = require(game.ReplicatedStorage.Resources.CosmicMods.MeshFlipbookConfig);
                    local MeshFlipbook = require(game.ReplicatedStorage.Resources.CosmicMods.MeshFlipbook);
                    local particle_functions = require(game.ReplicatedStorage.Resources.CosmicMods.particle_functions);

                    local function _(u340, u341, u342) -- Line: 2986
                        -- upvalues: RunService (copy)
                        local u343 = 0;
                        local u344 = nil;
                        u344 = RunService.Heartbeat:Connect(function(p345) -- Line: 2990
                            -- upvalues: u343 (ref), u342 (copy), u340 (copy), u341 (copy), u344 (ref)
                            u343 = u343 + p345;

                            if u342 == "X" then
                                local v346 = u340;
                                v346.CFrame = v346.CFrame * CFrame.Angles(math.rad(u341), 0, 0);
                            elseif u342 == "Y" then
                                local v347 = u340;
                                v347.CFrame = v347.CFrame * CFrame.Angles(0, math.rad(u341), 0);
                            elseif u342 == "Z" then
                                local v348 = u340;
                                v348.CFrame = v348.CFrame * CFrame.Angles(0, 0, (math.rad(u341)));
                            end;

                            if u343 > 5 and u344 then
                                u344:Disconnect();
                            end;
                        end);
                    end;

                    local function _(p349: userdata, p350: userdata) -- Line: 3008
                        -- upvalues: TweenService4 (copy)
                        local v351 = TweenService4:Create(p349, TweenInfo.new(p350.Time, Enum.EasingStyle[p350.Easing], Enum.EasingDirection[p350.EasingDirection]), p350.Goal);
                        v351:Play();

                        return v351;
                    end;

                    local function _(p352: userdata, p353, p354: number?, p355: number?, p356: number?, p357: number?) -- Line: 3015
                        -- upvalues: TweenService4 (copy), Debris (copy)
                        local v358 = p354 or 1;
                        local PointLight = Instance.new("PointLight");
                        PointLight.Enabled = true;
                        PointLight.Color = p353 or Color3.fromRGB(105, 195, 255);
                        PointLight.Range = p355 or 10;
                        PointLight.Brightness = p357 or 2;
                        PointLight.Parent = p352;
                        TweenService4:Create(PointLight, TweenInfo.new(v358, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Brightness = 0,
                            Range = p356 or (p355 or 10) * 1.5
                        }):Play();
                        Debris:AddItem(PointLight, v358);

                        return PointLight;
                    end;

                    local Part = require(game.ReplicatedStorage.Resources.CosmicMods.Part);

                    local function _(p359: userdata, p360: any) -- Line: 3088
                        for _, descendant in p359:GetDescendants() do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = p360 or true;
                            end;
                        end;
                    end;

                    local u361 = u337._maid:give(Instance.new("BlurEffect"));
                    u361.Size = 24;
                    task.delay(6, function() -- Line: 3099
                        -- upvalues: u361 (copy)
                        if u361 and u361.Parent then
                            u361:Destroy();
                        end;
                    end);
                    u361.Parent = game.Lighting;
                    TweenService3:Create(u361, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Size = 0
                    }):Play();
                    local u362 = Cosmic.StartPos:Clone();
                    u362:PivotTo(HumanoidRootPart.CFrame * u362:GetAttribute("Offset"):Inverse());
                    u362.Parent = EFP;
                    local v363 = Cosmic.CameraPart1:Clone();
                    v363:PivotTo(HumanoidRootPart.CFrame * v363:GetAttribute("Offset"):Inverse());
                    v363.Parent = EFP;
                    local v364 = Cosmic.CameraPart2:Clone();
                    v364:PivotTo(HumanoidRootPart.CFrame * v364:GetAttribute("Offset"):Inverse());
                    v364.Parent = EFP;
                    local _ = workspace.CurrentCamera;
                    local u365 = VFX.MainBeam:Clone();
                    u365:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));
                    local BeamEnd = u365.BeamEnd;
                    BeamEnd.Position = BeamEnd.Position + Vector3.new(0, -145, 0);
                    u365.Parent = EFP;

                    local function u371(p366: number, p367: number, p368: table, p369) -- Line: 3041
                        for _, v in p368 do
                            local Highlight = Instance.new("Highlight");
                            Highlight.Name = "ImpactHighlight";
                            Highlight.FillColor = p369;
                            Highlight.OutlineTransparency = 1;
                            Highlight.Parent = v;
                        end;

                        local Impact = game.Lighting:FindFirstChild("Impact");

                        if not Impact then
                            Impact = Instance.new("ColorCorrectionEffect");
                            Impact.Brightness = 0;
                            Impact.Contrast = 0;
                            Impact.Saturation = 0;
                            Impact.Enabled = true;
                            Impact.TintColor = Color3.fromRGB(255, 255, 255);
                            Impact.Name = "Impact";
                            Impact.Parent = game.Lighting;
                            game.Debris:AddItem(Impact, 3);
                        end;

                        local v370 = Impact:Clone();
                        v370.Parent = game:GetService("Lighting");
                        v370.Brightness = -1;
                        v370.Contrast = -100;
                        v370.Saturation = -1;

                        for i = 1, p367 do
                            v370.Contrast = -100;
                            task.wait(p366);
                            v370.Contrast = 100;
                            task.wait(p366);
                            local _ = i;
                        end;

                        v370.Brightness = 0;
                        v370.Contrast = 0;
                        v370.Saturation = 0;
                        v370:Destroy();

                        for _, v in p368 do
                            if v:FindFirstChild("ImpactHighlight") then
                                v:Destroy();
                            end;
                        end;
                    end;

                    for _, descendant in u365.BeamEnd:GetDescendants() do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = true;
                        end;
                    end;

                    u337._maid:give(u365);
                    task.delay(0.15, function() -- Line: 3131
                        -- upvalues: u362 (copy)
                        local PartBoundsInRadius = workspace:GetPartBoundsInRadius(u362.Position, 85);
                        local v372 = {};

                        local function breakModelLikeMap(p373, p374) -- Line: 3133
                            if not p373 or p373 == workspace then
                                return;
                            end;

                            local v375 = {
                                Effect = "Break Model",
                                Original = p373,
                                Velocity = p374
                            };
                            local Original = v375.Original;

                            if not (Original:GetAttribute("Destructible") or Original:GetAttribute("Fragile")) then
                                Original = Original;
                                local Parent = Original.Parent;
                                v375.Original = Original.Parent;

                                if not v375.Original then
                                    return;
                                end;

                                if v375.Original:IsA("Folder") then
                                    v375.Original = Original;
                                else
                                    Original = Parent;
                                end;
                            end;

                            if not (Original and (Original.Parent and Original.Parent ~= game.Lighting)) then
                                return;
                            end;

                            if Original:GetAttribute("Broken") then
                                return;
                            end;

                            Original:SetAttribute("Broken", true);
                            local u376 = {};

                            for _, descendant in pairs(Original:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    table.insert(u376, {
                                        descendant,
                                        descendant.CanQuery,
                                        descendant.CanTouch,
                                        descendant.Transparency,
                                        descendant.CanCollide
                                    });
                                    descendant.Transparency = 1;
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                end;
                            end;

                            task.delay((Original:GetAttribute("RespawnTime") or 60) - 1.5, function() -- Line: 3182
                                -- upvalues: Original (ref), u376 (copy)
                                if Original and Original.Parent then
                                    Original:SetAttribute("Broken", false);
                                end;

                                for _, v in pairs(u376) do
                                    local v377 = v[1];

                                    if v377 and v377.Parent then
                                        v377.Transparency = v[4];
                                        v377.CanCollide = v[5];
                                        v377.CanTouch = v[3];
                                        v377.CanQuery = v[2];
                                    end;
                                end;
                            end);
                        end;

                        for _, v in pairs(PartBoundsInRadius) do
                            if v:IsA("BasePart") then
                                local Parent = v.Parent;

                                if Parent and (Parent.Name == "Bench" or (Parent.Name == "Trashcan" or v:GetAttribute("Destructible"))) and not table.find(v372, Parent) then
                                    table.insert(v372, Parent);
                                    breakModelLikeMap(v, math.random(15, 20) * 5);
                                end;

                                if v:GetAttribute("IsTree") or v.Name == "TreeRoot" then
                                    local v378 = v.Parent and v.Parent.Parent;

                                    if v378 and (v378:FindFirstChildWhichIsA("BasePart", true) and not table.find(v372, v378)) then
                                        table.insert(v372, v378);
                                        breakModelLikeMap(v378, math.random(75, 100) * 2);
                                    end;
                                end;
                            end;
                        end;
                    end);

                    for _, descendant in pairs(u365:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Width0 = descendant.Width0;
                            local Width1 = descendant.Width1;
                            descendant.Width0 = descendant.Width0 * 13;
                            descendant.Width1 = descendant.Width1 * 13;
                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Width0 = Width0,
                                Width1 = Width1
                            }):Play();
                        end;
                    end;

                    local u379 = VFX.RingBeams:Clone();
                    u379:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));

                    for _, child in u379:GetChildren() do
                        if child.Name == "BeamEnd" then
                            child.Position = child.Position + Vector3.new(0, -100, 0);
                        end;
                    end;

                    u379.Parent = EFP;
                    u337._maid:give(u379);
                    local u380 = VFX.NoiseCylinder:Clone();
                    u380.Position = u362.Position + Vector3.new(0, -300, 0) + Vector3.new(1, 0, -1);
                    u380.Mesh.Scale = Vector3.new(16, 12, 16);
                    u380.Parent = EFP;
                    u337._maid:giveTask(u365:GetAttributeChangedSignal("Done"):Connect(function() -- Line: 3252
                        -- upvalues: u380 (copy), u365 (copy), Char (ref), TweenService3 (ref), EFP (ref)
                        u380:Destroy();
                        u365:PivotTo(CFrame.new(Char.Torso.position));

                        for _, descendant in pairs(u365:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                TweenService3:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Bounce), {
                                    Width0 = 0,
                                    Width1 = 0
                                }):Play();
                                descendant:Destroy();
                            end;
                        end;

                        for _, child in pairs(EFP:GetChildren()) do
                            if child.Name == "BeamTrail" then
                                child:Destroy();
                            end;
                        end;
                    end));
                    local u381 = VFX.WindBeams:Clone();
                    u381:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));
                    u381.Parent = EFP;
                    u337._maid:give(u381);

                    local function startBlurTweens() -- Line: 3274
                        -- upvalues: TweenService4 (copy)
                        local Lighting = game:GetService("Lighting");
                        local BlurEffect = Instance.new("BlurEffect");
                        task.delay(5, function() -- Line: 3277
                            -- upvalues: BlurEffect (copy)
                            if BlurEffect and BlurEffect.Parent then
                                BlurEffect:Destroy();
                            end;
                        end);
                        BlurEffect.Size = 1;
                        BlurEffect.Parent = Lighting;
                        local v382 = TweenService4:Create(BlurEffect, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 20, true), {
                            Size = 20
                        });
                        v382:Play();
                        v382.Completed:Connect(function() -- Line: 3289
                            -- upvalues: BlurEffect (copy)
                            BlurEffect:Destroy();
                        end);
                        Lighting.DepthOfField.Enabled = true;
                    end;

                    local function spawnSpike(p383, p384) -- Line: 3297
                        -- upvalues: VFX (copy), EFP (ref), TweenService4 (copy), particle_functions (copy)
                        local Children = VFX.Spikes:GetChildren();
                        local u385 = Children[math.random(1, #Children)]:Clone();
                        u385.Parent = EFP;
                        local v386 = math.random() * 3.141592653589793 * 2;
                        local math_random_ret = math.random(50, p384);
                        local v387 = math.cos(v386) * math_random_ret;
                        local v388 = math.sin(v386) * math_random_ret;
                        local v389 = p383 + Vector3.new(v387, 0, v388);
                        local math_random_ret2 = math.random(0, 360);
                        local math_rad_ret = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-8, 8);
                        local math_rad_ret2 = math.rad(math_random_ret3);
                        local math_random_ret4 = math.random(-8, 8);
                        local math_rad_ret3 = math.rad(math_random_ret4);
                        local v390 = CFrame.Angles(0, math_rad_ret, 0) * CFrame.Angles(math_rad_ret2, 0, math_rad_ret3);
                        local v391 = CFrame.new(v389) * v390;
                        u385.PrimaryPart.CFrame = v391 - v391.UpVector * 35;
                        TweenService4:Create(u385.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                            CFrame = v391
                        }):Play();
                        task.delay(0.2, function() -- Line: 3331
                            -- upvalues: particle_functions (ref), u385 (copy)
                            particle_functions.Emit(u385);
                        end);
                        game:GetService("Debris"):AddItem(u385, 5);
                    end;

                    local function Spawn(p392: vector, p393: number, p394: number) -- Line: 3338
                        -- upvalues: spawnSpike (copy)
                        for i = 1, p394 do
                            spawnSpike(p392, p393);
                            local _ = i;
                        end;
                    end;

                    local function spawnCrescentFlipbook(p395) -- Line: 3344
                        -- upvalues: VFX (copy), u362 (copy), EFP (ref), Debris (copy), RunService (copy), TweenService4 (copy), MeshFlipbook (copy), MeshFlipbookConfig (copy)
                        for i = 1, p395 do
                            local math_random_ret = math.random(1, 360);
                            local math_random_ret2 = math.random(-4, 4);
                            local math_random_ret3 = math.random(10, 60);
                            local v396 = math.random(50, 55) / 100;
                            local math_random_ret4 = math.random(-13, 13);
                            local math_random_ret5 = math.random(4, 10);
                            local math_random_ret6 = math.random(34, 50);
                            local v397 = Random.new():NextInteger(1, 2);
                            local u398 = VFX.CrescentDissolve:Clone();
                            u398.Mesh.Scale = Vector3.new(math_random_ret6, math_random_ret5, math_random_ret6);
                            u398.CFrame = u362.CFrame * CFrame.Angles(math.rad(math_random_ret4), math.rad(math_random_ret), 0);

                            if v397 == 1 then
                                u398.Decal.Color3 = Color3.fromRGB(9, 15, 62);
                            else
                                u398.Decal.Color3 = Color3.fromRGB(79, 1, 86);
                            end;

                            u398.Parent = EFP;
                            Debris:AddItem(u398, 2);
                            local u399 = 0;
                            local u400 = nil;
                            local u401 = "Y";
                            u400 = RunService.Heartbeat:Connect(function(p402) -- Line: 2990
                                -- upvalues: u399 (ref), u401 (copy), u398 (copy), math_random_ret2 (copy), u400 (ref)
                                u399 = u399 + p402;

                                if u401 == "X" then
                                    local v403 = u398;
                                    v403.CFrame = v403.CFrame * CFrame.Angles(math.rad(math_random_ret2), 0, 0);
                                elseif u401 == "Y" then
                                    local v404 = u398;
                                    v404.CFrame = v404.CFrame * CFrame.Angles(0, math.rad(math_random_ret2), 0);
                                elseif u401 == "Z" then
                                    local v405 = u398;
                                    v405.CFrame = v405.CFrame * CFrame.Angles(0, 0, (math.rad(math_random_ret2)));
                                end;

                                if u399 > 5 and u400 then
                                    u400:Disconnect();
                                end;
                            end);
                            local v406 = {
                                EasingDirection = "Out",
                                Easing = "Sine",
                                Time = v396,
                                Goal = {
                                    Position = u362.Position + Vector3.new(0, math_random_ret3, 0)
                                }
                            };
                            TweenService4:Create(u398, TweenInfo.new(v406.Time, Enum.EasingStyle[v406.Easing], Enum.EasingDirection[v406.EasingDirection]), v406.Goal):Play();
                            local Mesh = u398.Mesh;
                            local v407 = {
                                EasingDirection = "Out",
                                Easing = "Linear",
                                Time = v396,
                                Goal = {
                                    Scale = Vector3.new(math_random_ret6 / 1.4, 2, math_random_ret6 / 1.4)
                                }
                            };
                            TweenService4:Create(Mesh, TweenInfo.new(v407.Time, Enum.EasingStyle[v407.Easing], Enum.EasingDirection[v407.EasingDirection]), v407.Goal):Play();
                            MeshFlipbook.flipbook(u398.Decal, MeshFlipbookConfig.DissolvingCrescent, v396);
                            local _ = i;
                        end;
                    end;

                    local function spawnDebris(p408, p409) -- Line: 3394
                        -- upvalues: VFX (copy), u362 (copy), EFP (ref), Debris (copy)
                        for i = 1, p408 do
                            local _ = i;

                            for i2 = 1, p409 do
                                local math_random_ret = math.random(1, 7.5);
                                local math_random_ret2 = math.random(1, 5);
                                local v410 = VFX.Rocks["Rock" .. math_random_ret2]:Clone();
                                local CFrame3 = u362.CFrame;
                                local math_random_ret3 = math.random(-25, 25);
                                v410.CFrame = CFrame3 + Vector3.new(math_random_ret3, 1, math.random(-25, 25));
                                v410.Anchored = false;
                                v410.Massless = false;
                                v410.Size = Vector3.new(math_random_ret, math_random_ret, math_random_ret);
                                v410.Parent = EFP;
                                task.wait();
                                local v411 = math.random(-20, 20) / 10;
                                local v412 = math.random(5, 10) / 10;
                                local v413 = math.random(-20, 20) / 10;
                                v410:ApplyImpulse(Vector3.new(v411, v412, v413).Unit * math.random(80, 250) * v410.AssemblyMass);
                                local math_random_ret4 = math.random(-57, 57);
                                local math_random_ret5 = math.random(-57, 57);
                                v410:ApplyAngularImpulse(Vector3.new(math_random_ret4, math_random_ret5, math.random(-57, 57)) * v410.AssemblyMass);
                                Debris:AddItem(v410, 6);
                                local _ = i2;
                            end;

                            task.wait(0.075);
                        end;
                    end;

                    (function() -- Line: 3433, Name: beam
                        -- upvalues: VFX (copy), u362 (copy), EFP (ref), Debris (copy), TweenService4 (copy), u371 (copy), u365 (copy), u379 (copy), Part (copy), MeshFlipbook (copy), MeshFlipbookConfig (copy), u380 (copy), u337 (ref), u381 (copy), particle_functions (copy), spawnCrescentFlipbook (copy)
                        local u414 = VFX.Outer:Clone();
                        u414.Position = u362.Position + Vector3.new(0, -20, 0);
                        u414.Size = Vector3.new(55.343, 49.134, 36.394);
                        u414.Parent = EFP;
                        Debris:AddItem(u414, 0.25);
                        local u415 = VFX.Inner:Clone();
                        u415.Position = u362.Position + Vector3.new(0, -20, 0);
                        u415.Size = Vector3.new(49.574, 46.016, 32.838);
                        u415.Parent = EFP;
                        Debris:AddItem(u415, 0.25);
                        local v416 = {
                            EasingDirection = "In",
                            Easing = "Cubic",
                            Time = 0.15,
                            Goal = {
                                Size = Vector3.new(45, 115, 35),
                                Position = u362.Position + Vector3.new(0, 15, 0)
                            }
                        };
                        TweenService4:Create(u415, TweenInfo.new(v416.Time, Enum.EasingStyle[v416.Easing], Enum.EasingDirection[v416.EasingDirection]), v416.Goal):Play();
                        local v417 = {
                            EasingDirection = "In",
                            Easing = "Cubic",
                            Time = 0.15,
                            Goal = {
                                Size = Vector3.new(50, 120, 38),
                                Position = u362.Position + Vector3.new(0, 17, 0)
                            }
                        };
                        TweenService4:Create(u414, TweenInfo.new(v417.Time, Enum.EasingStyle[v417.Easing], Enum.EasingDirection[v417.EasingDirection]), v417.Goal):Play();
                        task.delay(0.075, function() -- Line: 3467
                            -- upvalues: u371 (ref), u414 (copy), u415 (copy)
                            u371(0.08, 1, { u414, u415 }, Color3.new(0, 0, 0));
                        end);
                        task.delay(0.15, function() -- Line: 3472
                            -- upvalues: u415 (copy), u362 (ref), TweenService4 (ref), u414 (copy)
                            local v418 = {
                                EasingDirection = "In",
                                Easing = "Cubic",
                                Time = 0.1,
                                Goal = {
                                    Size = Vector3.new(10, 57.436, 10),
                                    Position = u362.Position + Vector3.new(0, -25, 0)
                                }
                            };
                            TweenService4:Create(u415, TweenInfo.new(v418.Time, Enum.EasingStyle[v418.Easing], Enum.EasingDirection[v418.EasingDirection]), v418.Goal):Play();
                            local v419 = {
                                EasingDirection = "In",
                                Easing = "Cubic",
                                Time = 0.1,
                                Goal = {
                                    Size = Vector3.new(12, 53.165, 12),
                                    Position = u362.Position + Vector3.new(0, -23, 0)
                                }
                            };
                            TweenService4:Create(u414, TweenInfo.new(v419.Time, Enum.EasingStyle[v419.Easing], Enum.EasingDirection[v419.EasingDirection]), v419.Goal):Play();
                        end);
                        task.delay(0.22, function() -- Line: 3494
                            -- upvalues: u365 (ref), u362 (ref), TweenService4 (ref), u379 (ref), VFX (ref), EFP (ref), Part (ref), Debris (ref), MeshFlipbook (ref), MeshFlipbookConfig (ref), u380 (ref), u337 (ref), u381 (ref), particle_functions (ref), spawnCrescentFlipbook (ref)
                            u365:PivotTo(u362.CFrame);
                            local v420 = {
                                EasingDirection = "Out",
                                Easing = "Sine",
                                Time = 0.5,
                                Goal = {
                                    Position = u365.BeamEnd.Position + Vector3.new(0, 145, 0)
                                }
                            };
                            TweenService4:Create(u365.BeamEnd, TweenInfo.new(v420.Time, Enum.EasingStyle[v420.Easing], Enum.EasingDirection[v420.EasingDirection]), v420.Goal):Play();
                            task.delay(4, function() -- Line: 3503
                                -- upvalues: u365 (ref), u362 (ref)
                                if u365.Parent then
                                    u365:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));
                                    local BeamEnd2 = u365.BeamEnd;
                                    BeamEnd2.Position = BeamEnd2.Position + Vector3.new(0, -145, 0);
                                end;
                            end);
                            u379:PivotTo(u362.CFrame);

                            for _, child in u379:GetChildren() do
                                if child.Name == "BeamEnd" then
                                    local v421 = {
                                        EasingDirection = "Out",
                                        Easing = "Sine",
                                        Time = 0.5,
                                        Goal = {
                                            Position = child.Position + Vector3.new(0, 100, 0)
                                        }
                                    };
                                    TweenService4:Create(child, TweenInfo.new(v421.Time, Enum.EasingStyle[v421.Easing], Enum.EasingDirection[v421.EasingDirection]), v421.Goal):Play();
                                end;
                            end;

                            task.delay(4, function() -- Line: 3522
                                -- upvalues: u379 (ref), u362 (ref)
                                u379:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));

                                for _, child in u379:GetChildren() do
                                    if child.Name == "BeamEnd" then
                                        child.Position = child.Position + Vector3.new(0, -100, 0);
                                    end;
                                end;
                            end);
                            local v422 = VFX.CylinderMesh:Clone();
                            v422.Position = u362.Position + Vector3.new(0, -5, 0);
                            v422.Parent = EFP;
                            v422.Factors.Enabled.Value = true;
                            Part:Enable(v422);
                            Debris:AddItem(v422, 4);
                            local v423 = VFX.ShockMesh:Clone();
                            v423.Position = u362.Position + Vector3.new(0, -5, 0);
                            v423.Parent = EFP;
                            v423.Factors.Enabled.Value = true;
                            Part:Enable(v423);
                            Debris:AddItem(v423, 4);
                            local v424 = VFX.CylinderDissolve:Clone();
                            v424.Position = u362.Position + Vector3.new(0, 18, 0);
                            v424.Parent = EFP;
                            MeshFlipbook.flipbook(v424.Decal, MeshFlipbookConfig.DissolvingCylinder, 4);
                            Debris:AddItem(v424, 4);
                            MeshFlipbook.flipbook(u380.Decal, MeshFlipbookConfig.NoiseCylinder, 4);
                            u380.Position = u362.Position + Vector3.new(0, 30, 0);
                            local v425 = {
                                EasingDirection = "Out",
                                Easing = "Sine",
                                Time = 0.5,
                                Goal = {
                                    Scale = Vector3.new(16, 70, 16)
                                }
                            };
                            TweenService4:Create(u380.Mesh, TweenInfo.new(v425.Time, Enum.EasingStyle[v425.Easing], Enum.EasingDirection[v425.EasingDirection]), v425.Goal):Play();
                            local v426 = {
                                EasingDirection = "Out",
                                Easing = "Sine",
                                Time = 0.5,
                                Goal = {
                                    Position = u362.Position + Vector3.new(0, 65, 0) + Vector3.new(1, 0, -1)
                                }
                            };
                            TweenService4:Create(u380, TweenInfo.new(v426.Time, Enum.EasingStyle[v426.Easing], Enum.EasingDirection[v426.EasingDirection]), v426.Goal):Play();
                            u337._maid:give(u380);
                            task.delay(4, function() -- Line: 3569
                                -- upvalues: u380 (ref), u362 (ref)
                                if u380.Parent then
                                    u380.Position = u362.Position + Vector3.new(0, -300, 0) + Vector3.new(1, 0, -1);
                                    u380.Mesh.Scale = Vector3.new(16, 12, 16);
                                end;
                            end);
                            u381:PivotTo(u362.CFrame);
                            task.delay(4, function() -- Line: 3578
                                -- upvalues: u381 (ref), u362 (ref)
                                u381:PivotTo(u362.CFrame * CFrame.new(0, -300, 0));
                            end);
                            local u427 = VFX.SideSpecs:Clone();
                            u427:PivotTo(u362.CFrame);
                            u427.Parent = EFP;
                            particle_functions.Enable(u427, true);
                            Debris:AddItem(u427, 5);
                            task.delay(4, function() -- Line: 3587
                                -- upvalues: particle_functions (ref), u427 (copy)
                                particle_functions.Enable(u427, false);
                            end);
                            local u428 = VFX.BeamSpecs:Clone();
                            u428.Position = u362.Position;
                            u428.Parent = EFP;
                            particle_functions.Enable(u428, true);
                            Debris:AddItem(u428, 5);
                            task.delay(4, function() -- Line: 3596
                                -- upvalues: particle_functions (ref), u428 (copy)
                                particle_functions.Enable(u428, false);
                            end);
                            task.spawn(function() -- Line: 3600
                                -- upvalues: spawnCrescentFlipbook (ref)
                                for i = 1, 25 do
                                    spawnCrescentFlipbook(4);
                                    task.wait(0.12);
                                    local _ = i;
                                end;
                            end);
                            task.delay(3, function() -- Line: 3607
                            end);
                        end);
                    end)();
                end);
            end;

            local v648 = {
                flesh = function() -- Line: 3644
                    -- upvalues: GodFlesh (copy)
                    GodFlesh();
                end,

                inside = function() -- Line: 3648
                    -- upvalues: inside (copy)
                    inside();
                end,

                land = function() -- Line: 3652
                    -- upvalues: u85 (copy), FOV (ref), u83 (ref), u28 (ref), u78 (copy), u79 (copy), vfx (ref), EFP (ref), VFXCoreEmitter (ref), u2 (ref), Maid (ref), TweenService (ref), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref), Thebeam (copy), inside (copy)
                    (function() -- Line: 3654, Name: NewLand
                        -- upvalues: u85 (ref), FOV (ref), u83 (ref), u28 (ref), u78 (ref), u79 (ref), vfx (ref), EFP (ref), VFXCoreEmitter (ref), u2 (ref), Maid (ref), TweenService (ref), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref), Thebeam (ref), inside (ref)
                        for _, descendant in pairs(workspace.Map:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.LocalTransparencyModifier = 0;
                            end;
                        end;

                        workspace:SetAttribute("MapInvis", nil);
                        task.delay(14, function() -- Line: 3659
                            -- upvalues: u85 (ref)
                            u85();
                        end);
                        FOV = require(script.FallSequence.AccurateFOV);
                        u83 = 42;
                        u28:PivotTo(u28:GetPivot() * CFrame.new(0, 10, 0));
                        local u429 = {};
                        u78:AdjustSpeed(0);
                        u79:AdjustSpeed(0);
                        u79:Stop();
                        local u430 = u28.AnimationController:LoadAnimation(script.FallSequence.AccurateCam);
                        u430:Play();
                        u430.TimePosition = 0.7;

                        for _, v in pairs(u429) do
                            v.TimePosition = 0.8166666666666667;
                        end;

                        tick();
                        local morevfx = vfx.morevfx;
                        game.Lighting.EnvironmentDiffuseScale = 1;
                        game.Lighting.EnvironmentSpecularScale = 1;
                        task.delay(4, function() -- Line: 3701
                            game.Lighting.EnvironmentDiffuseScale = 0;
                            game.Lighting.EnvironmentSpecularScale = 0;
                        end);
                        local u431 = {};

                        for i, v in pairs({
                            start = function() -- Line: 3709
                                -- upvalues: u28 (ref), morevfx (copy), EFP (ref), VFXCoreEmitter (ref)
                                u28:PivotTo(u28:GetPivot() * CFrame.new(0, 10, 0));
                                local v432 = morevfx["AdjustedStar MeshEmitter"]:Clone();
                                v432.Parent = EFP;
                                game.Debris:AddItem(v432, 10);
                                local v433 = VFXCoreEmitter.new(v432);
                                v433:SetAnchor(u28:GetPivot() * v432:GetAttribute("Offset"):Inverse() * CFrame.new(1, 0, 0));
                                local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
                                DepthOfFieldEffect.FarIntensity = 0.733;
                                DepthOfFieldEffect.NearIntensity = 0.75;
                                DepthOfFieldEffect.InFocusRadius = 30;
                                DepthOfFieldEffect.FocusDistance = 0;
                                DepthOfFieldEffect.Parent = game.Lighting;
                                DepthOfFieldEffect.Name = "CosmicField";
                                game.Debris:AddItem(DepthOfFieldEffect, 21);
                                local BloomEffect = Instance.new("BloomEffect");
                                BloomEffect.Size = 21;
                                BloomEffect.Intensity = 1;
                                BloomEffect.Threshold = 2;
                                BloomEffect.Parent = game.Lighting;
                                game.Debris:AddItem(BloomEffect, 21);
                                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                                ColorCorrectionEffect.Parent = game.Lighting;
                                game.Debris:AddItem(ColorCorrectionEffect, 21);
                                v433:AssignExternal("ColorCorrection", ColorCorrectionEffect);
                                v433:SetTime(0.7999999999999999);
                                v433:Play();
                            end,

                            boom = function() -- Line: 3763
                                -- upvalues: u28 (ref), u2 (ref), Maid (ref), EFP (ref), vfx (ref), morevfx (copy), TweenService (ref), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref)
                                local u434 = u28:GetPivot() * CFrame.new(0, 103, 0, -1.1920929e-7, 0, 1.00000012, 0, 1, 0, -1.00000012, 0, -1.1920929e-7):Inverse();
                                local u435 = setmetatable({}, u2);
                                u435._maid = Maid.new();
                                local u436 = false;

                                local function _() -- Line: 3771
                                    -- upvalues: u436 (ref), u435 (copy)
                                    if not u436 then
                                        u436 = true;
                                        u435._maid:doCleaning();
                                    end;
                                end;

                                task.delay(15, function() -- Line: 3778
                                    -- upvalues: u436 (ref), u435 (copy)
                                    if not u436 then
                                        u436 = true;
                                        u435._maid:doCleaning();
                                    end;
                                end);
                                local u437 = u435._maid:give(Instance.new("Folder"));
                                u437.Parent = EFP;
                                u437.Name = "NewFolder";

                                local function ExploEvent() -- Line: 3787
                                    -- upvalues: vfx (ref), u435 (copy), morevfx (ref), u437 (copy), u434 (ref), TweenService (ref), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref)
                                    local main = vfx.main;
                                    (function() -- Line: 3791, Name: ExploEvent
                                        -- upvalues: u435 (ref), morevfx (ref), u437 (ref), u434 (ref), TweenService (ref), main (copy), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref)
                                        local u438 = u435._maid:give(morevfx["explosion MeshEmitter"]:Clone());
                                        u438.Parent = u437;
                                        u438:ScaleTo(0.01);
                                        local u439 = u435._maid:give(Instance.new("NumberValue"));
                                        u435._maid:giveTask(u439.Changed:Connect(function() -- Line: 3798
                                            -- upvalues: u438 (copy), u439 (copy)
                                            u438:ScaleTo(u439.Value);
                                        end));
                                        u438:PivotTo(u434 * CFrame.new(0, -6, 0));
                                        u439.Value = u438:GetScale();
                                        TweenService:Create(u439, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Value = 2
                                        }):Play();
                                        TweenService:Create(u438.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Quad), {
                                            CFrame = u438:GetPivot() * CFrame.new(0, 50, 0)
                                        }):Play();
                                        task.delay(0.5, function() -- Line: 3807
                                            -- upvalues: TweenService (ref), u438 (copy)
                                            TweenService:Create(u438.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Quad), {
                                                CFrame = u438:GetPivot() * CFrame.new(0, 120, 0)
                                            }):Play();
                                        end);
                                        task.wait(0.32);
                                        task.delay(0.2, function() -- Line: 3812
                                            -- upvalues: TweenService (ref), u439 (copy)
                                            TweenService:Create(u439, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {
                                                Value = 0.01
                                            }):Play();
                                        end);
                                        local u440 = u435._maid:give(main.Fireball:Clone());
                                        local u441 = u435._maid:give(Instance.new("NumberValue"));
                                        u441.Value = 0;
                                        local u442 = 0;
                                        RaiseZIndex({
                                            Count = -2,
                                            FX = u440
                                        });
                                        u441.Changed:Connect(function() -- Line: 3821
                                            -- upvalues: u442 (ref), u440 (copy), u441 (copy), u434 (ref)
                                            u442 = u442 + 1;
                                            u440:ScaleTo(u441.Value);
                                            u440:PivotTo(u434 * CFrame.new(0, 6 * u440:GetScale(), 0) * CFrame.Angles(0, math.rad(u442 * 5), 0));
                                        end);
                                        u440.Parent = u437;
                                        game.Debris:AddItem(u440, 0.2);
                                        local u443 = u435._maid:give(main.ScreenLines:Clone());
                                        u443.Parent = u437;
                                        Able({
                                            On = false,
                                            FX = u443
                                        });
                                        task.spawn(function() -- Line: 3835
                                            -- upvalues: u443 (copy), u8 (ref), Able (ref)
                                            local v444 = tick();

                                            while tick() - v444 < 1 do
                                                u443:PivotTo(u8.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 3.141592653589793, 0));
                                                game:GetService("RunService").RenderStepped:Wait();
                                            end;

                                            Able({
                                                On = false,
                                                FX = u443
                                            });
                                        end);
                                        task.delay(0.1, function() -- Line: 3847
                                            -- upvalues: QuickFX (ref), main (ref), u434 (ref), u435 (ref), PlayAttachment (ref)
                                            local v445 = QuickFX({
                                                FX = main.Done,
                                                Anchor = u434 * CFrame.new(0, -20, 0),
                                                Maid = u435._maid
                                            });
                                            v445:ScaleTo(3);
                                            PlayAttachment(v445);
                                        end);

                                        local function Darkness(u446) -- Line: 3853
                                            -- upvalues: TweenService (ref)
                                            task.spawn(function() -- Line: 3854
                                                -- upvalues: u446 (copy), TweenService (ref)
                                                if u446 then
                                                    TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                        Brightness = 0,
                                                        Ambient = Color3.fromRGB(0, 0, 0),
                                                        OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                                    }):Play();
                                                    TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                        ClockTime = 0
                                                    }):Play();

                                                    return;
                                                end;

                                                local v447 = shared.oglightning and shared.oglightning.props or {};
                                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                    Brightness = v447.Brightness or 2,
                                                    Ambient = v447.Ambient or Color3.fromRGB(138, 138, 138),
                                                    OutdoorAmbient = v447.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                                }):Play();
                                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                    ClockTime = v447.ClockTime or 12.302
                                                }):Play();
                                            end);
                                        end;

                                        local u448 = true;
                                        task.spawn(function() -- Line: 3854
                                            -- upvalues: u448 (copy), TweenService (ref)
                                            if u448 then
                                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                    Brightness = 0,
                                                    Ambient = Color3.fromRGB(0, 0, 0),
                                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                                }):Play();
                                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                    ClockTime = 0
                                                }):Play();

                                                return;
                                            end;

                                            local v449 = shared.oglightning and shared.oglightning.props or {};
                                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                Brightness = v449.Brightness or 2,
                                                Ambient = v449.Ambient or Color3.fromRGB(138, 138, 138),
                                                OutdoorAmbient = v449.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                            }):Play();
                                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                ClockTime = v449.ClockTime or 12.302
                                            }):Play();
                                        end);
                                        task.wait(0.2);
                                        local u450 = QuickFX({
                                            FX = main.explo,
                                            Maid = u435._maid,
                                            Anchor = CFrame.new(0, 0, 0)
                                        });
                                        u450:ScaleTo(0.4);
                                        RaiseZIndex({
                                            Count = 4,
                                            FX = u450
                                        });
                                        u450:PivotTo(u434 * CFrame.new(0, 7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1):Inverse());
                                        local v451 = u435._maid:give(main.Space:Clone());
                                        v451:PivotTo(u434 * v451:GetAttribute("Offset"):Inverse() * CFrame.new(0, 20, 0));
                                        v451.Parent = u437;
                                        task.delay(0.6, function() -- Line: 3888
                                            -- upvalues: PlayAttachment (ref), u450 (copy), RaiseZIndex (ref)
                                            PlayAttachment(u450);
                                            RaiseZIndex({
                                                Count = -9,
                                                FX = u450
                                            });
                                        end);
                                        task.wait(0.2);
                                        local u452 = QuickFX({
                                            FX = main.FinalCrack,
                                            Anchor = u434 * CFrame.new(-5, 0.2, 0) * CFrame.Angles(0, 0, 0),
                                            Maid = u435._maid
                                        });

                                        for _, descendant in pairs(u452:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                descendant.Color = ColorSequence.new(Color3.fromRGB(60, 42, 255));
                                            end;
                                        end;

                                        u452:ScaleTo(3);
                                        local u453 = QuickFX({
                                            FX = main.Wisp,
                                            Anchor = u434,
                                            Maid = u435._maid
                                        });
                                        game.Debris:AddItem(u453, 2);
                                        task.delay(0.1, function() -- Line: 3911
                                            -- upvalues: PlayAttachment (ref), u453 (copy), dtwait (ref), TweenService (ref)
                                            PlayAttachment(u453);
                                            dtwait(0.5);

                                            for _, descendant in pairs(u453:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    TweenService:Create(descendant, TweenInfo.new(0.2), {
                                                        TimeScale = 0
                                                    }):Play();
                                                end;
                                            end;

                                            dtwait(1);

                                            for _, descendant in pairs(u453:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    TweenService:Create(descendant, TweenInfo.new(0.2), {
                                                        TimeScale = 1
                                                    }):Play();
                                                end;
                                            end;
                                        end);
                                        local u454 = {};
                                        task.spawn(function() -- Line: 3935
                                            -- upvalues: u454 (copy), dtwait (ref)
                                            local v455 = tick();

                                            while tick() - v455 < 1.5 do
                                                for _, v in pairs(u454) do
                                                    if v.Parent and v:IsA("Model") then
                                                        v:SetPrimaryPartCFrame(v.PrimaryPart.CFrame * CFrame.Angles(0, -0.017453292519943295, 0));
                                                    end;
                                                end;

                                                dtwait(0.02);
                                            end;
                                        end);
                                        task.delay(0.2, function() -- Line: 3951
                                            -- upvalues: QuickFX (ref), main (ref), u435 (ref), u434 (ref), PlayAttachment (ref)
                                            local v456 = QuickFX({
                                                FX = main.Glints,
                                                Maid = u435._maid,
                                                Anchor = u434
                                            });
                                            v456:ScaleTo(0.4);
                                            PlayAttachment(v456);
                                        end);
                                        task.spawn(function() -- Line: 3958
                                            -- upvalues: u434 (ref), main (ref), u437 (ref), u435 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                                            local v457 = u434 * CFrame.new(0, -35, 0);
                                            local v458 = {};

                                            for i = 1, 30 do
                                                local u459 = main.Part:Clone();
                                                u459.Shape = Enum.PartType.Ball;
                                                u459.Material = Enum.Material.Neon;
                                                u459.Parent = u437;
                                                u459.Name = "BeamTrail";
                                                u459.Anchored = true;
                                                u459.CanCollide = false;
                                                u459.Name = "TrailPart";
                                                u459.Color = Color3.fromRGB(255, 255, 255);
                                                u435._maid:give(u459);
                                                local v460 = Random_new_ret:NextNumber(0.2, 0.4) * 4;
                                                u459.Size = Vector3.new(v460, v460, v460);
                                                u459.CFrame = v457;
                                                local u461 = Random_new_ret:NextNumber(2, 3);
                                                local v462 = u435._maid:give(Instance.new("NumberValue"));
                                                v462.Value = 0;
                                                TweenService:Create(v462, TweenInfo.new(u461, Enum.EasingStyle.Sine), {
                                                    Value = Random_new_ret:NextNumber(10, 20) * 4
                                                }):Play();
                                                TweenService:Create(u459, TweenInfo.new(u461, Enum.EasingStyle.Sine), {
                                                    Size = u459.Size * 1.5
                                                }):Play();
                                                task.delay(u461, function() -- Line: 3988
                                                    -- upvalues: TweenService (ref), u459 (copy), u461 (copy)
                                                    TweenService:Create(u459, TweenInfo.new(u461, Enum.EasingStyle.Sine), {
                                                        Size = Vector3.new(0, 0, 0)
                                                    }):Play();
                                                end);
                                                local CFrame_Angles = CFrame.Angles;
                                                local math_random_ret = math.random(0, 360);
                                                local math_rad_ret = math.rad(math_random_ret);
                                                local math_random_ret2 = math.random(0, 360);
                                                local math_rad_ret2 = math.rad(math_random_ret2);
                                                local math_random_ret3 = math.random(0, 360);
                                                v458[u459] = {
                                                    Range = v462,
                                                    Orientation = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))),
                                                    Speed = Random_new_ret:NextNumber(0.1, 1) * 6,
                                                    Rise = Random_new_ret:NextNumber(0.05, 0.3) * 8
                                                };
                                                local _ = i;
                                            end;

                                            local v463 = tick();
                                            local v464 = 0;

                                            while tick() - v463 < 3.4 do
                                                v464 = v464 + 1;

                                                for i, v in pairs(v458) do
                                                    local Range = v.Range;
                                                    i.CFrame = v457 * CFrame.new(0, v.Rise * v464, 0) * CFrame.Angles(0.4363323129985824, math.rad(v464 * v.Speed), 0) * v.Orientation * CFrame.Angles(0, 0, 0) * CFrame.new(0, 0, Range.Value);
                                                end;

                                                dtwait(0.01);
                                            end;
                                        end);
                                        local u465 = {};

                                        for _, child in pairs(u452:GetChildren()) do
                                            if child:IsA("BasePart") then
                                                local v466 = child;
                                                local u467 = {};

                                                for i = 1, 6 do
                                                    local v468 = v466:FindFirstChild("Top" .. i);
                                                    local v469 = v466:FindFirstChild("Bottom" .. i);
                                                    local v470 = v466:FindFirstChild("Bottom" .. i - 1);
                                                    v466:FindFirstChild("Bottom" .. i + 1);
                                                    local v471;

                                                    if v468 and v469 then
                                                        local CFrame3 = v469.CFrame;
                                                        local v472 = v470 and u467[i - 1].Original or v469.CFrame;
                                                        v469.CFrame = v472;
                                                        v468.CFrame = v472;
                                                        u467[i] = {
                                                            Top = v468,
                                                            Bottom = v469,
                                                            Original = CFrame3
                                                        };
                                                        v471 = i;
                                                    else
                                                        v471 = i;
                                                    end;
                                                end;

                                                local RaycastParams_new_ret2 = RaycastParams.new();
                                                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                                                RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };
                                                task.spawn(function() -- Line: 4039
                                                    -- upvalues: u467 (copy), TweenService (ref), dtwait (ref), RaycastParams_new_ret2 (copy), u452 (copy), u435 (ref), main (ref), Random_new_ret (ref), u437 (ref), u465 (copy), PlayTween (ref)
                                                    task.spawn(function() -- Line: 4040
                                                        -- upvalues: u467 (ref), TweenService (ref), dtwait (ref), RaycastParams_new_ret2 (ref), u452 (ref), u435 (ref), main (ref), Random_new_ret (ref), u437 (ref), u465 (ref)
                                                        for i, v in pairs(u467) do
                                                            local Top = v.Top;
                                                            local Bottom = v.Bottom;
                                                            local Original = v.Original;
                                                            TweenService:Create(Bottom, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                                                CFrame = Original
                                                            }):Play();
                                                            TweenService:Create(Top, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                                                CFrame = Original * CFrame.new(5 * i, 0, 0)
                                                            }):Play();
                                                            dtwait(0.05);
                                                            local v473 = game.Workspace:Raycast(Top.WorldCFrame.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret2);

                                                            if v473 and (math.random(1, 2) == 1 and (v473.Position - u452:GetPivot().Position).Magnitude >= 30) then
                                                                local v474 = u435._maid:give(main.RockTemplates:GetChildren()[math.random(1, #main.RockTemplates:GetChildren())]:Clone());
                                                                v474.Material = v473.Instance.Material;
                                                                v474.Color = v473.Instance.Color;
                                                                v474.CanCollide = false;
                                                                v474.Anchored = true;
                                                                local v475 = Bottom.WorldCFrame * CFrame.new(Random_new_ret:NextNumber(-10, 10), 0, Random_new_ret:NextNumber(-10, 10));
                                                                local CFrame_Angles = CFrame.Angles;
                                                                local math_random_ret = math.random(0, 360);
                                                                local math_rad_ret = math.rad(math_random_ret);
                                                                local math_random_ret2 = math.random(0, 360);
                                                                local math_rad_ret2 = math.rad(math_random_ret2);
                                                                local math_random_ret3 = math.random(0, 360);
                                                                v474.CFrame = v475 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                                                local X = v474.Position.X;
                                                                local v476 = v473.Position.Y - math.max(v474.Size.X, v474.Size.Y, v474.Size.Z);
                                                                v474.Position = Vector3.new(X, v476, v474.Position.Z);
                                                                v474.Size = v474.Size * Random_new_ret:NextNumber(1.2, 1.6);
                                                                v474.Parent = u437;
                                                                game.Debris:AddItem(v474, 2.5);
                                                                local PointLight = Instance.new("PointLight");
                                                                PointLight.Parent = v474;
                                                                PointLight.Brightness = 8;
                                                                PointLight.Color = Color3.new(1, 0, 0);
                                                                PointLight.Range = 10;
                                                                table.insert(u465, v474);
                                                                local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(1, 2), Enum.EasingStyle.Exponential);
                                                                local v477 = {};
                                                                local CFrame_new = CFrame.new;
                                                                local Position = v474.Position;
                                                                local v478 = Random_new_ret:NextNumber(10, 35);
                                                                local v479 = CFrame_new(Position + Vector3.new(0, v478, 0));
                                                                local CFrame_Angles2 = CFrame.Angles;
                                                                local math_random_ret4 = math.random(0, 360);
                                                                local math_rad_ret3 = math.rad(math_random_ret4);
                                                                local math_random_ret5 = math.random(0, 360);
                                                                local math_rad_ret4 = math.rad(math_random_ret5);
                                                                local math_random_ret6 = math.random(0, 360);
                                                                v477.CFrame = v479 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                                                                TweenService:Create(v474, TweenInfo_new_ret, v477):Play();
                                                            end;
                                                        end;
                                                    end);
                                                    task.spawn(function() -- Line: 4082
                                                        -- upvalues: dtwait (ref), u452 (ref), TweenService (ref), PlayTween (ref)
                                                        dtwait(0.3);

                                                        for _, descendant in pairs(u452:GetDescendants()) do
                                                            if descendant:IsA("Beam") then
                                                                TweenService:Create(descendant, TweenInfo.new(tonumber(descendant.Name) / 20 + 0.5, Enum.EasingStyle.Sine), {
                                                                    TextureSpeed = 0
                                                                }):Play();
                                                            end;
                                                        end;

                                                        task.wait(1);

                                                        for _, descendant in pairs(u452:GetDescendants()) do
                                                            if descendant:IsA("Beam") then
                                                                PlayTween(descendant, {
                                                                    Time = 0.15,
                                                                    EasingStyle = "Sine",
                                                                    Goal = {
                                                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                                    }
                                                                });
                                                                game.Debris:AddItem(descendant, 0.15);
                                                            end;
                                                        end;
                                                    end);
                                                end);
                                            end;
                                        end;

                                        dtwait(4.2);
                                        PlayAttachment((QuickFX({
                                            FX = main.Done,
                                            Anchor = u434 * CFrame.new(0, 10, 0),
                                            Maid = u435._maid
                                        })));
                                        local u480 = false;
                                        task.spawn(function() -- Line: 3854
                                            -- upvalues: u480 (copy), TweenService (ref)
                                            if u480 then
                                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                    Brightness = 0,
                                                    Ambient = Color3.fromRGB(0, 0, 0),
                                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                                }):Play();
                                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                    ClockTime = 0
                                                }):Play();

                                                return;
                                            end;

                                            local v481 = shared.oglightning and shared.oglightning.props or {};
                                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                Brightness = v481.Brightness or 2,
                                                Ambient = v481.Ambient or Color3.fromRGB(138, 138, 138),
                                                OutdoorAmbient = v481.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                            }):Play();
                                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                ClockTime = v481.ClockTime or 12.302
                                            }):Play();
                                        end);
                                        dtwait(1.4);
                                        u452:Destroy();

                                        for _, v in pairs(u465) do
                                            v:Destroy();
                                        end;
                                    end)();
                                end;

                                task.delay(0.15, function() -- Line: 4125, Name: Boom
                                    -- upvalues: u435 (copy), morevfx (ref), u437 (copy), u8 (ref), u434 (ref), QuickFX (ref), Random_new_ret (ref), PlayTween (ref), TweenService (ref), RaiseZIndex (ref), dtwait (ref), PlayAttachment (ref), Able (ref)
                                    local u482 = u435._maid:give(morevfx.Glass:Clone());
                                    u482.Parent = u437;
                                    u482:ScaleTo(5);
                                    u482:PivotTo(CFrame.new(u8.CFrame.Position) * CFrame.Angles(1.5707963267948966, 0, 0));
                                    game.Debris:AddItem(u482, 0.8);
                                    local os_clock_ret = os.clock();
                                    local CurrentCamera = game.Workspace.CurrentCamera;
                                    local u483 = {};
                                    local u484 = {
                                        Front = {
                                            rx = 1,
                                            lz = 0,
                                            uy = -1,
                                            lzY = 0
                                        },
                                        Back = {
                                            rx = -1,
                                            lz = 0,
                                            uy = -1,
                                            lzY = 0
                                        },
                                        Left = {
                                            rx = 0,
                                            lz = -1,
                                            uy = -1,
                                            lzY = 0
                                        },
                                        Right = {
                                            rx = 0,
                                            lz = 1,
                                            uy = -1,
                                            lzY = 0
                                        },
                                        Top = {
                                            rx = 1,
                                            lz = 0,
                                            uy = 0,
                                            lzY = -1
                                        },
                                        Bottom = {
                                            rx = 1,
                                            lz = 0,
                                            uy = 0,
                                            lzY = 1
                                        }
                                    };

                                    local function registerTexture(p485) -- Line: 4170
                                        -- upvalues: u483 (copy), u484 (copy)
                                        local v486 = p485:GetAttribute("Face") or tostring(p485.Face);
                                        local v487 = Enum.NormalId[v486];

                                        if not v487 then
                                            return;
                                        end;

                                        table.insert(u483, {
                                            texture = p485,
                                            map = u484[v487.Name]
                                        });
                                    end;

                                    local u488 = 0;
                                    local u489 = 0;

                                    for _, descendant in pairs(u482:GetDescendants()) do
                                        if descendant:IsA("Texture") then
                                            registerTexture(descendant);
                                        end;
                                    end;

                                    local u492 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 4188
                                        -- upvalues: os_clock_ret (ref), CurrentCamera (copy), u434 (ref), u488 (ref), u489 (ref), u483 (copy), u482 (copy)
                                        local os_clock_ret2 = os.clock();
                                        local v490 = os_clock_ret2 - os_clock_ret;
                                        os_clock_ret = os_clock_ret2;
                                        local CFrame3 = CurrentCamera.CFrame;
                                        local _ = CFrame3.RightVector.X;
                                        local _ = CFrame3.LookVector.Z;
                                        local _ = CFrame3.UpVector.Y;
                                        local math_clamp_ret = math.clamp(((CurrentCamera.CFrame.Position - u434.Position).Magnitude - 2) / 13, 0, 1);
                                        local _ = math_clamp_ret * -2 + 8;
                                        local v491 = (math_clamp_ret * 0.9 + 0.1) * 1.1;
                                        u488 = u488 + v491 * v490;
                                        u489 = u489 + v491 * v490 * 0.5;

                                        for _, v in ipairs(u483) do
                                            local texture = v.texture;
                                            texture.StudsPerTileU = texture.StudsPerTileU + 3;
                                            local texture2 = v.texture;
                                            texture2.StudsPerTileV = texture2.StudsPerTileV + 3;
                                        end;

                                        u482:PivotTo(u482:GetPivot() * CFrame.Angles(0, 0.017453292519943295, 0));

                                        for _, v in ipairs(u483) do
                                            local texture = v.texture;
                                            local _ = v.map;
                                            local _ = 5 * texture.ZIndex;
                                            texture.OffsetStudsU = texture.OffsetStudsU + 5;
                                            texture.OffsetStudsV = texture.OffsetStudsV + 5;
                                        end;
                                    end);
                                    task.delay(1, function() -- Line: 4233
                                        -- upvalues: u492 (ref)
                                        u492:Disconnect();
                                    end);
                                    u434 = u434 * CFrame.new(0, 0, 0);
                                    local u493 = QuickFX({
                                        FX = morevfx.SpaceBoom2,
                                        Maid = u435._maid,
                                        Anchor = u434 * CFrame.new(1, -13, 0)
                                    });
                                    u493:ScaleTo(0.3);
                                    u493.Parent = u437;

                                    local function Shards() -- Line: 4245
                                        -- upvalues: u434 (ref), u435 (ref), u437 (ref), Random_new_ret (ref), morevfx (ref), PlayTween (ref)
                                        local u494 = u434;
                                        local u495 = u435._maid:give(Instance.new("NumberValue"));
                                        u495.Value = 2;
                                        task.spawn(function() -- Line: 4254
                                            -- upvalues: u435 (ref), u437 (ref), Random_new_ret (ref), morevfx (ref), u494 (copy), u495 (copy), PlayTween (ref)
                                            task.wait(0.5);
                                            local v496 = u435._maid:give(Instance.new("Model"));
                                            v496.Parent = u437;
                                            local v497 = u435._maid:give(Instance.new("Highlight"));
                                            v497.OutlineTransparency = -11;
                                            v497.FillTransparency = -10;
                                            v497.Parent = v496;
                                            v497.FillColor = Color3.fromRGB(167, 40, 241);
                                            v497.DepthMode = Enum.HighlightDepthMode.Occluded;
                                            local v498 = tick();

                                            while tick() - v498 < 2 do
                                                for i = 1, 3 do
                                                    local v499 = Random_new_ret:NextNumber(0.05, 0.07);
                                                    local v500 = morevfx.ShardSphere:Clone();
                                                    local _ = math.random(1, 2) == 1;
                                                    game.Debris:AddItem(v500, v499);
                                                    v500.Color = Color3.fromRGB(101, 255, 152);
                                                    local v501 = Random_new_ret:NextNumber(-20, 20) * 2;
                                                    local v502 = Random_new_ret:NextNumber(-20, 20) * 2;
                                                    local v503 = u494 * CFrame.new(v501, math.random(90, 200), v502);
                                                    v500.CFrame = CFrame.new(u494 * CFrame.new(v501, math.random(10, 15), v502).Position, v503.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                                    v500.Parent = v496;
                                                    local v504 = Random_new_ret:NextNumber(1, 3);
                                                    local Mesh = v500.Mesh;
                                                    local math_random_ret = math.random(25, 35);
                                                    Mesh.Scale = Vector3.new(v504, math_random_ret, v504) * 1.4 * u495.Value;
                                                    PlayTween(v500, {
                                                        EasingStyle = "Sine",
                                                        Time = v499,
                                                        Goal = {
                                                            Position = v503.Position
                                                        }
                                                    });
                                                    local Mesh2 = v500.Mesh;
                                                    local v505 = {
                                                        EasingStyle = "Sine",
                                                        Time = v499
                                                    };
                                                    local v506 = {};
                                                    local v507 = math.random(30, 40) * 1.4 * u495.Value;
                                                    v506.Scale = Vector3.new(0, v507, 0);
                                                    v505.Goal = v506;
                                                    PlayTween(Mesh2, v505);
                                                    local _ = i;
                                                end;

                                                task.wait(0.05);
                                            end;
                                        end);
                                    end;

                                    local u508 = u434;
                                    local u509 = u435._maid:give(Instance.new("NumberValue"));
                                    u509.Value = 2;
                                    task.spawn(function() -- Line: 4254
                                        -- upvalues: u435 (ref), u437 (ref), Random_new_ret (ref), morevfx (ref), u508 (copy), u509 (copy), PlayTween (ref)
                                        task.wait(0.5);
                                        local v510 = u435._maid:give(Instance.new("Model"));
                                        v510.Parent = u437;
                                        local v511 = u435._maid:give(Instance.new("Highlight"));
                                        v511.OutlineTransparency = -11;
                                        v511.FillTransparency = -10;
                                        v511.Parent = v510;
                                        v511.FillColor = Color3.fromRGB(167, 40, 241);
                                        v511.DepthMode = Enum.HighlightDepthMode.Occluded;
                                        local v512 = tick();

                                        while tick() - v512 < 2 do
                                            for i = 1, 3 do
                                                local v513 = Random_new_ret:NextNumber(0.05, 0.07);
                                                local v514 = morevfx.ShardSphere:Clone();
                                                local _ = math.random(1, 2) == 1;
                                                game.Debris:AddItem(v514, v513);
                                                v514.Color = Color3.fromRGB(101, 255, 152);
                                                local v515 = Random_new_ret:NextNumber(-20, 20) * 2;
                                                local v516 = Random_new_ret:NextNumber(-20, 20) * 2;
                                                local v517 = u508 * CFrame.new(v515, math.random(90, 200), v516);
                                                v514.CFrame = CFrame.new(u508 * CFrame.new(v515, math.random(10, 15), v516).Position, v517.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                                v514.Parent = v510;
                                                local v518 = Random_new_ret:NextNumber(1, 3);
                                                local Mesh = v514.Mesh;
                                                local math_random_ret = math.random(25, 35);
                                                Mesh.Scale = Vector3.new(v518, math_random_ret, v518) * 1.4 * u509.Value;
                                                PlayTween(v514, {
                                                    EasingStyle = "Sine",
                                                    Time = v513,
                                                    Goal = {
                                                        Position = v517.Position
                                                    }
                                                });
                                                local Mesh2 = v514.Mesh;
                                                local v519 = {
                                                    EasingStyle = "Sine",
                                                    Time = v513
                                                };
                                                local v520 = {};
                                                local v521 = math.random(30, 40) * 1.4 * u509.Value;
                                                v520.Scale = Vector3.new(0, v521, 0);
                                                v519.Goal = v520;
                                                PlayTween(Mesh2, v519);
                                                local _ = i;
                                            end;

                                            task.wait(0.05);
                                        end;
                                    end);
                                    local u522 = u435._maid:give(Instance.new("NumberValue"));
                                    u435._maid:giveTask(u522.Changed:Connect(function() -- Line: 4307
                                        -- upvalues: u493 (copy), u522 (copy)
                                        u493:ScaleTo(u522.Value);
                                    end));

                                    for _, descendant in pairs(u493:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            local Lifetime = descendant.Lifetime;
                                            local Speed = descendant.Speed;
                                            descendant.Rate = descendant.Rate * 2;
                                            descendant.Speed = NumberRange.new(Speed.Min / 2, Speed.Max / 2);
                                            descendant.Lifetime = NumberRange.new(Lifetime.Min / 2, Lifetime.Max / 2);
                                            descendant.Drag = descendant.Drag * 2;
                                        end;
                                    end;

                                    local u523 = nil;
                                    task.delay(0.2, function() -- Line: 4326
                                        -- upvalues: u523 (ref), u435 (ref), morevfx (ref), u434 (ref), u437 (ref), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), dtwait (ref)
                                        u523 = u435._maid:give(morevfx.Glint:Clone());
                                        u523:ScaleTo(0.01);
                                        u523:PivotTo(u434);
                                        u523.Parent = u437;
                                        local u524 = u435._maid:give(Instance.new("NumberValue"));
                                        u435._maid:giveTask(u524.Changed:Connect(function() -- Line: 4332
                                            -- upvalues: u523 (ref), u524 (copy)
                                            u523:ScaleTo(u524.Value);
                                        end));
                                        u524.Value = u523:GetScale();
                                        TweenService:Create(u524, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                            Value = 2
                                        }):Play();
                                        RaiseZIndex({
                                            Count = 15,
                                            FX = u523
                                        });
                                        local u525 = u435._maid:give(Instance.new("CFrameValue"));
                                        u525.Value = u523:GetPivot();
                                        local u526 = u435._maid:give(Instance.new("NumberValue"));
                                        u526.Value = 1;
                                        TweenService:Create(u526, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                            Value = 3
                                        }):Play();
                                        TweenService:Create(u525, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                            Value = u525.Value * CFrame.new(0, 75, 0)
                                        }):Play();
                                        task.spawn(function() -- Line: 4372
                                            -- upvalues: u523 (ref), u525 (copy), Random_new_ret (ref), u526 (copy), dtwait (ref)
                                            local v527 = tick();

                                            while tick() - v527 < 4 do
                                                u523:PivotTo(u525.Value * CFrame.new(Random_new_ret:NextNumber(-u526.Value, u526.Value), Random_new_ret:NextNumber(-u526.Value, u526.Value), Random_new_ret:NextNumber(-u526.Value, u526.Value)));
                                                dtwait(0.01);
                                            end;
                                        end);
                                    end);
                                    task.delay(0.5, function() -- Line: 4383
                                        -- upvalues: QuickFX (ref), morevfx (ref), u435 (ref), u434 (ref), u437 (ref), PlayAttachment (ref)
                                        local v528 = QuickFX({
                                            FX = morevfx.Done,
                                            Maid = u435._maid,
                                            Anchor = u434
                                        });
                                        v528.Parent = u437;
                                        PlayAttachment(v528);
                                    end);
                                    task.spawn(function() -- Line: 4391
                                        -- upvalues: u435 (ref), morevfx (ref), u434 (ref), u437 (ref)
                                        local v529 = 0;

                                        for i = 1, 5 do
                                            local v530 = u435._maid:give(morevfx.mybrainissocookedatthispoint:Clone());
                                            v530:PivotTo(u434 * CFrame.new(0, v529 * 2, 0));
                                            v530.Parent = u437;
                                            v530:ScaleTo(v529 * 0.1 + 0.5);
                                            local _ = i;

                                            for _, descendant in pairs(v530:GetDescendants()) do
                                                local Attribute = descendant:GetAttribute("EffectDuration");

                                                if Attribute then
                                                    descendant:SetAttribute("EffectDuration", NumberRange.new(Attribute.Min * 0.5, Attribute.Max * 0.5));
                                                end;
                                            end;

                                            v529 = v529 + 1;
                                            shared.vfx.emit(v530);
                                            task.wait(0.1);
                                        end;
                                    end);
                                    u522.Value = u493:GetScale();
                                    task.wait(0.3);
                                    Able({
                                        On = false,
                                        FX = u523
                                    });
                                    TweenService:Create(u522, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                        Value = 4
                                    }):Play();
                                    task.delay(1, function() -- Line: 4421
                                        -- upvalues: TweenService (ref), u522 (copy)
                                        TweenService:Create(u522, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Value = 1
                                        }):Play();
                                    end);
                                    task.delay(0.5, function() -- Line: 4424
                                        -- upvalues: Able (ref), u523 (ref), u493 (copy)
                                        Able({
                                            On = false,
                                            FX = u523
                                        });
                                        task.wait(1.7);
                                        Able({
                                            On = false,
                                            FX = u493
                                        });
                                    end);
                                end);
                                local main = vfx.main;
                                (function() -- Line: 3791, Name: ExploEvent
                                    -- upvalues: u435 (copy), morevfx (ref), u437 (copy), u434 (ref), TweenService (ref), main (copy), RaiseZIndex (ref), Able (ref), u8 (ref), QuickFX (ref), PlayAttachment (ref), dtwait (ref), Random_new_ret (ref), PlayTween (ref)
                                    local u531 = u435._maid:give(morevfx["explosion MeshEmitter"]:Clone());
                                    u531.Parent = u437;
                                    u531:ScaleTo(0.01);
                                    local u532 = u435._maid:give(Instance.new("NumberValue"));
                                    u435._maid:giveTask(u532.Changed:Connect(function() -- Line: 3798
                                        -- upvalues: u531 (copy), u532 (copy)
                                        u531:ScaleTo(u532.Value);
                                    end));
                                    u531:PivotTo(u434 * CFrame.new(0, -6, 0));
                                    u532.Value = u531:GetScale();
                                    TweenService:Create(u532, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        Value = 2
                                    }):Play();
                                    TweenService:Create(u531.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Quad), {
                                        CFrame = u531:GetPivot() * CFrame.new(0, 50, 0)
                                    }):Play();
                                    task.delay(0.5, function() -- Line: 3807
                                        -- upvalues: TweenService (ref), u531 (copy)
                                        TweenService:Create(u531.PrimaryPart, TweenInfo.new(3, Enum.EasingStyle.Quad), {
                                            CFrame = u531:GetPivot() * CFrame.new(0, 120, 0)
                                        }):Play();
                                    end);
                                    task.wait(0.32);
                                    task.delay(0.2, function() -- Line: 3812
                                        -- upvalues: TweenService (ref), u532 (copy)
                                        TweenService:Create(u532, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), {
                                            Value = 0.01
                                        }):Play();
                                    end);
                                    local u533 = u435._maid:give(main.Fireball:Clone());
                                    local u534 = u435._maid:give(Instance.new("NumberValue"));
                                    u534.Value = 0;
                                    local u535 = 0;
                                    RaiseZIndex({
                                        Count = -2,
                                        FX = u533
                                    });
                                    u534.Changed:Connect(function() -- Line: 3821
                                        -- upvalues: u535 (ref), u533 (copy), u534 (copy), u434 (ref)
                                        u535 = u535 + 1;
                                        u533:ScaleTo(u534.Value);
                                        u533:PivotTo(u434 * CFrame.new(0, 6 * u533:GetScale(), 0) * CFrame.Angles(0, math.rad(u535 * 5), 0));
                                    end);
                                    u533.Parent = u437;
                                    game.Debris:AddItem(u533, 0.2);
                                    local u536 = u435._maid:give(main.ScreenLines:Clone());
                                    u536.Parent = u437;
                                    Able({
                                        On = false,
                                        FX = u536
                                    });
                                    task.spawn(function() -- Line: 3835
                                        -- upvalues: u536 (copy), u8 (ref), Able (ref)
                                        local v537 = tick();

                                        while tick() - v537 < 1 do
                                            u536:PivotTo(u8.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 3.141592653589793, 0));
                                            game:GetService("RunService").RenderStepped:Wait();
                                        end;

                                        Able({
                                            On = false,
                                            FX = u536
                                        });
                                    end);
                                    task.delay(0.1, function() -- Line: 3847
                                        -- upvalues: QuickFX (ref), main (ref), u434 (ref), u435 (ref), PlayAttachment (ref)
                                        local v538 = QuickFX({
                                            FX = main.Done,
                                            Anchor = u434 * CFrame.new(0, -20, 0),
                                            Maid = u435._maid
                                        });
                                        v538:ScaleTo(3);
                                        PlayAttachment(v538);
                                    end);

                                    local function _(u539) -- Line: 3853
                                        -- upvalues: TweenService (ref)
                                        task.spawn(function() -- Line: 3854
                                            -- upvalues: u539 (copy), TweenService (ref)
                                            if u539 then
                                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                    Brightness = 0,
                                                    Ambient = Color3.fromRGB(0, 0, 0),
                                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                                }):Play();
                                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                    ClockTime = 0
                                                }):Play();

                                                return;
                                            end;

                                            local v540 = shared.oglightning and shared.oglightning.props or {};
                                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                Brightness = v540.Brightness or 2,
                                                Ambient = v540.Ambient or Color3.fromRGB(138, 138, 138),
                                                OutdoorAmbient = v540.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                            }):Play();
                                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                ClockTime = v540.ClockTime or 12.302
                                            }):Play();
                                        end);
                                    end;

                                    local u541 = true;
                                    task.spawn(function() -- Line: 3854
                                        -- upvalues: u541 (copy), TweenService (ref)
                                        if u541 then
                                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                Brightness = 0,
                                                Ambient = Color3.fromRGB(0, 0, 0),
                                                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                            }):Play();
                                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                ClockTime = 0
                                            }):Play();

                                            return;
                                        end;

                                        local v542 = shared.oglightning and shared.oglightning.props or {};
                                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                            Brightness = v542.Brightness or 2,
                                            Ambient = v542.Ambient or Color3.fromRGB(138, 138, 138),
                                            OutdoorAmbient = v542.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                        }):Play();
                                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                            ClockTime = v542.ClockTime or 12.302
                                        }):Play();
                                    end);
                                    task.wait(0.2);
                                    local u543 = QuickFX({
                                        FX = main.explo,
                                        Maid = u435._maid,
                                        Anchor = CFrame.new(0, 0, 0)
                                    });
                                    u543:ScaleTo(0.4);
                                    RaiseZIndex({
                                        Count = 4,
                                        FX = u543
                                    });
                                    u543:PivotTo(u434 * CFrame.new(0, 7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1):Inverse());
                                    local v544 = u435._maid:give(main.Space:Clone());
                                    v544:PivotTo(u434 * v544:GetAttribute("Offset"):Inverse() * CFrame.new(0, 20, 0));
                                    v544.Parent = u437;
                                    task.delay(0.6, function() -- Line: 3888
                                        -- upvalues: PlayAttachment (ref), u543 (copy), RaiseZIndex (ref)
                                        PlayAttachment(u543);
                                        RaiseZIndex({
                                            Count = -9,
                                            FX = u543
                                        });
                                    end);
                                    task.wait(0.2);
                                    local u545 = QuickFX({
                                        FX = main.FinalCrack,
                                        Anchor = u434 * CFrame.new(-5, 0.2, 0) * CFrame.Angles(0, 0, 0),
                                        Maid = u435._maid
                                    });

                                    for _, descendant in pairs(u545:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            descendant.Color = ColorSequence.new(Color3.fromRGB(60, 42, 255));
                                        end;
                                    end;

                                    u545:ScaleTo(3);
                                    local u546 = QuickFX({
                                        FX = main.Wisp,
                                        Anchor = u434,
                                        Maid = u435._maid
                                    });
                                    game.Debris:AddItem(u546, 2);
                                    task.delay(0.1, function() -- Line: 3911
                                        -- upvalues: PlayAttachment (ref), u546 (copy), dtwait (ref), TweenService (ref)
                                        PlayAttachment(u546);
                                        dtwait(0.5);

                                        for _, descendant in pairs(u546:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") then
                                                TweenService:Create(descendant, TweenInfo.new(0.2), {
                                                    TimeScale = 0
                                                }):Play();
                                            end;
                                        end;

                                        dtwait(1);

                                        for _, descendant in pairs(u546:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") then
                                                TweenService:Create(descendant, TweenInfo.new(0.2), {
                                                    TimeScale = 1
                                                }):Play();
                                            end;
                                        end;
                                    end);
                                    local u547 = {};
                                    task.spawn(function() -- Line: 3935
                                        -- upvalues: u547 (copy), dtwait (ref)
                                        local v548 = tick();

                                        while tick() - v548 < 1.5 do
                                            for _, v in pairs(u547) do
                                                if v.Parent and v:IsA("Model") then
                                                    v:SetPrimaryPartCFrame(v.PrimaryPart.CFrame * CFrame.Angles(0, -0.017453292519943295, 0));
                                                end;
                                            end;

                                            dtwait(0.02);
                                        end;
                                    end);
                                    task.delay(0.2, function() -- Line: 3951
                                        -- upvalues: QuickFX (ref), main (ref), u435 (ref), u434 (ref), PlayAttachment (ref)
                                        local v549 = QuickFX({
                                            FX = main.Glints,
                                            Maid = u435._maid,
                                            Anchor = u434
                                        });
                                        v549:ScaleTo(0.4);
                                        PlayAttachment(v549);
                                    end);
                                    task.spawn(function() -- Line: 3958
                                        -- upvalues: u434 (ref), main (ref), u437 (ref), u435 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                                        local v550 = u434 * CFrame.new(0, -35, 0);
                                        local v551 = {};

                                        for i = 1, 30 do
                                            local u552 = main.Part:Clone();
                                            u552.Shape = Enum.PartType.Ball;
                                            u552.Material = Enum.Material.Neon;
                                            u552.Parent = u437;
                                            u552.Name = "BeamTrail";
                                            u552.Anchored = true;
                                            u552.CanCollide = false;
                                            u552.Name = "TrailPart";
                                            u552.Color = Color3.fromRGB(255, 255, 255);
                                            u435._maid:give(u552);
                                            local v553 = Random_new_ret:NextNumber(0.2, 0.4) * 4;
                                            u552.Size = Vector3.new(v553, v553, v553);
                                            u552.CFrame = v550;
                                            local u554 = Random_new_ret:NextNumber(2, 3);
                                            local v555 = u435._maid:give(Instance.new("NumberValue"));
                                            v555.Value = 0;
                                            TweenService:Create(v555, TweenInfo.new(u554, Enum.EasingStyle.Sine), {
                                                Value = Random_new_ret:NextNumber(10, 20) * 4
                                            }):Play();
                                            TweenService:Create(u552, TweenInfo.new(u554, Enum.EasingStyle.Sine), {
                                                Size = u552.Size * 1.5
                                            }):Play();
                                            task.delay(u554, function() -- Line: 3988
                                                -- upvalues: TweenService (ref), u552 (copy), u554 (copy)
                                                TweenService:Create(u552, TweenInfo.new(u554, Enum.EasingStyle.Sine), {
                                                    Size = Vector3.new(0, 0, 0)
                                                }):Play();
                                            end);
                                            local CFrame_Angles = CFrame.Angles;
                                            local math_random_ret = math.random(0, 360);
                                            local math_rad_ret = math.rad(math_random_ret);
                                            local math_random_ret2 = math.random(0, 360);
                                            local math_rad_ret2 = math.rad(math_random_ret2);
                                            local math_random_ret3 = math.random(0, 360);
                                            v551[u552] = {
                                                Range = v555,
                                                Orientation = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))),
                                                Speed = Random_new_ret:NextNumber(0.1, 1) * 6,
                                                Rise = Random_new_ret:NextNumber(0.05, 0.3) * 8
                                            };
                                            local _ = i;
                                        end;

                                        local v556 = tick();
                                        local v557 = 0;

                                        while tick() - v556 < 3.4 do
                                            v557 = v557 + 1;

                                            for i, v in pairs(v551) do
                                                local Range = v.Range;
                                                i.CFrame = v550 * CFrame.new(0, v.Rise * v557, 0) * CFrame.Angles(0.4363323129985824, math.rad(v557 * v.Speed), 0) * v.Orientation * CFrame.Angles(0, 0, 0) * CFrame.new(0, 0, Range.Value);
                                            end;

                                            dtwait(0.01);
                                        end;
                                    end);
                                    local u558 = {};

                                    for _, child in pairs(u545:GetChildren()) do
                                        if child:IsA("BasePart") then
                                            local v559 = child;
                                            local u560 = {};

                                            for i = 1, 6 do
                                                local v561 = v559:FindFirstChild("Top" .. i);
                                                local v562 = v559:FindFirstChild("Bottom" .. i);
                                                local v563 = v559:FindFirstChild("Bottom" .. i - 1);
                                                v559:FindFirstChild("Bottom" .. i + 1);
                                                local v564;

                                                if v561 and v562 then
                                                    local CFrame3 = v562.CFrame;
                                                    local v565 = v563 and u560[i - 1].Original or v562.CFrame;
                                                    v562.CFrame = v565;
                                                    v561.CFrame = v565;
                                                    u560[i] = {
                                                        Top = v561,
                                                        Bottom = v562,
                                                        Original = CFrame3
                                                    };
                                                    v564 = i;
                                                else
                                                    v564 = i;
                                                end;
                                            end;

                                            local RaycastParams_new_ret2 = RaycastParams.new();
                                            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                                            RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };
                                            task.spawn(function() -- Line: 4039
                                                -- upvalues: u560 (copy), TweenService (ref), dtwait (ref), RaycastParams_new_ret2 (copy), u545 (copy), u435 (ref), main (ref), Random_new_ret (ref), u437 (ref), u558 (copy), PlayTween (ref)
                                                task.spawn(function() -- Line: 4040
                                                    -- upvalues: u560 (ref), TweenService (ref), dtwait (ref), RaycastParams_new_ret2 (ref), u545 (ref), u435 (ref), main (ref), Random_new_ret (ref), u437 (ref), u558 (ref)
                                                    for i, v in pairs(u560) do
                                                        local Top = v.Top;
                                                        local Bottom = v.Bottom;
                                                        local Original = v.Original;
                                                        TweenService:Create(Bottom, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                                            CFrame = Original
                                                        }):Play();
                                                        TweenService:Create(Top, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                                            CFrame = Original * CFrame.new(5 * i, 0, 0)
                                                        }):Play();
                                                        dtwait(0.05);
                                                        local v566 = game.Workspace:Raycast(Top.WorldCFrame.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret2);

                                                        if v566 and (math.random(1, 2) == 1 and (v566.Position - u545:GetPivot().Position).Magnitude >= 30) then
                                                            local v567 = u435._maid:give(main.RockTemplates:GetChildren()[math.random(1, #main.RockTemplates:GetChildren())]:Clone());
                                                            v567.Material = v566.Instance.Material;
                                                            v567.Color = v566.Instance.Color;
                                                            v567.CanCollide = false;
                                                            v567.Anchored = true;
                                                            local v568 = Bottom.WorldCFrame * CFrame.new(Random_new_ret:NextNumber(-10, 10), 0, Random_new_ret:NextNumber(-10, 10));
                                                            local CFrame_Angles = CFrame.Angles;
                                                            local math_random_ret = math.random(0, 360);
                                                            local math_rad_ret = math.rad(math_random_ret);
                                                            local math_random_ret2 = math.random(0, 360);
                                                            local math_rad_ret2 = math.rad(math_random_ret2);
                                                            local math_random_ret3 = math.random(0, 360);
                                                            v567.CFrame = v568 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                                            local X = v567.Position.X;
                                                            local v569 = v566.Position.Y - math.max(v567.Size.X, v567.Size.Y, v567.Size.Z);
                                                            v567.Position = Vector3.new(X, v569, v567.Position.Z);
                                                            v567.Size = v567.Size * Random_new_ret:NextNumber(1.2, 1.6);
                                                            v567.Parent = u437;
                                                            game.Debris:AddItem(v567, 2.5);
                                                            local PointLight = Instance.new("PointLight");
                                                            PointLight.Parent = v567;
                                                            PointLight.Brightness = 8;
                                                            PointLight.Color = Color3.new(1, 0, 0);
                                                            PointLight.Range = 10;
                                                            table.insert(u558, v567);
                                                            local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(1, 2), Enum.EasingStyle.Exponential);
                                                            local v570 = {};
                                                            local CFrame_new = CFrame.new;
                                                            local Position = v567.Position;
                                                            local v571 = Random_new_ret:NextNumber(10, 35);
                                                            local v572 = CFrame_new(Position + Vector3.new(0, v571, 0));
                                                            local CFrame_Angles2 = CFrame.Angles;
                                                            local math_random_ret4 = math.random(0, 360);
                                                            local math_rad_ret3 = math.rad(math_random_ret4);
                                                            local math_random_ret5 = math.random(0, 360);
                                                            local math_rad_ret4 = math.rad(math_random_ret5);
                                                            local math_random_ret6 = math.random(0, 360);
                                                            v570.CFrame = v572 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                                                            TweenService:Create(v567, TweenInfo_new_ret, v570):Play();
                                                        end;
                                                    end;
                                                end);
                                                task.spawn(function() -- Line: 4082
                                                    -- upvalues: dtwait (ref), u545 (ref), TweenService (ref), PlayTween (ref)
                                                    dtwait(0.3);

                                                    for _, descendant in pairs(u545:GetDescendants()) do
                                                        if descendant:IsA("Beam") then
                                                            TweenService:Create(descendant, TweenInfo.new(tonumber(descendant.Name) / 20 + 0.5, Enum.EasingStyle.Sine), {
                                                                TextureSpeed = 0
                                                            }):Play();
                                                        end;
                                                    end;

                                                    task.wait(1);

                                                    for _, descendant in pairs(u545:GetDescendants()) do
                                                        if descendant:IsA("Beam") then
                                                            PlayTween(descendant, {
                                                                Time = 0.15,
                                                                EasingStyle = "Sine",
                                                                Goal = {
                                                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                                }
                                                            });
                                                            game.Debris:AddItem(descendant, 0.15);
                                                        end;
                                                    end;
                                                end);
                                            end);
                                        end;
                                    end;

                                    dtwait(4.2);
                                    PlayAttachment((QuickFX({
                                        FX = main.Done,
                                        Anchor = u434 * CFrame.new(0, 10, 0),
                                        Maid = u435._maid
                                    })));
                                    local u573 = false;
                                    task.spawn(function() -- Line: 3854
                                        -- upvalues: u573 (copy), TweenService (ref)
                                        if u573 then
                                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                                Brightness = 0,
                                                Ambient = Color3.fromRGB(0, 0, 0),
                                                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                            }):Play();
                                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                                ClockTime = 0
                                            }):Play();

                                            return;
                                        end;

                                        local v574 = shared.oglightning and shared.oglightning.props or {};
                                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                            Brightness = v574.Brightness or 2,
                                            Ambient = v574.Ambient or Color3.fromRGB(138, 138, 138),
                                            OutdoorAmbient = v574.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                        }):Play();
                                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                            ClockTime = v574.ClockTime or 12.302
                                        }):Play();
                                    end);
                                    dtwait(1.4);
                                    u545:Destroy();

                                    for _, v in pairs(u558) do
                                        v:Destroy();
                                    end;
                                end)();
                            end,

                            pillar = function() -- Line: 4440
                                -- upvalues: Thebeam (ref), u429 (copy), u430 (copy), inside (ref), u28 (ref)
                                Thebeam();
                                task.wait(2.45);

                                for _, v in pairs(u429) do
                                    v:Stop();
                                end;

                                u430:Stop();
                                inside();
                                u28:PivotTo(u28:GetPivot() * CFrame.new(0, -10, 0));
                            end
                        }) do
                            local v575 = u430:GetMarkerReachedSignal(i):Connect(v);
                            table.insert(u431, v575);
                        end;

                        task.delay(20, function() -- Line: 4466
                            -- upvalues: u431 (copy)
                            for _, v in pairs(u431) do
                                v:Disconnect();
                            end;
                        end);
                    end)();
                end,

                torn = function() -- Line: 4482
                    -- upvalues: u2 (ref), Maid (ref), vfx (ref), CFrame2 (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), TweenService (ref), EFP (ref), u28 (ref), PlayMesh (ref), PlayTween (ref), ObjectService (ref), BeamLightning (ref), Random_new_ret (ref), LoopService (ref), dtwait (ref), Folder2 (ref), Folder (ref)
                    task.wait(0.2);
                    local u576 = {
                        { "rbxassetid://126345619062862", "rbxassetid://99303886332474", "rbxassetid://121637092604416", "rbxassetid://113029456950748", "rbxassetid://138572874693768", "rbxassetid://92607920533530", "rbxassetid://138142224621278", "rbxassetid://120065192728444", "rbxassetid://70411827948913", "rbxassetid://71491448109970", "rbxassetid://85524876848679", "rbxassetid://84060367679631", "rbxassetid://98004646393019", "rbxassetid://139881862115187", "rbxassetid://75646293133592", "rbxassetid://82260360973815", "rbxassetid://80749449158947", "rbxassetid://75562819739007", "rbxassetid://78560402198235", "rbxassetid://134122785594190", "rbxassetid://122238912891286", "rbxassetid://83757815885857" },
                        { "rbxassetid://79659437605905", "rbxassetid://118290359008121", "rbxassetid://93612183410156", "rbxassetid://79503345167950", "rbxassetid://75259404133000", "rbxassetid://123404852590285", "rbxassetid://89121436722950", "rbxassetid://122757847245395", "rbxassetid://110337433498526", "rbxassetid://82000074938026", "rbxassetid://96669627548575", "rbxassetid://113917452449518", "rbxassetid://133381373610534", "rbxassetid://138651759212140", "rbxassetid://120620024709807", "rbxassetid://95006064285568", "rbxassetid://135806306899349", "rbxassetid://134049946195990", "rbxassetid://77590421805120", "rbxassetid://71393365951006", "rbxassetid://94079431186519" }
                    };
                    local u577 = setmetatable({}, u2);
                    u577._maid = Maid.new();
                    local u578 = false;

                    local function _() -- Line: 4543
                        -- upvalues: u578 (ref), u577 (copy)
                        if not u578 then
                            u578 = true;
                            u577._maid:doCleaning();
                        end;
                    end;

                    task.delay(15, function() -- Line: 4550
                        -- upvalues: u578 (ref), u577 (copy)
                        if not u578 then
                            u578 = true;
                            u577._maid:doCleaning();
                        end;
                    end);
                    local main = vfx.main;
                    local u579 = CFrame2 * CFrame.new(11, -3, 0);
                    game.Lighting.ClockTime = 6.4;
                    task.delay(0.1, function() -- Line: 4558
                        -- upvalues: QuickFX (ref), vfx (ref), u577 (copy), u579 (copy), LifeScale (ref), PlayAttachment (ref)
                        local v580 = QuickFX({
                            FX = vfx.main.Pre,
                            Maid = u577._maid,
                            Anchor = u579 * CFrame.new(0, 800, 0)
                        });
                        v580:ScaleTo(6);
                        LifeScale({
                            Scale = 1,
                            FX = v580
                        });
                        PlayAttachment(v580);
                    end);
                    task.spawn(function() -- Line: 4567
                        -- upvalues: TweenService (ref), u577 (copy), main (copy), EFP (ref), u28 (ref), PlayAttachment (ref), PlayMesh (ref), QuickFX (ref), PlayTween (ref), ObjectService (ref), BeamLightning (ref), Random_new_ret (ref), LoopService (ref), u576 (copy), dtwait (ref), u578 (ref), u579 (copy), Folder2 (ref), Folder (ref)
                        local function OPTornado(u581) -- Line: 4569
                            -- upvalues: TweenService (ref), u577 (ref), main (ref), EFP (ref), u28 (ref), PlayAttachment (ref), PlayMesh (ref), QuickFX (ref), PlayTween (ref), ObjectService (ref), BeamLightning (ref), Random_new_ret (ref), LoopService (ref), u576 (ref), dtwait (ref), u578 (ref)
                            local function _(u582) -- Line: 4574
                                -- upvalues: TweenService (ref)
                                task.spawn(function() -- Line: 4575
                                    -- upvalues: u582 (copy), TweenService (ref)
                                    if u582 then
                                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                            Brightness = 0,
                                            Ambient = Color3.fromRGB(0, 0, 0),
                                            OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                        }):Play();
                                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                            ClockTime = 6.4
                                        }):Play();

                                        return;
                                    end;

                                    local v583 = shared.oglightning and shared.oglightning.props or {};
                                    TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                        Brightness = v583.Brightness or 2,
                                        Ambient = v583.Ambient or Color3.fromRGB(138, 138, 138),
                                        OutdoorAmbient = v583.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                    }):Play();
                                    TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                        ClockTime = v583.ClockTime or 12.302
                                    }):Play();
                                end);
                            end;

                            local u584 = true;
                            task.spawn(function() -- Line: 4575
                                -- upvalues: u584 (copy), TweenService (ref)
                                if u584 then
                                    TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                        Brightness = 0,
                                        Ambient = Color3.fromRGB(0, 0, 0),
                                        OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                    }):Play();
                                    TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                        ClockTime = 6.4
                                    }):Play();

                                    return;
                                end;

                                local v585 = shared.oglightning and shared.oglightning.props or {};
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = v585.Brightness or 2,
                                    Ambient = v585.Ambient or Color3.fromRGB(138, 138, 138),
                                    OutdoorAmbient = v585.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = v585.ClockTime or 12.302
                                }):Play();
                            end);
                            task.spawn(function() -- Line: 4671
                                -- upvalues: u577 (ref), main (ref), u581 (copy), EFP (ref), u28 (ref), PlayAttachment (ref), PlayMesh (ref), QuickFX (ref), TweenService (ref), PlayTween (ref), ObjectService (ref), BeamLightning (ref), Random_new_ret (ref), LoopService (ref), u576 (ref), dtwait (ref), u578 (ref)
                                local v586 = tick();
                                local u587 = u577._maid:give(main.TornPart:Clone());
                                u587.CFrame = u581.CFrame * CFrame.new(0, 20, 0);
                                u587.Anchored = true;
                                u587.Transparency = 1;
                                u587.Parent = EFP;
                                u587:PivotTo(u28:GetPivot() * CFrame.new(89.4429779, -723, -3.57936382, 0, 0, 1, 0, 1, 0, -1, 0, 0):Inverse());
                                PlayAttachment(u587);
                                local v588 = main.SkyRing:Clone();
                                v588:ScaleTo(2);
                                PlayMesh({
                                    Model = v588,
                                    Anchor = u587.CFrame,
                                    Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                                });
                                local v589 = u28:GetPivot() * CFrame.new(89.4429779, -703, -3.57936382, 0, 0, 1, 0, 1, 0, -1, 0, 0):Inverse();

                                local function v592(p590) -- Line: 4700
                                    -- upvalues: QuickFX (ref), main (ref), u577 (ref), TweenService (ref), PlayTween (ref)
                                    local v591 = QuickFX({
                                        FX = main.CloudBeam,
                                        Maid = u577._maid,
                                        Anchor = p590
                                    });
                                    v591:ScaleTo(2);

                                    for _, descendant in pairs(v591:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            local TextureSpeed = descendant.TextureSpeed;
                                            descendant.FaceCamera = true;
                                            descendant.TextureSpeed = descendant.TextureSpeed * -25;
                                            descendant.Brightness = descendant.Brightness * 13;
                                            local Transparency = descendant.Transparency;
                                            descendant.Width0 = descendant.Width0 * 2;
                                            descendant.Width1 = descendant.Width1 * 2;
                                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                            TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                                                TextureSpeed = TextureSpeed * -295
                                            }):Play();
                                            task.delay(0.15, function() -- Line: 4717
                                                -- upvalues: PlayTween (ref), descendant (copy), Transparency (copy)
                                                PlayTween(descendant, {
                                                    Time = 0.15,
                                                    EasingStyle = "Sine",
                                                    Goal = {
                                                        Transparency = Transparency
                                                    }
                                                });
                                            end);
                                        end;
                                    end;

                                    game.Debris:AddItem(v591, 3);
                                end;

                                v592(v589 * CFrame.new(
                                    750,
                                    -63.5003738,
                                    -3.09774566,
                                    -4.37113883e-8,
                                    1,
                                    4.37113883e-8,
                                    1,
                                    4.37113918e-8,
                                    -4.37113847e-8,
                                    -4.37113883e-8,
                                    4.37113847e-8,
                                    -1
                                ):Inverse());
                                v592(v589 * CFrame.new(
                                    750,
                                    -148.500366,
                                    146.902252,
                                    -4.37113883e-8,
                                    1,
                                    4.37113883e-8,
                                    1,
                                    4.37113918e-8,
                                    -4.37113847e-8,
                                    -4.37113883e-8,
                                    4.37113847e-8,
                                    -1
                                ):Inverse());
                                v592(v589 * CFrame.new(
                                    750,
                                    3.09774828,
                                    -213.500366,
                                    -4.37113883e-8,
                                    1,
                                    4.37113883e-8,
                                    0,
                                    -4.37113883e-8,
                                    1,
                                    1,
                                    4.37113883e-8,
                                    1.91068547e-15
                                ):Inverse());
                                v592(v589 * CFrame.new(
                                    750,
                                    -196.902252,
                                    -193.500366,
                                    -4.37113883e-8,
                                    1,
                                    4.37113883e-8,
                                    0,
                                    -4.37113883e-8,
                                    1,
                                    1,
                                    4.37113883e-8,
                                    1.91068547e-15
                                ):Inverse());

                                local function LightningCircle(p593, p594, p595, p596, p597, p598, p599) -- Line: 4736
                                    -- upvalues: ObjectService (ref), main (ref), u587 (copy), EFP (ref), BeamLightning (ref)
                                    local math_random_ret = math.random(-15, 15);
                                    local math_random_ret2 = math.random(-15, 15);
                                    local v600 = p598 or 1;
                                    local v601 = ObjectService.CreateEffect("Model", main.LightningPoints, u587.CFrame * CFrame.new(0, 3, 2) * CFrame.Angles(math.rad(math_random_ret2), 0, (math.rad(math_random_ret))), EFP);
                                    v601.Object:ScaleTo(p597 or math.random(10, 15) * 0.1);

                                    if p599 ~= nil then
                                        v601.Object:ScaleTo(v601.Object:GetScale() * p599);
                                    end;

                                    BeamLightning.new(v601.Object.LP1, v601.Object.LP2, 8, 7, CFrame.new(5, 0, 0), p594 or 0.5, p595 or math.random(1, 3), p596 or 0.5, 0.5 / v600, "Cubic", "Out", 0.25, 1.0125000000000002, nil, p593):Destroy(0.15 / v600, 0.55 / v600, "Bounce", "Out");
                                    BeamLightning.new(v601.Object.LP2, v601.Object.LP3, 8, 7, CFrame.new(5, 0, 0), p594 or 0.5, p595 or math.random(1, 3), p596 or 0.5, 0.5 / v600, "Cubic", "Out", 0.25, 1.0125000000000002, nil, p593):Destroy(0.15 / v600, 0.55 / v600, "Bounce", "Out");
                                    BeamLightning.new(v601.Object.LP3, v601.Object.LP4, 8, 7, CFrame.new(5, 0, 0), p594 or 0.5, p595 or math.random(1, 3), p596 or 0.5, 0.5 / v600, "Cubic", "Out", 0.25, 1.0125000000000002, nil, p593):Destroy(0.15 / v600, 0.55 / v600, "Bounce", "Out");
                                    BeamLightning.new(v601.Object.LP4, v601.Object.LP1, 8, 7, CFrame.new(5, 0, 0), p594 or 0.5, p595 or math.random(1, 3), p596 or 0.5, 0.5 / v600, "Cubic", "Out", 0.25, 1.0125000000000002, nil, p593):Destroy(0.15 / v600, 0.55 / v600, "Bounce", "Out");
                                    v601:Destroy(0.15);
                                end;

                                local function LightningRod(p602, p603) -- Line: 4763
                                    -- upvalues: ObjectService (ref), main (ref), u587 (copy), EFP (ref), Random_new_ret (ref), BeamLightning (ref)
                                    local _ = math.random(-25, -5) * 44;
                                    local math_random_ret = math.random(-180, 180);
                                    local v604 = p602 or 1;
                                    local v605 = ObjectService.CreateEffect("Model", main.LightningStrike, u587.CFrame * CFrame.new(0, 0, 2) * CFrame.Angles(0, math.rad(math_random_ret), 0), EFP);
                                    v605.Object.Bottom.CFrame = u587.CFrame;
                                    v605.Object.Top.CFrame = u587.CFrame * CFrame.new(Random_new_ret:NextNumber(-90, 90), Random_new_ret:NextNumber(0, 180), Random_new_ret:NextNumber(-90, 90));
                                    BeamLightning.new(v605.Object.Top, v605.Object.Bottom, 10, 10, CFrame.new(math.random(-10, 10), 0, 0), 4, math.random(2, 4) * 4, math.random(2, 4) * 4, 0.5 / v604, "Cubic", "Out", 0.25, 3.75, nil, main.Beam5):Destroy(0.15 / v604, 0.55 / v604, "Bounce", "Out");
                                    v605:Destroy(0.15 / v604);
                                end;

                                local function LightningRod2(p606, p607) -- Line: 4781
                                    -- upvalues: ObjectService (ref), main (ref), u587 (copy), EFP (ref), Random_new_ret (ref), BeamLightning (ref)
                                    local math_random_ret = math.random(-25, -5);
                                    local math_random_ret2 = math.random(-180, 180);
                                    local v608 = p606 or 1;
                                    local math_random_ret3 = math.random(-75, 75);
                                    local math_random_ret4 = math.random(-75, 75);
                                    local v609 = ObjectService.CreateEffect("Model", main.LightningStrike2, u587.CFrame * CFrame.new(0, 0, 2) * CFrame.Angles(0, math.rad(math_random_ret2), 0) * CFrame.new(math_random_ret, -3, 0) * CFrame.Angles(math.rad(math_random_ret3), 0, (math.rad(math_random_ret4))), EFP);
                                    v609.Object.Bottom.CFrame = u587.CFrame;
                                    v609.Object.Top.CFrame = u587.CFrame * CFrame.new(Random_new_ret:NextNumber(-90, 90), Random_new_ret:NextNumber(0, 180), Random_new_ret:NextNumber(-90, 90));
                                    BeamLightning.new(v609.Object.Top, v609.Object.Bottom, 7, 10, CFrame.new(math.random(-10, 10), 0, 0), 4, math.random(2, 4) * 4, math.random(2, 4) * 4, 0.5 / v608, "Cubic", "Out", 0.25, 3.75, nil, main.Beam5):Destroy(0.15 / v608, 0.55 / v608, "Bounce", "Out");
                                    v609:Destroy(0.15 / v608);
                                end;

                                local function LightningRod3(p610) -- Line: 4801
                                    -- upvalues: ObjectService (ref), main (ref), u587 (copy), EFP (ref), BeamLightning (ref)
                                    local math_random_ret = math.random(-180, 180);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(-180, 180);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-180, 180);
                                    local math_rad_ret3 = math.rad(math_random_ret3);
                                    local v611 = ObjectService.CreateEffect("Model", main.BodyLightning, u587.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3), EFP);

                                    if p610 ~= nil then
                                        v611.Object:ScaleTo(v611.Object:GetScale() * p610);
                                        v611.Object:PivotTo(u587.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3));
                                    end;

                                    BeamLightning.new(v611.Object.Bottom, v611.Object.Top, 5, math.random(1, 2), CFrame.new(), 0.5, math.random(1, 2), 0.5, 0.35, "Cubic", "Out", 0.25, 3.25, nil, main.Beam2):Destroy(0.1, 0.55, "Bounce", "Out");
                                    v611:Destroy(0.1);
                                end;

                                local u612 = LoopService.LoopWithFunctions(0.01, {
                                    {
                                        Iterations = 8,

                                        Function = function() -- Line: 4819, Name: Function
                                        end
                                    },
                                    {
                                        Iterations = 8,

                                        Function = function() -- Line: 4823, Name: Function
                                            -- upvalues: LightningRod (copy), LightningRod2 (copy)
                                            LightningRod();
                                            LightningRod2();
                                        end
                                    },
                                    {
                                        Iterations = 2,

                                        Function = function() -- Line: 4829, Name: Function
                                        end
                                    }
                                });
                                task.delay(1, function() -- Line: 4836
                                    -- upvalues: u612 (copy)
                                    u612:EndLoop();
                                end);
                                local v613 = u577._maid:give(main.Inner:Clone());
                                local u614 = u577._maid:give(Instance.new("NumberValue"));
                                u614.Value = 0;
                                TweenService:Create(u614, TweenInfo.new(0.5, Enum.EasingStyle.Bounce), {
                                    Value = 775
                                }):Play();
                                local u615 = u577._maid:give(Instance.new("NumberValue"));
                                u615.Value = 1;
                                local v616 = u577._maid:give(Instance.new("NumberValue"));
                                v616.Value = 5;
                                TweenService:Create(v616, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                                    Value = 1
                                }):Play();
                                task.delay(0.1, function() -- Line: 4871
                                    -- upvalues: TweenService (ref), u614 (copy)
                                    TweenService:Create(u614, TweenInfo.new(0.45, Enum.EasingStyle.Bounce), {
                                        Value = 11
                                    }):Play();
                                    task.wait(0.75);
                                    TweenService:Create(u614, TweenInfo.new(0.25, Enum.EasingStyle.Bounce), {
                                        Value = 21
                                    }):Play();
                                end);
                                local v617 = u577._maid:give(Instance.new("NumberValue"));
                                v617.Value = 0;
                                TweenService:Create(v617, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Value = 195
                                }):Play();
                                local u618 = u577._maid:give(Instance.new("NumberValue"));
                                u618.Value = 0.1;
                                TweenService:Create(u618, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Value = 4
                                }):Play();
                                task.delay(0.1, function() -- Line: 4886
                                    -- upvalues: TweenService (ref), u618 (copy)
                                    TweenService:Create(u618, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                        Value = 1
                                    }):Play();
                                end);
                                local v619 = u577._maid:give(Instance.new("NumberValue"));
                                v619.Value = 1;
                                TweenService:Create(v619, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Value = 21
                                }):Play();
                                local v620 = u577._maid:give(Instance.new("NumberValue"));
                                v620.Value = 0;
                                TweenService:Create(v620, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    Value = 0.25
                                }):Play();
                                local u621 = u577._maid:give(Instance.new("NumberValue"));
                                u621.Value = 5;
                                TweenService:Create(u621, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    Value = 0.5
                                }):Play();
                                task.delay(0.4, function() -- Line: 4908
                                    -- upvalues: TweenService (ref), u615 (copy), u618 (copy), u621 (copy)
                                    TweenService:Create(u615, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                        Value = 5
                                    }):Play();
                                    task.wait(0.2);
                                    TweenService:Create(u618, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                        Value = 1.4
                                    }):Play();
                                    TweenService:Create(u621, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                        Value = 3
                                    }):Play();
                                    task.wait(0.25);
                                end);
                                local v622 = {};
                                local v623 = 0;
                                local u624 = {};

                                while tick() - v586 < 0.9 do
                                    v623 = v623 + 0.5;
                                    local u625 = u577._maid:give(main.New:Clone());
                                    local Color32 = u625.PrimaryPart.Decal.Color3;
                                    local Value = v616.Value;
                                    u625.PrimaryPart.Decal.Color3 = Color3.fromRGB(855 * Value, 170 * Value, 50 * Value);
                                    TweenService:Create(u625.PrimaryPart.Decal, TweenInfo.new(0.1 * u615.Value, Enum.EasingStyle.Sine), {
                                        Color3 = Color32
                                    }):Play();
                                    local v626, _, _ = CFrame.new(u587.Position, u581.CFrame * CFrame.new(0, v617.Value, 0).Position):ToOrientation();
                                    local v627 = v626 * v620.Value;
                                    u625:PivotTo(u587.CFrame * CFrame.Angles(v627, 0, 0));
                                    u625.Parent = EFP;
                                    local u628 = u577._maid:give(Instance.new("NumberValue"));
                                    u628.Value = 0.2 * u618.Value;
                                    TweenService:Create(u628, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                                        Value = 1 * Random_new_ret:NextNumber(1, 1.5) * 2.5
                                    }):Play();
                                    local v629 = u577._maid:give(Instance.new("NumberValue"));
                                    v629.Value = 0;
                                    TweenService:Create(v629, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                                        Value = 1
                                    }):Play();
                                    local v630 = u577._maid:give(Instance.new("NumberValue"));
                                    v630.Value = 1;
                                    TweenService:Create(v630, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        Value = 25
                                    }):Play();
                                    u577._maid:giveTask(u628.Changed:Connect(function() -- Line: 4966
                                        -- upvalues: u625 (copy), u628 (copy), u618 (copy)
                                        u625:ScaleTo(u628.Value * u618.Value);
                                    end));
                                    v622[u625] = {
                                        Scale = u628,
                                        Rot = Random_new_ret:NextNumber(0, 360),
                                        Progress = v629,
                                        Original = u625:GetPivot(),
                                        SpinSpeed = v630,
                                        Angle = v627
                                    };

                                    if v623 % 2 == 0 and (tick() - v586 > 0.3 and tick() - v586 < 0.75) then
                                        local CFrame3 = u581.CFrame;

                                        for i = 1, 3 do
                                            local v631 = Random_new_ret:NextNumber(0.05, 0.07);
                                            local v632 = main.ShardSphere:Clone();

                                            if math.random(1, 2) == 1 then
                                                v632.Color = Color3.new(0, 0, 0);
                                                v632.Color = Color3.new(1, 0.333333, 0.109804);
                                            else
                                                v632.Color = Color3.new(1, 0.227451, 0.0901961);
                                            end;

                                            game.Debris:AddItem(v632, v631);
                                            local v633 = Random_new_ret:NextNumber(-50, 50);
                                            local v634 = Random_new_ret:NextNumber(-50, 50);
                                            local v635 = CFrame3 * CFrame.new(v633, math.random(90, 200), v634);
                                            v632.CFrame = CFrame.new(CFrame3 * CFrame.new(v633, math.random(10, 15), v634).Position, v635.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                            v632.Parent = EFP;
                                            local v636 = Random_new_ret:NextNumber(1, 3);
                                            local Mesh = v632.Mesh;
                                            local math_random_ret = math.random(25, 35);
                                            Mesh.Scale = Vector3.new(v636, math_random_ret, v636) * 1.4 * 1.3;
                                            PlayTween(v632, {
                                                EasingStyle = "Sine",
                                                Time = v631,
                                                Goal = {
                                                    Position = v635.Position
                                                }
                                            });
                                            local Mesh2 = v632.Mesh;
                                            local v637 = {
                                                EasingStyle = "Sine",
                                                Time = v631
                                            };
                                            local v638 = {};
                                            local v639 = math.random(30, 40) * 1.4 * 1.3;
                                            v638.Scale = Vector3.new(0, v639, 0);
                                            v637.Goal = v638;
                                            PlayTween(Mesh2, v637);
                                            local _ = i;
                                        end;
                                    end;

                                    if v623 % 1 == 0 then
                                        task.spawn(function() -- Line: 5017
                                            -- upvalues: main (ref), u587 (copy), Random_new_ret (ref), u618 (copy), u621 (copy), u624 (copy), TweenService (ref), EFP (ref), u576 (ref), dtwait (ref)
                                            for i = 1, 6 do
                                                local u640 = main.Swirlnormalfaceorigin3:Clone();
                                                local v641 = u587.CFrame * CFrame.new(0, 0.3, 0);
                                                local CFrame_Angles = CFrame.Angles;
                                                local v642 = Random_new_ret:NextNumber(-360, 360);
                                                u640:PivotTo(v641 * CFrame_Angles(3.141592653589793, math.rad(v642), 0));
                                                u640.Size = u640.Size * u618.Value;
                                                local Mesh = u640.Mesh;
                                                Mesh.Scale = Mesh.Scale + Vector3.new(0, 0.5, 0);
                                                local Mesh2 = u640.Mesh;
                                                Mesh2.Scale = Mesh2.Scale * (5.5 * u621.Value);
                                                u624[u640] = {
                                                    Speed = Random_new_ret:NextNumber(0.5, 1)
                                                };
                                                TweenService:Create(u640.Mesh, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                                    Scale = u640.Mesh.Scale * 4
                                                }):Play();
                                                u640.Parent = EFP;
                                                game.Debris:AddItem(u640, 10);
                                                Random_new_ret:NextNumber(3, 6);
                                                Random_new_ret:NextNumber(0.0075, 0.015);
                                                local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                                local u643 = u576[math.random(1, 2)];
                                                task.spawn(function() -- Line: 5041
                                                    -- upvalues: u643 (copy), u640 (copy), dtwait (ref)
                                                    for i2 = 1, #u643, 2 do
                                                        local v644 = u643[i2];

                                                        if v644 then
                                                            u640.Decal.Texture = v644;
                                                        end;

                                                        dtwait(0.0045);
                                                        local _ = i2;
                                                    end;

                                                    u640:Destroy();
                                                end);
                                                task.delay(0.015, function() -- Line: 5054
                                                    -- upvalues: TweenService (ref), u640 (copy)
                                                    TweenService:Create(u640.Decal, TweenInfo.new(0.015, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                        Color3 = Color3.fromRGB(34, 5, 5)
                                                    }):Play();
                                                end);
                                                local _ = i;
                                            end;
                                        end);
                                    end;

                                    if v623 % 1 == 0 then
                                        local v645 = QuickFX({
                                            FX = main.Dotted,
                                            Maid = u577._maid,
                                            Anchor = u587.CFrame
                                        });
                                        v645:ScaleTo(u621.Value * 7);
                                        PlayAttachment(v645);
                                        u624[v645] = {
                                            Speed = Random_new_ret:NextNumber(0.3, 0.5)
                                        };
                                    end;

                                    for i, v in pairs(v622) do
                                        local _ = (i:GetPivot().Position - u581.CFrame.Position).Magnitude;
                                        local Progress = v.Progress;
                                        i:PivotTo(v.Original:Lerp(u581.CFrame * CFrame.new(0, v617.Value, 0), Progress.Value) * CFrame.Angles(0, v.Rot, 0) * CFrame.Angles(v.Angle, math.rad(v.SpinSpeed.Value * v623), 0));

                                        if v.Progress.Value >= 1 then
                                            i:Destroy();
                                            v622[i] = nil;
                                        end;
                                    end;

                                    for i, v in pairs(u624) do
                                        if i.Parent then
                                            if i.Name == "Dotted" then
                                                i:PivotTo(i:GetPivot() * CFrame.new(0, -1, 0) * CFrame.Angles(0, math.rad(v.Speed) * 25, 0));
                                            else
                                                i:PivotTo(i:GetPivot() * CFrame.Angles(0, math.rad(v.Speed) * 25, 0));
                                            end;
                                        else
                                            u624[i] = nil;
                                        end;
                                    end;

                                    u587:PivotTo(u581.CFrame * CFrame.Angles(0, math.rad(v619.Value * v623), 0) * CFrame.new(0, 0, u614.Value));
                                    local v646 = Random_new_ret:NextNumber(1.2, 2.4);
                                    v613:PivotTo(CFrame.new(u587.Position, u581.CFrame * CFrame.new(0, v617.Value, 0).Position) * CFrame.Angles(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(math.rad(v619.Value * v623 * 3), 0, 0) * CFrame.new(v617.Value * 0.3, 0, 0));
                                    v613:ScaleTo(math.clamp(u618.Value, 0.01, (1 / 0)) * v646);
                                    dtwait(0.001);
                                end;

                                if not u578 then
                                    u578 = true;
                                    u577._maid:doCleaning();
                                end;
                            end);
                        end;

                        local Part = Instance.new("Part");
                        Part.Size = Vector3.new(15, 15, 15);
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CFrame = u579 * CFrame.new(-100, 800, 0);
                        Part.Transparency = 1;
                        Part:PivotTo(u28:GetPivot() * CFrame.new(89.4429779, -703, -3.57936382, 0, 0, 1, 0, 1, 0, -1, 0, 0):Inverse());
                        Instance.new("Highlight").Parent = Part;
                        Part.Parent = EFP;
                        local v647 = u28:GetPivot() * CFrame.new(-13.7550583, 97, -1.41651678, 0, 0, 1, 0, 1, 0, -1, 0, 0):Inverse();
                        TweenService:Create(Part, TweenInfo.new(0.9, Enum.EasingStyle.Sine), {
                            CFrame = v647
                        }):Play();
                        game.Debris:AddItem(Part, 3);
                        Folder2:ClearAllChildren();

                        for _, child in pairs(Folder:GetChildren()) do
                            if child.Name == "SceneRig" or (child.Name == "Meshs" or (child.Name == "RoomReal" or child.Name == "JustStars")) then
                                child:Destroy();
                            end;
                        end;

                        OPTornado(Part);
                    end);
                end
            };
            local u649 = tick();

            for i, v in pairs({
                hand = function() -- Line: 3635
                    -- upvalues: u85 (copy)
                    task.wait(1);
                    u85();
                end
            }) do
                local u650 = nil;
                u650 = u78:GetMarkerReachedSignal(i):Connect(function() -- Line: 5171
                    -- upvalues: u649 (copy), u650 (ref), v (copy)
                    if tick() - u649 > 13 then
                        return u650:Disconnect();
                    end;

                    return v();
                end);
                table.insert(u17, u650);
            end;

            for i, v in pairs(v648) do
                local u651 = nil;
                u651 = u79:GetMarkerReachedSignal(i):Connect(function() -- Line: 5183
                    -- upvalues: u649 (copy), u651 (ref), v (copy)
                    if tick() - u649 > 13 then
                        return u651:Disconnect();
                    end;

                    return v();
                end);
                table.insert(u17, u651);
            end;

            task.spawn(function() -- Line: 5195
                -- upvalues: TweenService3 (ref), u23 (ref), u28 (ref), Humanoid (ref), Char (ref), u83 (ref), u8 (ref), CFrameValue (copy), FOV (ref), NumberValue (copy), TweenService2 (ref), u85 (copy), u17 (ref)
                local u652 = {};
                local NumberValue2 = Instance.new("NumberValue");
                game.Debris:AddItem(NumberValue2, 22);
                NumberValue2.Value = 0.1;
                TweenService3:Create(NumberValue2, TweenInfo.new(u652.LerpTime or 3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Value = 0.5
                }):Play();
                local u653 = false;
                local u654 = false;
                local u655 = false;
                local u656 = nil;
                u656 = game:GetService("RunService").RenderStepped:Connect(function(p657) -- Line: 5212
                    -- upvalues: u23 (ref), u28 (ref), Humanoid (ref), Char (ref), u653 (ref), u654 (ref), u83 (ref), u8 (ref), CFrameValue (ref), u655 (ref), FOV (ref), u652 (copy), NumberValue2 (copy), NumberValue (ref), TweenService2 (ref), u656 (ref), u85 (ref)
                    if not u23 then
                        local v658 = u28;
                        local v659 = v658 and v658.Parent;

                        if v659 then
                            if Humanoid.Health > 0 then
                                v659 = Char == game.Players.LocalPlayer.Character;
                            else
                                v659 = false;
                            end;
                        end;
                    end;

                    if u23 then
                        u656:Disconnect();
                        u85();
                    else
                        local v660 = u28;
                        local v661 = v660 and v660.Parent;

                        if v661 then
                            if Humanoid.Health > 0 then
                                v661 = Char == game.Players.LocalPlayer.Character;
                            else
                                v661 = false;
                            end;
                        end;

                        if v661 then
                            if not u653 then
                                u653 = true;
                            end;

                            if p657 > 0.08 and not u654 then
                                u654 = true;
                            end;

                            u83 = u83 + p657 * 60;
                            local math_ceil_ret = math.ceil(u83);
                            local v662 = tonumber(math_ceil_ret);

                            if u8.CameraType ~= Enum.CameraType.Scriptable then
                                u8.CameraType = Enum.CameraType.Scriptable;
                            end;

                            local success, _ = pcall(function() -- Line: 5233
                                -- upvalues: u8 (ref), u28 (ref), CFrameValue (ref)
                                u8.CFrame = u28.Cam.CFrame * CFrameValue.Value + Vector3.new(0, 0, 0);
                            end);

                            if not (success or u655) then
                                u655 = true;
                            end;

                            if FOV then
                                local v663 = FOV;

                                if type(FOV) == "table" then
                                    local v664 = FOV[v662];

                                    if v664 == nil then
                                        v663 = nil;
                                    elseif u652.NoLerp or u652.NoLerpAfter and NumberValue2.Value == 0.5 then
                                        u8.FieldOfView = tonumber(v664);
                                        v663 = nil;
                                    else
                                        local FieldOfView = u8.FieldOfView;
                                        u8.FieldOfView = FieldOfView + (tonumber(v664) * NumberValue.Value - FieldOfView) * 0.25;
                                        v663 = nil;
                                    end;
                                end;

                                if v663 then
                                    v663 = v663:FindFirstChild((tostring(v662)));
                                end;

                                if v663 then
                                    local v665;

                                    if v663:IsA("NumberValue") then
                                        v665 = v663;
                                    else
                                        v665 = v663.Values:FindFirstChildOfClass("NumberValue");
                                    end;

                                    if u652.NoLerp or u652.NoLerpAfter and NumberValue2.Value == 0.5 then
                                        u8.FieldOfView = tonumber(v665.Value);

                                        return;
                                    end;

                                    local Eases = v663:FindFirstChild("Eases");

                                    if not Eases then
                                        local FieldOfView = u8.FieldOfView;
                                        u8.FieldOfView = FieldOfView + (tonumber(v665.Value) * NumberValue.Value - FieldOfView) * 0.25;

                                        return;
                                    end;

                                    local Params = Eases:FindFirstChild("Params");
                                    local v666;

                                    if Params then
                                        v666 = Params:FindFirstChild("Direction");
                                    else
                                        v666 = Params;
                                    end;

                                    if Params then
                                        Params = Params:FindFirstChild("Type");
                                    end;

                                    local v667 = v666 and v666.Value or "In";
                                    local v668 = Params and Params.Value or "Linear";
                                    local Value = game:GetService("TweenService"):GetValue(0.35, Enum.EasingStyle[v668], Enum.EasingDirection[v667]);
                                    TweenService2:Create(u8, TweenInfo.new(Value), {});
                                    u8.FieldOfView = u8.FieldOfView + (tonumber(v665.Value) - u8.FieldOfView) * Value * NumberValue.Value;
                                end;
                            end;
                        else
                            u656:Disconnect();
                            u85();
                        end;
                    end;
                end);
                table.insert(u17, u656);
            end);
        end;

        Sequence1();
    end;

    task.spawn(function() -- Line: 5318
        -- upvalues: Transform (copy), diagTraceback (copy), u8 (copy)
        local v669, _ = xpcall(Transform, diagTraceback);

        if not v669 then
            pcall(function() -- Line: 5321
                -- upvalues: u8 (ref)
                if u8 and u8.CameraType == Enum.CameraType.Scriptable then
                    shared.smoothout(u8.CFrame);
                end;
            end);
        end;
    end);
    wait(10);

    if not u15 then
        u15 = true;
        u14._maid:doCleaning();
    end;
end;

return v1;