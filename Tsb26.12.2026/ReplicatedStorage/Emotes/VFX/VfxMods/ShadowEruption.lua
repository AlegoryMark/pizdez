-- ModuleScript: ShadowEruption
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ShadowEruption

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
    -- upvalues: u2 (copy), Maid (copy), dtwait (copy), TweenService (copy), script_vfx (copy), QuickWeld (copy), Able (copy), PlayAttachment (copy)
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
    local u4 = Char ~= game.Players.LocalPlayer.Character;

    local function GetTorsoCF() -- Line: 65
        -- upvalues: Char (copy)
        local _, v5, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v5, 0);
    end;

    local u6 = false;

    local function _() -- Line: 71
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy)
        if not u6 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u6 = true;

        return false;
    end;

    local u7 = nil;
    local u8 = setmetatable({}, u2);
    u8._maid = Maid.new();
    local u9 = nil;
    local u10 = false;
    local u11 = nil;

    local function Clean() -- Line: 88
        -- upvalues: u10 (ref), u9 (ref), u7 (ref), u11 (ref), u8 (copy)
        if not u10 then
            u10 = true;

            if u9 then
                u9:Disconnect();
            end;

            if u7 then
                game.Debris:AddItem(u7, 0.5);

                if u11 then
                    u11:Pause(0);
                    u11:Destroy();
                end;

                game:GetService("TweenService"):Create(u7, TweenInfo.new(0.5), {
                    Contrast = 0,
                    Saturation = 0,
                    Brightness = 0,
                    TintColor = Color3.fromRGB(255, 255, 255)
                }):Play();
            end;

            u8._maid:doCleaning();
        end;
    end;

    u9 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 118
        -- upvalues: Bind (copy), u6 (ref), Clean (copy), u9 (ref)
        if not (Bind and Bind.Parent) then
            u6 = true;
            Clean();

            return u9:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 125
        -- upvalues: u9 (ref)
        if u9 then
            return u9:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 131
        -- upvalues: Clean (copy)
        Clean();
    end);
    local v12;

    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        u6 = true;
        v12 = false;
    else
        v12 = true;
    end;

    if not v12 then
        return;
    end;

    local function tween(u13, u14, u15, u16) -- Line: 139
        -- upvalues: dtwait (ref), TweenService (ref)
        task.spawn(function() -- Line: 140
            -- upvalues: u16 (copy), dtwait (ref), u13 (copy), TweenService (ref), u14 (copy), u15 (copy)
            if u16 then
                dtwait(u16);
            end;

            if u13:FindFirstChildWhichIsA("SpecialMesh") then
                TweenService:Create(u13, u14, {
                    CFrame = u15.cframe
                }):Play();
                TweenService:Create(u13:FindFirstChildWhichIsA("SpecialMesh"), u14, {
                    Scale = u15.scale
                }):Play();
            else
                TweenService:Create(u13, u14, {
                    CFrame = u15.cframe,
                    Size = u15.size,
                    Transparency = u15.transparency1
                }):Play();
                dtwait(u14.Time);
            end;

            for _, child in pairs(u13:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, u14, {
                        Transparency = u15.transparency2
                    }):Play();
                end;
            end;
        end);
    end;

    local function tweensequence(p17) -- Line: 161
        local twtype = p17.twtype;
        local childtype = p17.childtype;
        local newvalues = p17.newvalues;
        local amount = p17.amount;
        local particle = p17.particle;
        local name = p17.name;
        task.spawn(function() -- Line: 172
            -- upvalues: particle (copy), name (copy), childtype (copy), amount (copy), twtype (copy), newvalues (copy)
            for _, child in pairs(particle:GetChildren()) do
                if name then
                    if child:IsA(childtype) and child.name == name then
                        local u18 = {};
                        local u19 = {};
                        task.spawn(function() -- Line: 179
                            -- upvalues: amount (ref), child (copy), twtype (ref), u18 (copy), newvalues (ref), u19 (copy)
                            for i = 1, amount do
                                local _ = i;

                                for _, v in pairs(child[twtype].Keypoints) do
                                    table.insert(u18, v);
                                end;

                                for _, v in pairs(u18) do
                                    local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                    table.insert(u19, NumberSequenceKeypoint_new_ret);
                                end;

                                child[twtype] = NumberSequence.new(u19);
                                table.clear(u19);
                                table.clear(u18);
                                task.wait();
                            end;
                        end);
                    end;
                elseif child:IsA(childtype) then
                    local u20 = {};
                    local u21 = {};
                    task.spawn(function() -- Line: 203
                        -- upvalues: amount (ref), child (copy), twtype (ref), u20 (copy), newvalues (ref), u21 (copy)
                        for i = 1, amount do
                            local _ = i;

                            for _, v in pairs(child[twtype].Keypoints) do
                                table.insert(u20, v);
                            end;

                            for _, v in pairs(u20) do
                                local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                table.insert(u21, NumberSequenceKeypoint_new_ret);
                            end;

                            child[twtype] = NumberSequence.new(u21);
                            table.clear(u21);
                            table.clear(u20);
                            task.wait();
                        end;
                    end);
                end;
            end;
        end);
    end;

    local workspace_Thrown = workspace.Thrown;

    local function _(p22) -- Line: 232
        -- upvalues: CleanupTable (copy)
        game.Debris:AddItem(p22, 20);
        table.insert(CleanupTable, p22);
    end;

    local function makemesh(p23) -- Line: 237
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy), CleanupTable (copy), workspace_Thrown (copy), u8 (copy)
        local v24;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v24 = false;
        else
            v24 = true;
        end;

        if v24 then
            local v25 = p23.mesh:Clone();
            game.Debris:AddItem(v25, 20);
            table.insert(CleanupTable, v25);
            v25.Parent = workspace_Thrown;
            u8._maid:give(v25);
            v25.CFrame = p23.cframe;

            if v25:FindFirstChildWhichIsA("SpecialMesh") and p23.scale then
                v25:FindFirstChildWhichIsA("SpecialMesh").Scale = p23.scale;
            elseif p23.size then
                v25.Size = p23.size;
            end;

            local v26 = nil;

            for _, child in pairs(v25:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = p23.transparency;
                    v26 = true;
                end;
            end;

            if not v26 then
                v25.Transparency = p23.transparency;
            end;

            return v25;
        end;
    end;

    local function changecc(p27, p28) -- Line: 271
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy), dtwait (ref)
        local v29;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v29 = false;
        else
            v29 = true;
        end;

        if not v29 then
            return;
        end;

        p27.Brightness = p28.b;
        p27.Contrast = p28.c;
        p27.TintColor = p28.tc;
        p27.Saturation = p28.s;
        dtwait(p28.w);
    end;

    task.spawn(function() -- Line: 283, Name: FirstEvent
        -- upvalues: Char (copy), u6 (ref), RealAnim (copy), Bind (copy), CleanupTable (copy), u3 (copy), makemesh (copy), script_vfx (ref), u7 (ref), TweenService (ref), u11 (ref), dtwait (ref), QuickWeld (ref), u8 (copy), Able (ref), u4 (ref), workspace_Thrown (copy), PlayAttachment (ref)
        local u30 = Char;
        local u31 = {};
        local u32 = {};

        local function parent(p33, p34) -- Line: 290
            -- upvalues: u31 (copy), u6 (ref), RealAnim (ref), Bind (ref), CleanupTable (ref), u32 (copy), u30 (copy)
            local v35 = p34[tostring(p33)];

            if not v35 then
                return;
            end;

            if not u31[p34] then
                u31[p34] = {};
            end;

            for _, child in pairs(p33:GetChildren()) do
                local v36;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v36 = false;
                else
                    v36 = true;
                end;

                if not v36 then
                    return;
                end;

                local v37 = child:Clone();
                game.Debris:AddItem(v37, 20);
                table.insert(CleanupTable, v37);
                v37.Parent = v35;
                table.insert(u31[p34], v37);

                for _, descendant in pairs(v37:GetDescendants()) do
                    if descendant:IsA("Trail") or (descendant:IsA("Beam") or descendant:IsA("ParticleEmitter")) then
                        descendant.Enabled = true;
                    end;

                    if descendant:IsA("Trail") or descendant:IsA("Beam") then
                        table.insert(u31[p34], descendant);

                        if descendant.Attachment0 and descendant.Attachment1 then
                            u32[descendant] = {
                                Attachment0 = descendant.Attachment0.CFrame,
                                Attachment1 = descendant.Attachment1.CFrame
                            };
                        end;
                    end;
                end;
            end;

            if next(u32) then
                for i, v in pairs(u32) do
                    local Attachment0 = v.Attachment0;
                    local Attachment1 = v.Attachment1;
                    local Parent = i.Parent.Parent;
                    local v38 = i;

                    for _, descendant in pairs(u30:GetDescendants()) do
                        if descendant:IsA("Attachment") then
                            local Parent2 = descendant.Parent;

                            if Parent2 and (Parent2:IsA("BasePart") and Parent2 == Parent) then
                                local CFrame2 = descendant.CFrame;

                                if CFrame2 == Attachment0 then
                                    v38.Attachment0 = descendant;
                                elseif CFrame2 == Attachment1 then
                                    v38.Attachment1 = descendant;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local u39 = {};

        local function thingable(p40, p41, p42) -- Line: 351
            -- upvalues: Char (ref), u39 (copy), u6 (ref), RealAnim (ref), Bind (ref)
            if p40.Parent == Char or p40 == Char then
                for _, v in pairs(u39) do
                    local v43;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v43 = false;
                    else
                        v43 = true;
                    end;

                    if not v43 then
                        return;
                    end;

                    if v:IsA(p42) and v:GetAttribute("Made") then
                        v.Enabled = p41;
                    end;
                end;

                return;
            end;

            for _, descendant in pairs(p40:GetDescendants()) do
                if descendant:IsA(p42) and descendant:GetAttribute("Made") then
                    descendant.Enabled = p41;
                end;
            end;
        end;

        local _ = u3.targChar;
        local v45 = Char.DescendantAdded:Connect(function(p44) -- Line: 372
            -- upvalues: CleanupTable (ref), u39 (copy)
            if p44:IsA("ParticleEmitter") or (p44:IsA("Trail") or p44:IsA("Beam")) then
                if not p44:GetAttribute("Made") then
                    return;
                end;

                game.Debris:AddItem(p44, 20);
                table.insert(CleanupTable, p44);
                table.insert(u39, p44);
            end;
        end);
        table.insert(CleanupTable, v45);

        for _, child in pairs(Char:GetChildren()) do
            local v46;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v46 = false;
            else
                v46 = true;
            end;

            if not v46 then
                return;
            end;

            local v47 = script.R6:FindFirstChild((tostring(child)));

            if v47 then
                local v48;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v48 = false;
                else
                    v48 = true;
                end;

                if not v48 then
                    return;
                end;

                parent(v47, Char);
            end;
        end;

        local v49;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v49 = false;
        else
            v49 = true;
        end;

        if not v49 then
            return;
        end;

        local u50 = makemesh({
            transparency = 1,
            mesh = script_vfx.TrailPart,
            cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.035, -1.8, -1.096) * CFrame.Angles(0, 3.141592653589793, 3.141592653589793),
            size = script_vfx.TrailPart.Size
        });
        thingable(u50, true, "Trail");
        game.Debris:AddItem(u50, 20);
        table.insert(CleanupTable, u50);
        local u51 = makemesh({
            transparency = 1,
            mesh = script_vfx.Trail1Part,
            cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.035, -1.2, -1.096) * CFrame.Angles(0, -3.141592653589793, -3.141592653589793),
            size = script_vfx.Trail1Part.Size
        });
        thingable(u51, true, "Trail");
        game.Debris:AddItem(u51, 20);
        table.insert(CleanupTable, u51);
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        u7 = ColorCorrectionEffect;

        if u30 == game.Players.LocalPlayer.Character then
            ColorCorrectionEffect.Parent = game.Lighting;
        end;

        game.Debris:AddItem(ColorCorrectionEffect, 15);
        local v52 = TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.717), {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.fromRGB(222, 189, 255)
        });
        v52:Play();
        u11 = v52;
        task.spawn(function() -- Line: 418
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u50 (copy), dtwait (ref), TweenService (ref), u51 (copy), u30 (copy)
            for i = 1, 4 do
                local v53;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v53 = false;
                else
                    v53 = true;
                end;

                if not v53 then
                    return;
                end;

                local _ = i;

                for i2 = 1, 4 do
                    local v54;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v54 = false;
                    else
                        v54 = true;
                    end;

                    if not v54 then
                        return;
                    end;

                    local u55 = u50;
                    local TweenInfo_new_ret = TweenInfo.new(0.083);
                    local u56 = {
                        cframe = u50.CFrame * CFrame.new(0, 3.3, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                    };
                    local u57 = nil;
                    task.spawn(function() -- Line: 140
                        -- upvalues: u57 (copy), dtwait (ref), u55 (copy), TweenService (ref), TweenInfo_new_ret (copy), u56 (copy)
                        if u57 then
                            dtwait(u57);
                        end;

                        if u55:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u55, TweenInfo_new_ret, {
                                CFrame = u56.cframe
                            }):Play();
                            TweenService:Create(u55:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                Scale = u56.scale
                            }):Play();
                        else
                            TweenService:Create(u55, TweenInfo_new_ret, {
                                CFrame = u56.cframe,
                                Size = u56.size,
                                Transparency = u56.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret.Time);
                        end;

                        for _, child in pairs(u55:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret, {
                                    Transparency = u56.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local u58 = u51;
                    local TweenInfo_new_ret2 = TweenInfo.new(0.083);
                    local u59 = {
                        cframe = u50.CFrame * CFrame.new(0, 3.3, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                    };
                    local u60 = nil;
                    task.spawn(function() -- Line: 140
                        -- upvalues: u60 (copy), dtwait (ref), u58 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u59 (copy)
                        if u60 then
                            dtwait(u60);
                        end;

                        if u58:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u58, TweenInfo_new_ret2, {
                                CFrame = u59.cframe
                            }):Play();
                            TweenService:Create(u58:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                                Scale = u59.scale
                            }):Play();
                        else
                            TweenService:Create(u58, TweenInfo_new_ret2, {
                                CFrame = u59.cframe,
                                Size = u59.size,
                                Transparency = u59.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret2.Time);
                        end;

                        for _, child in pairs(u58:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret2, {
                                    Transparency = u59.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.084);
                    local _ = i2;
                end;

                local u61 = u50;
                local TweenInfo_new_ret = TweenInfo.new(0.017);
                local u62 = {
                    cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.035, -1.8, -1.096) * CFrame.Angles(0, 3.141592653589793, 3.141592653589793)
                };
                local u63 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u63 (copy), dtwait (ref), u61 (copy), TweenService (ref), TweenInfo_new_ret (copy), u62 (copy)
                    if u63 then
                        dtwait(u63);
                    end;

                    if u61:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u61, TweenInfo_new_ret, {
                            CFrame = u62.cframe
                        }):Play();
                        TweenService:Create(u61:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u62.scale
                        }):Play();
                    else
                        TweenService:Create(u61, TweenInfo_new_ret, {
                            CFrame = u62.cframe,
                            Size = u62.size,
                            Transparency = u62.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret.Time);
                    end;

                    for _, child in pairs(u61:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u62.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local u64 = u51;
                local TweenInfo_new_ret2 = TweenInfo.new(0.017);
                local u65 = {
                    cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.035, -1.2, -1.096) * CFrame.Angles(0, -3.141592653589793, -3.141592653589793)
                };
                local u66 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u66 (copy), dtwait (ref), u64 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u65 (copy)
                    if u66 then
                        dtwait(u66);
                    end;

                    if u64:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u64, TweenInfo_new_ret2, {
                            CFrame = u65.cframe
                        }):Play();
                        TweenService:Create(u64:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u65.scale
                        }):Play();
                    else
                        TweenService:Create(u64, TweenInfo_new_ret2, {
                            CFrame = u65.cframe,
                            Size = u65.size,
                            Transparency = u65.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret2.Time);
                    end;

                    for _, child in pairs(u64:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u65.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(0.018);
            end;
        end);
        local u67 = QuickWeld({
            FX = script_vfx.ShadowFx,
            Maid = u8._maid,
            P = u30.PrimaryPart,
            C0 = CFrame.new(0.024, 3, 0.004)
        });
        Able({
            On = true,
            FX = u67
        });
        game.Debris:AddItem(u67, 20);
        table.insert(CleanupTable, u67);
        local PointLight = u67.P.PointLight;
        TweenService:Create(PointLight, TweenInfo.new(0.3), {
            Brightness = 2
        }):Play();
        PointLight.Enabled = true;
        local u68, u69, u70, u71;

        if u4 then
            u68 = nil;
            u69 = nil;
            u70 = nil;
            u71 = nil;
        else
            u68 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam["1"],
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.016, -2.85, 0.021),
                size = script_vfx.Beam["1"].Size
            });
            u69 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam["2"],
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.016, 0.22, 0.021),
                size = script_vfx.Beam["2"].Size
            });
            u70 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam["3"],
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.016, 5.083, 0.021),
                size = script_vfx.Beam["3"].Size
            });
            u71 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam["4"],
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.016, 13.882, 0.021),
                size = script_vfx.Beam["4"].Size
            });
        end;

        local v72 = {
            u68,
            u69,
            u70,
            u71
        };
        task.spawn(function() -- Line: 458
            -- upvalues: makemesh (ref), script_vfx (ref), u30 (copy), u6 (ref), RealAnim (ref), Bind (ref), TweenService (ref), dtwait (ref)
            local u73 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam.Up,
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.034, -2.75, -0.422),
                size = script_vfx.Beam.Up.Size
            });
            local u74 = makemesh({
                transparency = 1,
                mesh = script_vfx.Beam.Down,
                cframe = u30.PrimaryPart.CFrame * CFrame.new(-0.034, 30.935, -0.422),
                size = script_vfx.Beam.Down.Size
            });
            task.spawn(function() -- Line: 462
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u73 (copy), u74 (copy), dtwait (ref)
                for i = 1, 7 do
                    local v75;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v75 = false;
                    else
                        v75 = true;
                    end;

                    if not v75 then
                        return;
                    end;

                    TweenService:Create(u73, TweenInfo.new(0.217), {
                        CFrame = u73.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }):Play();
                    TweenService:Create(u74, TweenInfo.new(0.217), {
                        CFrame = u74.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }):Play();
                    dtwait(0.218);
                    local _ = i;
                end;

                dtwait(1.55);
                local v76;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v76 = false;
                else
                    v76 = true;
                end;

                if not v76 then
                    return;
                end;

                u73.Orientation = Vector3.new(0, 0, 0);
                u74.Orientation = Vector3.new(0, 0, 0);

                for i = 1, 6 do
                    TweenService:Create(u73, TweenInfo.new(0.217), {
                        CFrame = u73.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }):Play();
                    TweenService:Create(u74, TweenInfo.new(0.217), {
                        CFrame = u74.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }):Play();
                    dtwait(0.218);
                    local v77;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v77 = false;
                    else
                        v77 = true;
                    end;

                    if not v77 then
                        return;
                    end;

                    local _ = i;
                end;
            end);

            for _, descendant in pairs(u73:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = true;
                    descendant.Attachment1 = nil;
                    descendant.Attachment1 = u74:FindFirstChild(string.gsub(tostring(descendant.Attachment0), "0", "") .. "1");
                    task.spawn(function() -- Line: 502
                        -- upvalues: TweenService (ref), descendant (copy), u6 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
                        TweenService:Create(descendant, TweenInfo.new(0.5), {
                            Width0 = 5,
                            Width1 = 15
                        }):Play();
                        local v78;

                        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u6 = true;
                            v78 = false;
                        else
                            v78 = true;
                        end;

                        if not v78 then
                            return;
                        end;

                        dtwait(1.383);
                        local v79;

                        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u6 = true;
                            v79 = false;
                        else
                            v79 = true;
                        end;

                        if not v79 then
                            return;
                        end;

                        TweenService:Create(descendant, TweenInfo.new(0.75), {
                            TextureSpeed = 0
                        }):Play();
                        dtwait(1.55);
                        local v80;

                        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u6 = true;
                            v80 = false;
                        else
                            v80 = true;
                        end;

                        if not v80 then
                            return;
                        end;

                        TweenService:Create(descendant, TweenInfo.new(0.65), {
                            TextureSpeed = -6
                        }):Play();
                        dtwait(1.033);
                        local v81;

                        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u6 = true;
                            v81 = false;
                        else
                            v81 = true;
                        end;

                        if not v81 then
                            return;
                        end;

                        TweenService:Create(descendant, TweenInfo.new(0.2), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    end);
                end;
            end;

            dtwait(1.18);
            local v82;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v82 = false;
            else
                v82 = true;
            end;

            if v82 then
            end;
        end);
        task.spawn(function() -- Line: 539
            -- upvalues: u4 (ref), thingable (copy), u68 (ref), u69 (ref), u70 (ref), u71 (ref), u6 (ref), RealAnim (ref), Bind (ref), dtwait (ref), TweenService (ref)
            if u4 then
                return;
            end;

            thingable(u68, true, "Beam");
            thingable(u69, true, "Beam");
            thingable(u70, true, "Beam");
            thingable(u71, true, "Beam");

            local function tweenbeams(p83, p84) -- Line: 548
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u68 (ref), dtwait (ref), TweenService (ref), u70 (ref), u71 (ref)
                local v85;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v85 = false;
                else
                    v85 = true;
                end;

                if not v85 then
                    return;
                end;

                local u86 = u68;
                local TweenInfo_new_ret = TweenInfo.new(p83);
                local u87 = {
                    cframe = u68.CFrame * CFrame.Angles(0, math.rad(p84), 0)
                };
                local u88 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u88 (copy), dtwait (ref), u86 (copy), TweenService (ref), TweenInfo_new_ret (copy), u87 (copy)
                    if u88 then
                        dtwait(u88);
                    end;

                    if u86:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u86, TweenInfo_new_ret, {
                            CFrame = u87.cframe
                        }):Play();
                        TweenService:Create(u86:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u87.scale
                        }):Play();
                    else
                        TweenService:Create(u86, TweenInfo_new_ret, {
                            CFrame = u87.cframe,
                            Size = u87.size,
                            Transparency = u87.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret.Time);
                    end;

                    for _, child in pairs(u86:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u87.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local u89 = u70;
                local TweenInfo_new_ret2 = TweenInfo.new(p83);
                local u90 = {
                    cframe = u70.CFrame * CFrame.Angles(0, math.rad(p84), 0)
                };
                local u91 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u91 (copy), dtwait (ref), u89 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u90 (copy)
                    if u91 then
                        dtwait(u91);
                    end;

                    if u89:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u89, TweenInfo_new_ret2, {
                            CFrame = u90.cframe
                        }):Play();
                        TweenService:Create(u89:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u90.scale
                        }):Play();
                    else
                        TweenService:Create(u89, TweenInfo_new_ret2, {
                            CFrame = u90.cframe,
                            Size = u90.size,
                            Transparency = u90.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret2.Time);
                    end;

                    for _, child in pairs(u89:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u90.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local u92 = u71;
                local TweenInfo_new_ret3 = TweenInfo.new(p83);
                local u93 = {
                    cframe = u71.CFrame * CFrame.Angles(0, math.rad(p84), 0)
                };
                local u94 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u94 (copy), dtwait (ref), u92 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u93 (copy)
                    if u94 then
                        dtwait(u94);
                    end;

                    if u92:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u92, TweenInfo_new_ret3, {
                            CFrame = u93.cframe
                        }):Play();
                        TweenService:Create(u92:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                            Scale = u93.scale
                        }):Play();
                    else
                        TweenService:Create(u92, TweenInfo_new_ret3, {
                            CFrame = u93.cframe,
                            Size = u93.size,
                            Transparency = u93.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret3.Time);
                    end;

                    for _, child in pairs(u92:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u93.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(p83 + 0.001);
            end;

            tweenbeams(0.167, -90);
            local v95;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v95 = false;
            else
                v95 = true;
            end;

            if not v95 then
                return;
            end;

            task.spawn(function() -- Line: 566
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u69 (ref), dtwait (ref), TweenService (ref)
                for i = 1, 15 do
                    local v96;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v96 = false;
                    else
                        v96 = true;
                    end;

                    if not v96 then
                        return;
                    end;

                    local u97 = u69;
                    local TweenInfo_new_ret = TweenInfo.new(0.083);
                    local u98 = {
                        cframe = u69.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    };
                    local u99 = nil;
                    task.spawn(function() -- Line: 140
                        -- upvalues: u99 (copy), dtwait (ref), u97 (copy), TweenService (ref), TweenInfo_new_ret (copy), u98 (copy)
                        if u99 then
                            dtwait(u99);
                        end;

                        if u97:FindFirstChildWhichIsA("SpecialMesh") then
                            TweenService:Create(u97, TweenInfo_new_ret, {
                                CFrame = u98.cframe
                            }):Play();
                            TweenService:Create(u97:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                Scale = u98.scale
                            }):Play();
                        else
                            TweenService:Create(u97, TweenInfo_new_ret, {
                                CFrame = u98.cframe,
                                Size = u98.size,
                                Transparency = u98.transparency1
                            }):Play();
                            dtwait(TweenInfo_new_ret.Time);
                        end;

                        for _, child in pairs(u97:GetChildren()) do
                            if child:IsA("Decal") then
                                TweenService:Create(child, TweenInfo_new_ret, {
                                    Transparency = u98.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.083);
                    local _ = i;
                end;

                local u100 = u69;
                local TweenInfo_new_ret = TweenInfo.new(0.333);
                local u101 = {
                    cframe = u69.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                };
                local u102 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u102 (copy), dtwait (ref), u100 (copy), TweenService (ref), TweenInfo_new_ret (copy), u101 (copy)
                    if u102 then
                        dtwait(u102);
                    end;

                    if u100:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u100, TweenInfo_new_ret, {
                            CFrame = u101.cframe
                        }):Play();
                        TweenService:Create(u100:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u101.scale
                        }):Play();
                    else
                        TweenService:Create(u100, TweenInfo_new_ret, {
                            CFrame = u101.cframe,
                            Size = u101.size,
                            Transparency = u101.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret.Time);
                    end;

                    for _, child in pairs(u100:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u101.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(0.333);
                local v103;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v103 = false;
                else
                    v103 = true;
                end;

                if not v103 then
                    return;
                end;

                local u104 = u69;
                local TweenInfo_new_ret2 = TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local u105 = {
                    cframe = u69.CFrame * CFrame.Angles(0, -0.4363323129985824, 0)
                };
                local u106 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u106 (copy), dtwait (ref), u104 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u105 (copy)
                    if u106 then
                        dtwait(u106);
                    end;

                    if u104:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u104, TweenInfo_new_ret2, {
                            CFrame = u105.cframe
                        }):Play();
                        TweenService:Create(u104:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u105.scale
                        }):Play();
                    else
                        TweenService:Create(u104, TweenInfo_new_ret2, {
                            CFrame = u105.cframe,
                            Size = u105.size,
                            Transparency = u105.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret2.Time);
                    end;

                    for _, child in pairs(u104:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u105.transparency2
                            }):Play();
                        end;
                    end;
                end);
            end);
            local v107;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v107 = false;
            else
                v107 = true;
            end;

            if not v107 then
                return;
            end;

            tweenbeams(0.2, -90);
            tweenbeams(0.133, -90);
            tweenbeams(0.167, -90);
            tweenbeams(0.166, -90);
            tweenbeams(0.15, -90);
            tweenbeams(0.15, -90);
            dtwait(0.184);
            local v108;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v108 = false;
            else
                v108 = true;
            end;

            if not v108 then
                return;
            end;

            tweenbeams(0.85, -10);
        end);
        dtwait(0.333);
        local v109;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v109 = false;
        else
            v109 = true;
        end;

        if not v109 then
            return;
        end;

        thingable(u50, false, "Trail");
        thingable(u51, false, "Trail");
        dtwait(0.017);
        local v110;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v110 = false;
        else
            v110 = true;
        end;

        if not v110 then
            return;
        end;

        thingable(u50, true, "Trail");
        thingable(u51, true, "Trail");
        dtwait(0.333);
        local v111;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v111 = false;
        else
            v111 = true;
        end;

        if not v111 then
            return;
        end;

        thingable(u50, false, "Trail");
        thingable(u51, false, "Trail");
        dtwait(0.017);
        local v112;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v112 = false;
        else
            v112 = true;
        end;

        if not v112 then
            return;
        end;

        thingable(u50, true, "Trail");
        thingable(u51, true, "Trail");
        dtwait(0.333);
        local v113;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v113 = false;
        else
            v113 = true;
        end;

        if not v113 then
            return;
        end;

        thingable(u50, false, "Trail");
        thingable(u51, false, "Trail");
        dtwait(0.017);
        local v114;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v114 = false;
        else
            v114 = true;
        end;

        if not v114 then
            return;
        end;

        thingable(u50, true, "Trail");
        thingable(u51, true, "Trail");
        task.delay(0.45, function() -- Line: 651
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u67 (copy), TweenService (ref)
            local v115;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v115 = false;
            else
                v115 = true;
            end;

            if not v115 then
                return;
            end;

            for _, descendant in pairs(u67:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(0.65), {
                        TimeScale = 0
                    }):Play();
                end;
            end;
        end);
        dtwait(0.583);
        local v116;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v116 = false;
        else
            v116 = true;
        end;

        if not v116 then
            return;
        end;

        local v117 = QuickWeld({
            FX = script_vfx.StarFx,
            Maid = u8._maid,
            P = u30.PrimaryPart,
            C0 = CFrame.new(0, -1.336, 0.18)
        });
        Able({
            On = true,
            FX = v117
        });
        game.Debris:AddItem(v117, 20);
        table.insert(CleanupTable, v117);
        dtwait(1.816);
        local v118;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v118 = false;
        else
            v118 = true;
        end;

        if not v118 then
            return;
        end;

        for _, v in pairs(u39) do
            if v:IsA("ParticleEmitter") and v:IsDescendantOf(u30.Torso) then
                v.Enabled = true;
            end;
        end;

        thingable(u30, true, "Trail");
        v117:Destroy();
        u67:Destroy();
        TweenService:Create(PointLight, TweenInfo.new(0.05), {
            Brightness = 0
        }):Play();

        for _, v in pairs(v72) do
            for _, descendant in pairs(v:GetDescendants()) do
                local v119 = {
                    childtype = "Beam",
                    twtype = "Transparency",
                    amount = 46,
                    particle = descendant,
                    newvalues = { 0, 0.023, 0 }
                };
                local twtype = v119.twtype;
                local childtype = v119.childtype;
                local newvalues = v119.newvalues;
                local amount = v119.amount;
                local particle = v119.particle;
                local name = v119.name;
                task.spawn(function() -- Line: 172
                    -- upvalues: particle (copy), name (copy), childtype (copy), amount (copy), twtype (copy), newvalues (copy)
                    for _, child in pairs(particle:GetChildren()) do
                        if name then
                            if child:IsA(childtype) and child.name == name then
                                local u120 = {};
                                local u121 = {};
                                task.spawn(function() -- Line: 179
                                    -- upvalues: amount (ref), child (copy), twtype (ref), u120 (copy), newvalues (ref), u121 (copy)
                                    for i = 1, amount do
                                        local _ = i;

                                        for _, v2 in pairs(child[twtype].Keypoints) do
                                            table.insert(u120, v2);
                                        end;

                                        for _, v2 in pairs(u120) do
                                            local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v2.Time + newvalues[1], v2.Value + newvalues[2], v2.Envelope + newvalues[3]);
                                            table.insert(u121, NumberSequenceKeypoint_new_ret);
                                        end;

                                        child[twtype] = NumberSequence.new(u121);
                                        table.clear(u121);
                                        table.clear(u120);
                                        task.wait();
                                    end;
                                end);
                            end;
                        elseif child:IsA(childtype) then
                            local u122 = {};
                            local u123 = {};
                            task.spawn(function() -- Line: 203
                                -- upvalues: amount (ref), child (copy), twtype (ref), u122 (copy), newvalues (ref), u123 (copy)
                                for i = 1, amount do
                                    local _ = i;

                                    for _, v2 in pairs(child[twtype].Keypoints) do
                                        table.insert(u122, v2);
                                    end;

                                    for _, v2 in pairs(u122) do
                                        local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v2.Time + newvalues[1], v2.Value + newvalues[2], v2.Envelope + newvalues[3]);
                                        table.insert(u123, NumberSequenceKeypoint_new_ret);
                                    end;

                                    child[twtype] = NumberSequence.new(u123);
                                    table.clear(u123);
                                    table.clear(u122);
                                    task.wait();
                                end;
                            end);
                        end;
                    end;
                end);
            end;
        end;

        local PointLight2 = u30.Torso.P.PointLight;
        TweenService:Create(PointLight2, TweenInfo.new(1.716), {
            Brightness = 15
        }):Play();
        PointLight2.Enabled = true;
        dtwait(0.05);
        local v124;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v124 = false;
        else
            v124 = true;
        end;

        if not v124 then
            return;
        end;

        local v125 = QuickWeld({
            FX = script_vfx.FloorFx,
            Maid = u8._maid,
            P = u30.PrimaryPart,
            C0 = CFrame.new(0, 3, 0)
        });
        Able({
            On = true,
            FX = v125
        });
        game.Debris:AddItem(v125, 20);
        table.insert(CleanupTable, v125);
        local v126;

        if u4 then
            v126 = nil;
        else
            v126 = script_vfx.Beam.TornadoBeams:Clone();
            game.Debris:AddItem(v126, 20);
            table.insert(CleanupTable, v126);
            v126.Parent = workspace_Thrown;
            u8._maid:give(v126);
            v126:SetPrimaryPartCFrame(u30.PrimaryPart.CFrame * CFrame.new(0.328, 20.629, 0));
            thingable(v126, true, "Beam");
        end;

        task.delay(0.033, function() -- Line: 725
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u4 (ref), QuickWeld (ref), script_vfx (ref), u8 (ref), u30 (copy), CleanupTable (ref), dtwait (ref), TweenService (ref), makemesh (ref), thingable (copy)
            local v127;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v127 = false;
            else
                v127 = true;
            end;

            if not v127 then
                return;
            end;

            if not u4 then
                local u128 = QuickWeld({
                    FX = script_vfx.Mesh.Floor,
                    Maid = u8._maid,
                    P = u30.PrimaryPart,
                    C0 = CFrame.new(0.102, 2.8, -0)
                });
                u128.Transparency = 0;
                game.Debris:AddItem(u128, 20);
                table.insert(CleanupTable, u128);
                local TweenInfo_new_ret = TweenInfo.new(0.117);
                local u129 = {
                    transparency1 = 1
                };
                local u130 = 3.035;
                task.spawn(function() -- Line: 140
                    -- upvalues: u130 (copy), dtwait (ref), u128 (copy), TweenService (ref), TweenInfo_new_ret (copy), u129 (copy)
                    if u130 then
                        dtwait(u130);
                    end;

                    if u128:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u128, TweenInfo_new_ret, {
                            CFrame = u129.cframe
                        }):Play();
                        TweenService:Create(u128:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u129.scale
                        }):Play();
                    else
                        TweenService:Create(u128, TweenInfo_new_ret, {
                            CFrame = u129.cframe,
                            Size = u129.size,
                            Transparency = u129.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret.Time);
                    end;

                    for _, child in pairs(u128:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u129.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local u131 = makemesh({
                    transparency = 0,
                    size = Vector3.new(116.526, 116.526, 116.526),
                    mesh = script_vfx.Mesh.Ball,
                    cframe = u30.PrimaryPart.CFrame * CFrame.new(0.102, 0.167, 0)
                });
                local TweenInfo_new_ret2 = TweenInfo.new(0.134);
                local u132 = {
                    transparency1 = 1
                };
                local u133 = 3.3;
                task.spawn(function() -- Line: 140
                    -- upvalues: u133 (copy), dtwait (ref), u131 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u132 (copy)
                    if u133 then
                        dtwait(u133);
                    end;

                    if u131:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u131, TweenInfo_new_ret2, {
                            CFrame = u132.cframe
                        }):Play();
                        TweenService:Create(u131:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u132.scale
                        }):Play();
                    else
                        TweenService:Create(u131, TweenInfo_new_ret2, {
                            CFrame = u132.cframe,
                            Size = u132.size,
                            Transparency = u132.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret2.Time);
                    end;

                    for _, child in pairs(u131:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u132.transparency2
                            }):Play();
                        end;
                    end;
                end);
                game.Debris:AddItem(u131, 20);
                table.insert(CleanupTable, u131);
                local TweenInfo_new_ret3 = TweenInfo.new(3.034, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                local u134 = {
                    size = Vector3.new(135, 135, 135)
                };
                local u135 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u135 (copy), dtwait (ref), u131 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u134 (copy)
                    if u135 then
                        dtwait(u135);
                    end;

                    if u131:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u131, TweenInfo_new_ret3, {
                            CFrame = u134.cframe
                        }):Play();
                        TweenService:Create(u131:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                            Scale = u134.scale
                        }):Play();
                    else
                        TweenService:Create(u131, TweenInfo_new_ret3, {
                            CFrame = u134.cframe,
                            Size = u134.size,
                            Transparency = u134.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret3.Time);
                    end;

                    for _, child in pairs(u131:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u134.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local TweenInfo_new_ret4 = TweenInfo.new(0.783, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                local u136 = {
                    size = Vector3.new(8, 8, 8)
                };
                local u137 = 2.935;
                task.spawn(function() -- Line: 140
                    -- upvalues: u137 (copy), dtwait (ref), u131 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u136 (copy)
                    if u137 then
                        dtwait(u137);
                    end;

                    if u131:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u131, TweenInfo_new_ret4, {
                            CFrame = u136.cframe
                        }):Play();
                        TweenService:Create(u131:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                            Scale = u136.scale
                        }):Play();
                    else
                        TweenService:Create(u131, TweenInfo_new_ret4, {
                            CFrame = u136.cframe,
                            Size = u136.size,
                            Transparency = u136.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret4.Time);
                    end;

                    for _, child in pairs(u131:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret4, {
                                Transparency = u136.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local TweenInfo_new_ret5 = TweenInfo.new(0.783, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
                local u138 = {
                    cframe = u131.CFrame * CFrame.new(0, 20.4, 0)
                };
                local u139 = 2.935;
                task.spawn(function() -- Line: 140
                    -- upvalues: u139 (copy), dtwait (ref), u131 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u138 (copy)
                    if u139 then
                        dtwait(u139);
                    end;

                    if u131:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u131, TweenInfo_new_ret5, {
                            CFrame = u138.cframe
                        }):Play();
                        TweenService:Create(u131:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                            Scale = u138.scale
                        }):Play();
                    else
                        TweenService:Create(u131, TweenInfo_new_ret5, {
                            CFrame = u138.cframe,
                            Size = u138.size,
                            Transparency = u138.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret5.Time);
                    end;

                    for _, child in pairs(u131:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret5, {
                                Transparency = u138.transparency2
                            }):Play();
                        end;
                    end;
                end);
            end;

            dtwait(0.3);
            local v140;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v140 = false;
            else
                v140 = true;
            end;

            if not v140 then
                return;
            end;

            local u141 = makemesh({
                transparency = 1,
                mesh = script_vfx.Trail2Part,
                cframe = u30.PrimaryPart.CFrame * CFrame.new(0, -1.155, 0) * CFrame.Angles(0, 0, 3.141592653589793),
                size = script_vfx.Trail2Part.Size
            });
            thingable(u141, true, "Trail");
            local u142 = makemesh({
                transparency = 1,
                mesh = script_vfx.Trail3Part,
                cframe = u30.PrimaryPart.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, -3.141592653589793),
                size = script_vfx.Trail3Part.Size
            });
            thingable(u142, true, "Trail");
            local u143 = makemesh({
                transparency = 1,
                mesh = script_vfx.Trail4Part,
                cframe = u30.PrimaryPart.CFrame * CFrame.new(0, -4, -0) * CFrame.Angles(0, 0, -3.141592653589793),
                size = script_vfx.Trail4Part.Size
            });
            thingable(u143, true, "Trail");

            for i = 1, 11 do
                local v144;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v144 = false;
                else
                    v144 = true;
                end;

                if not v144 then
                    return;
                end;

                local TweenInfo_new_ret = TweenInfo.new(0.18);
                local u145 = {
                    cframe = u141.CFrame * CFrame.new(0, -0.82, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                };
                local u146 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u146 (copy), dtwait (ref), u141 (copy), TweenService (ref), TweenInfo_new_ret (copy), u145 (copy)
                    if u146 then
                        dtwait(u146);
                    end;

                    if u141:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u141, TweenInfo_new_ret, {
                            CFrame = u145.cframe
                        }):Play();
                        TweenService:Create(u141:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                            Scale = u145.scale
                        }):Play();
                    else
                        TweenService:Create(u141, TweenInfo_new_ret, {
                            CFrame = u145.cframe,
                            Size = u145.size,
                            Transparency = u145.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret.Time);
                    end;

                    for _, child in pairs(u141:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret, {
                                Transparency = u145.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local TweenInfo_new_ret2 = TweenInfo.new(0.18);
                local u147 = {
                    cframe = u142.CFrame * CFrame.new(0, -1.19, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                };
                local u148 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u148 (copy), dtwait (ref), u142 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u147 (copy)
                    if u148 then
                        dtwait(u148);
                    end;

                    if u142:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u142, TweenInfo_new_ret2, {
                            CFrame = u147.cframe
                        }):Play();
                        TweenService:Create(u142:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                            Scale = u147.scale
                        }):Play();
                    else
                        TweenService:Create(u142, TweenInfo_new_ret2, {
                            CFrame = u147.cframe,
                            Size = u147.size,
                            Transparency = u147.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret2.Time);
                    end;

                    for _, child in pairs(u142:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret2, {
                                Transparency = u147.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local TweenInfo_new_ret3 = TweenInfo.new(0.18);
                local u149 = {
                    cframe = u143.CFrame * CFrame.new(0, -0.9, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                };
                local u150 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u150 (copy), dtwait (ref), u143 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u149 (copy)
                    if u150 then
                        dtwait(u150);
                    end;

                    if u143:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u143, TweenInfo_new_ret3, {
                            CFrame = u149.cframe
                        }):Play();
                        TweenService:Create(u143:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                            Scale = u149.scale
                        }):Play();
                    else
                        TweenService:Create(u143, TweenInfo_new_ret3, {
                            CFrame = u149.cframe,
                            Size = u149.size,
                            Transparency = u149.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret3.Time);
                    end;

                    for _, child in pairs(u143:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u149.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(0.181);
                local _ = i;
            end;

            local TweenInfo_new_ret = TweenInfo.new(0.25);
            local u151 = {
                cframe = u141.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u152 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u152 (copy), dtwait (ref), u141 (copy), TweenService (ref), TweenInfo_new_ret (copy), u151 (copy)
                if u152 then
                    dtwait(u152);
                end;

                if u141:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u141, TweenInfo_new_ret, {
                        CFrame = u151.cframe
                    }):Play();
                    TweenService:Create(u141:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                        Scale = u151.scale
                    }):Play();
                else
                    TweenService:Create(u141, TweenInfo_new_ret, {
                        CFrame = u151.cframe,
                        Size = u151.size,
                        Transparency = u151.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret.Time);
                end;

                for _, child in pairs(u141:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret, {
                            Transparency = u151.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret2 = TweenInfo.new(0.25);
            local u153 = {
                cframe = u142.CFrame * CFrame.new(0, -4.3, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u154 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u154 (copy), dtwait (ref), u142 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u153 (copy)
                if u154 then
                    dtwait(u154);
                end;

                if u142:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u142, TweenInfo_new_ret2, {
                        CFrame = u153.cframe
                    }):Play();
                    TweenService:Create(u142:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u153.scale
                    }):Play();
                else
                    TweenService:Create(u142, TweenInfo_new_ret2, {
                        CFrame = u153.cframe,
                        Size = u153.size,
                        Transparency = u153.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u142:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u153.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret3 = TweenInfo.new(0.25);
            local u155 = {
                cframe = u143.CFrame * CFrame.new(0, -4.1, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u156 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u156 (copy), dtwait (ref), u143 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u155 (copy)
                if u156 then
                    dtwait(u156);
                end;

                if u143:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u143, TweenInfo_new_ret3, {
                        CFrame = u155.cframe
                    }):Play();
                    TweenService:Create(u143:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u155.scale
                    }):Play();
                else
                    TweenService:Create(u143, TweenInfo_new_ret3, {
                        CFrame = u155.cframe,
                        Size = u155.size,
                        Transparency = u155.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u143:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u155.transparency2
                        }):Play();
                    end;
                end;
            end);
            dtwait(0.251);
            local v157;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v157 = false;
            else
                v157 = true;
            end;

            if not v157 then
                return;
            end;

            local TweenInfo_new_ret4 = TweenInfo.new(0.25);
            local u158 = {
                cframe = u141.CFrame * CFrame.new(0, -3.2, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u159 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u159 (copy), dtwait (ref), u141 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u158 (copy)
                if u159 then
                    dtwait(u159);
                end;

                if u141:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u141, TweenInfo_new_ret4, {
                        CFrame = u158.cframe
                    }):Play();
                    TweenService:Create(u141:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u158.scale
                    }):Play();
                else
                    TweenService:Create(u141, TweenInfo_new_ret4, {
                        CFrame = u158.cframe,
                        Size = u158.size,
                        Transparency = u158.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u141:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u158.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret5 = TweenInfo.new(0.25);
            local u160 = {
                cframe = u142.CFrame * CFrame.new(0, -3.2, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u161 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u161 (copy), dtwait (ref), u142 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u160 (copy)
                if u161 then
                    dtwait(u161);
                end;

                if u142:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u142, TweenInfo_new_ret5, {
                        CFrame = u160.cframe
                    }):Play();
                    TweenService:Create(u142:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                        Scale = u160.scale
                    }):Play();
                else
                    TweenService:Create(u142, TweenInfo_new_ret5, {
                        CFrame = u160.cframe,
                        Size = u160.size,
                        Transparency = u160.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret5.Time);
                end;

                for _, child in pairs(u142:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret5, {
                            Transparency = u160.transparency2
                        }):Play();
                    end;
                end;
            end);
            local TweenInfo_new_ret6 = TweenInfo.new(0.25);
            local u162 = {
                cframe = u143.CFrame * CFrame.new(0, -3.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            };
            local u163 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u163 (copy), dtwait (ref), u143 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u162 (copy)
                if u163 then
                    dtwait(u163);
                end;

                if u143:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u143, TweenInfo_new_ret6, {
                        CFrame = u162.cframe
                    }):Play();
                    TweenService:Create(u143:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                        Scale = u162.scale
                    }):Play();
                else
                    TweenService:Create(u143, TweenInfo_new_ret6, {
                        CFrame = u162.cframe,
                        Size = u162.size,
                        Transparency = u162.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret6.Time);
                end;

                for _, child in pairs(u143:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret6, {
                            Transparency = u162.transparency2
                        }):Play();
                    end;
                end;
            end);
        end);
        local u164 = makemesh({
            transparency = 1,
            size = Vector3.new(59.197, 49.054, 61.662),
            mesh = script_vfx.Mesh.WindMesh1,
            cframe = u30.PrimaryPart.CFrame * CFrame.new(-0, 23.489, 0) * CFrame.Angles(0, 0, -3.141592653589793)
        });
        local u165 = makemesh({
            transparency = 1,
            size = Vector3.new(59.197, 40.099, 61.662),
            mesh = script_vfx.Mesh.WindMesh2,
            cframe = u30.PrimaryPart.CFrame * CFrame.new(-0, 17.75, 0) * CFrame.Angles(0, -3.141592653589793, 3.141592653589793)
        });
        task.spawn(function() -- Line: 789
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u164 (copy), dtwait (ref), TweenService (ref), u165 (copy)
            local v166;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v166 = false;
            else
                v166 = true;
            end;

            if not v166 then
                return;
            end;

            local u167 = u164;
            local TweenInfo_new_ret = TweenInfo.new(0.5);
            local u168 = {
                transparency1 = 0
            };
            local u169 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u169 (copy), dtwait (ref), u167 (copy), TweenService (ref), TweenInfo_new_ret (copy), u168 (copy)
                if u169 then
                    dtwait(u169);
                end;

                if u167:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u167, TweenInfo_new_ret, {
                        CFrame = u168.cframe
                    }):Play();
                    TweenService:Create(u167:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                        Scale = u168.scale
                    }):Play();
                else
                    TweenService:Create(u167, TweenInfo_new_ret, {
                        CFrame = u168.cframe,
                        Size = u168.size,
                        Transparency = u168.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret.Time);
                end;

                for _, child in pairs(u167:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret, {
                            Transparency = u168.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u170 = u165;
            local TweenInfo_new_ret2 = TweenInfo.new(0.5);
            local u171 = {
                transparency1 = 0
            };
            local u172 = nil;
            task.spawn(function() -- Line: 140
                -- upvalues: u172 (copy), dtwait (ref), u170 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u171 (copy)
                if u172 then
                    dtwait(u172);
                end;

                if u170:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u170, TweenInfo_new_ret2, {
                        CFrame = u171.cframe
                    }):Play();
                    TweenService:Create(u170:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                        Scale = u171.scale
                    }):Play();
                else
                    TweenService:Create(u170, TweenInfo_new_ret2, {
                        CFrame = u171.cframe,
                        Size = u171.size,
                        Transparency = u171.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret2.Time);
                end;

                for _, child in pairs(u170:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret2, {
                            Transparency = u171.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u173 = u164;
            local TweenInfo_new_ret3 = TweenInfo.new(3.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local u174 = {
                transparency1 = 1
            };
            local u175 = 0.51;
            task.spawn(function() -- Line: 140
                -- upvalues: u175 (copy), dtwait (ref), u173 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u174 (copy)
                if u175 then
                    dtwait(u175);
                end;

                if u173:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u173, TweenInfo_new_ret3, {
                        CFrame = u174.cframe
                    }):Play();
                    TweenService:Create(u173:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u174.scale
                    }):Play();
                else
                    TweenService:Create(u173, TweenInfo_new_ret3, {
                        CFrame = u174.cframe,
                        Size = u174.size,
                        Transparency = u174.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret3.Time);
                end;

                for _, child in pairs(u173:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u174.transparency2
                        }):Play();
                    end;
                end;
            end);
            local u176 = u165;
            local TweenInfo_new_ret4 = TweenInfo.new(3.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local u177 = {
                transparency1 = 1
            };
            local u178 = 0.51;
            task.spawn(function() -- Line: 140
                -- upvalues: u178 (copy), dtwait (ref), u176 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u177 (copy)
                if u178 then
                    dtwait(u178);
                end;

                if u176:FindFirstChildWhichIsA("SpecialMesh") then
                    TweenService:Create(u176, TweenInfo_new_ret4, {
                        CFrame = u177.cframe
                    }):Play();
                    TweenService:Create(u176:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                        Scale = u177.scale
                    }):Play();
                else
                    TweenService:Create(u176, TweenInfo_new_ret4, {
                        CFrame = u177.cframe,
                        Size = u177.size,
                        Transparency = u177.transparency1
                    }):Play();
                    dtwait(TweenInfo_new_ret4.Time);
                end;

                for _, child in pairs(u176:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret4, {
                            Transparency = u177.transparency2
                        }):Play();
                    end;
                end;
            end);

            local function tweenmeshes(p179, p180) -- Line: 800
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u164 (ref), dtwait (ref), TweenService (ref), u165 (ref)
                local v181;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v181 = false;
                else
                    v181 = true;
                end;

                if not v181 then
                    return;
                end;

                local u182 = u164;
                local TweenInfo_new_ret5 = TweenInfo.new(p179);
                local u183 = {
                    cframe = u164.CFrame * CFrame.Angles(0, math.rad(p180), 0)
                };
                local u184 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u184 (copy), dtwait (ref), u182 (copy), TweenService (ref), TweenInfo_new_ret5 (copy), u183 (copy)
                    if u184 then
                        dtwait(u184);
                    end;

                    if u182:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u182, TweenInfo_new_ret5, {
                            CFrame = u183.cframe
                        }):Play();
                        TweenService:Create(u182:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                            Scale = u183.scale
                        }):Play();
                    else
                        TweenService:Create(u182, TweenInfo_new_ret5, {
                            CFrame = u183.cframe,
                            Size = u183.size,
                            Transparency = u183.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret5.Time);
                    end;

                    for _, child in pairs(u182:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret5, {
                                Transparency = u183.transparency2
                            }):Play();
                        end;
                    end;
                end);
                local u185 = u165;
                local TweenInfo_new_ret6 = TweenInfo.new(p179);
                local u186 = {
                    cframe = u165.CFrame * CFrame.Angles(0, math.rad(p180), 0)
                };
                local u187 = nil;
                task.spawn(function() -- Line: 140
                    -- upvalues: u187 (copy), dtwait (ref), u185 (copy), TweenService (ref), TweenInfo_new_ret6 (copy), u186 (copy)
                    if u187 then
                        dtwait(u187);
                    end;

                    if u185:FindFirstChildWhichIsA("SpecialMesh") then
                        TweenService:Create(u185, TweenInfo_new_ret6, {
                            CFrame = u186.cframe
                        }):Play();
                        TweenService:Create(u185:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                            Scale = u186.scale
                        }):Play();
                    else
                        TweenService:Create(u185, TweenInfo_new_ret6, {
                            CFrame = u186.cframe,
                            Size = u186.size,
                            Transparency = u186.transparency1
                        }):Play();
                        dtwait(TweenInfo_new_ret6.Time);
                    end;

                    for _, child in pairs(u185:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret6, {
                                Transparency = u186.transparency2
                            }):Play();
                        end;
                    end;
                end);
                dtwait(p179 + 0.001);
            end;

            tweenmeshes(0.663, -90);
            tweenmeshes(0.734, -90);
            tweenmeshes(0.667, -90);
            tweenmeshes(0.267, -90);
        end);
        local v188;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v188 = false;
        else
            v188 = true;
        end;

        if not v188 then
            return;
        end;

        dtwait(3.01);
        local v189;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v189 = false;
        else
            v189 = true;
        end;

        if not v189 then
            return;
        end;

        Able({
            On = false,
            FX = v125
        });

        if v126 then
            thingable(v126, false, "Beam");
        end;

        local v190 = QuickWeld({
            FX = script_vfx.BallFx,
            Maid = u8._maid,
            P = u30.PrimaryPart,
            C0 = CFrame.new(0, -17.714, 1.043)
        });
        Able({
            On = true,
            FX = v190
        });
        game.Debris:AddItem(v190, 20);
        table.insert(CleanupTable, v190);
        TweenService:Create(PointLight2, TweenInfo.new(0.047), {
            Brightness = 0
        }):Play();
        task.spawn(function() -- Line: 834
            -- upvalues: TweenService (ref), ColorCorrectionEffect (copy), u6 (ref), RealAnim (ref), Bind (ref), dtwait (ref)
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.267), {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
            local v191;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v191 = false;
            else
                v191 = true;
            end;

            if not v191 then
                return;
            end;

            dtwait(1.632);
            local v192;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v192 = false;
            else
                v192 = true;
            end;

            if not v192 then
                return;
            end;

            local v193 = ColorCorrectionEffect;
            local v194 = {
                b = -3,
                c = 15,
                s = -1,
                w = 0.034,
                tc = Color3.fromRGB(255, 255, 255)
            };
            local v195;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v195 = false;
            else
                v195 = true;
            end;

            if v195 then
                v193.Brightness = v194.b;
                v193.Contrast = v194.c;
                v193.TintColor = v194.tc;
                v193.Saturation = v194.s;
                dtwait(v194.w);
            end;

            local v196 = ColorCorrectionEffect;
            local v197 = {
                b = -3,
                c = -25,
                s = -1,
                w = 0.034,
                tc = Color3.fromRGB(255, 255, 255)
            };
            local v198;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v198 = false;
            else
                v198 = true;
            end;

            if v198 then
                v196.Brightness = v197.b;
                v196.Contrast = v197.c;
                v196.TintColor = v197.tc;
                v196.Saturation = v197.s;
                dtwait(v197.w);
            end;

            local v199 = ColorCorrectionEffect;
            local v200 = {
                b = -15,
                c = -125,
                s = -1,
                w = 0.034,
                tc = Color3.fromRGB(255, 255, 255)
            };
            local v201;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v201 = false;
            else
                v201 = true;
            end;

            if v201 then
                v199.Brightness = v200.b;
                v199.Contrast = v200.c;
                v199.TintColor = v200.tc;
                v199.Saturation = v200.s;
                dtwait(v200.w);
            end;

            local v202 = ColorCorrectionEffect;
            local v203 = {
                b = 0,
                c = 0,
                s = 0,
                w = 0.034,
                tc = Color3.fromRGB(255, 255, 255)
            };
            local v204;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v204 = false;
            else
                v204 = true;
            end;

            if not v204 then
                return;
            end;

            v202.Brightness = v203.b;
            v202.Contrast = v203.c;
            v202.TintColor = v203.tc;
            v202.Saturation = v203.s;
            dtwait(v203.w);
        end);
        dtwait(1.15);
        local v205;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v205 = false;
        else
            v205 = true;
        end;

        if not v205 then
            return;
        end;

        for _, v in pairs(u39) do
            if v:IsA("ParticleEmitter") and v:IsDescendantOf(u30.Torso) then
                v.Enabled = true;
            end;
        end;

        thingable(u30, true, "Beam");
        local v206;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v206 = false;
        else
            v206 = true;
        end;

        if not v206 then
            return;
        end;

        dtwait(0.017);
        local v207;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v207 = false;
        else
            v207 = true;
        end;

        if not v207 then
            return;
        end;

        for _, v in pairs(u39) do
            if v:IsA("ParticleEmitter") and v:IsDescendantOf(u30.Torso) then
                v.Enabled = false;
            end;
        end;

        dtwait(0.25);
        local v208;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v208 = false;
        else
            v208 = true;
        end;

        if not v208 then
            return;
        end;

        Able({
            On = false,
            FX = v190
        });
        dtwait(0.2);
        local v209;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v209 = false;
        else
            v209 = true;
        end;

        if not v209 then
            return;
        end;

        PlayAttachment(v190);
        dtwait(1.7);
        local v210;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v210 = false;
        else
            v210 = true;
        end;

        if not v210 then
            return;
        end;

        local v211 = QuickWeld({
            FX = script_vfx.Step1Fx,
            Maid = u8._maid,
            P = u30.PrimaryPart,
            C0 = CFrame.new(0, 2.9, 0)
        });
        PlayAttachment(v211);
        game.Debris:AddItem(v211, 20);
        table.insert(CleanupTable, v211);
        dtwait(0.616);
        local v212;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v212 = false;
        else
            v212 = true;
        end;

        if not v212 then
            return;
        end;

        thingable(u30, false, "Beam");
    end);
end;

return v1;