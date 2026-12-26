-- ModuleScript: Boundless
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Boundless

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local PlayTween = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local EFP = library.EFP;
local PlayMesh = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;
local QuickWeld = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(u3) -- Line: 34
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), Able (copy), dtwait (copy), QuickWeld (copy), PlayAttachment (copy), TweenService (copy), LifeScale (copy), EFP (copy), Random_new_ret (copy), PlayMesh (copy), PlayTween (copy)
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
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u4 = Char ~= game.Players.LocalPlayer.Character;

    local function GetTorsoCF() -- Line: 63
        -- upvalues: Char (copy)
        local _, v5, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v5, 0);
    end;

    local u6 = false;

    local function _() -- Line: 69
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy)
        if not u6 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u6 = true;

        return false;
    end;

    local u7 = setmetatable({}, u2);
    u7._maid = Maid.new();
    local u8 = nil;
    local u9 = false;

    local function Clean() -- Line: 84
        -- upvalues: u9 (ref), u8 (ref), u7 (copy)
        if not u9 then
            u9 = true;

            if u8 then
                u8:Disconnect();
            end;

            u7._maid:doCleaning();
        end;
    end;

    local u10 = tick();
    local task_delay_ret = task.delay(6, function() -- Line: 102
        -- upvalues: CleanupTable (copy)
        local v11 = {};

        for _, descendant in pairs(script:GetDescendants()) do
            v11[tostring(descendant)] = true;
        end;

        for _, v in pairs(CleanupTable) do
            if typeof(v) ~= "thread" and v11[tostring(v)] then
                v:SetAttribute("DelayDeletion", 2);
            end;
        end;
    end);
    table.insert(CleanupTable, task_delay_ret);
    u8 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 115
        -- upvalues: Bind (copy), u6 (ref), u10 (copy), task_delay_ret (copy), u9 (ref), u8 (ref), u7 (copy)
        if not (Bind and Bind.Parent) then
            u6 = true;

            if tick() - u10 < 8.65 then
                if task_delay_ret then
                    task.cancel(task_delay_ret);
                end;

                if not u9 then
                    u9 = true;

                    if u8 then
                        u8:Disconnect();
                    end;

                    u7._maid:doCleaning();
                end;
            end;

            return u8:Disconnect();
        end;
    end);
    task.delay(10, function() -- Line: 130
        -- upvalues: u8 (ref)
        if u8 then
            return u8:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 136
        -- upvalues: u9 (ref), u8 (ref), u7 (copy)
        if not u9 then
            u9 = true;

            if u8 then
                u8:Disconnect();
            end;

            u7._maid:doCleaning();
        end;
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

    if not u4 then
        u7.Impact = u7._maid:give(script.Impact:Clone());
        u7.Impact.Enabled = true;
        u7.Impact.Parent = game.Players.LocalPlayer.PlayerGui;
        table.insert(CleanupTable, u7.Impact);

        for _, descendant in pairs(u7.Impact:GetDescendants()) do
            if descendant:IsA("ImageLabel") then
                descendant.Size = UDim2.new(0, 1, 0, 1);
                descendant.Visible = true;
                descendant.Position = UDim2.new(0, 0, 0, 0);
                descendant.ImageTransparency = 0;
            end;
        end;
    end;

    local function ImpactFrames() -- Line: 163
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy), Char (copy), u7 (copy)
        local v13;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v13 = false;
        else
            v13 = true;
        end;

        if not v13 then
            return;
        end;

        if Char ~= game.Players.LocalPlayer.Character then
            return;
        end;

        local u14 = nil;
        local u15 = 1;
        local Frames = u7.Impact:WaitForChild("Frames");
        local u16 = nil;
        u16 = shared.loop(function() -- Line: 175
            -- upvalues: Frames (copy), u15 (ref), u6 (ref), RealAnim (ref), Bind (ref), u14 (ref), u16 (ref)
            local v17 = Frames:FindFirstChild((tostring(u15)));

            if v17 then
                local v18;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v18 = false;
                else
                    v18 = true;
                end;

                if v18 then
                    u15 = u15 + 1;
                    v17.Size = UDim2.new(1, 0, 1, 0);

                    if u14 then
                        u14:Destroy();
                    end;

                    u14 = v17;

                    return;
                end;
            end;

            if Frames and Frames.Parent then
                Frames:Destroy();
            end;

            if u14 and u14.Parent then
                u14:Destroy();
            end;

            return u16();
        end, 34);
        task.delay(5, function() -- Line: 198
            -- upvalues: u16 (ref)
            if u16 then
                return u16();
            end;
        end);
    end;

    local function FirstEvent() -- Line: 206
        -- upvalues: u6 (ref), RealAnim (copy), Bind (copy), Char (copy), CleanupTable (copy), QuickFX (ref), script_vfx (ref), u7 (copy), HumanoidRootPart (copy), Able (ref), dtwait (ref), u4 (ref), QuickWeld (ref), PlayAttachment (ref), TweenService (ref), ImpactFrames (copy), LifeScale (ref), EFP (ref), Random_new_ret (ref), PlayMesh (ref), PlayTween (ref), u3 (copy)
        local v19;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v19 = false;
        else
            v19 = true;
        end;

        if not v19 then
            return;
        end;

        local v20 = 11;

        if Char == game.Players.LocalPlayer.Character then
            shared.sfx({
                SoundId = "rbxassetid://134034110275182",
                Volume = 5,
                RollOffMaxDistance = 80,
                Parent = workspace,
                AddTo = CleanupTable,
                TimePosition = RealAnim.TimePosition
            }):Resume();
            shared.sfx({
                SoundId = "rbxassetid://108374874178302",
                Volume = 2.5,
                RollOffMaxDistance = 80,
                Parent = workspace,
                AddTo = CleanupTable,
                TimePosition = RealAnim.TimePosition
            }):Resume();
        else
            shared.sfx({
                SoundId = "rbxassetid://87109430723077",
                Volume = 10,
                RollOffMaxDistance = 80,
                Parent = Char.Torso,
                AddTo = CleanupTable,
                TimePosition = RealAnim.TimePosition + 0.25
            }):Resume();
            v20 = 0;
        end;

        local v21 = QuickFX({
            FX = script_vfx.Rocks,
            Maid = u7._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, v20)
        });
        v21:ScaleTo(0.5);
        table.insert(CleanupTable, v21);
        Able({
            On = true,
            FX = v21
        });
        local v22;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v22 = false;
        else
            v22 = true;
        end;

        if not v22 then
            return;
        end;

        dtwait(0.5);
        local v23;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v23 = false;
        else
            v23 = true;
        end;

        if not v23 then
            return;
        end;

        local u24 = QuickFX({
            FX = script_vfx.Aura,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0),
            Maid = u7._maid
        });

        if u4 then
            Able({
                On = true,
                FX = u24
            });
        end;

        table.insert(CleanupTable, u24);
        task.wait(0.25);
        local v25;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v25 = false;
        else
            v25 = true;
        end;

        if not v25 then
            return;
        end;

        local task_delay_ret2 = task.delay(0.8, function() -- Line: 272
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), QuickWeld (ref), script_vfx (ref), u7 (ref), Char (ref), PlayAttachment (ref), CleanupTable (ref)
            local v26;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v26 = false;
            else
                v26 = true;
            end;

            if not v26 then
                return;
            end;

            local v27 = QuickWeld({
                FX = script_vfx.Head2,
                Maid = u7._maid,
                P = Char.Head
            });
            PlayAttachment(v27);
            table.insert(CleanupTable, v27);
        end);
        table.insert(CleanupTable, task_delay_ret2);
        local u28 = u7._maid:give(Instance.new("ColorCorrectionEffect"));
        game.Debris:AddItem(u28, 5);
        table.insert(CleanupTable, u28);

        if Char == game.Players.LocalPlayer.Character then
            u28.Parent = game.Lighting;
            TweenService:Create(u28, TweenInfo.new(0.5, Enum.EasingStyle.Elastic), {
                Brightness = 0.1,
                Saturation = -1,
                Contrast = 1
            }):Play();
        end;

        local task_delay_ret3 = task.delay(0.4, function() -- Line: 295
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u4 (ref), ImpactFrames (ref)
            local v29;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v29 = false;
            else
                v29 = true;
            end;

            if not v29 or u4 then
                return;
            end;

            ImpactFrames(script.Impact);
        end);
        table.insert(CleanupTable, task_delay_ret3);
        dtwait(0.8);
        local v30;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v30 = false;
        else
            v30 = true;
        end;

        if not v30 then
            return;
        end;

        Able({
            On = false,
            FX = v21
        });
        TweenService:Create(u28, TweenInfo.new(1, Enum.EasingStyle.Elastic), {
            Brightness = -0.156,
            Saturation = 0.781,
            Contrast = 0.625
        }):Play();
        local task_delay_ret4 = task.delay(0.15, function() -- Line: 314
            -- upvalues: dtwait (ref), u6 (ref), RealAnim (ref), Bind (ref), QuickWeld (ref), script_vfx (ref), u7 (ref), HumanoidRootPart (ref), CleanupTable (ref), Able (ref)
            dtwait(0.4);
            local v31;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v31 = false;
            else
                v31 = true;
            end;

            if not v31 then
                return;
            end;

            local v32 = QuickWeld({
                FX = script_vfx.StandWind,
                Maid = u7._maid,
                P = HumanoidRootPart,
                C0 = CFrame.new(0, HumanoidRootPart.Size.Y * 1, 0)
            });
            table.insert(CleanupTable, v32);
            Able({
                On = true,
                FX = v32
            });
            dtwait(1);
            local v33;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v33 = false;
            else
                v33 = true;
            end;

            if not v33 then
                return;
            end;

            Able({
                On = false,
                FX = v32
            });
        end);
        table.insert(CleanupTable, task_delay_ret4);
        local v34;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v34 = false;
        else
            v34 = true;
        end;

        if not v34 then
            return;
        end;

        local Highlight = Instance.new("Highlight");
        table.insert(CleanupTable, Highlight);
        Highlight.FillColor = Color3.fromRGB(255, 255, 255);
        Highlight.FillTransparency = 1;
        Highlight.OutlineTransparency = 1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Parent = Char;
        game.Debris:AddItem(Highlight, 3);
        TweenService:Create(Highlight, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
            FillTransparency = 0
        }):Play();
        LifeScale({
            Scale = 0.5,
            FX = u24
        });
        local u35 = u7._maid:give(Instance.new("NumberValue"));
        u7._maid:giveTask(u35.Changed:Connect(function() -- Line: 366
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u24 (copy), u35 (copy)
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

            u24:ScaleTo(u35.Value);
        end));
        u35.Value = u24:GetScale();
        TweenService:Create(u35, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = 3
        }):Play();
        table.insert(CleanupTable, u35);
        local _ = script_vfx.Pillar.Size.Y;
        local v37 = u7._maid:give(script_vfx.Pillar:Clone());
        v37.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0);
        v37.Size = Vector3.new(v37.Size.X, 0.01, v37.Size.Z);
        v37.Parent = EFP;
        table.insert(CleanupTable, v37);
        local u38 = nil;
        local u39 = nil;
        local v40;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v40 = false;
        else
            v40 = true;
        end;

        if not v40 then
            return;
        end;

        if not u4 then
            local Y = script_vfx.Pillar.Size.Y;
            local u41 = u7._maid:give(script_vfx.Pillar:Clone());
            u41.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0);
            u41.Size = Vector3.new(u41.Size.X, 0.01, u41.Size.Z);
            u41.Parent = EFP;
            table.insert(CleanupTable, u41);
            task.spawn(function() -- Line: 404
                -- upvalues: dtwait (ref), u6 (ref), RealAnim (ref), Bind (ref), u41 (copy), u38 (ref), u39 (ref)
                local v42 = tick();

                while tick() - v42 < 4 do
                    dtwait(0.01);
                    local v43;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v43 = false;
                    else
                        v43 = true;
                    end;

                    if not v43 then
                        break;
                    end;

                    if u41.Parent then
                        for _, child in pairs(u41:GetChildren()) do
                            if child:IsA("Texture") then
                                child.OffsetStudsU = child.OffsetStudsU + 5;
                                child.OffsetStudsV = child.OffsetStudsV + 5;
                            end;
                        end;
                    end;

                    if u38 and u38.Parent then
                        for _, child in pairs(u38:GetChildren()) do
                            if child:IsA("Texture") then
                                child.OffsetStudsU = child.OffsetStudsU + 1;
                                child.OffsetStudsV = child.OffsetStudsV + 1;
                            end;
                        end;
                    end;

                    if u39 and u39.Parent then
                        for _, child in pairs(u39:GetChildren()) do
                            if child:IsA("Texture") then
                                child.OffsetStudsU = child.OffsetStudsU + 1;
                                child.OffsetStudsV = child.OffsetStudsV + 1;
                            end;
                        end;
                    end;

                    if not (u41 and u41.Parent) then
                        break;
                    end;

                    u41.CFrame = u41.CFrame * CFrame.Angles(0, -0.03490658503988659, 0);
                end;
            end);
            local v44;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v44 = false;
            else
                v44 = true;
            end;

            if not v44 then
                return;
            end;

            local Size = u41.Size;
            u41.Size = Vector3.new(0, 0, 0);
            TweenService:Create(u41, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Size = Size + Vector3.new(0, Y, 0),
                CFrame = u41.CFrame * CFrame.new(0, Y / 2, 0)
            }):Play();
            task.delay(0.5, function() -- Line: 459
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u28 (copy), dtwait (ref), u41 (copy), Y (copy), QuickFX (ref), script_vfx (ref), u7 (ref), HumanoidRootPart (ref), CleanupTable (ref), PlayAttachment (ref)
                local v45;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v45 = false;
                else
                    v45 = true;
                end;

                if not v45 then
                    return;
                end;

                TweenService:Create(u28, TweenInfo.new(1, Enum.EasingStyle.Elastic), {
                    Brightness = 0,
                    Saturation = 0,
                    Contrast = 0
                }):Play();
                dtwait(0.6);

                if not (RealAnim and RealAnim.IsPlaying) then
                    return u41:Destroy();
                end;

                for _, child in pairs(u41:GetChildren()) do
                    TweenService:Create(child, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                end;

                TweenService:Create(u41, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Size = Vector3.new(0, Y, 0)
                }):Play();
                game.Debris:AddItem(u41, 1);
                dtwait(0.5);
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

                local v47 = QuickFX({
                    FX = script_vfx.Lightning,
                    Maid = u7._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                });
                table.insert(CleanupTable, v47);
                PlayAttachment(v47);

                for i = 1, 5 do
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

                    dtwait(0.1);
                    PlayAttachment(v47);
                    local _ = i;
                end;
            end);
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

        local v50 = QuickFX({
            FX = script_vfx.Floor,
            Maid = u7._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        Able({
            On = true,
            FX = v50
        });
        table.insert(CleanupTable, v50);
        local u51 = {};

        if not u4 then
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

            for i = 1, 16.5 do
                local v52;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v52 = false;
                else
                    v52 = true;
                end;

                if not v52 then
                    return;
                end;

                local CFrame2 = HumanoidRootPart.CFrame;
                local v53 = game.Workspace:Raycast(CFrame2.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);
                local v54;

                if v53 then
                    local v55 = u7._maid:give(Instance.new("Part"));
                    table.insert(CleanupTable, v55);
                    v55.Material = v53.Instance.Material;
                    v55.Color = v53.Instance.Color;
                    v55.CanCollide = false;
                    v55.Anchored = true;
                    local v56 = CFrame2 * CFrame.new(Random_new_ret:NextNumber(-50, 50), 0, Random_new_ret:NextNumber(-50, 50));
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(0, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(0, 360);
                    v55.CFrame = v56 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local X = v55.Position.X;
                    local v57 = v53.Position.Y - math.max(v55.Size.X, v55.Size.Y, v55.Size.Z);
                    v55.Position = Vector3.new(X, v57, v55.Position.Z);
                    local v58 = Random_new_ret:NextNumber(0.7, 1);
                    local v59 = 2 + math.random();
                    local v60 = 2 + math.random();
                    local v61 = 2 + math.random();
                    v55.Size = Vector3.new(v59, v60, v61);
                    v55.Size = v55.Size * v58;
                    v55.Parent = EFP;
                    script_vfx.RockAura:ScaleTo(v58);
                    v54 = i;

                    for _, child in pairs(script_vfx.RockAura.RockAura:GetChildren()) do
                        local v62 = child:Clone();
                        table.insert(CleanupTable, v62);
                        v62.Parent = v55;
                        v62.Enabled = true;
                        u7._maid:give(v62);
                    end;

                    game.Debris:AddItem(v55, 2.5);
                    local PointLight = Instance.new("PointLight");
                    table.insert(CleanupTable, PointLight);
                    PointLight.Parent = v55;
                    PointLight.Brightness = 8;
                    PointLight.Color = Color3.new(0.54902, 0.32549, 1);
                    PointLight.Range = 10;
                    table.insert(u51, v55);
                    local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(3, 4), Enum.EasingStyle.Exponential);
                    local v63 = {};
                    local CFrame_new = CFrame.new;
                    local Position = v55.Position;
                    local v64 = Random_new_ret:NextNumber(10, 35);
                    local v65 = CFrame_new(Position + Vector3.new(0, v64, 0));
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret4 = math.random(0, 360);
                    local math_rad_ret3 = math.rad(math_random_ret4);
                    local math_random_ret5 = math.random(0, 360);
                    local math_rad_ret4 = math.rad(math_random_ret5);
                    local math_random_ret6 = math.random(0, 360);
                    v63.CFrame = v65 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                    TweenService:Create(v55, TweenInfo_new_ret, v63):Play();
                else
                    v54 = i;
                end;
            end;
        end;

        local u66 = QuickFX({
            FX = script_vfx.BeamBack,
            Maid = u7._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 40, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
        });
        u66:ScaleTo(5);
        table.insert(CleanupTable, u66);

        for _, descendant in pairs(u66:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.TextureSpeed = descendant.TextureSpeed * 2;
                descendant.Brightness = descendant.Brightness + 5;
            end;
        end;

        local u67 = {};
        local v68;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v68 = false;
        else
            v68 = true;
        end;

        if not v68 then
            return;
        end;

        if not u4 then
            u39 = u7._maid:give(script_vfx.RoomFloor:Clone());
            table.insert(CleanupTable, u39);
            u39.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.6, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
            u39.Size = u39.Size * 3;

            if Char == game.Players.LocalPlayer.Character then
                u39.Parent = EFP;
            end;

            game.Debris:AddItem(u39, 5);
            TweenService:Create(u39, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                Size = u39.Size * 3
            }):Play();
        end;

        task.delay(1.6, function() -- Line: 588
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u4 (ref), u38 (ref), u7 (ref), script_vfx (ref), HumanoidRootPart (ref), CleanupTable (ref), Char (ref), EFP (ref), TweenService (ref), dtwait (ref), u39 (ref), Random_new_ret (ref), PlayMesh (ref), u67 (copy), QuickFX (ref), LifeScale (ref)
            local v69;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v69 = false;
            else
                v69 = true;
            end;

            if not v69 then
                return;
            end;

            if not u4 then
                u38 = u7._maid:give(script_vfx.RoomReal:Clone());
                u38.CFrame = HumanoidRootPart.CFrame;
                table.insert(CleanupTable, u38);

                if Char == game.Players.LocalPlayer.Character then
                    u38.Parent = EFP;
                end;

                game.Debris:AddItem(u38, 5);
                TweenService:Create(u38, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                    Size = u38.Size * 2
                }):Play();
            end;

            dtwait(0.2);
            local v70;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v70 = false;
            else
                v70 = true;
            end;

            if not v70 then
                return;
            end;

            if not u4 then
                for _, child in pairs(u38:GetChildren()) do
                    if child:IsA("Texture") then
                        TweenService:Create(child, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                TweenService:Create(u38, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                    Transparency = 1
                }):Play();

                for _, child in pairs(u39:GetChildren()) do
                    if child:IsA("Texture") then
                        TweenService:Create(child, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                TweenService:Create(u39, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                    Transparency = 1
                }):Play();
            end;

            task.spawn(function() -- Line: 630
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), script_vfx (ref), CleanupTable (ref), Random_new_ret (ref), PlayMesh (ref), HumanoidRootPart (ref), u67 (ref), dtwait (ref)
                local v71 = tick();
                local v72 = 0;

                while tick() - v71 < 0.5 do
                    v72 = v72 + 1;
                    local v73;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v73 = false;
                    else
                        v73 = true;
                    end;

                    if not v73 then
                        return;
                    end;

                    local v74 = script_vfx.UpTime:Clone();
                    table.insert(CleanupTable, v74);
                    v74:ScaleTo(Random_new_ret:NextNumber(1, 1.3) + v72 * 0.05);
                    local v75 = Random_new_ret:NextNumber(0.4, 0.7);
                    local v76 = {
                        Model = v74
                    };
                    local v77 = HumanoidRootPart.CFrame * CFrame.new(0, 53 * v74:GetScale(), 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v76.Anchor = v77 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                    v76.Info = TweenInfo.new(v75, Enum.EasingStyle.Quad);
                    PlayMesh(v76);
                    table.insert(u67, v74.Start);

                    for _, v in pairs(u67) do
                        for _, child in pairs(v:GetChildren()) do
                            if child:IsA("Texture") then
                                child.OffsetStudsU = child.OffsetStudsU + 2;
                                child.OffsetStudsV = child.OffsetStudsV + 2;
                            end;
                        end;
                    end;

                    dtwait(0.05);
                end;
            end);
            dtwait(0.1);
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

            dtwait(0.2);
            LifeScale({
                Scale = 3,
                FX = QuickFX({
                    FX = script_vfx.Up,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 2, 0),
                    Maid = u7._maid
                })
            });
        end);
        task.delay(0.8, function() -- Line: 673
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), QuickFX (ref), script_vfx (ref), u7 (ref), HumanoidRootPart (ref), Able (ref), dtwait (ref), u66 (copy), PlayTween (ref)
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

            local v80 = QuickFX({
                FX = script_vfx.Scribble,
                Maid = u7._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            Able({
                On = true,
                FX = v80
            });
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

            dtwait(1.5);
            local v82;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v82 = false;
            else
                v82 = true;
            end;

            if not v82 then
                return;
            end;

            Able({
                On = false,
                FX = v80
            });
            local v83;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v83 = false;
            else
                v83 = true;
            end;

            if not v83 then
                return;
            end;

            dtwait(0.7);
            local v84;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v84 = false;
            else
                v84 = true;
            end;

            if not v84 then
                return;
            end;

            for _, descendant in pairs(u66:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                elseif descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        Time = 0.15,
                        EasingStyle = "Sine",
                        Goal = {
                            Width0 = 0,
                            Width1 = 0
                        }
                    });
                    game.Debris:AddItem(descendant, 0.15);
                end;
            end;
        end);
        dtwait(2);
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

        Able({
            On = false,
            FX = v50
        });
        TweenService:Create(Highlight, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();

        if not u4 then
            for _, v in pairs(u51) do
                table.insert(CleanupTable, v);
                local v86 = v;

                for _, child in pairs(v:GetChildren()) do
                    child.Enabled = false;
                end;

                local v87 = Random_new_ret:NextNumber(0.3, 0.7);
                TweenService:Create(v86, TweenInfo.new(v87, Enum.EasingStyle.Sine), {
                    Size = Vector3.new(0, 0, 0)
                }):Play();
                game.Debris:AddItem(v86, v87);
            end;
        end;

        local v88 = {};

        if not u4 then
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

            for i = 1, 25 do
                local v89;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v89 = false;
                else
                    v89 = true;
                end;

                if not v89 then
                    return;
                end;

                local v90 = HumanoidRootPart.CFrame * CFrame.new(0, 0, 10);
                local v91 = game.Workspace:Raycast(v90.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);
                local v92;

                if v91 then
                    local Part = Instance.new("Part");
                    game:GetService("Debris"):AddItem(Part, 5);
                    table.insert(CleanupTable, Part);
                    Part.Material = v91.Instance.Material;
                    Part.Color = v91.Instance.Color;
                    Part.CanCollide = false;
                    Part.Anchored = true;
                    local v93 = v90 * CFrame.new(Random_new_ret:NextNumber(-10, 10), 0, Random_new_ret:NextNumber(-10, 10));
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(0, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(0, 360);
                    Part.CFrame = v93 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local X = Part.Position.X;
                    local v94 = v91.Position.Y - math.max(Part.Size.X, Part.Size.Y, Part.Size.Z);
                    Part.Position = Vector3.new(X, v94, Part.Position.Z);
                    local v95 = Random_new_ret:NextNumber(0.2, 0.4);
                    local v96 = 2 + math.random();
                    local v97 = 2 + math.random();
                    local v98 = 2 + math.random();
                    Part.Size = Vector3.new(v96, v97, v98);
                    Part.Size = Part.Size * v95;
                    Part.Parent = EFP;
                    script_vfx.RockAura:ScaleTo(v95);
                    v92 = i;

                    for _, child in pairs(script_vfx.RockAura.RockAura:GetChildren()) do
                        local v99 = child:Clone();
                        v99.Parent = Part;
                        v99.Enabled = true;
                    end;

                    table.insert(v88, Part);
                    local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(3, 4), Enum.EasingStyle.Exponential);
                    local v100 = {};
                    local CFrame_new = CFrame.new;
                    local Position = Part.Position;
                    local v101 = Random_new_ret:NextNumber(10, 35);
                    local v102 = CFrame_new(Position + Vector3.new(0, v101, 0));
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret4 = math.random(0, 360);
                    local math_rad_ret3 = math.rad(math_random_ret4);
                    local math_random_ret5 = math.random(0, 360);
                    local math_rad_ret4 = math.rad(math_random_ret5);
                    local math_random_ret6 = math.random(0, 360);
                    v100.CFrame = v102 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                    TweenService:Create(Part, TweenInfo_new_ret, v100):Play();
                else
                    v92 = i;
                end;
            end;
        end;

        dtwait(0.4);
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

        local v104 = QuickFX({
            FX = script_vfx.explosion,
            Maid = u7._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        table.insert(CleanupTable, v104);
        v104:ScaleTo(1.5);
        PlayAttachment(v104);
        local Callback = u3.Callback;
        task.delay(2, function() -- Line: 792
            -- upvalues: u51 (copy), TweenService (ref)
            for _, v in pairs(u51) do
                local v105 = v;

                for _, child in pairs(v:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                TweenService:Create(v105, TweenInfo.new(0, Enum.EasingStyle.Exponential), {
                    CFrame = v105.CFrame
                }):Play();
                v105.Anchored = false;
            end;
        end);

        if Callback then
            local _ = Callback[1];
        end;

        Able({
            On = false,
            FX = u24
        });
        LifeScale({
            Scale = 3,
            FX = u24
        });
        dtwait(0.3);
        local v106;

        if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u6 = true;
            v106 = false;
        else
            v106 = true;
        end;

        if not v106 then
            return;
        end;

        dtwait(1);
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

        if not u4 then
            for _, v in pairs(v88) do
                local v108 = v;

                for _, child in pairs(v:GetChildren()) do
                    child.Enabled = false;
                end;

                local v109 = Random_new_ret:NextNumber(0.3, 0.7);
                TweenService:Create(v108, TweenInfo.new(v109, Enum.EasingStyle.Sine), {
                    Size = Vector3.new(0, 0, 0)
                }):Play();
                game.Debris:AddItem(v108, v109);
            end;
        end;
    end;

    local function Outside() -- Line: 847
        -- upvalues: dtwait (ref), u6 (ref), RealAnim (copy), Bind (copy), QuickFX (ref), script_vfx (ref), u7 (copy), HumanoidRootPart (copy), CleanupTable (copy), LifeScale (ref), PlayAttachment (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), PlayTween (ref), Able (ref), PlayMesh (ref)
        dtwait(1.7);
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

        local v111 = QuickFX({
            FX = script_vfx.explosion,
            Maid = u7._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        table.insert(CleanupTable, v111);
        LifeScale({
            Scale = 3,
            FX = v111
        });
        v111:ScaleTo(2);
        PlayAttachment(v111);
        local u112 = {};
        local u113 = tick();
        local u114 = 0;
        local CFrame2 = HumanoidRootPart.CFrame;
        task.spawn(function() -- Line: 865, Name: Rocks
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), HumanoidRootPart (ref), u7 (ref), Random_new_ret (ref), CleanupTable (ref), CFrame2 (copy), EFP (ref), TweenService (ref), script_vfx (ref), PlayTween (ref)
            local v115 = {};

            for i = 1, 20 do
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

                local v117;

                if shared.OnScreen(HumanoidRootPart.Position) then
                    local u118 = u7._maid:give(Instance.new("NumberValue"));
                    local v119 = u7._maid:give(Instance.new("NumberValue"));
                    local u120 = u7._maid:give(Instance.new("NumberValue"));
                    local v121 = Random_new_ret:NextNumber(0, 360);
                    local Part = Instance.new("Part");
                    table.insert(CleanupTable, Part);
                    local Random_new_ret2 = Random.new();
                    local v122 = Random_new_ret2:NextNumber(5, 6.75);
                    local v123 = Random_new_ret2:NextNumber(1.25, 1.8);
                    Part.Size = Vector3.new(v122, v123, Random_new_ret2:NextNumber(6.75, 7.75));
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    local v124 = Random_new_ret:NextNumber(0.7, 1.4);
                    Part.CFrame = CFrame2;
                    Part.Material = Enum.Material.Concrete;
                    local v125 = Random_new_ret:NextNumber(1.2, 2);
                    local v126 = Part.Size * v125;
                    Part.Size = Vector3.new(0, 0, 0);
                    v115[Part] = {
                        Dist = u118,
                        Height = v119,
                        StartRot = CFrame.Angles(math.random(0, 360), math.random(0, 360), math.random(0, 360)),
                        Spin = u120,
                        Rot = v121,
                        Size = v126,
                        amplitude = Random_new_ret:NextNumber(0.7, 1.3),
                        frequency = Random_new_ret:NextNumber(0.5, 1.5),
                        RotScale = v124
                    };
                    u118.Value = Random_new_ret:NextNumber(3, 6);
                    Part.Parent = EFP;
                    TweenService:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.2), Enum.EasingStyle.Sine), {
                        Size = v126 * 0.9
                    }):Play();
                    TweenService:Create(u120, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Value = Random_new_ret:NextNumber(0.03, 0.05)
                    }):Play();
                    TweenService:Create(u118, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                        Value = Random_new_ret:NextNumber(10, 35)
                    }):Play();
                    v119.Value = Random_new_ret:NextNumber(-20, -10);
                    TweenService:Create(v119, TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.4), Enum.EasingStyle.Quad), {
                        Value = Random_new_ret:NextNumber(2, 38)
                    }):Play();
                    task.delay(0.8, function() -- Line: 906
                        -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u120 (copy), Random_new_ret (ref), u118 (copy)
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

                        TweenService:Create(u120, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            Value = Random_new_ret:NextNumber(0.1, 0.2)
                        }):Play();
                        TweenService:Create(u118, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                            Value = Random_new_ret:NextNumber(30, 70)
                        }):Play();
                    end);
                    local v128 = script_vfx.RockAura:Clone();
                    table.insert(CleanupTable, v128);
                    v128:ScaleTo(v128:GetScale() * v125 * 3);
                    v117 = i;

                    for _, child in pairs(v128.RockAura:GetChildren()) do
                        child.Parent = Part;

                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                        end;

                        u7._maid:give(child);
                    end;

                    v128:Destroy();
                    local v129;

                    if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u6 = true;
                        v129 = false;
                    else
                        v129 = true;
                    end;

                    if not v129 then
                        return;
                    end;
                else
                    v117 = i;
                end;
            end;

            local v130 = tick();
            local v131 = 0;

            while v115 and tick() - v130 < 4 do
                local v132;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v132 = false;
                else
                    v132 = true;
                end;

                if not v132 then
                    return;
                end;

                if shared.OnScreen(HumanoidRootPart.Position) then
                    for i, v in pairs(v115) do
                        v131 = v131 + v.Spin.Value;
                        i.CFrame = CFrame2 * CFrame.Angles(0, -math.rad((v131 + v.Rot) * v.RotScale), 0) * CFrame.new(0, v.Height.Value, v.Dist.Value) * v.StartRot * CFrame.Angles(math.rad(v131), 0, 0);

                        if tick() - v130 > 2.6 and not v.Finished then
                            v115[i].Finished = true;
                            TweenService:Create(i, TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.2), Enum.EasingStyle.Sine), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();

                            for _, descendant in pairs(i:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                elseif descendant:IsA("Trail") then
                                    PlayTween(descendant, {
                                        Time = 0.3,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                end;
                            end;
                        elseif tick() - v130 < 2.6 and tick() - v130 > 2 then
                            local Size = v.Size;
                            local amplitude = v.amplitude;
                            local v133 = 6.283185307179586 * v.frequency * tick();
                            i.Size = Size * (amplitude * math.sin(v133));
                            local math_max_ret = math.max(i.Size.X, i.Size.Y, i.Size.Z);

                            if math_max_ret < 2 and not v115[i].Off then
                                v115[i].Off = true;

                                for _, descendant in pairs(i:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    elseif descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.3,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                    end;
                                end;
                            elseif math_max_ret > 2 and v115[i].Off then
                                for _, descendant in pairs(i:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    elseif descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.3,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                game:GetService("RunService").Heartbeat:Wait();
            end;
        end);
        local u134 = nil;
        task.delay(0.5, function() -- Line: 1003
            -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u134 (ref), QuickFX (ref), script_vfx (ref), u7 (ref), HumanoidRootPart (ref), CleanupTable (ref), Able (ref), LifeScale (ref), dtwait (ref)
            local v135;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v135 = false;
            else
                v135 = true;
            end;

            if not v135 then
                return;
            end;

            u134 = QuickFX({
                FX = script_vfx.Scribble,
                Maid = u7._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            table.insert(CleanupTable, u134);
            Able({
                On = true,
                FX = u134
            });
            LifeScale({
                Scale = 0.7,
                FX = u134
            });
            dtwait(1.5);
            Able({
                On = false,
                FX = u134
            });
        end);
        task.spawn(function() -- Line: 1023
            -- upvalues: u113 (copy), u114 (ref), u6 (ref), RealAnim (ref), Bind (ref), HumanoidRootPart (ref), script_vfx (ref), Random_new_ret (ref), PlayMesh (ref), u112 (copy), TweenService (ref), u134 (ref), dtwait (ref), u7 (ref), CleanupTable (ref), EFP (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref)
            while tick() - u113 < 2.5 do
                u114 = u114 + 1;
                local v136;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v136 = false;
                else
                    v136 = true;
                end;

                if not v136 then
                    return;
                end;

                if shared.OnScreen(HumanoidRootPart.Position) then
                    if tick() - u113 < 1.7 then
                        local u137 = script_vfx.UpTime4:Clone();
                        u137:ScaleTo(Random_new_ret:NextNumber(1, 1.3) * 0.1 + u114 * 0.02);
                        local u138 = Random_new_ret:NextNumber(0.1, 0.3) + u114 * 0.015;
                        local v139 = {
                            Model = u137
                        };
                        local v140 = HumanoidRootPart.CFrame * CFrame.new(0, 23 * u137:GetScale(), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v139.Anchor = v140 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                        v139.Info = TweenInfo.new(u138, Enum.EasingStyle.Quad);
                        PlayMesh(v139);
                        table.insert(u112, u137.Start);
                        task.delay(u138 / 2, function() -- Line: 1041
                            -- upvalues: u137 (copy), TweenService (ref), u138 (copy)
                            for _, child in pairs(u137.Start:GetChildren()) do
                                TweenService:Create(child, TweenInfo.new(u138 / 2, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end);

                        if u134 then
                            u134:ScaleTo(Random_new_ret:NextNumber(2, 3.5));
                        end;
                    end;

                    for _, v in pairs(u112) do
                        for _, child in pairs(v:GetChildren()) do
                            if child:IsA("Texture") then
                                child.OffsetStudsU = child.OffsetStudsU + 1;
                                child.OffsetStudsV = child.OffsetStudsV + 1;
                            end;
                        end;
                    end;
                end;

                dtwait(0.05);
            end;

            local v141;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v141 = false;
            else
                v141 = true;
            end;

            if not v141 then
                return;
            end;

            local u142 = u7._maid:give(script_vfx.Bubble:Clone());
            table.insert(CleanupTable, u142);
            u142:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0));

            for _, child in pairs(u142:GetChildren()) do
                child.Size = child.Size * 0.1;
            end;

            u142.Parent = EFP;

            for _, child in pairs(u142:GetChildren()) do
                local v143;

                if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u6 = true;
                    v143 = false;
                else
                    v143 = true;
                end;

                if not v143 then
                    return;
                end;

                TweenService:Create(child, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                    Size = child.Size * 13
                }):Play();
            end;

            task.delay(0.06, function() -- Line: 1092
                -- upvalues: u6 (ref), RealAnim (ref), Bind (ref), u142 (copy), TweenService (ref)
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

                for _, child in pairs(u142:GetChildren()) do
                    local Vector3_new_ret = Vector3.new(child.Size.X * 0.01, child.Size.Y * 2, child.Size.Z * 0.01);
                    TweenService:Create(child, TweenInfo.new(0.08, Enum.EasingStyle.Sine), {
                        Size = Vector3_new_ret
                    }):Play();
                    game.Debris:AddItem(child, 0.08);
                end;
            end);
            local v145;

            if u6 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u6 = true;
                v145 = false;
            else
                v145 = true;
            end;

            if not (v145 and shared.OnScreen(HumanoidRootPart.Position)) then
                return;
            end;

            local v146 = QuickFX({
                FX = script_vfx.EndSmoke,
                Maid = u7._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            table.insert(CleanupTable, v146);
            v146:ScaleTo(2);
            LifeScale({
                Scale = 2,
                FX = v146
            });
            PlayAttachment(v146);
        end);
    end;

    if u4 then
        task.spawn(Outside);
    end;

    task.spawn(FirstEvent);
    wait(12);

    if not u9 then
        u9 = true;

        if u8 then
            u8:Disconnect();
        end;

        u7._maid:doCleaning();
    end;
end;

return v1;