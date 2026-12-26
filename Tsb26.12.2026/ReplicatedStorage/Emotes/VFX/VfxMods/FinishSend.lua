-- ModuleScript: FinishSend
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FinishSend

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(script.Parent.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local _ = library.EFP;
local PlayMesh = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local Able = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local newlibrarystar = require(game.ReplicatedStorage.Resources.newlibrarystar);
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.BarrageEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), Able (copy), newlibrarystar (copy), Random_new_ret (copy), PlayMesh (copy), LifeScale (copy), PlayAttachment (copy), TweenService (copy), dtwait (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = {};
    local u6 = false;

    local function Clean() -- Line: 56
        -- upvalues: u6 (ref), u4 (copy)
        if not u6 then
            u6 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 63
        -- upvalues: u6 (ref), u4 (copy)
        if not u6 then
            u6 = true;
            u4._maid:doCleaning();
        end;
    end);
    local bind = Data.bind;

    local function Cancelled() -- Line: 68
        -- upvalues: bind (copy)
        return not (bind and bind.Parent);
    end;

    local function TrackFX(p7) -- Line: 72
        -- upvalues: u5 (copy)
        table.insert(u5, p7);

        return p7;
    end;

    local function DisableFX(p8) -- Line: 77
        if not p8 then
            return;
        end;

        if p8:IsA("ParticleEmitter") or (p8:IsA("Beam") or p8:IsA("Trail")) then
            p8.Enabled = false;
        end;

        for _, descendant in pairs(p8:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;
            end;
        end;
    end;

    if bind then
        bind.Destroying:Once(function() -- Line: 94
            -- upvalues: u5 (copy), DisableFX (copy), Clean (copy)
            for _, v in pairs(u5) do
                DisableFX(v);
            end;

            task.delay(1, Clean);
        end);
    end;

    task.spawn(function() -- Line: 105, Name: BarrageEvent
        -- upvalues: bind (copy), QuickFX (ref), script_vfx (ref), u4 (copy), HumanoidRootPart (copy), u5 (copy), Able (ref), newlibrarystar (ref), DisableFX (copy), Random_new_ret (ref), PlayMesh (ref), LifeScale (ref), PlayAttachment (ref), Victim (copy), TweenService (ref), dtwait (ref)
        if not (bind and bind.Parent) then
            return;
        end;

        task.spawn(function() -- Line: 111
        end);
        local u9 = {
            Blue = Color3.fromRGB(0, 145, 255),
            Red = Color3.fromRGB(255, 0, 0)
        };
        local u10 = "Blue";
        task.spawn(function() -- Line: 177
            -- upvalues: bind (ref), QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref), u5 (ref), Able (ref), newlibrarystar (ref), DisableFX (ref)
            if not (bind and bind.Parent) then
                return;
            end;

            local u11 = QuickFX({
                FX = script_vfx.JustBarrage,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
            });
            table.insert(u5, u11);
            Able({
                On = false,
                FX = u11.JustBarrage.f205.gr
            });
            newlibrarystar.particles.slowmo(u11.JustBarrage.f205, TweenInfo.new(0.01, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 0.3);
            local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

            if not (bind and bind.Parent) then
                DisableFX(u11);

                return;
            end;

            local u12 = QuickFX({
                FX = script_vfx.BarrageSmoke,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 0)
            });
            table.insert(u5, u12);
            Able({
                On = true,
                FX = u12
            });
            task.delay(0.1, function() -- Line: 198
                -- upvalues: bind (ref), DisableFX (ref), u11 (copy), newlibrarystar (ref)
                if bind and bind.Parent then
                    newlibrarystar.particles.slowmo(u11.JustBarrage.f205, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), 1);

                    return;
                end;

                DisableFX(u11);
            end);
            task.delay(1.4, function() -- Line: 208
                -- upvalues: bind (ref), DisableFX (ref), u12 (copy)
                if bind and bind.Parent then
                    return;
                end;

                DisableFX(u12);
            end);

            for _, descendant in pairs(u11.JustBarrage.f205.Beams:GetDescendants()) do
                if not (bind and bind.Parent) then
                    DisableFX(u11);
                    DisableFX(u12);

                    return;
                end;

                if descendant:IsA("Beam") then
                    descendant.TextureSpeed = 0.1;
                end;
            end;

            newlibrarystar.effects.tweenBeams(u11.JustBarrage.f205.Beams, TweenInfo_new_ret, {
                Brightness = 0.3,
                LightEmission = 1,
                TextureSpeed = 5,
                Width0 = 5,
                Width1 = 43
            });
            task.delay(2.3, function() -- Line: 237
                -- upvalues: bind (ref), DisableFX (ref), u11 (copy), u12 (copy), Able (ref), newlibrarystar (ref)
                if not (bind and bind.Parent) then
                    DisableFX(u11);
                    DisableFX(u12);

                    return;
                end;

                Able({
                    On = false,
                    FX = u11
                });
                Able({
                    On = false,
                    FX = u12
                });
                local TweenInfo_new_ret2 = TweenInfo.new(0.7, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
                newlibrarystar.effects.tweenBeams(u11.JustBarrage.f205.Beams, TweenInfo_new_ret2, {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = 1,
                    Width0 = 5,
                    Width1 = 19
                });
            end);
        end);
        task.spawn(function() -- Line: 261
            -- upvalues: bind (ref), DisableFX (ref), u4 (ref), script_vfx (ref), u5 (ref), Random_new_ret (ref), PlayMesh (ref), HumanoidRootPart (ref), u10 (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), Victim (ref), u9 (copy), TweenService (ref), dtwait (ref), Able (ref)
            if not (bind and bind.Parent) then
                return;
            end;

            local v13 = tick();
            local u14 = {};

            local function ClearCloneIndex() -- Line: 270
                -- upvalues: u14 (copy), DisableFX (ref)
                for i, _ in pairs(u14) do
                    u14[i] = nil;
                    DisableFX(i);
                    i:Destroy();
                end;
            end;

            local v15 = 0;

            while tick() - v13 < 2.5 do
                if not (bind and bind.Parent) then
                    ClearCloneIndex();

                    return;
                end;

                v15 = v15 + 1;
                local v16 = tick() - v13 > 0.6 and 3 or 4;
                local v17 = tick() - v13 > 1.7 and 2 or v16;

                if v15 % v17 == 0 then
                    if not (bind and bind.Parent) then
                        ClearCloneIndex();

                        return;
                    end;

                    local v18 = u4._maid:give(script_vfx.Ring:Clone());
                    table.insert(u5, v18);
                    v18:ScaleTo(Random_new_ret:NextNumber(0.5, 1) / v17 * 3);
                    local v19 = math.clamp(v17, 3, (1 / 0)) / 25;
                    PlayMesh({
                        T = 0,
                        Model = v18,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3)) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(v19, Enum.EasingStyle.Quad)
                    });

                    if not (bind and bind.Parent) then
                        DisableFX(v18);
                        ClearCloneIndex();

                        return;
                    end;

                    local v20 = u4._maid:give(script_vfx.RingLong:Clone());
                    table.insert(u5, v20);
                    v20:ScaleTo(Random_new_ret:NextNumber(0.5, 1) / v17 * 3);
                    local v21 = v19 * 0.5;
                    PlayMesh({
                        Model = v20,
                        Anchor = v18:GetPivot() * CFrame.new(0, -2 / v17 * 3, 0),
                        Info = TweenInfo.new(v21, Enum.EasingStyle.Quad)
                    });

                    if not (bind and bind.Parent) then
                        DisableFX(v20);
                        ClearCloneIndex();

                        return;
                    end;

                    local v22 = u4._maid:give(script_vfx.Ball:Clone());
                    table.insert(u5, v22);
                    v22:ScaleTo(Random_new_ret:NextNumber(0.5, 1) / v17 * 3);
                    local v23 = v21 * 0.7;
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v22,
                        Anchor = v18:GetPivot() * CFrame.new(0, -2 / v17 * 3, 0),
                        Info = TweenInfo.new(v23, Enum.EasingStyle.Quad)
                    });

                    if not (bind and bind.Parent) then
                        DisableFX(v22);
                        ClearCloneIndex();

                        return;
                    end;

                    local v24 = u4._maid:give(script_vfx.Test:Clone());
                    table.insert(u5, v24);
                    v24:ScaleTo(Random_new_ret:NextNumber(0.3, 0.6) / v17 * 3);
                    local v25 = {
                        EndT = 0.5,
                        Model = v24
                    };
                    local v26 = v18:GetPivot() * CFrame.new(0, -1 / v17 * 3, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local CFrame_Angles = CFrame.Angles;
                    local v27 = Random_new_ret:NextNumber(-360, 360);
                    v25.Anchor = v26 * CFrame_Angles(math.rad(v27), 0, 0);
                    v25.Info = TweenInfo.new(v23 * 0.5, Enum.EasingStyle.Sine);
                    PlayMesh(v25);

                    if not (bind and bind.Parent) then
                        DisableFX(v24);
                        ClearCloneIndex();

                        return;
                    end;

                    local v28 = u4._maid:give(script_vfx.Test2:Clone());
                    table.insert(u5, v28);
                    v28:ScaleTo(Random_new_ret:NextNumber(0.3, 0.6) / v17 * 3);
                    local v29 = {
                        EndT = 0.5,
                        Model = v28
                    };
                    local v30 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-13, 13), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-13, 13)) * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(0, -1 / v17 * 3, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local CFrame_Angles2 = CFrame.Angles;
                    local v31 = Random_new_ret:NextNumber(-360, 360);
                    v29.Anchor = v30 * CFrame_Angles2(math.rad(v31), 0, 0);
                    v29.Info = TweenInfo.new(v23 * 0.5, Enum.EasingStyle.Sine);
                    PlayMesh(v29);

                    if not (bind and bind.Parent) then
                        DisableFX(v28);
                        ClearCloneIndex();

                        return;
                    end;

                    local v32 = u4._maid:give(script_vfx.Tuff:Clone());
                    table.insert(u5, v32);
                    v32:ScaleTo(Random_new_ret:NextNumber(0.3, 0.6) / v17 * 3);
                    local v33 = {
                        EndT = 0.5,
                        Model = v32
                    };
                    local v34 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-13, 13), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-13, 13)) * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(0, 1 / v17 * 3, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local CFrame_Angles3 = CFrame.Angles;
                    local v35 = Random_new_ret:NextNumber(-360, 360);
                    v33.Anchor = v34 * CFrame_Angles3(math.rad(v35), 0, 0);
                    v33.Info = TweenInfo.new(v23 * 0.5, Enum.EasingStyle.Sine);
                    PlayMesh(v33);

                    if not (bind and bind.Parent) then
                        DisableFX(v32);
                        ClearCloneIndex();

                        return;
                    end;

                    local v36 = u4._maid:give(script_vfx.Wave:Clone());
                    table.insert(u5, v36);
                    v36:ScaleTo(Random_new_ret:NextNumber(0.5, 1) / v17 * 3);
                    local v37 = v23 * 3.2;
                    local v38 = {
                        Model = v36
                    };
                    local v39 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-13, 13), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-13, 13)) * CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966) * CFrame.new(0, -2 / v17 * 3, 0);
                    local CFrame_Angles4 = CFrame.Angles;
                    local v40 = Random_new_ret:NextNumber(0, 360);
                    v38.Anchor = v39 * CFrame_Angles4(math.rad(v40), 0, 0);
                    v38.Info = TweenInfo.new(v37 * 0.5, Enum.EasingStyle.Quad);
                    PlayMesh(v38);

                    if not (bind and bind.Parent) then
                        DisableFX(v36);
                        ClearCloneIndex();

                        return;
                    end;

                    local v41, v42;

                    if u10 == "Blue" then
                        u10 = "Red";
                        v41 = QuickFX({
                            FX = script_vfx.BarrageEmits.BarrageEmit,
                            Maid = u4._maid,
                            Anchor = v22:GetPivot()
                        });
                        table.insert(u5, v41);
                        v42 = u4._maid:give(script_vfx.BarrageEmits.Blue:Clone());
                        table.insert(u5, v42);
                        v42:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) / v17 * 3);
                        PlayMesh({
                            EndT = 0.7,
                            Model = v42,
                            Anchor = v18:GetPivot() * CFrame.Angles(0, 0, 0) * CFrame.new(5, 15 / v17 * 3, 0) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(v37 * 0.2, Enum.EasingStyle.Quad)
                        });
                    else
                        v41 = QuickFX({
                            FX = script_vfx.BarrageEmits.BarrageEmit2,
                            Maid = u4._maid,
                            Anchor = v22:GetPivot()
                        });
                        table.insert(u5, v41);
                        v42 = u4._maid:give(script_vfx.BarrageEmits.Red:Clone());
                        table.insert(u5, v42);
                        v42:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) / v17 * 3);
                        PlayMesh({
                            EndT = 0.7,
                            Model = v42,
                            Anchor = v18:GetPivot() * CFrame.Angles(0, 0, 0) * CFrame.new(-5, 15 / v17 * 3, 0) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(v37 * 0.2, Enum.EasingStyle.Quad)
                        });
                        u10 = "Blue";
                    end;

                    if not (bind and bind.Parent) then
                        DisableFX(v41);
                        DisableFX(v42);
                        ClearCloneIndex();

                        return;
                    end;

                    if tick() - v13 > 1.3 then
                        if not (bind and bind.Parent) then
                            DisableFX(v41);
                            DisableFX(v42);
                            ClearCloneIndex();

                            return;
                        end;

                        if v41.BarrageEmit:FindFirstChild("Speed") then
                            LifeScale({
                                Scale = 0.5,
                                FX = v41.BarrageEmit.Speed
                            });
                            PlayAttachment(v41.BarrageEmit.Speed);
                        end;
                    end;

                    if not (bind and bind.Parent) then
                        DisableFX(v41);
                        ClearCloneIndex();

                        return;
                    end;

                    v41:PivotTo(v41:GetPivot() * CFrame.new(0, Random_new_ret:NextNumber(-5, -1), 0));
                    v41:ScaleTo(Random_new_ret:NextNumber(0.2, 0.4) / v17 * 3);
                    LifeScale({
                        Scale = 1,
                        FX = v41
                    });
                    PlayAttachment(v41.BarrageEmit.Attachment);

                    if not (bind and bind.Parent) then
                        DisableFX(v41);
                        ClearCloneIndex();

                        return;
                    end;

                    local v43 = u4._maid:give(Instance.new("Highlight"));
                    table.insert(u5, v43);
                    v43.Parent = Victim;
                    v43.OutlineTransparency = 1;
                    v43.FillTransparency = 0;
                    v43.DepthMode = Enum.HighlightDepthMode.Occluded;
                    v43.FillColor = u9[u10];
                    TweenService:Create(v43, TweenInfo.new(0.03, Enum.EasingStyle.Sine), {
                        FillTransparency = 1
                    }):Play();
                    game.Debris:AddItem(v43, 0.03);
                end;

                for i, v in pairs(u14) do
                    if not (bind and bind.Parent) then
                        ClearCloneIndex();

                        return;
                    end;

                    if tick() - v.Tick > 0.03 then
                        u14[i] = nil;
                        i:Destroy();
                    end;
                end;

                dtwait(0.01);

                if not (bind and bind.Parent) then
                    ClearCloneIndex();

                    return;
                end;
            end;

            if not (bind and bind.Parent) then
                ClearCloneIndex();

                return;
            end;

            local v44 = QuickFX({
                FX = script_vfx.BarrageFinish,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, -5)
            });
            table.insert(u5, v44);
            v44:ScaleTo(0.5);
            LifeScale({
                Scale = 2,
                FX = v44
            });
            Able({
                On = false,
                FX = v44
            });
            PlayAttachment(v44);

            if not (bind and bind.Parent) then
                DisableFX(v44);
                ClearCloneIndex();

                return;
            end;

            local v45 = u4._maid:give(script_vfx.Fist:Clone());
            table.insert(u5, v45);
            v45:ScaleTo(1.7);
            PlayMesh({
                T = 0.7,
                EndT = 1,
                Model = v45,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 35) * CFrame.Angles(0, 0, 0),
                Info = TweenInfo.new(0.65, Enum.EasingStyle.Quad)
            });

            if not (bind and bind.Parent) then
                DisableFX(v45);
                ClearCloneIndex();

                return;
            end;

            local v46 = QuickFX({
                FX = script_vfx.BarrageEmits.BarrageEmit,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(1.5707963267948966, 0, 0)
            });
            table.insert(u5, v46);
            v46:ScaleTo(1.3);
            LifeScale({
                Scale = 2,
                FX = v46
            });
            PlayAttachment(v46.BarrageEmit.Speed);

            for i, _ in pairs(u14) do
                u14[i] = nil;
                i:Destroy();
            end;
        end);
    end);
    wait(10);

    if not u6 then
        u6 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;