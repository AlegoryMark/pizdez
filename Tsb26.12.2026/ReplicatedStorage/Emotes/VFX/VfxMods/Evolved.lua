-- ModuleScript: Evolved
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Evolved

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local EFP = library.EFP;
local PlayMesh = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local RaiseZIndex = library.RaiseZIndex;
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

function v1.FirstEvent(p3) -- Line: 35
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), QuickFX (copy), PlayAttachment (copy), dtwait (copy), TweenService (copy), LifeScale (copy), PlayMesh (copy), QuickWeld (copy), RaiseZIndex (copy), EFP (copy), Random_new_ret (copy), Able (copy)
    local Char = p3.Char;
    local _ = Char.Humanoid;
    local PrimaryPart = Char.PrimaryPart;
    shared.NerfVfx({
        Script = script,
        Char = Char
    });

    local function GetTorsoCF() -- Line: 47
        -- upvalues: Char (copy)
        local _, v4, _ = Char.HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Char.Torso.Position) * CFrame.Angles(0, v4, 0);
    end;

    local u5 = setmetatable({}, u2);
    u5._maid = Maid.new();
    local CleanupTable = p3.CleanupTable;
    local RealAnim = p3.RealAnim;
    local Bind = p3.Bind;
    local u6 = false;

    local function Clean() -- Line: 63
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end;

    local u7 = nil;
    local u8 = false;

    local function _() -- Line: 74
        -- upvalues: u8 (ref), RealAnim (copy), Bind (copy)
        if not u8 and (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            return true;
        end;

        u8 = true;

        return false;
    end;

    tick();
    u7 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 101
        -- upvalues: Bind (copy), u8 (ref), u6 (ref), u5 (copy), u7 (ref)
        if not (Bind and Bind.Parent) then
            u8 = true;
            workspace.Camera:SetAttribute("paused", false);

            if not u6 then
                u6 = true;
                u5._maid:doCleaning();
            end;

            return u7:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 110
        -- upvalues: u7 (ref)
        if u7 then
            return u7:Disconnect();
        end;
    end);
    task.delay(15, function() -- Line: 116
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end);
    spawn(function() -- Line: 120
        -- upvalues: script_vfx (ref), Char (copy)
        if not workspace:GetAttribute("ezdivine") then
            workspace:SetAttribute("ezdivine", true);
            local v9 = {};

            for _, descendant in pairs(script_vfx:GetDescendants()) do
                if descendant:IsA("ModuleScript") then
                    local v10 = require(descendant);

                    for _, v in pairs(v10) do
                        table.insert(v9, v);
                    end;
                end;
            end;

            local Part = Instance.new("Part");
            Part.Name = "DecalPart";
            Part.Anchored = true;
            Part.Transparency = 0.5;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -8, 0);
            Part.Parent = Char;
            game.Debris:AddItem(Part, 15);

            for _, v in pairs(v9) do
                local Decal = Instance.new("Decal");
                Decal.Parent = Part;
                Decal.Texture = v;
                task.wait(0.0065);
            end;
        end;
    end);
    local u11 = script_vfx.Cubes:Clone();
    table.insert(CleanupTable, u11);
    u11.Parent = workspace.Thrown;
    game.Debris:AddItem(u11, 10);
    table.insert(CleanupTable, u11);
    u11.AnimationController:LoadAnimation(script.Cubes):Play();
    local Weld = Instance.new("Weld");
    Weld.Part0 = PrimaryPart;
    Weld.Part1 = u11.PrimaryPart;
    Weld.Parent = u11;
    Weld.C0 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1);
    task.spawn(function() -- Line: 176, Name: FirstEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u5 (copy), PrimaryPart (copy), CleanupTable (copy), PlayAttachment (ref), dtwait (ref), u8 (ref), RealAnim (copy), Bind (copy), TweenService (ref), Char (copy)
        local v12 = QuickFX({
            FX = script_vfx.GroundSmoke,
            Maid = u5._maid,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
        });
        table.insert(CleanupTable, v12);
        PlayAttachment(v12);
        dtwait(0.5);
        local v13;

        if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
            u8 = true;
            v13 = false;
        else
            v13 = true;
        end;

        if not v13 then
            return;
        end;

        task.delay(0.3, function() -- Line: 189
            -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), CleanupTable (ref), TweenService (ref), PlayAttachment (ref), Char (ref), dtwait (ref)
            local v14;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v14 = false;
            else
                v14 = true;
            end;

            if not v14 then
                return;
            end;

            local v15 = QuickFX({
                FX = script_vfx.DarkSphere,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
            });
            table.insert(CleanupTable, v15);
            TweenService:Create(v15, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                Transparency = 1
            }):Play();
            local v16 = QuickFX({
                FX = script_vfx.justSmoke2,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
            });
            table.insert(CleanupTable, v16);
            PlayAttachment(v16);
            local v17 = u5._maid:give(Instance.new("Highlight"));
            table.insert(CleanupTable, v17);
            v17.OutlineTransparency = 1;
            v17.DepthMode = Enum.HighlightDepthMode.Occluded;
            v17.FillTransparency = 0;
            v17.FillColor = Color3.new(1, 1, 1);
            v17.Parent = Char;
            TweenService:Create(v17, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                FillTransparency = 1
            }):Play();
            game.Debris:AddItem(v17, 1);
            local v18 = QuickFX({
                FX = script_vfx.Crack,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.52, 0),
                Maid = u5._maid
            });
            table.insert(CleanupTable, v18);
            v18:ScaleTo(0.25);

            for _, child in pairs(v18:GetChildren()) do
                local Decal = child:FindFirstChild("Decal");
                table.insert(CleanupTable, Decal);

                if Decal then
                    Decal.Transparency = 0;
                    TweenService:Create(Decal, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Color3 = Color3.fromRGB(0, 0, 0)
                    }):Play();
                end;
            end;

            dtwait(3);
            local v19;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v19 = false;
            else
                v19 = true;
            end;

            if not v19 then
                return;
            end;

            for _, child in pairs(v18:GetChildren()) do
                local Decal = child:FindFirstChild("Decal");

                if Decal then
                    TweenService:Create(Decal, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                end;
            end;
        end);
    end);
    local u20 = nil;

    for i, v in pairs({
        [1.9] = function() -- Line: 270
            -- upvalues: u8 (ref), RealAnim (copy), Bind (copy), QuickFX (ref), script_vfx (ref), u5 (copy), PrimaryPart (copy), CleanupTable (copy), LifeScale (ref), PlayAttachment (ref), dtwait (ref), PlayMesh (ref)
            task.delay(0.1, function() -- Line: 272
                -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), CleanupTable (ref), LifeScale (ref), PlayAttachment (ref)
                local v21;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v21 = false;
                else
                    v21 = true;
                end;

                if not v21 then
                    return;
                end;

                local v22 = QuickFX({
                    FX = script_vfx.uhm,
                    Maid = u5._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0) * CFrame.Angles(0, 0, 0)
                });
                table.insert(CleanupTable, v22);
                LifeScale({
                    Scale = 2,
                    FX = v22
                });
                PlayAttachment(v22);
                local v23 = QuickFX({
                    FX = script_vfx.SmokePlumeV2,
                    Maid = u5._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0) * CFrame.Angles(0, 0, 0)
                });
                table.insert(CleanupTable, v23);
                v23:ScaleTo(0.4);
                LifeScale({
                    Scale = 0.5,
                    FX = v23
                });
                PlayAttachment(v23);
            end);
            dtwait(0.2);
            local v24;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v24 = false;
            else
                v24 = true;
            end;

            if not v24 then
                return;
            end;

            PlayMesh({
                Model = script_vfx.Wind:Clone(),
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -1.9, 0),
                Info = TweenInfo.new(1.8, Enum.EasingStyle.Quint)
            });
            local v25 = script_vfx.Wind:Clone();
            table.insert(CleanupTable, v25);
            v25.Start.Transparency = 0;
            v25:ScaleTo(1.4);
            PlayMesh({
                Model = v25,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -1.9, 0),
                Info = TweenInfo.new(0.5, Enum.EasingStyle.Quint)
            });
            local v26 = script_vfx.Hmm2:Clone();
            table.insert(CleanupTable, v26);
            v26.Start.Transparency = 0;
            v26:ScaleTo(1.4);
            PlayMesh({
                T = 0.9,
                Model = v26,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                Info = TweenInfo.new(3.5, Enum.EasingStyle.Sine)
            });
        end,

        [3.1] = function() -- Line: 311
            -- upvalues: u11 (copy), u8 (ref), RealAnim (copy), Bind (copy), QuickWeld (ref), script_vfx (ref), u5 (copy), CleanupTable (copy), TweenService (ref), RaiseZIndex (ref), QuickFX (ref), Char (copy), LifeScale (ref), PlayAttachment (ref), dtwait (ref)
            local v27 = {};

            for _, child in pairs(u11.Parts:GetChildren()) do
                local v28;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v28 = false;
                else
                    v28 = true;
                end;

                if not v28 then
                    return;
                end;

                child.Transparency = 1;
                local v29 = QuickWeld({
                    FX = script_vfx.MUIBall,
                    Maid = u5._maid,
                    P = child
                });
                table.insert(CleanupTable, v29);
                TweenService:Create(v29.PrimaryPart, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                    Size = Vector3.new(1.5, 1.5, 1.5)
                }):Play();
                RaiseZIndex({
                    Count = 2,
                    FX = v29
                });
                game.Debris:AddItem(v29, 3);
                table.insert(v27, v29.PrimaryPart);
            end;

            local v30 = QuickFX({
                FX = script_vfx.YesPls2,
                Maid = u5._maid,
                Anchor = Char.Torso.CFrame
            });
            table.insert(CleanupTable, v30);
            v30:ScaleTo(0.7);
            LifeScale({
                Scale = 0.6,
                FX = v30
            });
            PlayAttachment(v30);
            local v31;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v31 = false;
            else
                v31 = true;
            end;

            if not v31 then
                return;
            end;

            dtwait(0.95);
            local v32;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v32 = false;
            else
                v32 = true;
            end;

            if not v32 then
                return;
            end;

            local v33 = QuickFX({
                FX = script_vfx.YesPls,
                Maid = u5._maid,
                Anchor = v27[1].CFrame
            });
            table.insert(CleanupTable, v33);
            v33:ScaleTo(0.7);
            LifeScale({
                Scale = 0.6,
                FX = v33
            });
            PlayAttachment(v33);

            for _, v in pairs(v27) do
                v.Size = Vector3.new(2.5, 2.5, 2.5);
            end;

            local v34;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v34 = false;
            else
                v34 = true;
            end;

            if not v34 then
                return;
            end;

            dtwait(0.5);
            local v35;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v35 = false;
            else
                v35 = true;
            end;

            if not v35 then
                return;
            end;

            for _, v in pairs(v27) do
                v:Destroy();
            end;
        end,

        [4.38] = function() -- Line: 363
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (copy), PrimaryPart (copy), CleanupTable (copy), LifeScale (ref), PlayAttachment (ref), u8 (ref), RealAnim (copy), Bind (copy), Char (copy), EFP (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref), PlayMesh (ref)
            local v36 = QuickFX({
                FX = script_vfx.ExplosionNew,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, 0)
            });
            table.insert(CleanupTable, v36);
            v36:ScaleTo(1.5);
            LifeScale({
                Scale = 0.2,
                FX = v36
            });
            PlayAttachment(v36);
            local v37;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v37 = false;
            else
                v37 = true;
            end;

            if not v37 then
                return;
            end;

            task.delay(0.1, function() -- Line: 372
                -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), u5 (ref), script_vfx (ref), CleanupTable (ref), PrimaryPart (ref), Char (ref), EFP (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                local v38;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v38 = false;
                else
                    v38 = true;
                end;

                if not v38 then
                    return;
                end;

                for i = 1, 23 do
                    local u39 = u5._maid:give(script_vfx.Ball:Clone());
                    table.insert(CleanupTable, u39);
                    local v40 = PrimaryPart.CFrame * CFrame.new(math.random(-25, 25), math.random(0, 15), math.random(-25, 25));
                    u39.CFrame = Char.Torso.CFrame;
                    u39.Parent = EFP;
                    local u41 = Random_new_ret:NextNumber(0.4, 0.8) * 0.9;
                    TweenService:Create(u39, TweenInfo.new(u41 * 1.2, Enum.EasingStyle.Quad), {
                        Size = u39.Size * Random_new_ret:NextNumber(1.1, 1.5),
                        CFrame = v40
                    }):Play();
                    task.delay(u41 * 1.2, function() -- Line: 386
                        -- upvalues: TweenService (ref), u39 (copy), u41 (copy), Char (ref), dtwait (ref)
                        TweenService:Create(u39, TweenInfo.new(u41, Enum.EasingStyle.Back), {
                            CFrame = Char.Torso.CFrame
                        }):Play();
                        dtwait(u41 * 0.6);
                        u39:Destroy();
                    end);
                    game.Debris:AddItem(u39, 2);
                    local _ = i;
                end;
            end);
            local v42;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v42 = false;
            else
                v42 = true;
            end;

            if not v42 then
                return;
            end;

            local v43 = script_vfx.UpTime2:Clone();
            table.insert(CleanupTable, v43);
            v43.Start.Transparency = 0;
            v43:ScaleTo(1.4);
            PlayMesh({
                T = 0,
                EndT = 0,
                Model = v43,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, 72, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
            });
            local v44;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v44 = false;
            else
                v44 = true;
            end;

            if not v44 then
                return;
            end;

            local v45 = script_vfx.ForwardWave4:Clone();
            table.insert(CleanupTable, v45);
            v45.Start.Transparency = 0;
            v45:ScaleTo(1.4);
            PlayMesh({
                T = 0,
                EndT = 0,
                Model = v45,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
            });
            local v46 = QuickFX({
                FX = script_vfx.BigAura,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 0)
            });
            table.insert(CleanupTable, v46);
            v46:ScaleTo(0.9);
            PlayAttachment(v46);
            local v47;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v47 = false;
            else
                v47 = true;
            end;

            if not v47 then
                return;
            end;

            local v48 = u5._maid:give(Instance.new("Highlight"));
            table.insert(CleanupTable, v48);
            v48.OutlineTransparency = 1;
            v48.DepthMode = Enum.HighlightDepthMode.Occluded;
            v48.FillTransparency = 0;
            v48.FillColor = Color3.new(1, 1, 1);
            v48.Parent = Char;
            TweenService:Create(v48, TweenInfo.new(1.7, Enum.EasingStyle.Sine), {
                FillTransparency = 1
            }):Play();
            game.Debris:AddItem(v48, 4);
        end,

        [5.23] = function() -- Line: 435
            -- upvalues: Char (copy), u8 (ref), RealAnim (copy), Bind (copy), u5 (copy), script_vfx (ref), CleanupTable (copy), EFP (ref), TweenService (ref), dtwait (ref), PlayMesh (ref), PrimaryPart (copy), Random_new_ret (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), Able (ref)
            task.spawn(function() -- Line: 436
                -- upvalues: Char (ref), u8 (ref), RealAnim (ref), Bind (ref), u5 (ref), script_vfx (ref), CleanupTable (ref), EFP (ref), TweenService (ref), dtwait (ref)
                if Char ~= game.Players.LocalPlayer.Character then
                    return;
                end;

                for i = 1, 6 do
                    local v49;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v49 = false;
                    else
                        v49 = true;
                    end;

                    if not v49 then
                        return;
                    end;

                    local u50 = u5._maid:give(script_vfx.Spoop:Clone());
                    table.insert(CleanupTable, u50);
                    u50:ScaleTo(1.6);
                    u50.Start.Decal.Transparency = 1;
                    u50:PivotTo(game.Workspace.CurrentCamera.CFrame * CFrame.new(2.5, 0, -20) * CFrame.Angles(-0.7853981633974483, 3.141592653589793, -1.5707963267948966));
                    u50.Parent = EFP;
                    TweenService:Create(u50.Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                        Transparency = 0.2
                    }):Play();
                    task.delay(0.15, function() -- Line: 454
                        -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), TweenService (ref), u50 (copy)
                        local v51;

                        if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u8 = true;
                            v51 = false;
                        else
                            v51 = true;
                        end;

                        if not v51 then
                            return;
                        end;

                        TweenService:Create(u50.Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                            Transparency = 1
                        }):Play();
                    end);
                    TweenService:Create(u50.Start, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        CFrame = u50.End.CFrame
                    }):Play();
                    TweenService:Create(u50.Start.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        Scale = u50.End.Mesh.Scale
                    }):Play();
                    dtwait(0.3);
                    local _ = i;
                end;
            end);
            local u52 = u5._maid:give(Instance.new("NumberValue"));
            table.insert(CleanupTable, u52);
            u52.Value = 2;
            local v53;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v53 = false;
            else
                v53 = true;
            end;

            if not v53 then
                return;
            end;

            task.spawn(function() -- Line: 482
                -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), u5 (ref), script_vfx (ref), CleanupTable (ref), u52 (copy), PlayMesh (ref), PrimaryPart (ref), Random_new_ret (ref), dtwait (ref)
                for i = 1, 4 do
                    local v54;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v54 = false;
                    else
                        v54 = true;
                    end;

                    if not v54 then
                        return;
                    end;

                    local v55 = u5._maid:give(script_vfx.Old.MainWave:Clone());
                    table.insert(CleanupTable, v55);
                    v55:ScaleTo(0.6 * u52.Value);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v55,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.21), Enum.EasingStyle.Sine)
                    });
                    local v56 = u5._maid:give(script_vfx.Old.MainWave2:Clone());
                    table.insert(CleanupTable, v56);
                    v56:ScaleTo(0.3 * u52.Value);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v56,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.31), Enum.EasingStyle.Sine)
                    });
                    local v57 = u5._maid:give(script_vfx.Old.MainWave2:Clone());
                    table.insert(CleanupTable, v57);
                    v57:ScaleTo(0.45 * u52.Value);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v57,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(Random_new_ret:NextNumber(0.12, 0.13), Enum.EasingStyle.Sine)
                    });
                    local v58 = u5._maid:give(script_vfx.Old.SideWave:Clone());
                    table.insert(CleanupTable, v58);
                    v58:ScaleTo(0.45 * u52.Value);
                    local v59 = {
                        T = 0,
                        EndT = 1,
                        Model = v58
                    };
                    local v60 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v59.Anchor = v60 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                    v59.Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine);
                    PlayMesh(v59);
                    dtwait(0.1);
                    local _ = i;
                end;
            end);
            local v61;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v61 = false;
            else
                v61 = true;
            end;

            if not v61 then
                return;
            end;

            local v62 = QuickFX({
                FX = script_vfx.Ground,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, 0)
            });
            table.insert(CleanupTable, v62);
            v62:ScaleTo(5);
            LifeScale({
                Scale = 1,
                FX = v62
            });
            PlayAttachment(v62);
            task.spawn(function() -- Line: 521
                -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), CleanupTable (ref), u8 (ref), RealAnim (ref), Bind (ref), PlayAttachment (ref), dtwait (ref)
                local v63 = QuickFX({
                    FX = script_vfx.Blasty,
                    Maid = u5._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                });
                table.insert(CleanupTable, v63);
                v63:ScaleTo(3);
                local v64;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v64 = false;
                else
                    v64 = true;
                end;

                if not v64 then
                    return;
                end;

                for i = 1, 11 do
                    local v65;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v65 = false;
                    else
                        v65 = true;
                    end;

                    if not v65 then
                        return;
                    end;

                    PlayAttachment(v63);
                    dtwait(0.1);
                    local _ = i;
                end;
            end);
            local v66 = QuickFX({
                FX = script_vfx.ExplosionNew,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, 0)
            });
            table.insert(CleanupTable, v66);
            v66:ScaleTo(2.5);
            LifeScale({
                Scale = 0.5,
                FX = v66
            });
            PlayAttachment(v66);
            local v67;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v67 = false;
            else
                v67 = true;
            end;

            if not v67 then
                return;
            end;

            local v68 = u5._maid:give(script_vfx.Cylinder:Clone());
            table.insert(CleanupTable, v68);
            v68.CFrame = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
            v68.Parent = EFP;
            game.Debris:AddItem(v68, 4);
            task.spawn(function() -- Line: 557
                -- upvalues: dtwait (ref), u8 (ref), RealAnim (ref), Bind (ref), QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), CleanupTable (ref), TweenService (ref), Able (ref)
                dtwait(0.2);
                local v69;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v69 = false;
                else
                    v69 = true;
                end;

                if not v69 then
                    return;
                end;

                local u70 = QuickFX({
                    FX = script_vfx.Yooo,
                    Maid = u5._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                });
                table.insert(CleanupTable, u70);
                u70:ScaleTo(1.5);
                task.delay(1, function() -- Line: 567
                    -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), u70 (copy), TweenService (ref), dtwait (ref)
                    local v71;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v71 = false;
                    else
                        v71 = true;
                    end;

                    if not v71 then
                        return;
                    end;

                    for _, descendant in pairs(u70:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                TimeScale = 0.1
                            }):Play();
                        end;
                    end;

                    dtwait(2);
                    local v72;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v72 = false;
                    else
                        v72 = true;
                    end;

                    if not v72 then
                        return;
                    end;

                    for _, descendant in pairs(u70:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;
                end);

                for _, child in pairs(u70.PrimaryPart:GetChildren()) do
                    local v73;

                    if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                        u8 = true;
                        v73 = false;
                    else
                        v73 = true;
                    end;

                    if not v73 then
                        return;
                    end;

                    if child:IsA("ParticleEmitter") then
                        child.ZOffset = child.ZOffset + -3;
                    end;
                end;

                Able({
                    On = true,
                    FX = u70
                });
                dtwait(1);
                Able({
                    On = false,
                    FX = u70
                });
            end);
            TweenService:Create(v68, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                Size = Vector3.new(100, 10, 10)
            }):Play();
            dtwait(0.35);
            local v74;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v74 = false;
            else
                v74 = true;
            end;

            if not v74 then
                return;
            end;

            local v75;

            if game.Players.LocalPlayer.Character == Char then
                v75 = Vector3.new(100, 230, 230);
            else
                TweenService:Create(v68, TweenInfo.new(4), {
                    Transparency = 1
                }):Play();
                v75 = Vector3.new(100, 150, 50);
            end;

            TweenService:Create(v68, TweenInfo.new(5.1, Enum.EasingStyle.Sine), {
                Size = v75
            }):Play();
        end,

        [4.3] = function() -- Line: 632
            -- upvalues: u20 (ref), u5 (copy), script_vfx (ref), CleanupTable (copy), PrimaryPart (copy), EFP (ref), u8 (ref), RealAnim (copy), Bind (copy)
            u20 = u5._maid:give(script_vfx.Plane:Clone());
            table.insert(CleanupTable, u20);
            u20.CFrame = PrimaryPart.CFrame * CFrame.new(0, 1, -1.2) * CFrame.Angles(0, -1.5707963267948966, 0);
            u20.Parent = EFP;
            game.Debris:AddItem(u20, 15);
            local GokuFlareFlip2d = require(script_vfx.Plane.GokuFlareFlip2d);

            for i = 20, #GokuFlareFlip2d, 2 do
                local v76;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v76 = false;
                else
                    v76 = true;
                end;

                if not v76 then
                    return;
                end;

                local v77 = GokuFlareFlip2d[i];
                local Decal = Instance.new("Decal");
                Decal.Texture = v77;
                Decal.Name = i;
                Decal.Transparency = 0.999;
                Decal.Color3 = Color3.new(1, 1, 1);
                Decal.Parent = u20;
                local _ = i;
            end;
        end,

        [7.3] = function() -- Line: 674
            -- upvalues: u8 (ref), RealAnim (copy), Bind (copy), Char (copy), u20 (ref), PrimaryPart (copy), script_vfx (ref), dtwait (ref)
            task.delay(0, function() -- Line: 675
                -- upvalues: u8 (ref), RealAnim (ref), Bind (ref), Char (ref), u20 (ref), PrimaryPart (ref), script_vfx (ref), dtwait (ref)
                local v78;

                if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                    u8 = true;
                    v78 = false;
                else
                    v78 = true;
                end;

                if not v78 then
                    return;
                end;

                if Char ~= game.Players.LocalPlayer.Character then
                    return;
                end;

                u20.CFrame = PrimaryPart.CFrame * CFrame.new(0, 1, -1.2) * CFrame.Angles(0, -1.5707963267948966, 0);
                local GokuFlareFlip2d = require(script_vfx.Plane.GokuFlareFlip2d);
                u20.Decal.Transparency = 0;
                local u79 = nil;
                task.spawn(function() -- Line: 691
                    -- upvalues: GokuFlareFlip2d (copy), u8 (ref), RealAnim (ref), Bind (ref), u20 (ref), u79 (ref), dtwait (ref)
                    for i = 20, #GokuFlareFlip2d, 2 do
                        local v80;

                        if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                            u8 = true;
                            v80 = false;
                        else
                            v80 = true;
                        end;

                        if not v80 then
                            return;
                        end;

                        local v81 = GokuFlareFlip2d[i];

                        if v81 then
                            u20.Decal.Texture = v81;
                            u79 = u20.Decal;
                            local v82 = u20:FindFirstChild(i - 2);

                            if v82 then
                                game:GetService("TweenService"):Create(v82, TweenInfo.new(0.35), {
                                    Transparency = 1
                                }):Play();
                                game.Debris:AddItem(v82, 0.35);
                            end;
                        end;

                        dtwait(0.05);
                        local _ = i;
                    end;

                    game:GetService("TweenService"):Create(u79, TweenInfo.new(0.75), {
                        Transparency = 1
                    }):Play();
                    game:GetService("TweenService"):Create(u20, TweenInfo.new(0.75), {
                        Transparency = 1
                    }):Play();
                    game.Debris:AddItem(u20, 10);
                end);
            end);
        end
    }) do
        local task_delay_ret = task.delay(i, function() -- Line: 732
            -- upvalues: u8 (ref), RealAnim (copy), Bind (copy), v (copy)
            local v83;

            if u8 or not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
                u8 = true;
                v83 = false;
            else
                v83 = true;
            end;

            if v83 then
                return v();
            end;
        end);
        table.insert(CleanupTable, task_delay_ret);
    end;
end;

return v1;