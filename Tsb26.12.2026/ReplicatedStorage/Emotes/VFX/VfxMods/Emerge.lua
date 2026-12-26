-- ModuleScript: Emerge
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Emerge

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
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(u3) -- Line: 36
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), dtwait (copy), QuickWeld (copy), script_vfx (copy), PlayAttachment (copy), Able (copy)
    local Char = u3.Char;
    local _ = Char == game.Players.LocalPlayer.Character;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });
    local CleanupTable = u3.CleanupTable;
    local RealAnim = u3.RealAnim;
    local Bind = u3.Bind;
    tick();
    local _ = Char.Humanoid;
    local _ = Char.HumanoidRootPart;
    local Character = game.Players.LocalPlayer.Character;
    local u4 = not (Character and (Char == Character or (u3.targChar == Character or u3.CutsceneBind == Character)));

    local function GetTorsoCF() -- Line: 66
        -- upvalues: Char (copy)
        local _, v5, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v5, 0);
    end;

    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = nil;
    local u8 = false;
    local u9 = nil;
    local _ = Color3.fromRGB;

    local function _() -- Line: 81
        shared.originallighting({
            time = 0.5
        });
    end;

    local u10 = nil;
    local u11 = false;
    local task_delay_ret = task.delay(5.05, function() -- Line: 104
        -- upvalues: u11 (ref)
        u11 = true;
    end);
    local u12 = nil;
    local u13 = false;

    local function u15(p14) -- Line: 111
        -- upvalues: u13 (ref), RealAnim (copy), Bind (copy), u11 (ref), u12 (ref), task_delay_ret (ref)
        if not u13 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        if u11 and not p14 then
            return u12 and (not u12 or u12.Parent) and true or false;
        end;

        if task_delay_ret then
            task.cancel(task_delay_ret);
        end;

        u13 = true;

        return false;
    end;

    local function Clean() -- Line: 133
        -- upvalues: u8 (ref), u9 (ref), u7 (ref), u10 (ref), Char (copy), u6 (copy)
        if not u8 then
            u8 = true;

            if u9 then
                game.Debris:AddItem(u9, 0.5);
                game:GetService("TweenService"):Create(u9, TweenInfo.new(0.5), {
                    Contrast = 0,
                    Saturation = 0,
                    Brightness = 0,
                    TintColor = Color3.fromRGB(255, 255, 255)
                }):Play();
            end;

            shared.originallighting({
                time = 0.5
            });

            if u7 then
                u7:Disconnect();
            end;

            if u10 then
                u10(false);
            end;

            if not Char:FindFirstChild("ConfirmedEmerge") then
                u6._maid:doCleaning();

                return;
            end;

            warn("fa");
        end;
    end;

    u7 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 168
        -- upvalues: Bind (copy), u13 (ref), Clean (copy), u7 (ref)
        if not (Bind and Bind.Parent) then
            u13 = true;
            Clean();

            return u7:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 176
        -- upvalues: u7 (ref)
        if u7 then
            return u7:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 182
        -- upvalues: Clean (copy)
        Clean();
    end);

    if not u15() then
        return;
    end;

    local function thingable(p16, p17, p18) -- Line: 192
        -- upvalues: u15 (copy)
        if not u15() then
            return;
        end;

        for _, descendant in pairs(p16:GetDescendants()) do
            if descendant:IsA(p18) then
                descendant.Enabled = p17;
            end;
        end;
    end;

    local function tween(u19, u20, u21) -- Line: 204
        -- upvalues: TweenService (ref)
        task.spawn(function() -- Line: 205
            -- upvalues: u19 (copy), TweenService (ref), u20 (copy), u21 (copy)
            if u19:FindFirstChildWhichIsA("SpecialMesh") then
                TweenService:Create(u19, u20, {
                    CFrame = u21.cframe
                }):Play();
                TweenService:Create(u19:FindFirstChildWhichIsA("SpecialMesh"), u20, {
                    Scale = u21.scale
                }):Play();
            else
                TweenService:Create(u19, u20, {
                    CFrame = u21.cframe,
                    Size = u21.size,
                    Transparency = u21.transparency1
                }):Play();
            end;

            for _, child in pairs(u19:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, u20, {
                        Transparency = u21.transparency2
                    }):Play();
                end;
            end;
        end);
    end;

    local function _(p22) -- Line: 223
        game.Debris:AddItem(p22, 15);
    end;

    local function makemesh(p23) -- Line: 227
        -- upvalues: u6 (copy)
        local v24 = p23.mesh:Clone();
        game.Debris:AddItem(v24, 15);
        v24.Parent = workspace.Thrown;
        u6._maid:give(v24);
        v24.CFrame = p23.cframe;

        if v24:FindFirstChildWhichIsA("SpecialMesh") and p23.scale then
            v24:FindFirstChildWhichIsA("SpecialMesh").Scale = p23.scale;
        elseif p23.size then
            v24.Size = p23.size;
        end;

        local v25 = nil;

        for _, child in pairs(v24:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = p23.transparency;
                v25 = true;
            end;
        end;

        if not v25 then
            v24.Transparency = p23.transparency;
        end;

        return v24;
    end;

    local function changecc(p26, p27) -- Line: 257
        -- upvalues: u15 (copy), dtwait (ref)
        if not u15() then
            return;
        end;

        p26.Brightness = p27.b;
        p26.Contrast = p27.c;
        p26.TintColor = p27.tc;
        p26.Saturation = p27.s;
        dtwait(p27.w);
    end;

    task.spawn(function() -- Line: 271, Name: FirstEvent
        -- upvalues: Char (copy), u3 (copy), u15 (copy), u12 (ref), u10 (ref), CleanupTable (copy), u4 (ref), u9 (ref), QuickWeld (ref), script_vfx (ref), u6 (copy), dtwait (ref), PlayAttachment (ref), thingable (copy), Able (ref), TweenService (ref)
        local workspace_Thrown = workspace.Thrown;
        local u28 = Char;
        local targChar = u3.targChar;
        local v29 = tick();
        local v30 = nil;

        while true do
            task.wait();

            if not u15() then
                return;
            end;

            for _, child in pairs(workspace.Thrown:GetChildren()) do
                local Name = child.Name;

                if Name:find((tostring(targChar))) and Name:find("EmergeClone") then
                    v30 = child;
                    break;
                end;
            end;

            if v30 or tick() - v29 >= 0.5 then
                if not v30 then
                    return warn("no clone");
                end;

                if not u15() then
                    return;
                end;

                u12 = v30;
                local u31 = {};
                local u32 = {};

                local function parent(p33, p34) -- Line: 308
                    -- upvalues: u15 (ref), u31 (copy), u32 (copy)
                    local v35 = p34[tostring(p33)];

                    if not v35 then
                        return;
                    end;

                    for _, child in pairs(p33:GetChildren()) do
                        if not u15() then
                            return;
                        end;

                        local v36 = child:Clone();
                        v36.Parent = v35;

                        if v36:IsA("ParticleEmitter") or (v36:IsA("Beam") or (v36:IsA("PointLight") or v36:IsA("Trail"))) then
                            table.insert(u31, v36);
                        end;

                        for _, descendant in pairs(v36:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("PointLight") or descendant:IsA("Trail"))) then
                                table.insert(u31, descendant);
                            end;

                            if descendant:IsA("Beam") and (descendant.Attachment0 and descendant.Attachment1) then
                                u32[descendant] = {
                                    Attachment0 = descendant.Attachment0.CFrame,
                                    Attachment1 = descendant.Attachment1.CFrame
                                };
                            end;
                        end;
                    end;

                    if next(u32) then
                        for i, v in pairs(u32) do
                            if not u15() then
                                return;
                            end;

                            local Attachment0 = v.Attachment0;
                            local Attachment1 = v.Attachment1;

                            if i.Parent and i.Parent.Parent then
                                local v37 = i;

                                for _, descendant in pairs(p34:GetDescendants()) do
                                    if descendant:IsA("Attachment") then
                                        local CFrame2 = descendant.CFrame;

                                        if CFrame2 == Attachment0 then
                                            v37.Attachment0 = descendant;
                                        elseif CFrame2 == Attachment1 then
                                            v37.Attachment1 = descendant;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                for _, child in pairs(targChar:GetChildren()) do
                    if not u15() then
                        return;
                    end;

                    local v38 = script.Victim:FindFirstChild((tostring(child)));

                    if v38 then
                        parent(v38, targChar);
                    end;
                end;

                u10 = function(p39) -- Line: 367
                    -- upvalues: u31 (copy)
                    for _, v in pairs(u31) do
                        v.Enabled = p39;
                    end;
                end;

                if not u15() then
                    return;
                end;

                local CFrame2 = u28.PrimaryPart.CFrame;
                local u40 = script.ColorCorrection:Clone();
                table.insert(CleanupTable, u40);
                game.Debris:AddItem(u40, 15);

                if not u4 then
                    u40.Parent = game.Lighting;
                end;

                u9 = u40;
                local v41 = QuickWeld({
                    FX = script_vfx.ShadowFloorFx,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(-0.106, 2.9, 15.009)
                });
                local v42 = QuickWeld({
                    FX = script_vfx.Bg,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(-15.349, -5.041, 3.484) * CFrame.Angles(0, -1.5707963267948966, 0)
                });
                local v43 = QuickWeld({
                    FX = script_vfx.BgFloor1,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(15.403, 4.369, -3) * CFrame.Angles(-1.5707963267948966, 1.5707963267948966, 0)
                });

                for _, v in pairs({ v41, v42, v43 }) do
                    game.Debris:AddItem(v, 15);
                    table.insert(CleanupTable, v);
                end;

                if u4 then
                    v42.Parent = nil;
                    v43.Parent = nil;
                end;

                dtwait(0.25);

                if not u15() then
                    return;
                end;

                local v44 = QuickWeld({
                    FX = script_vfx.ForTestFx,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(-0.585, 0.175, 3.808)
                });
                PlayAttachment(v44);
                game.Debris:AddItem(v44, 15);
                table.insert(CleanupTable, v44);
                dtwait(0.65);

                if not u15() then
                    return;
                end;

                if not u15() then
                    return;
                end;

                local u45 = script_vfx.TrailPart1:Clone();
                table.insert(CleanupTable, u45);
                u45.Parent = workspace_Thrown;
                game.Debris:AddItem(u45, 15);
                u45.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-1.379, -2.5, -14.218) * CFrame.Angles(0, 1.5813381154769424, 0);
                u6._maid:give(u45);
                thingable(u45, true, "Trail");
                local u46 = script_vfx.TrailPart2:Clone();
                table.insert(CleanupTable, u46);
                u46.Parent = workspace_Thrown;
                u46.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-0.018, -1, -15.078) * CFrame.Angles(0, -3.135553814377893, 0);
                u6._maid:give(u46);
                thingable(u46, true, "Trail");
                game.Debris:AddItem(u46, 15);
                local v47 = QuickWeld({
                    FX = script_vfx.ShadowFx,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(-0.002, 2.95, 15.09)
                });
                game.Debris:AddItem(v47, 5);
                Able({
                    On = true,
                    FX = v47
                });
                game.Debris:AddItem(v47, 15);
                task.spawn(function() -- Line: 438
                    -- upvalues: u15 (ref), u45 (copy), TweenService (ref), u46 (copy), dtwait (ref)
                    for i = 1, 12 do
                        if not u15() then
                            return;
                        end;

                        local u48 = u45;
                        local TweenInfo_new_ret = TweenInfo.new(0.12, Enum.EasingStyle.Linear);
                        local u49 = {
                            cframe = u45.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u48 (copy), TweenService (ref), TweenInfo_new_ret (copy), u49 (copy)
                            if u48:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u48, TweenInfo_new_ret, {
                                    CFrame = u49.cframe
                                }):Play();
                                TweenService:Create(u48:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                    Scale = u49.scale
                                }):Play();
                            else
                                TweenService:Create(u48, TweenInfo_new_ret, {
                                    CFrame = u49.cframe,
                                    Size = u49.size,
                                    Transparency = u49.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u48:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret, {
                                        Transparency = u49.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        local u50 = u46;
                        local TweenInfo_new_ret2 = TweenInfo.new(0.12, Enum.EasingStyle.Linear);
                        local u51 = {
                            cframe = u46.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u50 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u51 (copy)
                            if u50:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u50, TweenInfo_new_ret2, {
                                    CFrame = u51.cframe
                                }):Play();
                                TweenService:Create(u50:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                                    Scale = u51.scale
                                }):Play();
                            else
                                TweenService:Create(u50, TweenInfo_new_ret2, {
                                    CFrame = u51.cframe,
                                    Size = u51.size,
                                    Transparency = u51.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u50:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret2, {
                                        Transparency = u51.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        dtwait(0.121);
                        local _ = i;
                    end;
                end);
                local PointLight = v43:FindFirstChild("PointLight", true);
                local PointLight2 = v41:FindFirstChild("PointLight", true);
                TweenService:Create(u40, TweenInfo.new(0.07), {
                    Brightness = 0.05,
                    Contrast = 0.2,
                    Saturation = 0.2,
                    TintColor = Color3.fromRGB(212, 226, 255)
                }):Play();
                task.delay(0.45, function() -- Line: 456
                    -- upvalues: u15 (ref), TweenService (ref), PointLight (copy), dtwait (ref), PointLight2 (copy)
                    if not u15(true) then
                        return;
                    end;

                    TweenService:Create(PointLight, TweenInfo.new(0.12), {
                        Brightness = 5
                    }):Play();
                    dtwait(0.83);

                    if not u15(true) then
                        return;
                    end;

                    TweenService:Create(PointLight2, TweenInfo.new(0.19), {
                        Brightness = 7
                    }):Play();
                    dtwait(0.39);

                    if not u15(true) then
                        return;
                    end;

                    TweenService:Create(PointLight, TweenInfo.new(0.3), {
                        Brightness = 0
                    }):Play();
                    dtwait(2.35);

                    if not u15(true) then
                        return;
                    end;

                    TweenService:Create(PointLight2, TweenInfo.new(0.15), {
                        Brightness = 0
                    }):Play();
                end);
                dtwait(0.6);

                if not u15() then
                    return;
                end;

                u10(true);
                local u52 = script_vfx.Beam1:Clone();
                table.insert(CleanupTable, u52);
                u52.Parent = workspace_Thrown;
                u52.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-0.006, -1.05, -15.495);
                u6._maid:give(u52);
                thingable(u52, true, "Beam");
                game.Debris:AddItem(u52, 15);
                local Color3_fromRGB = Color3.fromRGB;

                if not u15() then
                    return;
                end;

                task.spawn(function() -- Line: 511
                    -- upvalues: u15 (ref), u40 (copy), Color3_fromRGB (copy), dtwait (ref), TweenService (ref)
                    if not u15() then
                        return;
                    end;

                    local v53 = u40;
                    local v54 = {
                        b = 2,
                        c = 5,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(149, 171, 255)
                    };

                    if u15() then
                        v53.Brightness = v54.b;
                        v53.Contrast = v54.c;
                        v53.TintColor = v54.tc;
                        v53.Saturation = v54.s;
                        dtwait(v54.w);
                    end;

                    local v55 = u40;
                    local v56 = {
                        b = 0.2,
                        c = -2,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(170, 189, 255)
                    };

                    if u15() then
                        v55.Brightness = v56.b;
                        v55.Contrast = v56.c;
                        v55.TintColor = v56.tc;
                        v55.Saturation = v56.s;
                        dtwait(v56.w);
                    end;

                    local v57 = u40;
                    local v58 = {
                        b = 2,
                        c = 5,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(149, 171, 255)
                    };

                    if u15() then
                        v57.Brightness = v58.b;
                        v57.Contrast = v58.c;
                        v57.TintColor = v58.tc;
                        v57.Saturation = v58.s;
                        dtwait(v58.w);
                    end;

                    local v59 = u40;
                    local v60 = {
                        b = 1.125,
                        c = 5,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(139, 162, 255)
                    };

                    if u15() then
                        v59.Brightness = v60.b;
                        v59.Contrast = v60.c;
                        v59.TintColor = v60.tc;
                        v59.Saturation = v60.s;
                        dtwait(v60.w);
                    end;

                    local v61 = u40;
                    local v62 = {
                        b = 2,
                        c = 5,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(149, 171, 255)
                    };

                    if u15() then
                        v61.Brightness = v62.b;
                        v61.Contrast = v62.c;
                        v61.TintColor = v62.tc;
                        v61.Saturation = v62.s;
                        dtwait(v62.w);
                    end;

                    local v63 = u40;
                    local v64 = {
                        b = 0.25,
                        c = 5,
                        s = -1,
                        w = 0.017,
                        tc = Color3_fromRGB(129, 152, 255)
                    };

                    if u15() then
                        v63.Brightness = v64.b;
                        v63.Contrast = v64.c;
                        v63.TintColor = v64.tc;
                        v63.Saturation = v64.s;
                        dtwait(v64.w);
                    end;

                    TweenService:Create(u40, TweenInfo.new(0.07), {
                        Brightness = -0.006,
                        Contrast = 0.2,
                        Saturation = 0.2,
                        TintColor = Color3.fromRGB(212, 226, 255)
                    }):Play();
                end);
                task.spawn(function() -- Line: 526
                    -- upvalues: u15 (ref), u52 (copy), TweenService (ref), dtwait (ref)
                    for i = 1, 11 do
                        if not u15() then
                            return;
                        end;

                        local u65 = u52;
                        local TweenInfo_new_ret = TweenInfo.new(0.12, Enum.EasingStyle.Linear);
                        local u66 = {
                            cframe = u52.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u65 (copy), TweenService (ref), TweenInfo_new_ret (copy), u66 (copy)
                            if u65:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u65, TweenInfo_new_ret, {
                                    CFrame = u66.cframe
                                }):Play();
                                TweenService:Create(u65:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                    Scale = u66.scale
                                }):Play();
                            else
                                TweenService:Create(u65, TweenInfo_new_ret, {
                                    CFrame = u66.cframe,
                                    Size = u66.size,
                                    Transparency = u66.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u65:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret, {
                                        Transparency = u66.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        dtwait(0.121);
                        local _ = i;
                    end;
                end);
                thingable(v42, true, "Beam");
                thingable(v43, true, "Beam");
                v42.Transparency = 0;
                v43.Transparency = 0;
                local u67 = QuickWeld({
                    FX = script_vfx.Ball,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(0, 0, 15)
                });
                table.insert(CleanupTable, u67);

                if u4 then
                    u67.Parent = nil;
                end;

                game.Debris:AddItem(u67, 15);
                local TweenInfo_new_ret = TweenInfo.new(0.8, Enum.EasingStyle.Linear);
                local u68 = {
                    transparency1 = 0
                };
                task.spawn(function() -- Line: 205
                    -- upvalues: u67 (copy), TweenService (ref), TweenInfo_new_ret (copy), u68 (copy)
                    if u67:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u67, TweenInfo_new_ret, {
                            CFrame = u68.cframe
                        }):Play();
                        TweenService:Create(u67:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u68.scale
                        }):Play();
                    else
                        TweenService:Create(u67, TweenInfo_new_ret, {
                            CFrame = u68.cframe,
                            Size = u68.size,
                            Transparency = u68.transparency1
                        }):Play();
                    end;

                    for _, child in pairs(u67:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u68.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local Floor = u67.Floor;
                local TweenInfo_new_ret2 = TweenInfo.new(0.8, Enum.EasingStyle.Linear);
                local u69 = {
                    transparency1 = 0
                };
                task.spawn(function() -- Line: 205
                    -- upvalues: Floor (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u69 (copy)
                    if Floor:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(Floor, TweenInfo_new_ret2, {
                            CFrame = u69.cframe
                        }):Play();
                        TweenService:Create(Floor:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u69.scale
                        }):Play();
                    else
                        TweenService:Create(Floor, TweenInfo_new_ret2, {
                            CFrame = u69.cframe,
                            Size = u69.size,
                            Transparency = u69.transparency1
                        }):Play();
                    end;

                    for _, child in pairs(Floor:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u69.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(1);

                if not u15() then
                    return;
                end;

                thingable(u45, false, "Trail");
                thingable(u46, false, "Trail");
                thingable(u52, false, "Beam");
                v42.Transparency = 1;
                v43.Transparency = 1;
                thingable(v41, true, "Beam");
                thingable(v43, false, "Beam");
                thingable(v42, false, "Beam");
                Able({
                    On = true,
                    FX = v42
                });
                dtwait(0.066);

                if not u15() then
                    return;
                end;

                local u70 = script_vfx.Tornado:Clone();
                table.insert(CleanupTable, u70);
                u70.Parent = workspace_Thrown;
                u70.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-0.015, 1.805, -14.495) * CFrame.Angles(0, -1.913840791274382, 0);
                u6._maid:give(u70);
                game.Debris:AddItem(u70, 15);
                thingable(u70, true, "Beam");
                Able({
                    On = true,
                    FX = u70
                });
                TweenService:Create(u70, TweenInfo.new(0.12), {
                    Transparency = 0.8
                }):Play();
                local u71 = script_vfx.Tornado2:Clone();
                table.insert(CleanupTable, u71);
                u71.Parent = workspace_Thrown;
                u71.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-0.015, 3.754, -14.495) * CFrame.Angles(0, 1.913840791274382, 3.141592653589793);
                u6._maid:give(u71);
                game.Debris:AddItem(u71, 15);
                thingable(u71, true, "Beam");
                Able({
                    On = true,
                    FX = v41
                });
                local v72 = QuickWeld({
                    FX = script_vfx.TextFx,
                    Maid = u6._maid,
                    P = u28.PrimaryPart,
                    C0 = CFrame.new(-0.092, -2.727, 14.406)
                });
                Able({
                    On = true,
                    FX = v72
                });
                table.insert(CleanupTable, v72);
                game.Debris:AddItem(v72, 15);
                u40.Brightness = -0.1;
                task.spawn(function() -- Line: 602
                    -- upvalues: u15 (ref), u70 (copy), TweenService (ref), u71 (copy), dtwait (ref)
                    for i = 1, 100 do
                        if not u15() then
                            return;
                        end;

                        local u73 = u70;
                        local TweenInfo_new_ret3 = TweenInfo.new(0.05, Enum.EasingStyle.Linear);
                        local u74 = {
                            cframe = u70.CFrame * CFrame.Angles(0, 0.5759586531581288, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u73 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u74 (copy)
                            if u73:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u73, TweenInfo_new_ret3, {
                                    CFrame = u74.cframe
                                }):Play();
                                TweenService:Create(u73:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                                    Scale = u74.scale
                                }):Play();
                            else
                                TweenService:Create(u73, TweenInfo_new_ret3, {
                                    CFrame = u74.cframe,
                                    Size = u74.size,
                                    Transparency = u74.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u73:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret3, {
                                        Transparency = u74.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        local u75 = u71;
                        local TweenInfo_new_ret4 = TweenInfo.new(0.05, Enum.EasingStyle.Linear);
                        local u76 = {
                            cframe = u71.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u75 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u76 (copy)
                            if u75:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u75, TweenInfo_new_ret4, {
                                    CFrame = u76.cframe
                                }):Play();
                                TweenService:Create(u75:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                                    Scale = u76.scale
                                }):Play();
                            else
                                TweenService:Create(u75, TweenInfo_new_ret4, {
                                    CFrame = u76.cframe,
                                    Size = u76.size,
                                    Transparency = u76.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u75:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret4, {
                                        Transparency = u76.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        dtwait(0.051);
                        local _ = i;
                    end;
                end);
                local game_Lighting = game.Lighting;
                local v77 = TweenService:Create(game_Lighting, TweenInfo.new(0.2), {
                    Brightness = 0,
                    EnvironmentDiffuseScale = 0,
                    EnvironmentSpecularScale = 0
                });

                if not u4 then
                    v77:Play();
                end;

                task.delay(0.05, function() -- Line: 624
                    -- upvalues: u15 (ref), TweenService (ref), u40 (copy), dtwait (ref), Color3_fromRGB (copy), game_Lighting (copy), u4 (ref), script_vfx (ref), CleanupTable (ref), workspace_Thrown (copy), u28 (copy), u6 (ref)
                    if not u15(true) then
                        return;
                    end;

                    TweenService:Create(u40, TweenInfo.new(0.217), {
                        Brightness = 0,
                        Contrast = 0.5,
                        Saturation = 0.2,
                        TintColor = Color3.fromRGB(212, 226, 255)
                    }):Play();
                    dtwait(2.35);

                    if not u15(true) then
                        return;
                    end;

                    task.spawn(function() -- Line: 636
                        -- upvalues: u15 (ref), u40 (ref), Color3_fromRGB (ref), dtwait (ref), TweenService (ref)
                        if not u15(true) then
                            return;
                        end;

                        local v78 = u40;
                        local v79 = {
                            b = -0.5,
                            c = 5,
                            s = -1,
                            w = 0.033,
                            tc = Color3_fromRGB(149, 171, 255)
                        };

                        if u15() then
                            v78.Brightness = v79.b;
                            v78.Contrast = v79.c;
                            v78.TintColor = v79.tc;
                            v78.Saturation = v79.s;
                            dtwait(v79.w);
                        end;

                        local v80 = u40;
                        local v81 = {
                            b = 0.1,
                            c = -4,
                            s = -1,
                            w = 0.033,
                            tc = Color3_fromRGB(162, 182, 255)
                        };

                        if u15() then
                            v80.Brightness = v81.b;
                            v80.Contrast = v81.c;
                            v80.TintColor = v81.tc;
                            v80.Saturation = v81.s;
                            dtwait(v81.w);
                        end;

                        local v82 = u40;
                        local v83 = {
                            b = -9,
                            c = 55,
                            s = -1,
                            w = 0.033,
                            tc = Color3_fromRGB(174, 193, 255)
                        };

                        if u15() then
                            v82.Brightness = v83.b;
                            v82.Contrast = v83.c;
                            v82.TintColor = v83.tc;
                            v82.Saturation = v83.s;
                            dtwait(v83.w);
                        end;

                        local v84 = u40;
                        local v85 = {
                            b = 15,
                            c = -45,
                            s = -1,
                            w = 0.017,
                            tc = Color3_fromRGB(187, 204, 255)
                        };

                        if u15() then
                            v84.Brightness = v85.b;
                            v84.Contrast = v85.c;
                            v84.TintColor = v85.tc;
                            v84.Saturation = v85.s;
                            dtwait(v85.w);
                        end;

                        local v86 = u40;
                        local v87 = {
                            b = 2,
                            c = -33,
                            s = -1,
                            w = 0.017,
                            tc = Color3_fromRGB(193, 209, 255)
                        };

                        if u15() then
                            v86.Brightness = v87.b;
                            v86.Contrast = v87.c;
                            v86.TintColor = v87.tc;
                            v86.Saturation = v87.s;
                            dtwait(v87.w);
                        end;

                        local v88 = u40;
                        local v89 = {
                            b = -1,
                            c = 0.25,
                            s = -0.4,
                            w = 0.017,
                            tc = Color3_fromRGB(205, 220, 255)
                        };

                        if u15() then
                            v88.Brightness = v89.b;
                            v88.Contrast = v89.c;
                            v88.TintColor = v89.tc;
                            v88.Saturation = v89.s;
                            dtwait(v89.w);
                        end;

                        local v90 = u40;
                        local v91 = {
                            b = 0,
                            c = 0.5,
                            s = 0.2,
                            w = 0,
                            tc = Color3_fromRGB(212, 226, 255)
                        };

                        if u15() then
                            v90.Brightness = v91.b;
                            v90.Contrast = v91.c;
                            v90.TintColor = v91.tc;
                            v90.Saturation = v91.s;
                            dtwait(v91.w);
                        end;

                        TweenService:Create(u40, TweenInfo.new(0.07), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0,
                            TintColor = Color3.fromRGB(255, 255, 255)
                        }):Play();

                        if u15(true) then
                        end;
                    end);

                    if not u15(true) then
                        return;
                    end;

                    local v92 = TweenService:Create(game_Lighting, TweenInfo.new(0.01), {
                        Brightness = 3,
                        EnvironmentDiffuseScale = 1,
                        EnvironmentSpecularScale = 1
                    });

                    if not u4 then
                        v92:Play();
                    end;

                    local u93 = script_vfx.WindMesh:Clone();
                    table.insert(CleanupTable, u93);
                    game.Debris:AddItem(u93, 15);
                    u93.Parent = workspace_Thrown;
                    u93.CFrame = u28.PrimaryPart.CFrame * CFrame.new(-1.093, -0.5, -14.607) * CFrame.Angles(0, 0, 3.141592653589793);
                    u93.Transparency = 0;
                    u6._maid:give(u93);
                    local TweenInfo_new_ret3 = TweenInfo.new(1.02);
                    local u94 = {
                        size = Vector3.new(25, 25, 25),
                        cframe = u93.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    };
                    task.spawn(function() -- Line: 205
                        -- upvalues: u93 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u94 (copy)
                        if u93:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u93, TweenInfo_new_ret3, {
                                CFrame = u94.cframe
                            }):Play();
                            TweenService:Create(u93:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                                Scale = u94.scale
                            }):Play();
                        else
                            TweenService:Create(u93, TweenInfo_new_ret3, {
                                CFrame = u94.cframe,
                                Size = u94.size,
                                Transparency = u94.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u93:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret3, {
                                    Transparency = u94.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret4 = TweenInfo.new(0.7);
                    local u95 = {
                        transparency1 = 1
                    };
                    task.spawn(function() -- Line: 205
                        -- upvalues: u93 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u95 (copy)
                        if u93:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u93, TweenInfo_new_ret4, {
                                CFrame = u95.cframe
                            }):Play();
                            TweenService:Create(u93:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                                Scale = u95.scale
                            }):Play();
                        else
                            TweenService:Create(u93, TweenInfo_new_ret4, {
                                CFrame = u95.cframe,
                                Size = u95.size,
                                Transparency = u95.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u93:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret4, {
                                    Transparency = u95.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                end);
                dtwait(2.57);

                if not u15() then
                    return;
                end;

                TweenService:Create(u70, TweenInfo.new(0.12), {
                    Transparency = 1
                }):Play();
                Able({
                    On = false,
                    FX = u70
                });
                Able({
                    On = false,
                    FX = v72
                });
                Able({
                    On = false,
                    FX = v41
                });
                Able({
                    On = false,
                    FX = v47
                });
                thingable(u71, false, "Beam");
                thingable(u70, false, "Beam");
                thingable(v41, false, "Beam");

                for _, v in pairs(u31) do
                    if v:IsA("Beam") then
                        v.Enabled = false;
                    end;
                end;

                u67.Transparency = 1;
                u67.Floor.Transparency = 1;
                local v96 = script_vfx.Shadow1Fx:Clone();
                table.insert(CleanupTable, v96);
                v96.Parent = workspace.Thrown;
                v96.CFrame = CFrame2 * CFrame.new(-0.002, -2.9, -15.09);
                PlayAttachment(v96);
                game.Debris:AddItem(v96, 15);

                for _, descendant in pairs(v30:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                        descendant.Enabled = true;
                    end;
                end;

                shared.originallighting({
                    time = 0.5
                });

                if not u15() then
                    return;
                end;

                dtwait(2.84);

                if not u15() then
                    return;
                end;

                local function _(p97, p98) -- Line: 723
                    -- upvalues: u15 (ref), script_vfx (ref), CFrame2 (copy), PlayAttachment (ref)
                    if not u15() then
                        return;
                    end;

                    local v99 = script_vfx[tostring(p97)]:Clone();
                    v99.Parent = workspace.Thrown;
                    v99.CFrame = CFrame2 * p98;
                    PlayAttachment(v99);
                end;

                local CFrame_new_ret = CFrame.new(0.495, -3, -11.679);

                if u15() then
                    local v100 = script_vfx[tostring("StepFx")]:Clone();
                    v100.Parent = workspace.Thrown;
                    v100.CFrame = CFrame2 * CFrame_new_ret;
                    PlayAttachment(v100);
                end;

                dtwait(0.93);
                local CFrame_new_ret2 = CFrame.new(-0.912, -3, -9.71);

                if u15() then
                    local v101 = script_vfx[tostring("Step1Fx")]:Clone();
                    v101.Parent = workspace.Thrown;
                    v101.CFrame = CFrame2 * CFrame_new_ret2;
                    PlayAttachment(v101);
                end;

                dtwait(0.86);
                local CFrame_new_ret3 = CFrame.new(0.264, -3, -6.805);

                if u15() then
                    local v102 = script_vfx[tostring("Step2Fx")]:Clone();
                    v102.Parent = workspace.Thrown;
                    v102.CFrame = CFrame2 * CFrame_new_ret3;
                    PlayAttachment(v102);
                end;

                dtwait(0.9);
                local CFrame_new_ret4 = CFrame.new(-0.744, -3, -4.72);

                if u15() then
                    local v103 = script_vfx[tostring("Step3Fx")]:Clone();
                    v103.Parent = workspace.Thrown;
                    v103.CFrame = CFrame2 * CFrame_new_ret4;
                    PlayAttachment(v103);
                end;

                if not u15() then
                    return;
                end;

                local u104 = script_vfx.TrailPart3:Clone();
                u104.Parent = workspace_Thrown;
                u104.CFrame = CFrame2 * CFrame.new(0, -2.3, -5.407) * CFrame.Angles(0, 1.5707963267948966, 0);
                u6._maid:give(u104);
                thingable(u104, true, "Trail");
                game.Debris:AddItem(u104, 15);
                local u105 = script_vfx.TrailPart4:Clone();
                game.Debris:AddItem(u105, 15);
                u105.Parent = workspace_Thrown;
                u105.CFrame = CFrame2 * CFrame.new(0, -2.3, -5.397) * CFrame.Angles(0, 1.5707963267948966, 0);
                u6._maid:give(u105);
                thingable(u105, true, "Trail");
                task.spawn(function() -- Line: 765
                    -- upvalues: u15 (ref), u104 (copy), TweenService (ref), u105 (copy), dtwait (ref)
                    for i = 1, 9 do
                        if not u15() then
                            return;
                        end;

                        local u106 = u104;
                        local TweenInfo_new_ret3 = TweenInfo.new(0.07, Enum.EasingStyle.Linear);
                        local u107 = {
                            cframe = u104.CFrame * CFrame.new(0, 0.34, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
                        };
                        task.spawn(function() -- Line: 205
                            -- upvalues: u106 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u107 (copy)
                            if u106:FindFirstChildWhichIsA("SpecialMesh") then
                                TweenService:Create(u106, TweenInfo_new_ret3, {
                                    CFrame = u107.cframe
                                }):Play();
                                TweenService:Create(u106:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                                    Scale = u107.scale
                                }):Play();
                            else
                                TweenService:Create(u106, TweenInfo_new_ret3, {
                                    CFrame = u107.cframe,
                                    Size = u107.size,
                                    Transparency = u107.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u106:GetChildren()) do
                                if child:IsA("Decal") then
                                    TweenService:Create(child, TweenInfo_new_ret3, {
                                        Transparency = u107.transparency2
                                    }):Play();
                                end;
                            end;
                        end);

                        if i >= 4 then
                            local u108 = u105;
                            local TweenInfo_new_ret4 = TweenInfo.new(0.07, Enum.EasingStyle.Linear);
                            local u109 = {
                                cframe = u105.CFrame * CFrame.new(0, 0.25, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
                            };
                            task.spawn(function() -- Line: 205
                                -- upvalues: u108 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u109 (copy)
                                if u108:FindFirstChildWhichIsA("SpecialMesh") then
                                    TweenService:Create(u108, TweenInfo_new_ret4, {
                                        CFrame = u109.cframe
                                    }):Play();
                                    TweenService:Create(u108:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                                        Scale = u109.scale
                                    }):Play();
                                else
                                    TweenService:Create(u108, TweenInfo_new_ret4, {
                                        CFrame = u109.cframe,
                                        Size = u109.size,
                                        Transparency = u109.transparency1
                                    }):Play();
                                end;

                                for _, child in pairs(u108:GetChildren()) do
                                    if child:IsA("Decal") then
                                        TweenService:Create(child, TweenInfo_new_ret4, {
                                            Transparency = u109.transparency2
                                        }):Play();
                                    end;
                                end;
                            end);
                        end;

                        dtwait(0.07);
                        local _ = i;
                    end;
                end);

                return;
            end;
        end;
    end);
    wait(20);
    Clean();
end;

return v1;