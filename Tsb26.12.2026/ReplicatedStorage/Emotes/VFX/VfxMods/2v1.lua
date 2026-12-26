-- ModuleScript: 2v1
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/2v1

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local Impact = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local QuickWeld = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p3) -- Line: 37
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), QuickWeld (copy), script_vfx (copy), Able (copy), PlayAttachment (copy), Impact (copy)
    local Char = p3.Char;
    local _ = Char == game.Players.LocalPlayer.Character;
    local Character = game.Players.LocalPlayer.Character;

    if Char ~= Character and p3.targChar ~= Character then
        return;
    end;

    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = p3.CleanupTable;
    local RealAnim = p3.RealAnim;
    local Bind = p3.Bind;
    tick();
    local _ = Char.Humanoid;
    local _ = Char.HumanoidRootPart;
    local _ = Char == game.Players.LocalPlayer.Character or Char == p3.targChar;

    local function GetTorsoCF() -- Line: 72
        -- upvalues: Char (copy)
        local _, v4, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v4, 0);
    end;

    local u5 = false;

    local function _() -- Line: 78
        -- upvalues: u5 (ref), RealAnim (copy), Bind (copy)
        if not u5 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u5 = true;

        return false;
    end;

    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = nil;
    local u8 = false;

    local function Clean() -- Line: 94
        -- upvalues: u8 (ref), u7 (ref), u6 (copy)
        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;
    end;

    local u9 = {};
    local u10 = false;
    local u11 = false;

    local function u13(p12) -- Line: 111
        -- upvalues: u10 (ref), u9 (copy), u11 (ref), Char (copy)
        if p12 == 0 and not u10 then
            u10 = true;

            for i, _ in pairs(u9) do
                i.LocalTransparencyModifier = 0;
            end;

            return;
        end;

        u11 = true;

        for _, descendant in pairs(workspace.Thrown:GetDescendants()) do
            if tostring(descendant) == "Debris" and (Char.PrimaryPart.Position - descendant.Position).Magnitude <= 170 then
                descendant.CFrame = CFrame.new(40000, 40000, 40000);
            end;
        end;

        for _, descendant in pairs(workspace.Map:GetDescendants()) do
            if descendant:IsA("BasePart") then
                u9[descendant] = true;
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;

    local DUALEMOTECLONE = Char:WaitForChild("DUALEMOTECLONE", 1);

    if not DUALEMOTECLONE then
        return;
    end;

    local targChar = p3.targChar;
    local u14 = nil;
    local u15 = {};
    local u16 = {};
    (function(p17) -- Line: 155
        -- upvalues: u15 (copy), u16 (copy), targChar (copy)
        if p17 ~= 0 then
            for _, descendant in pairs(targChar:GetDescendants()) do
                if descendant:IsA("PointLight") or (descendant:IsA("Beam") or (descendant:IsA("ParticleEmitter") or descendant:IsA("BillboardGui"))) then
                    u16[descendant] = descendant.Enabled;
                    descendant.Enabled = false;
                end;

                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    u15[descendant] = descendant.Transparency;
                    descendant.Transparency = 1;
                end;
            end;

            return;
        end;

        for i, v in pairs(u15) do
            i.Transparency = v;
        end;

        for i, v in pairs(u16) do
            i.Enabled = v;
        end;
    end)(1);
    local Star = Char:FindFirstChild("Star");

    local function u20(p18) -- Line: 184
        -- upvalues: Star (copy)
        local v19 = p18 ~= 1;

        for _, descendant in pairs(Star:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = v19;
            end;

            if descendant:IsA("Beam") then
                descendant.Enabled = v19;
            end;
        end;
    end;

    tick();
    local task_delay_ret = task.delay(17.1, function() -- Line: 204
        -- upvalues: u15 (copy), u16 (copy)
        for i, v in pairs(u15) do
            i.Transparency = v;
        end;

        for i, v in pairs(u16) do
            i.Enabled = v;
        end;
    end);
    table.insert(CleanupTable, task_delay_ret);
    local u21 = nil;
    u21 = p3.RealAnim:GetMarkerReachedSignal("kick"):Once(function() -- Line: 209
        -- upvalues: u14 (ref), TweenService (ref), u9 (copy), u8 (ref), u7 (ref), u6 (copy), u15 (copy), u16 (copy), u20 (copy), QuickWeld (ref), script_vfx (ref), Char (copy), u21 (ref)
        u14.Brightness = 1;
        TweenService:Create(u14, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
            Brightness = 0
        }):Play();

        for i, _ in pairs(u9) do
            i.LocalTransparencyModifier = 0;
        end;

        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;

        for i, v in pairs(u15) do
            i.Transparency = v;
        end;

        for i, v in pairs(u16) do
            i.Enabled = v;
        end;

        u20(1);
        local v22 = QuickWeld({
            FX = script_vfx.KICK,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(1.2, 0.5, 2)
        });

        for _, descendant in pairs(v22:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(40);
            end;
        end;

        if u21 then
            u21:Disconnect();
        end;
    end);
    local u23 = nil;

    local function u24() -- Line: 234
        -- upvalues: u5 (ref), u8 (ref), u7 (ref), u6 (copy), u15 (copy), u16 (copy), u13 (copy), u11 (ref), u9 (copy), u23 (ref)
        u5 = true;

        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;

        for i, v in pairs(u15) do
            i.Transparency = v;
        end;

        for i, v in pairs(u16) do
            i.Enabled = v;
        end;

        spawn(function() -- Line: 248
            -- upvalues: u13 (ref), u11 (ref), u9 (ref)
            u13(0);

            if u11 then
                for i, _ in pairs(u9) do
                    i.LocalTransparencyModifier = 0;
                end;
            end;
        end);

        if u23 then
            u23:Disconnect();
        end;

        return u7:Disconnect();
    end;

    u23 = Char.ChildAdded:Connect(function(p25) -- Line: 264
        -- upvalues: u24 (copy)
        if tostring(p25) == "Freeze" or (tostring(p25) == "Slowed" or tostring(p25) == "Ragdoll") then
            u24();
        end;
    end);
    u7 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 271
        -- upvalues: Bind (copy), u24 (copy)
        if not (Bind and Bind.Parent) then
            u24();
        end;
    end);
    task.delay(20, function() -- Line: 275
        -- upvalues: u23 (ref), u7 (ref)
        if u23 then
            u23:Disconnect();
        end;

        if u7 then
            return u7:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 284
        -- upvalues: u8 (ref), u7 (ref), u6 (copy)
        if not u8 then
            u8 = true;

            if u7 then
                u7:Disconnect();
            end;

            u6._maid:doCleaning();
        end;
    end);
    local v26;

    if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u5 = true;
        v26 = false;
    else
        v26 = true;
    end;

    if not v26 then
        return;
    end;

    local function _(p27) -- Line: 292
        -- upvalues: CleanupTable (copy)
        game.Debris:AddItem(p27, 20);
        table.insert(CleanupTable, p27);
    end;

    task.spawn(function() -- Line: 297, Name: FirstEvent
        -- upvalues: Char (copy), CleanupTable (copy), u20 (copy), u5 (ref), RealAnim (copy), Bind (copy), u14 (ref), script_vfx (ref), DUALEMOTECLONE (copy), u6 (copy), QuickWeld (ref), Able (ref), PlayAttachment (ref), Impact (ref), Char (copy), u13 (copy), TweenService (ref)
        local v28 = {};

        local function thingable(p29, p30, p31) -- Line: 299
            for _, descendant in pairs(p29:GetDescendants()) do
                if descendant:IsA(p31) then
                    descendant.Enabled = p30;
                end;
            end;
        end;

        for _, child in pairs(script.extra.char:GetChildren()) do
            local v32 = child:Clone();
            v32.Parent = Char.Head;
            table.insert(v28, v32);
            game.Debris:AddItem(v32, 20);
            table.insert(CleanupTable, v32);
        end;

        u20(1);
        local v33;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v33 = false;
        else
            v33 = true;
        end;

        if not v33 then
            return;
        end;

        local workspace_Thrown = workspace.Thrown;
        u14 = script.ColorCorrection:Clone();
        u14.Parent = game.Lighting;
        local v34 = u14;
        game.Debris:AddItem(v34, 20);
        table.insert(CleanupTable, v34);
        local v35;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v35 = false;
        else
            v35 = true;
        end;

        if not v35 then
            return;
        end;

        task.wait(0.45);
        local v36;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v36 = false;
        else
            v36 = true;
        end;

        if not v36 then
            return;
        end;

        local v37 = script_vfx.BackG1:Clone();
        game.Debris:AddItem(v37, 20);
        table.insert(CleanupTable, v37);
        v37.Parent = workspace_Thrown;
        v37.CFrame = DUALEMOTECLONE.PrimaryPart.CFrame * CFrame.new(0, -1, 3);
        thingable(v37, true, "Beam");
        local v38 = script_vfx.RoomReal:Clone();
        game.Debris:AddItem(v38, 20);
        table.insert(CleanupTable, v38);
        v38.Parent = workspace_Thrown;
        v38.CFrame = DUALEMOTECLONE.PrimaryPart.CFrame * CFrame.new(0, 97.1, 0);
        u6._maid:give(v37);
        u6._maid:give(v38);
        local v39 = QuickWeld({
            FX = script_vfx.Line,
            Maid = u6._maid,
            P = DUALEMOTECLONE.PrimaryPart,
            C0 = CFrame.new(0, 0, 0)
        });
        game.Debris:AddItem(v39, 20);
        table.insert(CleanupTable, v39);
        Able({
            On = true,
            FX = v39
        });
        local v40;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v40 = false;
        else
            v40 = true;
        end;

        if not v40 then
            return;
        end;

        task.wait(0.28);
        local v41;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v41 = false;
        else
            v41 = true;
        end;

        if not v41 then
            return;
        end;

        local v42 = QuickWeld({
            FX = script_vfx.Startenegy,
            Maid = u6._maid,
            P = DUALEMOTECLONE["Right Arm"],
            C0 = DUALEMOTECLONE["Right Arm"].RightGripAttachment.CFrame * CFrame.new(0, 2, 0)
        });
        game.Debris:AddItem(v42, 20);
        table.insert(CleanupTable, v42);
        PlayAttachment(v42);
        local v43 = QuickWeld({
            FX = script_vfx.Handau,
            Maid = u6._maid,
            P = DUALEMOTECLONE["Right Arm"].Rock,
            C0 = CFrame.new(0, 0, 0)
        });
        Able({
            On = true,
            FX = v43
        });
        game.Debris:AddItem(v43, 20);
        table.insert(CleanupTable, v43);
        task.wait(1);
        local v44;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v44 = false;
        else
            v44 = true;
        end;

        if not v44 then
            return;
        end;

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        game.Debris:AddItem(ColorCorrectionEffect, 20);
        table.insert(CleanupTable, ColorCorrectionEffect);
        ColorCorrectionEffect.Brightness = 50;
        ColorCorrectionEffect.Contrast = 200;
        ColorCorrectionEffect.Saturation = -1;
        ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255);
        Impact(ColorCorrectionEffect, 0.05);
        local v45 = QuickWeld({
            FX = script_vfx.Line2,
            Maid = u6._maid,
            P = DUALEMOTECLONE.PrimaryPart,
            C0 = CFrame.new(0, -30, 0)
        });
        Able({
            On = true,
            FX = v45
        });
        game.Debris:AddItem(v45, 20);
        table.insert(CleanupTable, v45);
        task.wait(0.3);
        local v46;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v46 = false;
        else
            v46 = true;
        end;

        if not v46 then
            return;
        end;

        v45:Destroy();
        v37:Destroy();
        DUALEMOTECLONE:Destroy("");
        v38.CFrame = v38.CFrame * CFrame.new(0, -90, 0);
        v38.Transparency = 1;
        local u47 = script_vfx.rockvfx.End:Clone();
        game.Debris:AddItem(u47, 20);
        table.insert(CleanupTable, u47);
        u47.Parent = workspace_Thrown;
        u47.CFrame = Char.HumanoidRootPart.CFrame * CFrame.new(1, 0, 0);
        u47.CFrame = u47.CFrame * CFrame.Angles(0, -1.5707963267948966, 0);
        u6._maid:give(u47);
        local Size = u47.Size;
        local CFrame2 = u47.CFrame;
        local v48 = script_vfx.BackG2:Clone();
        game.Debris:AddItem(v48, 20);
        table.insert(CleanupTable, v48);
        v48.Parent = workspace_Thrown;
        v48.CFrame = CFrame2 * CFrame.new(9, -4, -9) * CFrame.Angles(0, 3.141592653589793, 0);
        local v49 = script_vfx.BackG3:Clone();
        game.Debris:AddItem(v49, 20);
        table.insert(CleanupTable, v49);
        v49.Parent = workspace_Thrown;
        v49.CFrame = CFrame2 * CFrame.new(-38, 0, 0) * CFrame.Angles(0, 3.141592653589793, 0);
        thingable(v48, true, "Beam");
        thingable(v49, true, "Beam");
        u13(1);
        task.spawn(function() -- Line: 423
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u47 (copy), Size (copy), CFrame2 (copy)
            for i = 1, 30 do
                local v50;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v50 = false;
                else
                    v50 = true;
                end;

                if not v50 then
                    return;
                end;

                TweenService:Create(u47, TweenInfo.new(0.05), {
                    Size = Vector3.new(7.008, 1.243, 1.267),
                    CFrame = u47.CFrame * CFrame.new(3, 0, 0)
                }):Play();
                task.wait(0.1);
                local v51;

                if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u5 = true;
                    v51 = false;
                else
                    v51 = true;
                end;

                if not v51 then
                    return;
                end;

                TweenService:Create(u47, TweenInfo.new(0.05), {
                    Size = Size,
                    CFrame = CFrame2
                }):Play();
                task.wait(0.05);
                local _ = i;
            end;
        end);

        for _, v in pairs({ script_vfx.rockvfx.Fire, script_vfx.rockvfx.Rock2 }) do
            local v52;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v52 = false;
            else
                v52 = true;
            end;

            if not v52 then
                return;
            end;

            local u53 = v:Clone();
            game.Debris:AddItem(u53, 20);
            table.insert(CleanupTable, u53);

            if v == script_vfx.rockvfx.Fire then
                u53.CFrame = u47.CFrame * CFrame.new(-2.5, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                task.delay(0.6, function() -- Line: 452
                    -- upvalues: Able (ref), u53 (copy)
                    Able({
                        On = true,
                        FX = u53
                    });
                end);
            else
                u53.CFrame = u47.CFrame * CFrame.new(-1, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                Able({
                    On = true,
                    FX = u53
                });
            end;

            u53.Parent = u47;
            u6._maid:give(u53);
        end;

        task.wait(1.97);
        local v54;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v54 = false;
        else
            v54 = true;
        end;

        if not v54 then
            return;
        end;

        local v55 = QuickWeld({
            FX = script_vfx.Line4,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 100)
        });
        game.Debris:AddItem(v55, 20);
        table.insert(CleanupTable, v55);

        for _, descendant in pairs(v55:GetDescendants()) do
            if not descendant.Parent:IsA("Attachment") and descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true;
            end;
        end;

        local v56 = QuickWeld({
            FX = script_vfx.Line4,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, -40)
        });
        game.Debris:AddItem(v56, 20);
        table.insert(CleanupTable, v56);

        for _, descendant in pairs(v56:GetDescendants()) do
            if not descendant.Parent:IsA("Attachment") and descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true;
            end;
        end;

        local v57 = QuickWeld({
            FX = script_vfx.clap,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 0)
        });
        PlayAttachment(v57);
        game.Debris:AddItem(v57, 20);
        table.insert(CleanupTable, v57);
        u14.Brightness = 1;
        TweenService:Create(u14, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Brightness = 0
        }):Play();
        task.wait(0.13);
        local v58;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v58 = false;
        else
            v58 = true;
        end;

        if not v58 then
            return;
        end;

        u47:Destroy();
        v48:Destroy();
        v49:Destroy();
        v38.Transparency = 0;
        local v59 = QuickWeld({
            FX = script_vfx.HELP,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 3, 0.5)
        });
        Able({
            On = true,
            FX = v59
        });
        game.Debris:AddItem(v59, 20);
        table.insert(CleanupTable, v59);
        local v60 = QuickWeld({
            FX = script_vfx.speedlined,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, -2)
        });
        Able({
            On = true,
            FX = v60
        });
        game.Debris:AddItem(v60, 20);
        table.insert(CleanupTable, v60);
        task.wait(0.55);
        local v61;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v61 = false;
        else
            v61 = true;
        end;

        if not v61 then
            return;
        end;

        local v62 = QuickWeld({
            FX = script_vfx.wow,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 4)
        });
        game.Debris:AddItem(v62, 20);
        table.insert(CleanupTable, v62);
        PlayAttachment(v62);
        task.wait(1.9);
        local v63;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v63 = false;
        else
            v63 = true;
        end;

        if not v63 then
            return;
        end;

        u14.Brightness = 1;
        TweenService:Create(u14, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Brightness = 0
        }):Play();
        v60:Destroy();
        task.wait(1.5);
        local v64;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v64 = false;
        else
            v64 = true;
        end;

        if not v64 then
            return;
        end;

        u20(0);
        local Highlight = Instance.new("Highlight");
        game.Debris:AddItem(Highlight, 20);
        table.insert(CleanupTable, Highlight);
        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
        Highlight.FillColor = Color3.fromRGB(255, 0, 0);
        Highlight.FillTransparency = 1;
        Highlight.OutlineTransparency = 1;
        Highlight.Parent = Char;
        Highlight.Name = "Red";
        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
        TweenService:Create(Highlight, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            FillTransparency = 0
        }):Play();
        task.wait(1.1);
        local v65;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v65 = false;
        else
            v65 = true;
        end;

        if not v65 then
            return;
        end;

        Highlight.FillTransparency = 1;
        local v66 = QuickWeld({
            FX = script_vfx.Blackhole,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 50)
        });
        Able({
            On = true,
            FX = v66
        });
        game.Debris:AddItem(v66, 20);
        table.insert(CleanupTable, v66);
        local v67 = {
            Char.Star.Part1,
            Char.Star.Part2,
            Char.Star.Part3,
            Char.Star.Part4,
            Char.Star.Part5
        };

        for _, v in pairs(v67) do
            thingable(v, true, "Beam");
        end;

        Able({
            On = true,
            FX = v67[1]
        });
        task.wait(0.5);
        local v68;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v68 = false;
        else
            v68 = true;
        end;

        if not v68 then
            return;
        end;

        local v69 = QuickWeld({
            FX = script_vfx.wing1,
            Maid = u6._maid,
            P = v67[1],
            C0 = CFrame.new(0, 0, 0)
        });
        game.Debris:AddItem(v69, 20);
        table.insert(CleanupTable, v69);
        PlayAttachment(v69);
        task.wait(0.5);
        local v70;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v70 = false;
        else
            v70 = true;
        end;

        if not v70 then
            return;
        end;

        local u71 = QuickWeld({
            FX = script_vfx.wing2,
            Maid = u6._maid,
            P = v67[1],
            C0 = CFrame.new(0, 0, 0)
        });
        game.Debris:AddItem(u71, 20);
        table.insert(CleanupTable, u71);
        Able({
            On = true,
            FX = u71
        });
        task.delay(0.2, function() -- Line: 588
            -- upvalues: Able (ref), u71 (copy)
            Able({
                On = false,
                FX = u71
            });
        end);
        task.wait(0.5);
        local v72;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v72 = false;
        else
            v72 = true;
        end;

        if not v72 then
            return;
        end;

        local v73 = QuickWeld({
            FX = script_vfx.wing3,
            Maid = u6._maid,
            P = v67[1],
            C0 = CFrame.new(0, 0, 0)
        });
        PlayAttachment(v73);
        game.Debris:AddItem(v73, 20);
        table.insert(CleanupTable, v73);
        task.wait(0.5);
        local v74;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v74 = false;
        else
            v74 = true;
        end;

        if not v74 then
            return;
        end;

        Able({
            On = true,
            FX = u71
        });
        task.delay(0.2, function() -- Line: 606
            -- upvalues: Able (ref), u71 (copy)
            Able({
                On = false,
                FX = u71
            });
        end);
        task.wait(1.2);
        local v75;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v75 = false;
        else
            v75 = true;
        end;

        if not v75 then
            return;
        end;

        local v76 = QuickWeld({
            FX = script_vfx.A,
            Maid = u6._maid,
            P = v67[1],
            C0 = CFrame.new(0, 0, 0)
        });
        game.Debris:AddItem(v76, 20);
        table.insert(CleanupTable, v76);
        Able({
            On = true,
            FX = v76
        });
        local v77 = script_vfx.star:Clone();
        game.Debris:AddItem(v77, 20);
        table.insert(CleanupTable, v77);
        v77.Parent = workspace_Thrown;
        v77.CFrame = v67[1].CFrame * CFrame.new(-2.9, 5.1, 0);
        task.wait(0.2);
        local v78;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v78 = false;
        else
            v78 = true;
        end;

        if not v78 then
            return;
        end;

        TweenService:Create(u14, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
            Brightness = 1
        }):Play();
        task.wait(0.3);
        local v79;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v79 = false;
        else
            v79 = true;
        end;

        if not v79 then
            return;
        end;

        u14.Brightness = 1;
        TweenService:Create(u14, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Brightness = 0
        }):Play();
        Able({
            On = true,
            FX = v77
        });
        v55:Destroy();
        v56:Destroy();
        v66:Destroy();
        local v80 = QuickWeld({
            FX = script_vfx.Line5,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 0)
        });
        game.Debris:AddItem(v80, 20);
        table.insert(CleanupTable, v80);
        Able({
            On = true,
            FX = v80
        });
        task.wait(1.85);
        local v81;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v81 = false;
        else
            v81 = true;
        end;

        if not v81 then
            return;
        end;

        v77:Destroy();
        local v82 = QuickWeld({
            FX = script_vfx.Handclap,
            Maid = u6._maid,
            P = Char["Right Arm"],
            C0 = Char["Right Arm"].RightGripAttachment.CFrame * CFrame.new(0, 1.8, 0.2)
        });
        game.Debris:AddItem(v82, 20);
        table.insert(CleanupTable, v82);
        PlayAttachment(v82);

        for _, v in pairs(v28) do
            Able({
                On = true,
                FX = v
            });
        end;

        task.wait(1);
        local v83;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v83 = false;
        else
            v83 = true;
        end;

        if not v83 then
            return;
        end;

        local u84 = QuickWeld({
            FX = script_vfx.Lighting,
            Maid = u6._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0, 3)
        });
        game.Debris:AddItem(u84, 20);
        table.insert(CleanupTable, u84);
        Able({
            On = true,
            FX = u84
        });
        task.wait(1.3);
        local v85;

        if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u5 = true;
            v85 = false;
        else
            v85 = true;
        end;

        if not v85 then
            return;
        end;

        task.delay(0.5, function() -- Line: 673
            -- upvalues: u5 (ref), RealAnim (ref), Bind (ref), u84 (copy)
            local v86;

            if u5 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u5 = true;
                v86 = false;
            else
                v86 = true;
            end;

            if not v86 then
                return;
            end;

            u84:Destroy();
        end);
        TweenService:Create(u14, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
            Brightness = 1
        }):Play();
    end);
    wait(20);

    if not u8 then
        u8 = true;

        if u7 then
            u7:Disconnect();
        end;

        u6._maid:doCleaning();
    end;
end;

return v1;