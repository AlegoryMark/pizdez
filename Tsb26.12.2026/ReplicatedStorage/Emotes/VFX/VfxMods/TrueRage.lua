-- ModuleScript: TrueRage
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/TrueRage

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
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
require(game.ReplicatedStorage.MeshFlipbooks);
require(game.ReplicatedStorage.VfxUtils);
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

local function cloneBeamsAndTrails(p3, p4, u5, p6) -- Line: 35
    local function _(p7) -- Line: 37
        -- upvalues: u5 (copy)
        table.insert(u5, p7);
    end;

    local v8 = {};

    for _, child in ipairs(p3:GetChildren()) do
        if child:IsA("Attachment") then
            local v9 = child:Clone();
            table.insert(u5, v9);
            v9:SetAttribute("canme", true);
            v9.Parent = p4;
            v8[child.Name] = v9;
        end;

        if child:IsA("ParticleEmitter") then
            local v10 = child:Clone();
            table.insert(u5, v10);
            v10.Parent = p4;
        end;
    end;

    for _, child in ipairs(p3:GetChildren()) do
        if child:IsA("Trail") then
            local v11 = child:Clone();
            table.insert(u5, v11);
            v11.Attachment0 = v8[child.Attachment0.Name];
            v11.Attachment1 = v8[child.Attachment1.Name];
            v11.Parent = p4;
        end;
    end;

    for _, child in ipairs(p4:GetChildren()) do
        if child:IsA("Attachment") and child:GetAttribute("canme") then
            for _, child2 in ipairs(child:GetChildren()) do
                if child2:IsA("Beam") then
                    local v12 = p3:FindFirstChild(child2.Attachment0.Name);
                    local v13 = p3:FindFirstChild(child2.Attachment1.Name);

                    if v12 and v13 then
                        child2.Attachment0 = v8[v12.Name];
                        child2.Attachment1 = v8[v13.Name];
                    end;
                end;
            end;
        end;
    end;
end;

function v1.FirstEvent(p14) -- Line: 85
    -- upvalues: u2 (copy), Maid (copy), Able (copy), cloneBeamsAndTrails (copy), TweenService (copy), dtwait (copy), QuickWeld (copy), script_vfx (copy), PlayAttachment (copy)
    local u15 = nil;
    local Char = p14.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local u16 = setmetatable({}, u2);
    u16._maid = Maid.new();
    local CleanupTable = p14.CleanupTable;
    local RealAnim = p14.RealAnim;
    local Bind = p14.Bind;
    local u17 = false;

    local function Clean() -- Line: 106
        -- upvalues: u17 (ref), u16 (copy)
        if not u17 then
            u17 = true;
            u16._maid:doCleaning();
        end;
    end;

    local function thingable(p18, p19, p20) -- Line: 113
        if not (p18 and p18.Parent) then
            return;
        end;

        for _, descendant in pairs(p18:GetDescendants()) do
            if not (not descendant:IsA(p20) or (descendant:GetAttribute("Cosmetic") or descendant.Parent and descendant.Parent:GetAttribute("Cosmetic")) or game:GetService("CollectionService"):HasTag(descendant, "CosmeticAura")) then
                descendant.Enabled = p19;
            end;
        end;
    end;

    local u21 = nil;
    local u22 = false;

    local function _() -- Line: 128
        -- upvalues: u22 (ref), RealAnim (copy), Bind (copy)
        if not u22 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u22 = true;

        return false;
    end;

    tick();
    tick();
    local u23 = nil;
    local u24 = nil;
    local u25 = nil;
    local u26 = {};
    local u27 = {};
    local u28 = {};
    local u29 = nil;
    local u30 = false;
    local u31 = nil;
    u31 = Char:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 155
        -- upvalues: u17 (ref), u16 (copy), u30 (ref), u27 (copy), u31 (ref)
        if not u17 then
            u17 = true;
            u16._maid:doCleaning();
        end;

        u30 = true;

        for _, v in pairs(u27) do
            v:Destroy();
        end;

        return u31:Disconnect();
    end);
    task.delay(12, function() -- Line: 166
        -- upvalues: u22 (ref), RealAnim (copy), Bind (copy), u28 (copy), u27 (copy), u23 (ref), u24 (ref), u25 (ref), Able (ref), HumanoidRootPart (copy), u29 (ref)
        local v32;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v32 = false;
        else
            v32 = true;
        end;

        if not v32 then
            return;
        end;

        (function() -- Line: 171
            -- upvalues: u28 (ref), u27 (ref), u23 (ref), u24 (ref), u25 (ref), Able (ref)
            local script_outside = script.outside;

            for _, v in pairs({ script_outside.Beams, script_outside.FloorFx }) do
                local v33 = v:Clone();
                v33.Parent = workspace.Thrown;
                v33.CFrame = CFrame.new(1000000, 1000000, 1000000);
                table.insert(u28, v33);
                table.insert(u27, v33);

                if v == script_outside.Beams then
                    u23 = v33;
                else
                    u24 = v33;
                end;
            end;

            local v34 = script.outside.FloorFx1:Clone();
            u25 = v34;
            v34.Parent = workspace.Thrown;
            v34.CFrame = CFrame.new(1000000, 1000000, 1000000);
            table.insert(u28, v34);
            table.insert(u27, v34);
            Able({
                On = true,
                FX = v34
            });
        end)();
        task.wait(1.5);

        for _, v in pairs(u28) do
            v.CFrame = HumanoidRootPart.CFrame * v:GetAttribute("Offset");
        end;

        task.delay(0.1, function() -- Line: 208
            -- upvalues: u29 (ref)
            if u29 then
                u29();
            end;
        end);
    end);
    tick();
    u21 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 217
        -- upvalues: Bind (copy), thingable (copy), Char (copy), u15 (ref), Able (ref), u22 (ref), u17 (ref), u16 (copy), u27 (copy), HumanoidRootPart (copy), u31 (ref), u24 (ref), u23 (ref), u25 (ref), u26 (copy), cloneBeamsAndTrails (ref), u28 (copy), u30 (ref), u21 (ref)
        if not (Bind and Bind.Parent) then
            thingable(Char, false, "Beam");

            if u15 and u15.Parent then
                thingable(u15, false, "Beam");
                Able({
                    On = false,
                    FX = u15
                });
            end;

            u22 = true;
            workspace.Camera:SetAttribute("paused", false);

            if not u17 then
                u17 = true;
                u16._maid:doCleaning();
            end;

            local u35 = tick();
            spawn(function() -- Line: 233
                -- upvalues: Char (ref), u35 (copy), u27 (ref), HumanoidRootPart (ref), u31 (ref), u24 (ref), u23 (ref), u25 (ref), u26 (ref), cloneBeamsAndTrails (ref), u28 (ref), u30 (ref)
                local function _() -- Line: 234
                    -- upvalues: Char (ref)
                    for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://104862750267967" then
                            return v;
                        end;
                    end;
                end;

                while true do
                    task.wait();

                    if tick() - u35 >= 0.125 then
                        break;
                    end;

                    local v36 = nil;

                    for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://104862750267967" then
                            v36 = v;
                            break;
                        end;
                    end;

                    if v36 ~= nil then
                        break;
                    end;
                end;

                local u37 = nil;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://104862750267967" then
                        u37 = v;
                        break;
                    end;
                end;

                if not u37 then
                    for _, v in pairs(u27) do
                        v:Destroy();
                    end;

                    return;
                end;

                local Sound = Instance.new("Sound");
                Sound.Parent = HumanoidRootPart;
                Sound.SoundId = "rbxassetid://134097780553904";
                Sound.TimePosition = 0.1;
                Sound.Looped = true;
                Sound.Volume = 1.15;
                Sound:Play();
                u37.Stopped:Once(function() -- Line: 264
                    -- upvalues: Sound (copy), u31 (ref), u24 (ref), u23 (ref), u25 (ref), Char (ref), u27 (ref)
                    if Sound and Sound.Parent then
                        local v38 = Sound;
                        game:GetService("TweenService"):Create(v38, TweenInfo.new(0.5), {
                            Volume = 0
                        }):Play();
                        game.Debris:AddItem(v38, 0.5);
                    end;

                    if u31 then
                        u31:Disconnect();
                    end;

                    local function v40(p39) -- Line: 277
                        for _, descendant in pairs(p39:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("PointLight")) then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    for _, v in pairs({ u24, u23, u25 }) do
                        game.Debris:AddItem(v, 2);
                        v40(v);
                    end;

                    for _, descendant in pairs(Char:GetDescendants()) do
                        if descendant:GetAttribute("TrueAura") then
                            descendant.Enabled = false;
                            game.Debris:AddItem(descendant, 2);
                        end;
                    end;

                    for _, v in pairs(u27) do
                        game.Debris:AddItem(v, 2);
                    end;
                end);

                local function v43(p41, p42) -- Line: 301
                    -- upvalues: Char (ref), u26 (ref)
                    for _, descendant in pairs(Char:GetDescendants()) do
                        if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("PointLight"))) and descendant:GetAttribute("TrueAura") then
                            descendant.Enabled = p41;

                            if p42 then
                                descendant:SetAttribute("TrueAura", false);
                            end;

                            if not table.find(u26, descendant) then
                                table.insert(u26, descendant);
                            end;
                        end;
                    end;
                end;

                v43(false, true);

                for _, child in pairs(script.TemplateR6:GetChildren()) do
                    cloneBeamsAndTrails(child, Char[tostring(child)], u27, true);
                end;

                for _, child in pairs(script.TemplateR62:GetChildren()) do
                    cloneBeamsAndTrails(child, Char[tostring(child)], u27, true);
                end;

                v43(true);

                for _, v in pairs(u28) do
                    v.CFrame = HumanoidRootPart.CFrame * v:GetAttribute("Offset");
                end;

                if tostring(Char) == "YungCrepetics" and game.Players.LocalPlayer.Character ~= Char then
                    local _ = (game.Players.LocalPlayer.Character.PrimaryPart.Position - HumanoidRootPart.Position).Magnitude;
                    spawn(function() -- Line: 339
                        -- upvalues: u37 (copy), u30 (ref), HumanoidRootPart (ref)
                        while u37.IsPlaying and not u30 do
                            if (game.Players.LocalPlayer.Character.PrimaryPart.Position - HumanoidRootPart.Position).Magnitude <= 20 then
                                shared.addshake(2);
                                task.wait(Random.new():NextNumber(0.15, 0.2));
                            end;

                            task.wait();
                        end;
                    end);
                end;

                if Char == game.Players.LocalPlayer.Character then
                    while u37.IsPlaying and not u30 do
                        shared.addshake(1);
                        task.wait(Random.new():NextNumber(0.15, 0.2));
                    end;
                end;
            end);

            return u21:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 367
        -- upvalues: u21 (ref)
        if u21 then
            return u21:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 373
        -- upvalues: u17 (ref), u16 (copy)
        if not u17 then
            u17 = true;
            u16._maid:doCleaning();
        end;
    end);

    local function spin(u44) -- Line: 377
        -- upvalues: TweenService (ref), u22 (ref), RealAnim (copy), Bind (copy), dtwait (ref)
        task.spawn(function() -- Line: 378
            -- upvalues: TweenService (ref), u44 (copy), u22 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            for i = 1, 6 do
                TweenService:Create(u44, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    CFrame = u44.CFrame * CFrame.new(0, 1.1, 0) * CFrame.Angles(0, 2.0943951023931953, 0)
                }):Play();
                local v45;

                if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u22 = true;
                    v45 = false;
                else
                    v45 = true;
                end;

                if not v45 then
                    return;
                end;

                dtwait(0.15);
                local _ = i;
            end;
        end);
    end;

    local u46 = (p14.Char == game.Players.LocalPlayer.Character or p14.targChar == game.Players.LocalPlayer.Character) and true or nil;
    task.spawn(function() -- Line: 395, Name: FirstEvent
        -- upvalues: u22 (ref), RealAnim (copy), Bind (copy), u46 (ref), cloneBeamsAndTrails (ref), Char (copy), CleanupTable (copy), u16 (copy), QuickWeld (ref), script_vfx (ref), Able (ref), thingable (copy), dtwait (ref), PlayAttachment (ref), u15 (ref), TweenService (ref), u29 (ref)
        local v47;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v47 = false;
        else
            v47 = true;
        end;

        if not v47 then
            return;
        end;

        if not u46 then
            task.delay(0.2, function() -- Line: 579
                -- upvalues: u22 (ref), RealAnim (ref), Bind (ref), cloneBeamsAndTrails (ref), Char (ref), CleanupTable (ref), u16 (ref), Able (ref), u29 (ref)
                local v48;

                if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u22 = true;
                    v48 = false;
                else
                    v48 = true;
                end;

                if not v48 then
                    return;
                end;

                for _, child in pairs(script.TemplateR62:GetChildren()) do
                    cloneBeamsAndTrails(child, Char[tostring(child)], CleanupTable, true);
                end;

                for _, descendant in pairs(Char:GetDescendants()) do
                    if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("PointLight"))) and descendant:GetAttribute("TrueAura") then
                        descendant.Enabled = true;
                    end;
                end;

                local script_outside = script.outside;
                local u49 = nil;
                local u50 = nil;

                for _, v in pairs({ script_outside.Beams, script_outside.FloorFx }) do
                    local v51 = v:Clone();
                    v51.Parent = workspace.Thrown;
                    v51.CFrame = Char.PrimaryPart.CFrame * v51:GetAttribute("Offset");
                    table.insert(CleanupTable, v51);
                    u16._maid:give(v51);

                    if v == script_outside.Beams then
                        u50 = v51;
                    else
                        u49 = v51;
                    end;
                end;

                local u52 = nil;
                task.delay(6, function() -- Line: 616
                    -- upvalues: u22 (ref), RealAnim (ref), Bind (ref), u52 (ref), Char (ref), CleanupTable (ref), Able (ref), cloneBeamsAndTrails (ref), u29 (ref), u49 (ref), u50 (ref)
                    local v53;

                    if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u22 = true;
                        v53 = false;
                    else
                        v53 = true;
                    end;

                    if not v53 then
                        return;
                    end;

                    local v54 = script.outside.FloorFx1:Clone();
                    u52 = v54;
                    v54.Parent = workspace.Thrown;
                    v54.CFrame = Char.PrimaryPart.CFrame * v54:GetAttribute("Offset");
                    table.insert(CleanupTable, v54);
                    Able({
                        On = true,
                        FX = v54
                    });

                    for _, child in pairs(script.TemplateR6:GetChildren()) do
                        cloneBeamsAndTrails(child, Char[tostring(child)], CleanupTable, true);
                    end;

                    for _, descendant in pairs(Char:GetDescendants()) do
                        if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("PointLight"))) and descendant:GetAttribute("TrueAura") then
                            descendant.Enabled = true;
                        end;
                    end;

                    u29 = function() -- Line: 642
                        -- upvalues: u49 (ref), u50 (ref), u52 (ref), Able (ref)
                        for _, v in pairs({ u49, u50, u52 }) do
                            Able({
                                On = false,
                                FX = v
                            });
                        end;
                    end;
                end);
                task.delay(13.9, function() -- Line: 649
                    -- upvalues: u49 (ref), u50 (ref), u52 (ref), Able (ref)
                    for _, v in pairs({ u49, u50, u52 }) do
                        Able({
                            On = false,
                            FX = v
                        });
                    end;
                end);
            end);

            return;
        end;

        for _, child in pairs(script.TemplateR6:GetChildren()) do
            cloneBeamsAndTrails(child, Char[tostring(child)], CleanupTable);
        end;

        local v55 = script.ColorCorrection:Clone();
        table.insert(CleanupTable, v55);
        local v56 = script.DepthOfField:Clone();
        table.insert(CleanupTable, v56);
        local Lighting = game:GetService("Lighting");
        local Lighting2 = game:GetService("Lighting");
        v55.Parent = Lighting;
        v56.Parent = Lighting2;
        u16._maid:give(v55);
        u16._maid:give(v56);
        local v57 = QuickWeld({
            FX = script_vfx.FloorFx,
            Maid = u16._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 3.5, 0)
        });
        table.insert(CleanupTable, v57);
        Able({
            On = true,
            FX = v57
        });
        local v58 = QuickWeld({
            FX = script_vfx.Beams,
            Maid = u16._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 3.5, 0)
        });
        table.insert(CleanupTable, v58);
        thingable(v58, true, "Beam");

        for _, descendant in pairs(Char:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and descendant.Name == "Line" then
                local v59 = descendant:Clone();
                table.insert(CleanupTable, v59);
                v59.Parent = descendant.Parent;
                u16._maid:give(v59);
            end;
        end;

        local v60;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v60 = false;
        else
            v60 = true;
        end;

        if not v60 then
            return;
        end;

        local u61 = {};

        if u46 then
            local v62;

            if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u22 = true;
                v62 = false;
            else
                v62 = true;
            end;

            if not v62 then
                return;
            end;

            for _, v in pairs({ script.Impact }) do
                local v63 = v:Clone();
                game.Debris:AddItem(v63, 10);
                v63.Enabled = true;
                v63.Parent = game.Players.LocalPlayer.PlayerGui;

                for _, descendant in pairs(v63:GetDescendants()) do
                    if descendant:IsA("ImageLabel") then
                        descendant.Size = UDim2.new(0, 1, 0, 1);
                        descendant.Visible = true;
                        descendant.Position = UDim2.new(0, 0, 0, 0);
                        descendant.ImageTransparency = 0;
                    end;
                end;

                table.insert(u61, v63);
            end;
        end;

        dtwait(6.3);
        local v64;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v64 = false;
        else
            v64 = true;
        end;

        if not v64 then
            return;
        end;

        local function ImpactFrames(p65, p66) -- Line: 466
            -- upvalues: u46 (ref), u61 (copy), u16 (ref), Char (ref), u22 (ref), RealAnim (ref), Bind (ref)
            if not u46 then
                return;
            end;

            for _, v in pairs(u61) do
                if tostring(p65) == tostring(v) then
                    u16.Impact = v;
                    break;
                end;
            end;

            local Frames = u16.Impact.Frames;

            if not Frames then
                return;
            end;

            for _, descendant in pairs(Char:GetDescendants()) do
                if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("PointLight"))) and descendant:GetAttribute("TrueAura") then
                    descendant.Enabled = true;
                end;
            end;

            local u67 = nil;
            local u68 = 1;
            tick();
            local u69 = nil;
            u69 = shared.loop(function() -- Line: 500
                -- upvalues: Frames (copy), u68 (ref), u22 (ref), RealAnim (ref), Bind (ref), u69 (ref), u67 (ref)
                local v70 = Frames:FindFirstChild((tostring(u68)));

                if v70 and (v70 ~= nil and v70.Parent) then
                    local v71;

                    if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u22 = true;
                        v71 = false;
                    else
                        v71 = true;
                    end;

                    if v71 then
                        u68 = u68 + 1;
                        v70.Size = UDim2.new(1, 0, 1, 0);

                        if u67 then
                            u67:Destroy();
                        end;

                        u67 = v70;

                        return;
                    end;
                end;

                for _, child in pairs(Frames:GetChildren()) do
                    child:Destroy();
                end;

                return u69();
            end, 30);
        end;

        if u46 then
            ImpactFrames("Impact");
        end;

        local v72 = QuickWeld({
            FX = script_vfx.FloorFx1,
            Maid = u16._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 3.5, 0)
        });
        table.insert(CleanupTable, v72);
        Able({
            On = true,
            FX = v72
        });
        thingable(Char, true, "Beam");
        PlayAttachment(Char);

        for _, child in pairs(Char:GetChildren()) do
            if tostring(child) == "CamRigDook" then
                u15 = child;
                break;
            end;
        end;

        Able({
            On = true,
            FX = u15
        });
        local u73 = script_vfx.TrailPart:Clone();
        local u74 = script_vfx.TrailPart1:Clone();
        local u75 = script_vfx.TrailPart2:Clone();
        table.insert(CleanupTable, u73);
        table.insert(CleanupTable, u74);
        table.insert(CleanupTable, u75);
        u73.Parent = game.Workspace.Thrown;
        u74.Parent = game.Workspace.Thrown;
        u75.Parent = game.Workspace.Thrown;
        u73.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -3.5, 0);
        u74.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -3.5, 0);
        u75.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -3.5, 0);
        thingable(u73, true, "Trail");
        thingable(u74, true, "Trail");
        thingable(u75, true, "Trail");
        u16._maid:give(u73);
        u16._maid:give(u74);
        u16._maid:give(u75);
        task.spawn(function() -- Line: 378
            -- upvalues: TweenService (ref), u73 (copy), u22 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            for i = 1, 6 do
                TweenService:Create(u73, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    CFrame = u73.CFrame * CFrame.new(0, 1.1, 0) * CFrame.Angles(0, 2.0943951023931953, 0)
                }):Play();
                local v76;

                if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u22 = true;
                    v76 = false;
                else
                    v76 = true;
                end;

                if not v76 then
                    return;
                end;

                dtwait(0.15);
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 378
            -- upvalues: TweenService (ref), u74 (copy), u22 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            for i = 1, 6 do
                TweenService:Create(u74, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    CFrame = u74.CFrame * CFrame.new(0, 1.1, 0) * CFrame.Angles(0, 2.0943951023931953, 0)
                }):Play();
                local v77;

                if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u22 = true;
                    v77 = false;
                else
                    v77 = true;
                end;

                if not v77 then
                    return;
                end;

                dtwait(0.15);
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 378
            -- upvalues: TweenService (ref), u75 (copy), u22 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            for i = 1, 6 do
                TweenService:Create(u75, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    CFrame = u75.CFrame * CFrame.new(0, 1.1, 0) * CFrame.Angles(0, 2.0943951023931953, 0)
                }):Play();
                local v78;

                if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u22 = true;
                    v78 = false;
                else
                    v78 = true;
                end;

                if not v78 then
                    return;
                end;

                dtwait(0.15);
                local _ = i;
            end;
        end);
        local v79;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v79 = false;
        else
            v79 = true;
        end;

        if not v79 then
            return;
        end;

        dtwait(0.15);
        local v80;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v80 = false;
        else
            v80 = true;
        end;

        if not v80 then
            return;
        end;

        local v81 = script_vfx.TextFx:Clone();
        table.insert(CleanupTable, v81);
        v81.Parent = game.Workspace.Thrown;
        v81.CFrame = Char.PrimaryPart.CFrame * CFrame.new(-0.76, 1.8, -0.86) * CFrame.Angles(0, -1.5219271077390555, 0);
        u16._maid:give(v81);
        PlayAttachment(v81);
        dtwait(3);
        local v82;

        if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u22 = true;
            v82 = false;
        else
            v82 = true;
        end;

        if not v82 then
            return;
        end;

        thingable(u15, true, "Beam");
    end);
    wait(15);

    if not u17 then
        u17 = true;
        u16._maid:doCleaning();
    end;

    local v83;

    if u22 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u22 = true;
        v83 = false;
    else
        v83 = true;
    end;

    if not v83 then
        return;
    end;

    thingable(u15, false, "Beam");
    thingable(Char, false, "Beam");
    Able({
        On = false,
        FX = u15
    });
end;

return v1;