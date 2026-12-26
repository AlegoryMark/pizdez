-- ModuleScript: GodAdditions
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/GodAdditions

-- Decompiled with Potassium's decompiler.

local u1 = {};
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
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
local script_vfx = script.vfx;
require(game.ReplicatedStorage.Utility);
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Camera = game.Workspace.Camera;
local BurstMod = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.BurstMod);
require(game.ReplicatedStorage.Resources.LightningModule);

function u1.FirstEvent(p3) -- Line: 44
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), TweenService (copy), PlayAttachment (copy), libraryNew (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;

    if game.Players.LocalPlayer.Character ~= Data.Char then
        local _ = game.Players.LocalPlayer.Character == Data.Victim;
    end;

    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 60
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 67
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 73, Name: FirstEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u4 (copy), HumanoidRootPart (copy), TweenService (ref), PlayAttachment (ref), libraryNew (ref), Char (copy)
        local v6 = QuickFX({
            FX = script_vfx.Doom,
            Maid = u4._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0)
        });
        local v7 = tick();
        local u8 = u4._maid:give(Instance.new("NumberValue"));
        local u9 = {};

        for _, descendant in pairs(v6:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                u9[descendant] = {
                    OG = descendant:GetAttribute("MaxSize")
                };
            end;
        end;

        u4._maid:giveTask(u8.Changed:Connect(function() -- Line: 86
            -- upvalues: u9 (copy), u8 (copy)
            for i, v in pairs(u9) do
                i:SetAttribute("MaxSize", NumberRange.new(v.OG.Max * u8.Value));
            end;
        end));
        u8.Value = 0.2;
        TweenService:Create(u8, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
            Value = 3
        }):Play();
        PlayAttachment(v6);
        libraryNew.MeshEmit.Emit(v6);

        while tick() - v7 < 0.2 do
            v6:PivotTo(CFrame.new(Char.Torso.Position - Vector3.new(0, 3, 0)));
            game:GetService("RunService").RenderStepped:Wait();
        end;

        task.delay(0.05, function() -- Line: 106
        end);
        task.wait(0.15);
        local v10 = QuickFX({
            FX = script_vfx.Hmm,
            Maid = u4._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, 0)
        });

        for _, descendant in pairs(v10:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                descendant:SetAttribute("EmitDelay", descendant:GetAttribute("EmitDelay") + 0.085);
                descendant:SetAttribute("EmitDuration", descendant:GetAttribute("EmitDuration") + 0.085);
            end;
        end;

        local u11 = u4._maid:give(Instance.new("NumberValue"));
        local u12 = {};

        for _, descendant in pairs(v10:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                u12[descendant] = {
                    OG = descendant:GetAttribute("MaxSize")
                };
            end;
        end;

        u4._maid:giveTask(u11.Changed:Connect(function() -- Line: 132
            -- upvalues: u12 (copy), u11 (copy)
            for i, v in pairs(u12) do
                i:SetAttribute("MaxSize", NumberRange.new(v.OG.Max * u11.Value));
            end;
        end));
        u11.Value = 0.1;
        TweenService:Create(u11, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 3
        }):Play();
        PlayAttachment(v10);
        libraryNew.MeshEmit.Emit(v10);
        task.wait(0.35);
        local v13 = QuickFX({
            FX = script_vfx.Plume2,
            Maid = u4._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, -1.5)
        });
        PlayAttachment(v13);
        libraryNew.MeshEmit.Emit(v13);
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

function u1.FloatEvent(p14) -- Line: 162
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), libraryNew (copy), TweenService (copy), LifeScale (copy)
    local Data = p14.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u15 = setmetatable({}, u2);
    u15._maid = Maid.new();
    local u16 = false;

    local function _() -- Line: 177
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 184
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 192, Name: FloatEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u15 (copy), Victim (copy), PlayAttachment (ref), libraryNew (ref), TweenService (ref), HumanoidRootPart (copy), LifeScale (ref)
        local v17 = QuickFX({
            FX = script_vfx.Float,
            Maid = u15._maid,
            Anchor = Victim.PrimaryPart.CFrame * CFrame.new(0, 1, 0)
        });
        PlayAttachment(v17);
        libraryNew.MeshEmit.Emit(v17);
        local u18 = u15._maid:give(Instance.new("NumberValue"));
        local u19 = {};

        for _, descendant in pairs(v17:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                u19[descendant] = {
                    OG = descendant:GetAttribute("MaxSize")
                };
            end;
        end;

        u15._maid:giveTask(u18.Changed:Connect(function() -- Line: 206
            -- upvalues: u19 (copy), u18 (copy)
            for i, v in pairs(u19) do
                i:SetAttribute("MaxSize", NumberRange.new(v.OG.Max * u18.Value));
            end;
        end));
        u18.Value = 1;
        TweenService:Create(u18, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 2
        }):Play();
        task.wait(0.4);
        local v20 = QuickFX({
            FX = script_vfx.On,
            Maid = u15._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, -6)
        });
        libraryNew.MeshEmit.Emit(v20);
        local v21 = QuickFX({
            FX = script_vfx.Launch,
            Maid = u15._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, -6) * CFrame.Angles(1.5707963267948966, 0, 0)
        });
        LifeScale({
            Scale = 2,
            FX = v21
        });
        PlayAttachment(v21);
        libraryNew.MeshEmit.Emit(v21);
        local v22 = tick();
        local Position = HumanoidRootPart.Position;

        while tick() - v22 < 0.7 do
            v20:PivotTo(CFrame.new(Victim.Torso.Position, Position) * CFrame.new(0, -3.5, 2) * CFrame.Angles(-1.3962634015954636, 0, 0));
            game:GetService("RunService").RenderStepped:Wait();
        end;
    end);
    wait(10);

    if not u16 then
        u16 = true;
        u15._maid:doCleaning();
    end;
end;

function u1.BounceEvent(p23) -- Line: 247
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), LifeScale (copy), PlayAttachment (copy)
    local Data = p23.Data;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u24 = setmetatable({}, u2);
    u24._maid = Maid.new();
    local u25 = false;

    local function _() -- Line: 261
        -- upvalues: u25 (ref), u24 (copy)
        if not u25 then
            u25 = true;
            u24._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 268
        -- upvalues: u25 (ref), u24 (copy)
        if not u25 then
            u25 = true;
            u24._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 274, Name: BounceEvent
        -- upvalues: Victim (copy), QuickFX (ref), script_vfx (ref), u24 (copy), LifeScale (ref), PlayAttachment (ref)
        local v26 = game.Workspace:Raycast(Victim.PrimaryPart.Position, Vector3.new(0, -10, 0));

        if v26 then
            local v27 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u24._maid,
                Anchor = CFrame.new(v26.Position) + Vector3.new(0, 1, 0)
            });
            LifeScale({
                Scale = 1,
                FX = v27
            });
            PlayAttachment(v27);
        end;
    end);
    wait(10);

    if not u25 then
        u25 = true;
        u24._maid:doCleaning();
    end;
end;

function u1.RunEvent(p28) -- Line: 293
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), libraryNew (copy), LifeScale (copy), Able (copy)
    local Char = p28.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u29 = setmetatable({}, u2);
    u29._maid = Maid.new();
    local u30 = false;

    local function _() -- Line: 306
        -- upvalues: u30 (ref), u29 (copy)
        if not u30 then
            u30 = true;
            u29._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 313
        -- upvalues: u30 (ref), u29 (copy)
        if not u30 then
            u30 = true;
            u29._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 319, Name: RunEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u29 (copy), HumanoidRootPart (copy), PlayAttachment (ref), libraryNew (ref), LifeScale (ref), Char (copy), Able (ref)
        local v31 = QuickFX({
            FX = script_vfx.Rush,
            Maid = u29._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, 0)
        });
        PlayAttachment(v31);
        libraryNew.MeshEmit.Emit(v31);
        local v32 = QuickFX({
            FX = script_vfx.Step,
            Maid = u29._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        LifeScale({
            Scale = 0.5,
            FX = v32
        });
        PlayAttachment(v32);
        libraryNew.MeshEmit.Emit(v32);

        local function Crater() -- Line: 329
        end;

        task.spawn(function() -- Line: 343
            -- upvalues: QuickFX (ref), script_vfx (ref), u29 (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref)
            task.wait(0.3);
            local v33 = QuickFX({
                FX = script_vfx.Step,
                Maid = u29._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            LifeScale({
                Scale = 0.5,
                FX = v33
            });
            PlayAttachment(v33);
            libraryNew.MeshEmit.Emit(v33);
            task.wait(0.15);
            local v34 = QuickFX({
                FX = script_vfx.Step,
                Maid = u29._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            LifeScale({
                Scale = 0.5,
                FX = v34
            });
            PlayAttachment(v34);
            libraryNew.MeshEmit.Emit(v34);
        end);
        local v35 = tick();

        while tick() - v35 < 15 and v31.Parent do
            local _, v36, _ = HumanoidRootPart.CFrame:ToOrientation();
            v31:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v36, 0) * CFrame.new(0, 0, -4) * CFrame.Angles(1.5707963267948966, 0, 0));
            game:GetService("RunService").RenderStepped:Wait();
        end;

        Able({
            On = false,
            FX = v31
        });
    end);
    wait(10);

    if not u30 then
        u30 = true;
        u29._maid:doCleaning();
    end;
end;

function u1.JumpEvent(p37) -- Line: 377
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), libraryNew (copy)
    local Char = p37.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u38 = setmetatable({}, u2);
    u38._maid = Maid.new();
    local u39 = false;

    local function _() -- Line: 390
        -- upvalues: u39 (ref), u38 (copy)
        if not u39 then
            u39 = true;
            u38._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 397
        -- upvalues: u39 (ref), u38 (copy)
        if not u39 then
            u39 = true;
            u38._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 403, Name: JumpEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u38 (copy), HumanoidRootPart (copy), PlayAttachment (ref), libraryNew (ref)
        local v40 = QuickFX({
            FX = script_vfx.Jump,
            Maid = u38._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, 0)
        });
        PlayAttachment(v40);
        libraryNew.MeshEmit.Emit(v40);
    end);
    wait(10);

    if not u39 then
        u39 = true;
        u38._maid:doCleaning();
    end;
end;

function u1.StarEvent(p41) -- Line: 421
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), TweenService (copy), QuickFX (copy), Able (copy), RaiseZIndex (copy), PlayAttachment (copy), dtwait (copy), u1 (copy)
    local Data = p41.Data;
    local script_vfx2 = script.vfx2;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local v42 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local Sphere = Char:FindFirstChild("Sphere");

    if not Sphere then
        return;
    end;

    local u43 = setmetatable({}, u2);
    u43._maid = Maid.new();
    local u44 = false;

    local function _() -- Line: 440
        -- upvalues: u44 (ref), u43 (copy)
        if not u44 then
            u44 = true;
            u43._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 447
        -- upvalues: u44 (ref), u43 (copy)
        if not u44 then
            u44 = true;
            u43._maid:doCleaning();
        end;
    end);
    local u45 = {};
    local u46 = {
        bind = Data.bind
    };
    local u47 = nil;
    local u48 = false;
    u47 = u46.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 458
        -- upvalues: u46 (copy), u48 (ref), u45 (copy), u44 (ref), u43 (copy), u47 (ref)
        if not u46.bind.Parent then
            u48 = true;

            for _, v in pairs(u45) do
                v:Destroy();
            end;

            if not u44 then
                u44 = true;
                u43._maid:doCleaning();
            end;

            return u47:Disconnect();
        end;
    end);

    if v42 then
        game.Lighting.ClockTime = 0;
    end;

    task.spawn(function() -- Line: 476, Name: StarEvent
        -- upvalues: Data (ref), u44 (ref), u43 (copy), u45 (copy), u48 (ref), Char (copy), Sphere (copy), script_vfx2 (copy), EFP (ref), TweenService (ref), QuickFX (ref), Able (ref), RaiseZIndex (ref), PlayAttachment (ref), dtwait (ref), u1 (ref)
        local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

        local function Balls() -- Line: 479
            -- upvalues: Data (ref), u44 (ref), u43 (ref), u45 (ref), VFXCoreEmitter (copy)
            task.wait(2.2);

            if not Data.bind.Parent then
                if not u44 then
                    u44 = true;
                    u43._maid:doCleaning();
                end;

                return;
            end;

            local v49 = game.ReplicatedStorage.Resources:WaitForChild("Adjusted MeshEmitter"):Clone();
            v49.Parent = workspace;
            game.Debris:AddItem(v49, 3);
            table.insert(u45, v49);
            local v50 = VFXCoreEmitter.new(v49);
            local ScreenGui = Instance.new("ScreenGui");
            table.insert(u45, ScreenGui);
            local Frame = Instance.new("Frame");
            Frame.Size = UDim2.new(1, 0, 1, 0);
            Frame.Parent = ScreenGui;
            ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui;
            Frame.BackgroundTransparency = 1;
            Frame.Position = UDim2.new(0, 0, 0.3, 0);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Font = Enum.Font.SourceSansSemibold;
            TextLabel.Size = UDim2.new(1, 0, 1, 0);
            TextLabel.BackgroundTransparency = 1;
            TextLabel.TextTransparency = 1;
            TextLabel.Position = UDim2.new(0, 0, 0, 0);
            TextLabel.Parent = Frame;
            game.Debris:AddItem(ScreenGui, 5);
            v50:AssignExternal("Subtitles", TextLabel);
            v50:Play();
            v50:SetTime(2.3);
            task.wait(4.3);

            if not Data.bind.Parent then
                if ScreenGui.Parent then
                    ScreenGui:Destroy();
                end;

                return;
            end;

            local v51 = game.ReplicatedStorage.Resources:WaitForChild("EndONly MeshEmitter"):Clone();
            v51.Parent = workspace;
            game.Debris:AddItem(v51, 3);
            local v52 = VFXCoreEmitter.new(v51);
            table.insert(u45, v51);
            local ScreenGui2 = Instance.new("ScreenGui");
            table.insert(u45, ScreenGui2);
            local Frame2 = Instance.new("Frame");
            Frame2.Size = UDim2.new(1, 0, 1, 0);
            Frame2.Parent = ScreenGui2;
            ScreenGui2.Parent = game.Players.LocalPlayer.PlayerGui;
            Frame2.BackgroundTransparency = 1;
            Frame2.Position = UDim2.new(0, 0, 0.3, 0);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Font = Enum.Font.SourceSansSemibold;
            TextLabel2.Size = UDim2.new(1, 0, 1, 0);
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.TextTransparency = 1;
            TextLabel2.Position = UDim2.new(0, 0, 0, 0);
            TextLabel2.Parent = Frame2;
            game.Debris:AddItem(ScreenGui2, 5);
            v52:AssignExternal("Subtitles", TextLabel2);
            v52:Play();
            v52:SetTime(0.2);
        end;

        if not Data.bind.Parent or u48 then
            return;
        end;

        task.spawn(Balls);

        if not Data.bind.Parent or u48 then
            return;
        end;

        local u53 = u43._maid:give(script.TemplateR6:Clone());
        local u54 = nil;
        local UserId = game.Players:GetPlayerFromCharacter(Char).UserId;
        local _, result = pcall(function() -- Line: 566
            -- upvalues: u54 (ref), UserId (copy)
            u54 = game.Players:GetHumanoidDescriptionFromUserIdAsync(UserId);
        end);

        if result then
            u54 = game.Players:GetHumanoidDescriptionFromUserIdAsync(747447782);
        end;

        u53.Parent = game.Workspace.Thrown;
        table.insert(u45, u53);
        local Value = Sphere.Value;
        local u55 = Value.CFrame * CFrame.new(0, 0, 20);
        u53.Humanoid:ApplyDescriptionAsync(u54);
        u53:PivotTo(Value.CFrame * u53:GetAttribute("Offset"):Inverse());
        u53.Humanoid:LoadAnimation(script.Balls):Play();
        local u56 = {};
        local u57 = {
            Color3.fromRGB(255, 34, 34),
            Color3.fromRGB(0, 17, 255),
            Color3.fromRGB(255, 255, 255),
            Color3.fromRGB(255, 247, 28),
            Color3.fromRGB(33, 255, 40),
            Color3.fromRGB(247, 0, 255),
            Color3.fromRGB(255, 157, 0)
        };
        task.spawn(function() -- Line: 602
            -- upvalues: Data (ref), u43 (ref), script_vfx2 (ref), u45 (ref), EFP (ref), TweenService (ref), u48 (ref), u57 (copy), u56 (copy)
            for i = 1, 7 do
                if not Data.bind.Parent then
                    return;
                end;

                local u58 = u43._maid:give(script_vfx2.Trail:Clone());
                table.insert(u45, u58);
                u58.Parent = EFP;
                game.Debris:AddItem(u58, 4);
                local u59 = u43._maid:give(Instance.new("NumberValue"));
                u59.Value = 100;
                table.insert(u45, u59);
                TweenService:Create(u59, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                    Value = 14
                }):Play();
                task.delay(0.5, function() -- Line: 621
                    -- upvalues: TweenService (ref), u59 (copy)
                    TweenService:Create(u59, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Value = 17
                    }):Play();
                end);

                if not Data.bind.Parent or u48 then
                    break;
                end;

                local u60 = u43._maid:give(Instance.new("NumberValue"));
                local u61 = u43._maid:give(Instance.new("NumberValue"));
                table.insert(u45, u60);
                table.insert(u45, u61);
                local v62 = i;
                local u63 = {};

                for _, descendant in pairs(u58:GetDescendants()) do
                    if descendant:isA("Trail") then
                        u63[descendant] = descendant.Lifetime;
                    end;

                    if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                        descendant.Color = ColorSequence.new(u57[v62]);
                    end;
                end;

                u43._maid:giveTask(u61.Changed:Connect(function() -- Line: 644
                    -- upvalues: u63 (copy), u61 (copy)
                    for i2, v in pairs(u63) do
                        i2.Lifetime = v * u61.Value;
                    end;
                end));
                u43._maid:giveTask(u60.Changed:Connect(function() -- Line: 650
                    -- upvalues: u58 (copy), u60 (copy)
                    u58:ScaleTo(u60.Value);
                end));

                if not Data.bind.Parent or u48 then
                    break;
                end;

                u60.Value = 0.1;
                u61.Value = 0.1;
                TweenService:Create(u60, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 0.3
                }):Play();
                u56[u58] = {
                    Angle = 0.8975979010256552 * i,
                    Distance = u59,
                    TrailScale = u60,
                    LifeScale = u61,
                    Count = v62
                };

                for _, descendant in pairs(u58.Trail.Emit:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;
            end;
        end);

        if not Data.bind.Parent or u48 then
            return;
        end;

        local u64 = u43._maid:give(Instance.new("CFrameValue"));
        local u65 = u43._maid:give(Instance.new("NumberValue"));
        local u66 = u43._maid:give(Instance.new("NumberValue"));
        u66.Value = 0.5;
        table.insert(u45, u64);
        table.insert(u45, u65);
        table.insert(u45, u66);

        if not Data.bind.Parent or u48 then
            return;
        end;

        TweenService:Create(u64, TweenInfo.new(3, Enum.EasingStyle.Sine), {
            Value = CFrame.Angles(0, 0, 1.0471975511965976)
        }):Play();
        task.delay(1.5, function() -- Line: 693
            -- upvalues: Data (ref), u48 (ref), u65 (copy), TweenService (ref), u64 (copy), u56 (copy), QuickFX (ref), script_vfx2 (ref), u43 (ref), u55 (copy), Able (ref), u45 (ref), u66 (copy), RaiseZIndex (ref), PlayAttachment (ref), u53 (copy)
            if not Data.bind.Parent or u48 then
                return;
            end;

            u65.Value = 15;
            TweenService:Create(u64, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = CFrame.Angles(1.5707963267948966, 0, 0)
            }):Play();

            for _, v in pairs(u56) do
                TweenService:Create(v.TrailScale, TweenInfo.new(3, Enum.EasingStyle.Bounce), {
                    Value = 0.4
                }):Play();
                TweenService:Create(v.Distance, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    Value = 10
                }):Play();
            end;

            local v67 = TweenService:Create(u65, TweenInfo.new(3, Enum.EasingStyle.Quad), {
                Value = 16
            });
            v67:Play();
            local v68 = QuickFX({
                FX = script_vfx2.Connect,
                Maid = u43._maid,
                Anchor = u55 * CFrame.new(0, 0, 25)
            });
            Able({
                On = true,
                FX = v68
            });
            table.insert(u45, v68);
            task.wait(1.2);

            if not Data.bind.Parent or u48 then
                return;
            end;

            v67:Pause();
            u65.Value = 0;

            for _, v in pairs(u56) do
                v.TrailScale.Value = 0.1;
            end;

            for i, _ in pairs(u56) do
                for _, descendant in pairs(i.Trail.Emit:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end;

            task.wait(0.4);

            if not Data.bind.Parent or u48 then
                return;
            end;

            for _, v in pairs(u56) do
                v.TrailScale.Value = 0.1;
                v.LifeScale.Value = 0.1;
            end;

            u66.Value = 1;

            for i, _ in pairs(u56) do
                for _, descendant in pairs(i.Trail.Emit:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end;

            for _, v in pairs(u56) do
                TweenService:Create(v.Distance, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                    Value = -0.5
                }):Play();
            end;

            task.wait(0.06);

            if not Data.bind.Parent or u48 then
                return;
            end;

            local v69 = QuickFX({
                FX = script_vfx2.Connect,
                Maid = u43._maid,
                Anchor = u55
            });
            RaiseZIndex({
                Count = 11,
                FX = v69
            });
            PlayAttachment(v69);
            table.insert(u45, v69);

            for i, _ in pairs(u56) do
                i:Destroy();
            end;

            task.delay(0.15, function() -- Line: 778
                -- upvalues: u53 (ref)
                u53["Right Arm"].Transparency = 1;
            end);
        end);
        u65.Value = 10;
        TweenService:Create(u65, TweenInfo.new(3, Enum.EasingStyle.Quad), {
            Value = 6
        }):Play();
        local u70 = 0;
        task.spawn(function() -- Line: 817
            -- upvalues: u70 (ref), u65 (copy), Data (ref), u48 (ref), u56 (copy), u55 (copy), u64 (copy), u66 (copy), dtwait (ref)
            local v71 = tick();

            while tick() - v71 < 5 do
                u70 = u70 + u65.Value;

                if not Data.bind.Parent or u48 then
                    break;
                end;

                for i, v in pairs(u56) do
                    if tick() - v71 > (v.Count - 1) * 0.25 then
                        i:PivotTo(i:GetPivot():Lerp(u55 * u64.Value * CFrame.Angles(0, v.Angle + math.rad(u70), 0) * CFrame.new(0, 0, v.Distance.Value), u66.Value));

                        if v.Ran then
                            v.Ran = nil;
                        end;
                    elseif not v.Ran then
                        v.Ran = true;
                        i:PivotTo(u55 * u64.Value * CFrame.Angles(0, v.Angle + math.rad(u70), 0) * CFrame.new(0, 0, v.Distance.Value * 125));
                    end;
                end;

                dtwait(0.01);
            end;
        end);
        task.delay(2.45, function() -- Line: 848
            -- upvalues: Data (ref), u1 (ref), u53 (copy), Char (ref)
            if not Data.bind.Parent then
                return;
            end;

            u1.HandEvent({
                Char = u53,
                OG = Char,
                bind = Data.bind
            });
        end);
    end);
    wait(10);

    if not u44 then
        u44 = true;
        u43._maid:doCleaning();
    end;
end;

function u1.HandEvent(u72) -- Line: 865
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), QuickFX (copy), PlayAttachment (copy), Camera (copy), Able (copy)
    local Char = u72.Char;
    local OG = u72.OG;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local script_vfx2 = script.vfx2;
    local u73 = setmetatable({}, u2);
    u73._maid = Maid.new();
    local u74 = false;

    local function _() -- Line: 881
        -- upvalues: u74 (ref), u73 (copy)
        if not u74 then
            u74 = true;
            u73._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 888
        -- upvalues: u74 (ref), u73 (copy)
        if not u74 then
            u74 = true;
            u73._maid:doCleaning();
        end;
    end);
    local Sphere = OG:FindFirstChild("Sphere");

    if not Sphere then
        return;
    end;

    task.spawn(function() -- Line: 896, Name: HandEvent
        -- upvalues: Sphere (copy), u73 (copy), Char (copy), TweenService (ref), QuickFX (ref), script_vfx2 (copy), PlayAttachment (ref), Camera (ref), u72 (copy), u74 (ref), Able (ref)
        local Value = Sphere.Value;
        local u75 = Value.CFrame * CFrame.new(0, 0, 37);
        local v76 = u73._maid:give(Instance.new("Highlight"));
        v76.FillColor = Color3.new(0, 0, 0);
        v76.FillTransparency = 0;
        v76.OutlineTransparency = 1;
        v76.DepthMode = Enum.HighlightDepthMode.Occluded;
        v76.Parent = Char;
        TweenService:Create(v76, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        local v77 = QuickFX({
            FX = script_vfx2.Hand,
            Maid = u73._maid,
            Anchor = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0)
        });
        PlayAttachment(v77);
        local v78 = u73._maid:give(script_vfx2.ArmThing.Attachment:Clone());
        v78.Parent = Char["Right Arm"];
        QuickFX({
            FX = script_vfx2.PRE,
            Maid = u73._maid,
            Anchor = Camera.CFrame * CFrame.new(0, 0, 4)
        });
        task.delay(0.2, function() -- Line: 920
            -- upvalues: u72 (ref), QuickFX (ref), script_vfx2 (ref), u73 (ref), Value (copy), PlayAttachment (ref)
            if not u72.bind.Parent then
                return;
            end;

            PlayAttachment((QuickFX({
                FX = script_vfx2.light,
                Maid = u73._maid,
                Anchor = Value.CFrame * CFrame.new(0, -0.4, 35)
            })));
        end);
        task.delay(0.4, function() -- Line: 931
            -- upvalues: u72 (ref), QuickFX (ref), script_vfx2 (ref), u73 (ref), u75 (copy), PlayAttachment (ref)
            if not u72.bind.Parent then
                return;
            end;

            PlayAttachment((QuickFX({
                FX = script_vfx2.spin,
                Maid = u73._maid,
                Anchor = u75
            })));
            PlayAttachment((QuickFX({
                FX = script_vfx2.PRE,
                Maid = u73._maid,
                Anchor = u75
            })));
        end);
        local v79 = tick();

        while tick() - v79 < 1.5 do
            if not u72.bind.Parent then
                if not u74 then
                    u74 = true;
                    u73._maid:doCleaning();
                end;

                if v76.Parent then
                    v76:Destroy();
                end;

                break;
            end;

            v77:PivotTo(CFrame.new(Char["Right Arm"].Position) * CFrame.Angles(-1.5707963267948966, 0, 0));
            game:GetService("RunService").RenderStepped:Wait();
        end;

        Able({
            On = false,
            FX = v78
        });
        v77:Destroy();
    end);
    wait(10);

    if not u74 then
        u74 = true;
        u73._maid:doCleaning();
    end;
end;

function u1.AuraEvent(p80) -- Line: 974
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), PlayTween (copy)
    local Data = p80.Data;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;

    if (game.Players.LocalPlayer.Character == Char and true or game.Players.LocalPlayer.Character == Data.Victim) and Data.Ignore then
        return;
    end;

    local _ = script.vfx2;
    local u81 = setmetatable({}, u2);
    u81._maid = Maid.new();
    local u82 = false;

    local function _() -- Line: 994
        -- upvalues: u82 (ref), u81 (copy)
        if not u82 then
            u82 = true;
            u81._maid:doCleaning();
        end;
    end;

    task.delay(35, function() -- Line: 1001
        -- upvalues: u82 (ref), u81 (copy)
        if not u82 then
            u82 = true;
            u81._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1007, Name: AuraEvent
        -- upvalues: Data (ref), u81 (copy), Char (copy), TweenService (ref), PlayTween (ref)
        local _ = script.vfx;
        local _ = Data.Cam;
        local u83 = u81._maid:give(script.Aura:Clone());
        local u84 = u81._maid:give(Instance.new("Highlight"));
        u84.DepthMode = Enum.HighlightDepthMode.Occluded;
        u84.FillTransparency = 1;
        u84.OutlineTransparency = 0;
        u84.OutlineColor = Color3.fromRGB(247, 255, 153);
        u84.Parent = Char;

        for _, child in pairs(u83:GetChildren()) do
            if child:IsA("BasePart") then
                local v85 = Char:FindFirstChild(child.Name);

                if child.Name == "Aura" then
                    v85 = Char.HumanoidRootPart;
                end;

                if v85 then
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = child;
                    Weld.Part1 = v85;
                    Weld.Parent = child;
                end;
            end;
        end;

        u83.Parent = Char;
        task.delay(12, function() -- Line: 1037
            -- upvalues: TweenService (ref), u84 (copy), u83 (copy), PlayTween (ref)
            TweenService:Create(u84, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                OutlineTransparency = 1,
                FillTransparency = 1
            }):Play();

            for _, descendant in pairs(u83:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                elseif descendant:IsA("Beam") then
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
    end);
    wait(30);

    if not u82 then
        u82 = true;
        u81._maid:doCleaning();
    end;
end;

function u1.CamEvent(p86) -- Line: 1061
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), TweenService (copy)
    local Data = p86.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u87 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local _ = script.vfx2;
    local u88 = setmetatable({}, u2);
    u88._maid = Maid.new();
    local u89 = false;

    local function _() -- Line: 1078
        -- upvalues: u89 (ref), u88 (copy)
        if not u89 then
            u89 = true;
            u88._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 1085
        -- upvalues: u89 (ref), u88 (copy)
        if not u89 then
            u89 = true;
            u88._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1091, Name: CamEvent
        -- upvalues: Data (ref), u88 (copy), EFP (ref), TweenService (ref), u87 (copy), HumanoidRootPart (copy)
        local script_vfx2 = script.vfx;
        local Cam = Data.Cam;
        local u90 = {};
        local u91 = {
            bind = Data.bind
        };
        local u92 = nil;
        local u93 = false;
        u92 = u91.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 1102
            -- upvalues: u91 (copy), u93 (ref), u90 (copy), u92 (ref)
            if not u91.bind.Parent then
                u93 = true;

                for _, v in pairs(u90) do
                    v:Destroy();
                end;

                return u92:Disconnect();
            end;
        end);

        if u93 then
            return;
        end;

        local v94 = u88._maid:give(Instance.new("BloomEffect"));
        v94.Intensity = 4;
        v94.Size = 56;
        v94.Threshold = 2;
        v94.Parent = game.Lighting;
        table.insert(u90, v94);

        if u93 then
            return;
        end;

        local u95 = u88._maid:give(script_vfx2.BackgroundStage4MeshWide:Clone());
        u95:PivotTo(Cam:GetPivot() * u95:GetAttribute("Offset"):Inverse());
        u95.Parent = EFP;
        u95.PointLight.Range = 25;
        table.insert(u90, u95);
        local v96 = Cam:GetPivot() * CFrame.new(6, 0, 10);

        if u93 then
            return;
        end;

        local v97 = script_vfx2.Moon2:Clone();
        v97:PivotTo(v96 * v97:GetAttribute("Offset"):Inverse());
        v97.Parent = EFP;
        table.insert(u90, v97);
        local v98 = script_vfx2.Moon:Clone();
        v98:PivotTo(v96 * v98:GetAttribute("Offset"):Inverse());
        v98.Parent = EFP;
        table.insert(u90, v98);
        local CFrame2 = v98.Eye.CFrame;
        local Size = v98.Eye.Size;
        v98.Eye.CFrame = v96 * CFrame.new(
            -1.61505127,
            0.430894852,
            -23.725811,
            0.655570686,
            0.616835177,
            -0.435593277,
            -0.528605402,
            0.786801994,
            0.318620443,
            0.539261937,
            0.0213787109,
            0.841866672
        ):Inverse();
        v98.Eye.Size = Vector3.new(77.143, 77.143, 0.001);
        local Size2 = v98.Galaxy.Size;
        local CFrame3 = v98.Galaxy.CFrame;
        v98.Galaxy.CFrame = v96 * CFrame.new(
            -0.981170654,
            0.551635742,
            -24.5139351,
            0.842059135,
            -4.65661287e-10,
            -0.53938514,
            -0.0115313306,
            0.999771476,
            -0.0180020947,
            0.539261878,
            0.0213786568,
            0.841866732
        ):Inverse();
        v98.Galaxy.Size = Vector3.new(57.143, 57.143, 0.001);

        if u93 then
            return;
        end;

        local Size3 = v98.SecondMoon.Size;
        local _ = v98.SecondMoon.CFrame;
        v98.SecondMoon.CFrame = v96 * CFrame.new(
            -1.53663635,
            0.930274963,
            -24.6075325,
            0.842059135,
            4.65661287e-10,
            -0.5393852,
            -0.0115313325,
            0.999771476,
            -0.0180020928,
            0.539261937,
            0.0213786587,
            0.841866672
        ):Inverse();
        v98.SecondMoon.Size = Vector3.new(45, 45, 0.001);
        task.wait(0.2);

        if u93 then
            return;
        end;

        TweenService:Create(u95, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
            Transparency = 1
        }):Play();
        TweenService:Create(u95.PointLight, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Range = 10
        }):Play();
        TweenService:Create(v98.Galaxy, TweenInfo.new(2.7, Enum.EasingStyle.Quad), {
            Size = Size2,
            CFrame = CFrame3
        }):Play();
        TweenService:Create(v98.Eye, TweenInfo.new(2.7, Enum.EasingStyle.Quad), {
            Size = Size,
            CFrame = CFrame2
        }):Play();
        TweenService:Create(v98.SecondMoon, TweenInfo.new(2.7, Enum.EasingStyle.Quad), {
            Size = Size3
        }):Play();
        task.delay(0.9, function() -- Line: 1184
            -- upvalues: u93 (ref), TweenService (ref), u95 (copy)
            if u93 then
                return;
            end;

            TweenService:Create(u95.PointLight, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
                Range = 10
            }):Play();
        end);
        task.wait(3);

        if u93 then
            return;
        end;

        local v99;

        if u87 then
            if u93 then
                return;
            end;

            v99 = script.Sphere1:Clone();
            table.insert(u90, v99);
            v99:PivotTo(HumanoidRootPart:GetPivot());
            v99.Size = Vector3.new(30, 30, 30);
            v99.Transparency = 1;
            v99.Parent = game.Workspace.Thrown;
            TweenService:Create(v99, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play();
            task.wait(0.55);

            if u93 then
                return;
            end;

            v98:Destroy();
            v97:Destroy();
            v99.Transparency = 1;
        else
            v99 = nil;
        end;

        if u87 then
            if u93 then
                return;
            end;

            for _, child in pairs(game.Lighting:GetChildren()) do
                if child.Name == "GodCC" then
                    child:Destroy();
                end;
            end;

            game.Lighting.ClockTime = 14.5;
        end;

        task.wait(3.3);

        if u93 then
            return;
        end;

        if v99 then
            TweenService:Create(v99, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play();
        end;

        task.wait(0.55);

        if u93 then
            return;
        end;

        if v99 then
            TweenService:Create(v99, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                Transparency = 1
            }):Play();
        end;
    end);
    wait(20);

    if not u89 then
        u89 = true;
        u88._maid:doCleaning();
    end;
end;

function u1.AnotherP(p100) -- Line: 1259
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), PlayAttachment (copy), PlayTween (copy), Able (copy)
    local script_MoreAdditions = script.MoreAdditions;
    local Data = p100.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u101 = setmetatable({}, u2);
    u101._maid = Maid.new();
    local u102 = false;

    local function _() -- Line: 1274
        -- upvalues: u102 (ref), u101 (copy)
        if not u102 then
            u102 = true;
            u101._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1281
        -- upvalues: u102 (ref), u101 (copy)
        if not u102 then
            u102 = true;
            u101._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1287, Name: AnotherP
        -- upvalues: QuickFX (ref), script_MoreAdditions (copy), u101 (copy), HumanoidRootPart (copy), PlayAttachment (ref), Victim (copy), PlayTween (ref), Able (ref)
        PlayAttachment((QuickFX({
            FX = script_MoreAdditions.Away,
            Maid = u101._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)
        })));
        local u103 = QuickFX({
            FX = script_MoreAdditions.RootBeams,
            Maid = u101._maid,
            Anchor = Victim:GetPivot()
        });

        for _, descendant in pairs(u103:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = NumberSequence.new(1);
                PlayTween(descendant, {
                    Time = 0.1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
                descendant.TextureSpeed = descendant.TextureSpeed * 1.5;
            end;
        end;

        task.spawn(function() -- Line: 1303
            -- upvalues: u103 (copy), Victim (ref), HumanoidRootPart (ref)
            local v104 = tick();

            while tick() - v104 < 3 do
                u103:PivotTo(CFrame.new(Victim:GetPivot().Position, HumanoidRootPart.Position) * CFrame.Angles(-1.5707963267948966, 0, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        task.delay(0.1, function() -- Line: 1310
            -- upvalues: u103 (copy), PlayTween (ref), Able (ref)
            for _, descendant in pairs(u103:GetDescendants()) do
                if descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        Time = 0.6,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(descendant, 0.6);
                end;
            end;

            task.wait(0.35);
            Able({
                On = false,
                FX = u103
            });
        end);
    end);
    wait(10);

    if not u102 then
        u102 = true;
        u101._maid:doCleaning();
    end;
end;

function u1.Hit1(p105) -- Line: 1333
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), EFP (copy), Able (copy)
    local script_MoreAdditions = script.MoreAdditions;
    local Data = p105.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u106 = setmetatable({}, u2);
    u106._maid = Maid.new();
    local u107 = false;

    local function _() -- Line: 1348
        -- upvalues: u107 (ref), u106 (copy)
        if not u107 then
            u107 = true;
            u106._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1355
        -- upvalues: u107 (ref), u106 (copy)
        if not u107 then
            u107 = true;
            u106._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1361, Name: Hit1
        -- upvalues: QuickFX (ref), script_MoreAdditions (copy), u106 (copy), HumanoidRootPart (copy), LifeScale (ref), PlayAttachment (ref), EFP (ref), Victim (copy), Able (ref)
        local v108 = QuickFX({
            FX = script_MoreAdditions.Hit,
            Maid = u106._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -12)
        });
        LifeScale({
            Scale = 0.2,
            FX = v108
        });
        PlayAttachment(v108);
        task.wait(0.7);
        local v109 = QuickFX({
            FX = script_MoreAdditions.Hit,
            Maid = u106._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -12)
        });
        LifeScale({
            Scale = 0.2,
            FX = v109
        });
        PlayAttachment(v109);
        task.wait(0.8);
        local v110 = QuickFX({
            FX = script_MoreAdditions.FinalHit,
            Maid = u106._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -12) * CFrame.Angles(-0.6108652381980153, 0, 0)
        });
        LifeScale({
            Scale = 1.5,
            FX = v110
        });
        PlayAttachment(v110);
        local u111 = u106._maid:give(script.vfx.Down:Clone());
        u111.Parent = EFP;
        local _ = HumanoidRootPart.CFrame;
        task.spawn(function() -- Line: 1378
            -- upvalues: u111 (copy), Victim (ref), HumanoidRootPart (ref)
            local v112 = tick();

            while tick() - v112 < 4 do
                u111:PivotTo(CFrame.new(Victim.Torso.Position, HumanoidRootPart.Position) * CFrame.Angles(0, 3.141592653589793, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        Able({
            On = false,
            FX = u111
        });
        task.delay(0.1, function() -- Line: 1386
            -- upvalues: Able (ref), u111 (copy)
            Able({
                On = true,
                FX = u111
            });
            task.wait(0.2);
            Able({
                On = false,
                FX = u111
            });
        end);
    end);
    wait(10);

    if not u107 then
        u107 = true;
        u106._maid:doCleaning();
    end;
end;

function u1.LandEvent(p113) -- Line: 1403
    -- upvalues: script_vfx (copy), u2 (copy), Maid (copy), PlayMesh (copy), QuickFX (copy), Able (copy), PlayAttachment (copy), BurstMod (copy), Random_new_ret (copy), RaiseZIndex (copy), TweenService (copy), LifeScale (copy), PlayTween (copy)
    local Data = p113.Data;
    local u114 = script_vfx;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
    local u115 = setmetatable({}, u2);
    u115._maid = Maid.new();
    local u116 = false;

    local function _() -- Line: 1421
        -- upvalues: u116 (ref), u115 (copy)
        if not u116 then
            u116 = true;
            u115._maid:doCleaning();
        end;
    end;

    task.delay(35, function() -- Line: 1428
        -- upvalues: u116 (ref), u115 (copy)
        if not u116 then
            u116 = true;
            u115._maid:doCleaning();
        end;
    end);
    local u117 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    task.spawn(function() -- Line: 1437, Name: SlamEvent
        -- upvalues: Data (ref), u114 (copy), PlayMesh (ref), QuickFX (ref), u115 (copy), Able (ref), PlayAttachment (ref), BurstMod (ref), RaycastParams_new_ret (copy), Random_new_ret (ref), RaiseZIndex (ref), TweenService (ref), LifeScale (ref), PlayTween (ref), u117 (copy)
        local Anchor = Data.Anchor;
        local v118 = u114.Ring1:Clone();
        v118:ScaleTo(0.96);
        v118:PivotTo(Anchor * CFrame.new(0, 40, 0) * CFrame.Angles(0, 0, 0));
        PlayMesh({
            Model = v118,
            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
        });
        local v119 = u114.Spikey:Clone();
        v119:ScaleTo(0.96);
        v119:PivotTo(Anchor * CFrame.new(0, 45, 0) * CFrame.Angles(0, 0, 0));
        PlayMesh({
            Model = v119,
            Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
        });
        local v120 = u114.Ring2:Clone();
        v120:ScaleTo(0.96);
        v120:PivotTo(Anchor * CFrame.new(0, 30, 0) * CFrame.Angles(0, 0, 0));
        PlayMesh({
            Model = v120,
            Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
        });
        local v121 = QuickFX({
            FX = u114.Impact,
            Maid = u115._maid,
            Anchor = Anchor * CFrame.new(0, -1.5, 0)
        });
        v121:ScaleTo(v121:GetScale() * 1.2);
        Able({
            On = false,
            FX = v121
        });
        PlayAttachment(v121);
        BurstMod.Spawn({
            amount = 25,
            radiusMin = 65,
            radiusMax = 120,
            arcHeightMin = 84,
            arcHeightMax = 192,
            durationMin = 1.2,
            durationMax = 1.9,
            sizeMin = 7.7,
            sizeMax = 12.8,
            canCollideInFlight = false,
            canCollideOnLand = true,
            anchorOnLand = true,
            copyFloorAppearance = true,
            randomSpawnOrientation = true,
            spinDuringFlight = true,
            spinSpeedMin = 1,
            spinSpeedMax = 2,
            ghostThroughOnLand = true,
            ghostSecondsMin = 0.35,
            ghostSecondsMax = 0.6,
            origin = Anchor.Position,
            raycastParams = RaycastParams_new_ret,
            templatePart = u114.CubeTemplate,

            onLand = function(p122, p123, p124, p125) -- Line: 1496, Name: onLand
                -- upvalues: Random_new_ret (ref), Data (ref), Able (ref)
                p122.Transparency = 1;

                if math.random(1, 2) == 1 then
                    local v126 = { "rbxassetid://109227602352152", "rbxassetid://118068307319834", "rbxassetid://117747756028841", "rbxassetid://72482887095657", "rbxassetid://109014520859150", "rbxassetid://117658116341223", "rbxassetid://82791594163715" };
                    local shared_sfx_ret = shared.sfx({
                        CFrame = CFrame.new(p123),
                        SoundId = v126[math.random(1, #v126)],
                        Volume = math.random(2, 3.5),
                        PlaybackSpeed = Random_new_ret:NextNumber(0.9, 1.1)
                    });
                    shared_sfx_ret:Play("");

                    if game.Players.LocalPlayer.Character == Data.Char then
                        shared_sfx_ret.Parent = workspace;
                        game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 0.75
                        }):Play();
                    end;
                end;

                shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = p123 + Vector3.new(0, 5, 0),
                    ["end"] = Vector3.new(0, -34, 0),
                    amount = 0,
                    nosound = true,
                    nodebris = true,
                    sizemult = 1.3,
                    size = 1.3
                });

                if game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character.PrimaryPart and ((p123 - game.Players.LocalPlayer.Character.PrimaryPart.Position).Magnitude <= 350 and math.random(1, 2) == 1)) then
                    shared.repfire({
                        Effect = "Camshake",
                        Intensity = 2,
                        Last = 0.1
                    });
                end;

                Able({
                    On = false,
                    FX = p122
                });
                game.Debris:AddItem(p122, 1);
            end
        });
        local v127 = QuickFX({
            FX = u114.Plume,
            Maid = u115._maid,
            Anchor = Anchor * CFrame.new(0, -1.5, -2)
        });
        v127:ScaleTo(1.2);
        PlayAttachment(v127);
        local u128 = QuickFX({
            FX = u114.Plume,
            Maid = u115._maid,
            Anchor = Anchor * CFrame.new(0, -1.5, -2)
        });
        u128:ScaleTo(2.4);
        RaiseZIndex({
            Count = 2,
            FX = u128
        });
        PlayAttachment(u128);
        task.delay(0.5, function() -- Line: 1571
            -- upvalues: u128 (copy), TweenService (ref)
            for _, descendant in pairs(u128:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 0.2
                    }):Play();
                end;
            end;
        end);
        local v129 = QuickFX({
            FX = u114.CoolWave,
            Maid = u115._maid,
            Anchor = Anchor * CFrame.new(0, -1.5, 0)
        });
        LifeScale({
            Scale = 2.5,
            FX = v129
        });
        v129:ScaleTo(24);
        Able({
            On = false,
            FX = v129
        });
        PlayAttachment(v129);
        local v130 = u114.WindDecal1:Clone();
        v130:ScaleTo(16.8);
        v130:PivotTo(Anchor * CFrame.new(0, -5 * v130:GetScale(), 0) * CFrame.Angles(3.141592653589793, 0, 0));
        PlayMesh({
            Model = v130,
            Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
        });
        local v131 = u114.Bubble:Clone();
        v131:ScaleTo(1.56);
        v131:PivotTo(Anchor);
        PlayMesh({
            Model = v131,
            Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
        });
        local u132 = QuickFX({
            FX = u114.OutBeams,
            Maid = u115._maid,
            Anchor = Anchor * CFrame.new(0, -1.5, 0)
        });
        local u133 = u115._maid:give(Instance.new("NumberValue"));
        u115._maid:giveTask(u133.Changed:Connect(function() -- Line: 1625
            -- upvalues: u132 (copy), u133 (copy)
            u132:PivotTo(u132:GetPivot() * CFrame.Angles(0, 0.017453292519943295, 0));
            u132:ScaleTo(u133.Value);
        end));

        for _, descendant in pairs(u132:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.TextureSpeed = descendant.TextureSpeed * -2;
                TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    TextureSpeed = 0.1
                }):Play();
            end;
        end;

        u133.Value = 0.1;
        TweenService:Create(u133, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 8.4
        }):Play();

        for _, descendant in pairs(u132:GetDescendants()) do
            for _, descendant2 in pairs(descendant:GetDescendants()) do
                if descendant2:IsA("Beam") then
                    PlayTween(descendant2, {
                        Time = 0.4,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                        }
                    });
                    game.Debris:AddItem(descendant2, 0.4);
                end;
            end;
        end;

        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Map };
        local v134 = game.Workspace:Raycast(Anchor.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret2);
        local v135 = u114.WindDecal1:Clone();

        if v134 then
            v135.Start.Impact252.Color3 = v134.Instance.Color;
        end;

        v135:ScaleTo(12);
        v135:PivotTo(Anchor * CFrame.new(0, -5 * v135:GetScale(), 0) * CFrame.Angles(3.141592653589793, 0, 0));
        PlayMesh({
            Model = v135,
            Info = TweenInfo.new(6, Enum.EasingStyle.Exponential)
        });

        if u117 then
            local v136 = u115._maid:give(Instance.new("BlurEffect"));
            v136.Size = v136.Size * 0.3;
            v136.Parent = game.Lighting;
            TweenService:Create(v136, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Size = 0
            }):Play();
        end;

        local v137 = u114.HitShockImpact:Clone();
        v137:ScaleTo(7.199999999999999);
        v137:PivotTo(Anchor * CFrame.new(0, 5 * v137:GetScale(), 0) * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0));
        PlayMesh({
            Model = v137,
            Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad)
        });
        shared.repfire({
            Effect = "Ground Crater",
            Seed = math.random(1, 2000000000),
            start = Anchor.Position,
            ["end"] = Vector3.new(0, -14, 0),
            amount = 4,
            nosound = true,
            sizemult = 5.7,
            size = 18
        });
        shared.repfire({
            Effect = "Ground Crater",
            Seed = math.random(1, 2000000000),
            start = Anchor.Position,
            ["end"] = Vector3.new(0, -14, 0),
            amount = 5,
            nosound = true,
            sizemult = 1.75,
            size = 1.68
        });
        shared.repfire({
            Effect = "Ground Crater",
            Seed = math.random(1, 2000000000),
            start = Anchor.Position,
            ["end"] = Vector3.new(0, -14, 0),
            amount = 6,
            nosound = true,
            sizemult = 8.1,
            size = 9.6
        });
    end);
    wait(35);

    if not u116 then
        u116 = true;
        u115._maid:doCleaning();
    end;
end;

function u1.Barrage(p138) -- Line: 1724
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), TweenService (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), Random_new_ret (copy), PlayTween (copy)
    local script_FinalAdditions = script.FinalAdditions;
    local Data = p138.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u139 = setmetatable({}, u2);
    u139._maid = Maid.new();
    local u140 = false;

    local function _() -- Line: 1740
        -- upvalues: u140 (ref), u139 (copy)
        if not u140 then
            u140 = true;
            u139._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1747
        -- upvalues: u140 (ref), u139 (copy)
        if not u140 then
            u140 = true;
            u139._maid:doCleaning();
        end;
    end);
    local u141 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    task.spawn(function() -- Line: 1755, Name: Barrage
        -- upvalues: Data (ref), u140 (ref), u139 (copy), u141 (copy), Char (copy), EFP (ref), TweenService (ref), HumanoidRootPart (copy), QuickFX (ref), script_FinalAdditions (copy), LifeScale (ref), PlayAttachment (ref), Victim (copy), Able (ref), Random_new_ret (ref), PlayTween (ref)
        local u142 = {};
        local u143 = {
            bind = Data.bind
        };
        local u144 = nil;
        local u145 = false;
        u144 = u143.bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 1763
            -- upvalues: u143 (copy), u145 (ref), u142 (copy), u140 (ref), u139 (ref), u144 (ref)
            if not u143.bind.Parent then
                u145 = true;

                for _, v in pairs(u142) do
                    v:Destroy();
                end;

                if not u140 then
                    u140 = true;
                    u139._maid:doCleaning();
                end;

                return u144:Disconnect();
            end;
        end);
        local u146 = u139._maid:give(Instance.new("NumberValue"));
        u146.Value = 11;
        table.insert(u142, u146);

        local function quadBezier(p147, p148, p149, p150) -- Line: 1782
            local v151 = 1 - p150;

            return v151 * v151 * p147 + 2 * v151 * p150 * p148 + p150 * p150 * p149;
        end;

        local function _(u152) -- Line: 1787
            task.delay(6, function() -- Line: 1788
                -- upvalues: u152 (copy)
                if u152 and u152.Parent then
                    u152:Destroy();
                end;
            end);
        end;

        local u153;

        if u141 then
            u153 = u139._maid:give(game.ReplicatedStorage.Resources.Sphere1:Clone());
            u153:PivotTo(Char:GetPivot());
            u153.Transparency = 0.5;
            u153.Size = Vector3.new(150, 150, 150);
            u153.Parent = EFP;
            table.insert(u142, u153);
        else
            u153 = nil;
        end;

        (function() -- Line: 1807, Name: Method1noclone
            -- upvalues: u145 (ref), TweenService (ref), u146 (copy), u139 (ref), u142 (copy), HumanoidRootPart (ref), QuickFX (ref), script_FinalAdditions (ref), LifeScale (ref), PlayAttachment (ref), Victim (ref), Able (ref), Random_new_ret (ref), u141 (ref), EFP (ref), PlayTween (ref), u153 (ref), Char (ref)
            if u145 then
                return;
            end;

            local Sine = Enum.EasingStyle.Sine;
            local Quad = Enum.EasingStyle.Quad;
            local Occluded = Enum.HighlightDepthMode.Occluded;
            TweenService:Create(u146, TweenInfo.new(3, Sine), {
                Value = 3
            }):Play();
            local v154 = tick();
            local v155 = { Color3.fromRGB(170, 105, 65) };
            local TweenInfo_new_ret = TweenInfo.new(2, Sine);
            local v156 = u139._maid:give(Instance.new("NumberValue"));
            v156.Value = 1;
            TweenService:Create(v156, TweenInfo_new_ret, {
                Value = 5
            }):Play();
            u142[#u142 + 1] = v156;
            local v157 = u139._maid:give(Instance.new("NumberValue"));
            v157.Value = 0.1;
            TweenService:Create(v157, TweenInfo_new_ret, {
                Value = 0.5
            }):Play();
            u142[#u142 + 1] = v157;

            if u145 then
                return;
            end;

            local v158 = QuickFX({
                FX = script_FinalAdditions.Jump,
                Maid = u139._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(-1.5707963267948966, 0, 0)
            });
            LifeScale({
                Scale = 3,
                FX = v158
            });
            PlayAttachment(v158);
            u142[#u142 + 1] = v158;
            local v159 = QuickFX({
                FX = script_FinalAdditions.BarrageFX,
                Maid = u139._maid,
                Anchor = Victim:GetPivot()
            });
            Able({
                On = true,
                FX = v159
            });
            u142[#u142 + 1] = v159;
            local Color3_fromRGB_ret = Color3.fromRGB(242, 255, 0);
            local Color3_new_ret = Color3.new(0, 0, 0);
            local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
            local v160 = v155[1];
            local v162 = (function(p161) -- Line: 1864, Name: makeTrailColorSequence
                -- upvalues: Color3_new_ret (copy)
                return ColorSequence.new({
                    ColorSequenceKeypoint.new(0, p161),
                    ColorSequenceKeypoint.new(0.219, Color3.new(p161.R * 0.5, p161.G * 0.5, p161.B * 0.5)),
                    ColorSequenceKeypoint.new(0.47, Color3_new_ret),
                    ColorSequenceKeypoint.new(1, Color3_new_ret)
                });
            end)(v160);
            local ColorSequence_new_ret = ColorSequence.new(v160);
            local v163 = 0;
            local u164 = 0;

            while true do
                repeat
                    if tick() - v154 >= 1.95 then
                        Able({
                            On = false,
                            FX = v159
                        });

                        if u153 then
                            TweenService:Create(u153, TweenInfo.new(1, Sine), {
                                Transparency = 1
                            }):Play();
                        end;

                        Char["Right Arm"].Transparency = 0;
                        Char["Left Arm"].Transparency = 0;

                        return;
                    end;

                    v163 = v163 + 1;

                    if u145 then
                        break;
                    end;
                until math.random(1, 3) ~= 3;

                if v163 % 11 == 0 then
                    local v165 = u139._maid:give(Instance.new("Highlight"));
                    v165.FillTransparency = 0;
                    v165.OutlineTransparency = 0;
                    v165.DepthMode = Occluded;
                    v165.FillColor = Color3_fromRGB_ret;
                    v165.Parent = Victim;
                    TweenService:Create(v165, TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.2), Sine), {
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    }):Play();
                    game.Debris:AddItem(v165, 0.2);
                    u142[#u142 + 1] = v165;
                end;

                local CFrame2 = HumanoidRootPart.CFrame;
                local Value = u146.Value;
                local Value2 = v157.Value;
                local Value3 = v156.Value;

                for i = 1, math.random(1, 2) do
                    if u145 then
                        return;
                    end;

                    local v166, u167, u168, v169, v170, v171, v172, v173, v174, v175, v176, v177, v178;

                    if u141 then
                        if u164 >= 60 then
                            v166 = i;
                        else
                            u164 = u164 + 1;
                            u167 = u139._maid:give(Instance.new("NumberValue"));
                            u167.Value = 2.5;
                            u142[#u142 + 1] = u167;
                            u168 = script_FinalAdditions.ArmPresset4:Clone();
                            task.delay(2, function() -- Line: 1928
                                -- upvalues: u168 (copy), u167 (copy)
                                if u168 and u168.Parent then
                                    u168:Destroy();
                                end;

                                if u167 and u167.Parent then
                                    u167:Destroy();
                                end;
                            end);
                            v169 = CFrame2 * CFrame.new(Random_new_ret:NextNumber(-Value, Value), Random_new_ret:NextNumber(-Value, Value), Random_new_ret:NextNumber(0, Value * 2)) * CFrame_Angles_ret;
                            u168:PivotTo(v169);
                            u168.Parent = EFP;
                            v170 = Random_new_ret:NextNumber(0.2, 0.3) * Value2;
                            v171 = v170 * Value3;
                            v172 = u168.PrimaryPart;
                            TweenService:Create(v172, TweenInfo.new(v170, Quad), {
                                CFrame = v169 * CFrame.new(0, Random_new_ret:NextNumber(-30, -20), 0)
                            }):Play();
                            u142[#u142 + 1] = u168;
                            v172.Color = v160;
                            v173 = v172.Attachment;
                            v173.Trail.Color = v162;
                            v173.Trail1.Color = ColorSequence_new_ret;
                            v173.Trail2.Color = ColorSequence_new_ret;
                            v174 = v172["2nd"]:GetChildren();
                            v175 = {
                                Transparency = NumberSequence.new(1)
                            };
                            v176 = v170 * 0.7;
                            v166 = i;

                            for i2 = 1, #v174 do
                                v177 = v174[i2];

                                if v177:IsA("Trail") then
                                    v177.Lifetime = v177.Lifetime * 0.5;
                                    PlayTween(v177, {
                                        EasingStyle = "Sine",
                                        Time = v176,
                                        Goal = v175
                                    });
                                    v178 = i2;
                                else
                                    v178 = i2;
                                end;
                            end;

                            TweenService:Create(u167, TweenInfo.new(v171, Sine), {
                                Value = 0.01
                            }):Play();
                            game.Debris:AddItem(u168, v171);
                            task.delay(v171, function() -- Line: 1977
                                -- upvalues: u164 (ref)
                                u164 = u164 - 1;
                            end);
                            u139._maid:giveTask(u167.Changed:Connect(function() -- Line: 1979
                                -- upvalues: u168 (copy), u167 (copy)
                                u168:ScaleTo(u167.Value);
                            end));

                            if v163 % 2 == 0 then
                                task.delay(v171 * 0.5, function() -- Line: 1985
                                    -- upvalues: u145 (ref), QuickFX (ref), script_FinalAdditions (ref), u139 (ref), u168 (copy), CFrame_Angles_ret (copy), u142 (ref), LifeScale (ref), PlayAttachment (ref)
                                    if u145 then
                                        return;
                                    end;

                                    local v179 = QuickFX({
                                        FX = script_FinalAdditions.ArmEnd,
                                        Maid = u139._maid,
                                        Anchor = u168:GetPivot() * CFrame_Angles_ret
                                    });
                                    u142[#u142 + 1] = v179;
                                    v179:ScaleTo(u168:GetScale() * 0.7);
                                    LifeScale({
                                        Scale = 0.2,
                                        FX = v179
                                    });
                                    PlayAttachment(v179);
                                    game.Debris:AddItem(v179, 0.5);
                                end);
                            end;
                        end;
                    else
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - CFrame2.Position).Magnitude > 150 and v163 % 2 == 0) then
                            v166 = i;
                        elseif u164 >= 60 then
                            v166 = i;
                        else
                            u164 = u164 + 1;
                            u167 = u139._maid:give(Instance.new("NumberValue"));
                            u167.Value = 2.5;
                            u142[#u142 + 1] = u167;
                            u168 = script_FinalAdditions.ArmPresset4:Clone();
                            task.delay(2, function() -- Line: 1928
                                -- upvalues: u168 (copy), u167 (copy)
                                if u168 and u168.Parent then
                                    u168:Destroy();
                                end;

                                if u167 and u167.Parent then
                                    u167:Destroy();
                                end;
                            end);
                            v169 = CFrame2 * CFrame.new(Random_new_ret:NextNumber(-Value, Value), Random_new_ret:NextNumber(-Value, Value), Random_new_ret:NextNumber(0, Value * 2)) * CFrame_Angles_ret;
                            u168:PivotTo(v169);
                            u168.Parent = EFP;
                            v170 = Random_new_ret:NextNumber(0.2, 0.3) * Value2;
                            v171 = v170 * Value3;
                            v172 = u168.PrimaryPart;
                            TweenService:Create(v172, TweenInfo.new(v170, Quad), {
                                CFrame = v169 * CFrame.new(0, Random_new_ret:NextNumber(-30, -20), 0)
                            }):Play();
                            u142[#u142 + 1] = u168;
                            v172.Color = v160;
                            v173 = v172.Attachment;
                            v173.Trail.Color = v162;
                            v173.Trail1.Color = ColorSequence_new_ret;
                            v173.Trail2.Color = ColorSequence_new_ret;
                            v174 = v172["2nd"]:GetChildren();
                            v175 = {
                                Transparency = NumberSequence.new(1)
                            };
                            v176 = v170 * 0.7;
                            v166 = i;

                            for i2 = 1, #v174 do
                                v177 = v174[i2];

                                if v177:IsA("Trail") then
                                    v177.Lifetime = v177.Lifetime * 0.5;
                                    PlayTween(v177, {
                                        EasingStyle = "Sine",
                                        Time = v176,
                                        Goal = v175
                                    });
                                    v178 = i2;
                                else
                                    v178 = i2;
                                end;
                            end;

                            TweenService:Create(u167, TweenInfo.new(v171, Sine), {
                                Value = 0.01
                            }):Play();
                            game.Debris:AddItem(u168, v171);
                            task.delay(v171, function() -- Line: 1977
                                -- upvalues: u164 (ref)
                                u164 = u164 - 1;
                            end);
                            u139._maid:giveTask(u167.Changed:Connect(function() -- Line: 1979
                                -- upvalues: u168 (copy), u167 (copy)
                                u168:ScaleTo(u167.Value);
                            end));

                            if v163 % 2 == 0 then
                                task.delay(v171 * 0.5, function() -- Line: 1985
                                    -- upvalues: u145 (ref), QuickFX (ref), script_FinalAdditions (ref), u139 (ref), u168 (copy), CFrame_Angles_ret (copy), u142 (ref), LifeScale (ref), PlayAttachment (ref)
                                    if u145 then
                                        return;
                                    end;

                                    local v179 = QuickFX({
                                        FX = script_FinalAdditions.ArmEnd,
                                        Maid = u139._maid,
                                        Anchor = u168:GetPivot() * CFrame_Angles_ret
                                    });
                                    u142[#u142 + 1] = v179;
                                    v179:ScaleTo(u168:GetScale() * 0.7);
                                    LifeScale({
                                        Scale = 0.2,
                                        FX = v179
                                    });
                                    PlayAttachment(v179);
                                    game.Debris:AddItem(v179, 0.5);
                                end);
                            end;
                        end;
                    end;
                end;

                task.wait(0.04 * Value2);
            end;
        end)();
    end);
    wait(10);

    if not u140 then
        u140 = true;
        u139._maid:doCleaning();
    end;
end;

function u1.Back(u180) -- Line: 2031
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), QuickFX (copy), Able (copy), QuickWeld (copy), LifeScale (copy), RaiseZIndex (copy), PlayAttachment (copy), TweenService (copy), Random_new_ret (copy), PlayTween (copy)
    local u181 = setmetatable({}, u2);
    u181._maid = Maid.new();
    local u182 = false;

    local function _() -- Line: 2040
        -- upvalues: u182 (ref), u181 (copy)
        if not u182 then
            u182 = true;
            u181._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2047
        -- upvalues: u182 (ref), u181 (copy)
        if not u182 then
            u182 = true;
            u181._maid:doCleaning();
        end;
    end);
    local u183 = { Color3.fromRGB(170, 105, 65) };
    task.spawn(function() -- Line: 2060, Name: Back
        -- upvalues: u180 (ref), u181 (copy), EFP (ref), QuickFX (ref), Able (ref), QuickWeld (ref), LifeScale (ref), RaiseZIndex (ref), PlayAttachment (ref), TweenService (ref), Random_new_ret (ref), u183 (copy), PlayTween (ref)
        local script_FinalAdditions = script.FinalAdditions;
        u180 = u180.Data;
        local Char = u180.Char;
        local HumanoidRootPart = Char.HumanoidRootPart;
        local _ = Char.Humanoid;
        local Victim = u180.Victim;
        local u184 = game.Players.LocalPlayer.Character == u180.Char and true or game.Players.LocalPlayer.Character == u180.Victim;
        local u185;

        if u184 then
            u185 = u181._maid:give(game.ReplicatedStorage.Resources.Sphere1:Clone());
            u185:PivotTo(Char:GetPivot());
            u185.Transparency = 0.5;
            u185.Size = Vector3.new(150, 150, 150);
            u185.Parent = EFP;
        else
            u185 = nil;
        end;

        local u186;

        if u184 then
            u186 = QuickFX({
                FX = script_FinalAdditions.Background,
                Maid = u181._maid,
                Anchor = HumanoidRootPart.CFrame * script_FinalAdditions.Background:GetAttribute("Offset"):Inverse()
            });
            Able({
                On = true,
                FX = u186
            });
        else
            u186 = nil;
        end;

        local u187 = QuickWeld({
            FX = script_FinalAdditions.Connect,
            P = Char["Right Arm"],
            Maid = u181._maid,
            C0 = CFrame.new(0, -1, 0) * CFrame.Angles(3.141592653589793, 0, 0)
        });
        u187:ScaleTo(0.5);
        Able({
            On = false,
            FX = u187
        });
        LifeScale({
            Scale = 2,
            FX = u187
        });
        RaiseZIndex({
            Count = -5,
            FX = u187
        });
        task.delay(0.05, function() -- Line: 2094
            -- upvalues: PlayAttachment (ref), u187 (copy)
            PlayAttachment(u187);
        end);
        local v188 = u181._maid:give(Instance.new("Highlight"));
        v188.FillTransparency = 1;
        v188.OutlineTransparency = 0;
        v188.OutlineColor = Color3.fromRGB(255, 255, 188);
        v188.Parent = Char;
        game.Debris:AddItem(v188, 0.9);
        local v189 = u181._maid:give(Instance.new("NumberValue"));
        v189.Value = 11;
        local v190 = u181._maid:give(Instance.new("NumberValue"));
        v190.Value = 4;
        u181._maid:give(Instance.new("NumberValue")).Value = 1;
        local u191 = u181._maid:give(Instance.new("NumberValue"));
        u191.Value = 0.1;
        TweenService:Create(u191, TweenInfo.new(3, Enum.EasingStyle.Exponential), {
            Value = 5
        }):Play();
        local u192 = {};
        task.spawn(function() -- Line: 2121
            -- upvalues: u192 (copy), u191 (copy), TweenService (ref), u186 (ref), Able (ref), u185 (ref), u184 (copy)
            local u193 = tick();
            task.spawn(function() -- Line: 2124
                -- upvalues: u193 (copy), u192 (ref), u191 (ref)
                while tick() - u193 < 2.5 do
                    for i, v in pairs(u192) do
                        local Speed = v.Speed;
                        i:PivotTo(i:GetPivot() * CFrame.new(0, -Speed.Value, 0));

                        if not v.Stopped then
                            v.Scale.Value = u191.Value * v.ScaleOffset;
                        end;
                    end;

                    task.wait(0.01);
                end;
            end);
            task.wait(1.3);
            task.spawn(function() -- Line: 2139
                -- upvalues: u192 (ref), TweenService (ref)
                local v194 = 0;

                for _, v in pairs(u192) do
                    v194 = v194 + 1;
                    TweenService:Create(v.Speed, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Value = 22
                    }):Play();

                    if v194 % 2 == 0 then
                        task.wait(0.01);
                    end;
                end;
            end);
            TweenService:Create(u191, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Value = 0.01
            }):Play();
            task.wait(0.55);
            tick();

            for i, _ in pairs(u192) do
                i:Destroy();
            end;

            if u186 then
                Able({
                    On = false,
                    FX = u186
                });
            end;

            if u185 then
                TweenService:Create(u185, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                    Transparency = 1
                }):Play();
            end;

            if u184 then
                if u186 then
                    u186:Destroy();
                end;
            elseif u186 then
                game.Debris:AddItem(u186, 5);
            end;
        end);
        local v195 = 0;

        for i = 1, 30 do
            v195 = v195 + 1;

            if v195 % 11 == 0 then
                local v196 = u181._maid:give(Instance.new("Highlight"));
                v196.FillTransparency = 0;
                v196.OutlineTransparency = 0;
                v196.Parent = Victim;
                v196.DepthMode = Enum.HighlightDepthMode.Occluded;
                v196.FillColor = Color3.fromRGB(242, 255, 0);
                TweenService:Create(v196, TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.2), Enum.EasingStyle.Sine), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();
                game.Debris:AddItem(v196, 0.2);
            end;

            local _ = i;

            for i2 = 1, math.random(1, 2) do
                local u197 = u181._maid:give(Instance.new("NumberValue"));
                u197.Value = 2.5;
                local v198 = u181._maid:give(Instance.new("NumberValue"));
                v198.Value = 32;
                TweenService:Create(v198, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {
                    Value = 0.05
                }):Play();
                local u199 = u181._maid:give(Instance.new("NumberValue"));
                u199.Value = Random_new_ret:NextNumber(10, 20);
                TweenService:Create(u199, TweenInfo.new(0.3, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                local u200 = script_FinalAdditions.ArmPresset:Clone();
                local v201 = Random_new_ret:NextNumber(-v189.Value, v189.Value);
                local v202 = Random_new_ret:NextNumber(-v189.Value, v189.Value);

                if math.abs(v201) < 5 then
                    v202 = math.random(1, 2) == 1 and Random_new_ret:NextNumber(-5, -15) or Random_new_ret:NextNumber(5, 15);
                end;

                u200:PivotTo(HumanoidRootPart.CFrame * CFrame.new(v202, v201, Random_new_ret:NextNumber(v189.Value * 4 * 2, v189.Value * 8 * 2)) * CFrame.Angles(1.5707963267948966, 0, 0));
                u200.Parent = EFP;
                local v203 = Random_new_ret:NextNumber(0.2, 0.3) * v190.Value;
                local v204 = u183[math.random(1, #u183)];
                u200.PrimaryPart.Color = v204;
                u200.PrimaryPart.Attachment.Trail.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v204),
                    ColorSequenceKeypoint.new(0.219, Color3.new(v204.R * 0.5, v204.G * 0.5, v204.B * 0.5)),
                    ColorSequenceKeypoint.new(0.47, Color3.new(0, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))
                });
                u200.PrimaryPart.Attachment.Trail1.Color = ColorSequence.new(v204);
                u200.PrimaryPart.Attachment.Trail2.Color = ColorSequence.new(v204);
                local _ = i2;

                for _, child in pairs(u200.PrimaryPart["2nd"]:GetChildren()) do
                    if child:IsA("Trail") then
                        child.Lifetime = child.Lifetime * 0.5;
                        PlayTween(child, {
                            EasingStyle = "Sine",
                            Time = v203 * 0.7,
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                    end;
                end;

                local Size = u200.PrimaryPart.Size;

                local function Change() -- Line: 2236
                    -- upvalues: u200 (copy), u197 (copy), Size (copy), u199 (copy)
                    if u200.Parent then
                        u200:ScaleTo(u197.Value);
                        local PrimaryPart = u200.PrimaryPart;
                        local v205 = Size.X * u200:GetScale() / u199.Value;
                        local v206 = Size.Y * u200:GetScale() * u199.Value;
                        local v207 = Size.X * u200:GetScale() / u199.Value;
                        PrimaryPart.Size = Vector3.new(v205, v206, v207);
                    end;
                end;

                u181._maid:giveTask(u197.Changed:Connect(function() -- Line: 2244
                    -- upvalues: Change (copy)
                    Change();
                end));
                u181._maid:giveTask(u199.Changed:Connect(function() -- Line: 2248
                    -- upvalues: Change (copy)
                    Change();
                end));
                u192[u200] = {
                    Scale = u197,
                    ScaleOffset = Random_new_ret:NextNumber(0.8, 1.2),
                    Speed = v198
                };
                local Color = u200.PrimaryPart.Color;
                task.delay(0.2, function() -- Line: 2257
                    -- upvalues: u200 (copy), TweenService (ref), Color (copy)
                    u200.PrimaryPart.Color = Color3.new(1, 1, 1);
                    TweenService:Create(u200.PrimaryPart, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Color = Color
                    }):Play();
                end);
            end;

            task.wait(0.003 * v190.Value);
        end;
    end);
    wait(10);

    if not u182 then
        u182 = true;
        u181._maid:doCleaning();
    end;
end;

function u1.FistEvent(p208) -- Line: 2292
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), Able (copy), dtwait (copy), TweenService (copy)
    local script_FinalAdditions = script.FinalAdditions;
    local Data = p208.Data;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local u209 = setmetatable({}, u2);
    u209._maid = Maid.new();
    local u210 = false;

    local function _() -- Line: 2308
        -- upvalues: u210 (ref), u209 (copy)
        if not u210 then
            u210 = true;
            u209._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2315
        -- upvalues: u210 (ref), u209 (copy)
        if not u210 then
            u210 = true;
            u209._maid:doCleaning();
        end;
    end);
    local u211 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    task.spawn(function() -- Line: 2322, Name: FistEvent
        -- upvalues: u211 (copy), u209 (copy), Char (copy), EFP (ref), script_FinalAdditions (copy), Able (ref), dtwait (ref), TweenService (ref)
        if u211 then
            local v212 = u209._maid:give(game.ReplicatedStorage.Resources.Sphere1:Clone());
            v212:PivotTo(Char:GetPivot());
            v212.Transparency = 0;
            v212.Size = Vector3.new(150, 150, 150);
            v212.Parent = EFP;
            game.Debris:AddItem(v212, 0.5);
        end;

        local v213;

        if u211 then
            v213 = u209._maid:give(game.ReplicatedStorage.Resources.Sphere1:Clone());
            v213:PivotTo(Char:GetPivot());
            v213.Transparency = 0.5;
            v213.Size = Vector3.new(150, 150, 150);
            v213.Parent = EFP;
        else
            v213 = nil;
        end;

        local v214 = u209._maid:give(script_FinalAdditions.Armm:Clone());
        local Weld = Instance.new("Weld");
        Weld.Part0 = v214;
        Weld.Part1 = Char["Left Arm"];
        Weld.Parent = v214;
        v214.Parent = EFP;
        Able({
            On = true,
            FX = v214
        });
        dtwait(0.5);
        Able({
            On = false,
            FX = v214
        });

        if v213 then
            TweenService:Create(v213, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Transparency = 1
            }):Play();
        end;
    end);
    wait(10);

    if not u210 then
        u210 = true;
        u209._maid:doCleaning();
    end;
end;

local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

function u1.Uppercut(p215) -- Line: 2371
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), VFXCoreEmitter (copy)
    local script_vfx2 = script.vfx;
    local Data = p215.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local u216 = setmetatable({}, u2);
    u216._maid = Maid.new();
    local u217 = false;

    local function _() -- Line: 2386
        -- upvalues: u217 (ref), u216 (copy)
        if not u217 then
            u217 = true;
            u216._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2393
        -- upvalues: u217 (ref), u216 (copy)
        if not u217 then
            u217 = true;
            u216._maid:doCleaning();
        end;
    end);

    local function PlaceVFX(p218, p219) -- Line: 2398
        p218:PivotTo(p219 * p218:GetAttribute("Offset"):Inverse());
    end;

    local v220 = u216._maid:give(script_vfx2.Uppercut:Clone());
    local v221 = u216._maid:give(Instance.new("Highlight"));
    v221.FillTransparency = 0;
    v221.Parent = v220;

    for _, descendant in pairs(v220:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Model") then
            descendant:PivotTo(HumanoidRootPart:GetPivot() * descendant:GetAttribute("Offset"):Inverse());
        end;
    end;

    v220.Parent = EFP;
    local u222 = {};

    local function Invisible() -- Line: 2416
        -- upvalues: Char (copy), u222 (copy)
        for _, descendant in pairs(Char:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                u222[descendant] = descendant.Transparency;
                descendant.Transparency = 1;
            end;
        end;
    end;

    local function Visible() -- Line: 2425
        -- upvalues: u222 (copy)
        for i, v in pairs(u222) do
            i.Transparency = v;
        end;
    end;

    shared.vfx.emit(v220.XD);
    task.wait(0.15);
    shared.vfx.emit(v220.Uppercut2);
    task.delay(0.3, function() -- Line: 2436
        -- upvalues: Invisible (copy), u222 (copy)
        Invisible();
        task.wait(0.03);

        for i, v in pairs(u222) do
            i.Transparency = v;
        end;

        task.wait(0.03);
        Invisible();
        task.wait(0.05);

        for i, v in pairs(u222) do
            i.Transparency = v;
        end;

        task.wait(0.05);
        Invisible();
        task.wait(0.05);

        for i, v in pairs(u222) do
            i.Transparency = v;
        end;

        task.wait(0.3);
        Invisible();
        task.wait(1);

        for i, v in pairs(u222) do
            i.Transparency = v;
        end;
    end);
    task.wait(0.45);
    local v223 = u216._maid:give(script_vfx2:WaitForChild("FINAL MeshEmitter"):Clone());
    v223.Parent = EFP;
    local v224 = VFXCoreEmitter.new(v223);
    v224:Play();
    v224:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(0, 0, 0));
    v224:SetTime(3.85);
    local v225 = u216._maid:give(script_vfx2.EX:Clone());

    for _, descendant in pairs(v225:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Model") then
            descendant:PivotTo(HumanoidRootPart:GetPivot() * descendant:GetAttribute("Offset"):Inverse());
        end;
    end;

    v225.Parent = EFP;
    shared.vfx.emit(v225);
end;

return u1;