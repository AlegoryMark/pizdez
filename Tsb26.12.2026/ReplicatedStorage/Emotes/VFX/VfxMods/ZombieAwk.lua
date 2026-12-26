-- ModuleScript: ZombieAwk
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ZombieAwk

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
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p3) -- Line: 40
    -- upvalues: u2 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), PlayTween (copy), Able (copy)
    local Char = p3.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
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

    task.delay(15, function() -- Line: 59
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 65, Name: FirstEvent
        -- upvalues: QuickWeld (ref), script_vfx (ref), u4 (copy), HumanoidRootPart (copy), Char (copy), PlayTween (ref), Able (ref)
        local u6 = QuickWeld({
            FX = script_vfx.Aura,
            Maid = u4._maid,
            P = HumanoidRootPart
        });

        if Char:FindFirstChild("Axe") then
            task.spawn(function() -- Line: 71
                -- upvalues: u4 (ref), script_vfx (ref), Char (ref), PlayTween (ref)
                task.wait(3);
                local v7 = u4._maid:give(script_vfx.stuff:Clone());
                local u8 = {};

                for _, child in pairs(v7:GetChildren()) do
                    child.Parent = Char.Axe["Circle.003"];
                    table.insert(u8, child);
                    game.Debris:AddItem(child, 6);
                end;

                task.delay(1, function() -- Line: 81
                    -- upvalues: u8 (copy), PlayTween (ref)
                    for _, v in pairs(u8) do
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
            end);
        end;

        task.delay(1, function() -- Line: 91
            -- upvalues: Able (ref), u6 (copy)
            Able({
                On = true,
                FX = u6
            });
        end);
        task.delay(3, function() -- Line: 95
            -- upvalues: Able (ref), u6 (copy)
            Able({
                On = false,
                FX = u6
            });
        end);
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

function v1.CatchEvent(p9) -- Line: 108
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), RaiseZIndex (copy), PlayAttachment (copy), EFP (copy)
    local Char = p9.Data.Char;
    local _ = Char.HumanoidRootPart;
    local u10 = setmetatable({}, u2);
    u10._maid = Maid.new();
    local u11 = false;

    local function _() -- Line: 119
        -- upvalues: u11 (ref), u10 (copy)
        if not u11 then
            u11 = true;
            u10._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 126
        -- upvalues: u11 (ref), u10 (copy)
        if not u11 then
            u11 = true;
            u10._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 132, Name: CatchEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u10 (copy), Char (copy), RaiseZIndex (ref), PlayAttachment (ref), EFP (ref)
        local v12 = QuickFX({
            FX = script_vfx.Catch,
            Maid = u10._maid,
            Anchor = Char["Right Arm"].CFrame * CFrame.new(0, -0.7, 0)
        });
        RaiseZIndex({
            Count = 1.5,
            FX = v12
        });
        PlayAttachment(v12);
        local Axe = Char:FindFirstChild("Axe");

        if Axe then
            task.wait(0.2);
            local v13 = u10._maid:give(script_vfx.Weapon:Clone());
            local Weld = Instance.new("Weld");
            Weld.Part0 = v13;
            Weld.Part1 = Axe.HandleR;
            Weld.C0 = CFrame.Angles(1.5707963267948966, 0, 0) * CFrame.new(0, 0, 3);
            Weld.Parent = v13;
            v13.Parent = EFP;
            PlayAttachment(v13);
        end;
    end);
    wait(10);

    if not u11 then
        u11 = true;
        u10._maid:doCleaning();
    end;
end;

function v1.JumpEvent(p14) -- Line: 161
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), PlayTween (copy), QuickFX (copy), Random_new_ret (copy), TweenService (copy), Able (copy), PlayAttachment (copy), PlayMesh (copy)
    local Char = p14.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u15 = setmetatable({}, u2);
    u15._maid = Maid.new();
    local u16 = false;

    local function _() -- Line: 171
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 178
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 184, Name: JumpEvent
        -- upvalues: Char (copy), u15 (copy), script_vfx (ref), PlayTween (ref), QuickFX (ref), Random_new_ret (ref), TweenService (ref), Able (ref), HumanoidRootPart (copy), PlayAttachment (ref), PlayMesh (ref)
        if Char:FindFirstChild("Axe") then
            task.spawn(function() -- Line: 187
                -- upvalues: u15 (ref), script_vfx (ref), Char (ref), PlayTween (ref)
                task.wait(2);
                local v17 = u15._maid:give(script_vfx.stuff:Clone());
                local u18 = {};

                for _, child in pairs(v17:GetChildren()) do
                    child.Parent = Char.Axe["Circle.003"];
                    table.insert(u18, child);
                    game.Debris:AddItem(child, 6);
                end;

                task.delay(1.5, function() -- Line: 197
                    -- upvalues: u18 (copy), PlayTween (ref)
                    for _, v in pairs(u18) do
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
            end);
        end;

        task.spawn(function() -- Line: 207
            -- upvalues: QuickFX (ref), script_vfx (ref), u15 (ref), Char (ref), Random_new_ret (ref), PlayTween (ref), TweenService (ref), Able (ref)
            for i = 1, 4 do
                local u19 = QuickFX({
                    FX = script_vfx.DatSpin,
                    Maid = u15._maid,
                    Anchor = Char:GetPivot() * CFrame.new(0, i * 2 * 1, 0) * CFrame.Angles(0, Random_new_ret:NextNumber(-4, 4), 0)
                });
                u19:ScaleTo(i * 1.2 * 1);

                for _, descendant in pairs(u19:GetDescendants()) do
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
                    end;
                end;

                local u20 = u15._maid:give(Instance.new("NumberValue"));
                u15._maid:giveTask(u20.Changed:Connect(function() -- Line: 223
                    -- upvalues: u19 (copy), u20 (copy)
                    u19:ScaleTo(u20.Value);
                end));
                u20.Value = u19:GetScale();
                TweenService:Create(u20, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = i * 3 * 1
                }):Play();
                task.delay(0.5, function() -- Line: 228
                    -- upvalues: u19 (copy), PlayTween (ref), Able (ref)
                    for _, descendant in pairs(u19:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.5,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                        end;
                    end;

                    Able({
                        On = false,
                        FX = u19
                    });
                end);
                task.wait(0.1);
            end;
        end);
        PlayAttachment((QuickFX({
            FX = script_vfx.Jump,
            Maid = u15._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        })));
        local v21 = script_vfx.Ring2:Clone();
        v21:ScaleTo(2.25);
        PlayMesh({
            T = 0.5,
            EndT = 1,
            Model = v21,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
        });
        task.wait(0.1);
        local v22 = script_vfx.Ring:Clone();
        v22:ScaleTo(0.7);
        PlayMesh({
            T = 0,
            EndT = 1,
            Model = v22,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
        });
    end);
    wait(10);

    if not u16 then
        u16 = true;
        u15._maid:doCleaning();
    end;
end;

function v1.FallEvent(p23) -- Line: 264
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), PlayMesh (copy)
    local Char = p23.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u24 = setmetatable({}, u2);
    u24._maid = Maid.new();
    local u25 = false;

    local function _() -- Line: 275
        -- upvalues: u25 (ref), u24 (copy)
        if not u25 then
            u25 = true;
            u24._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 282
        -- upvalues: u25 (ref), u24 (copy)
        if not u25 then
            u25 = true;
            u24._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 288, Name: FallEvent
        -- upvalues: u24 (copy), script_vfx (ref), EFP (ref), HumanoidRootPart (copy), Char (copy), PlayMesh (ref)
        local u26 = u24._maid:give(script_vfx.FirstSlashmesh:Clone());
        u26.Parent = EFP;
        u26:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0) * CFrame.new(20, 0, 0));
        task.spawn(function() -- Line: 295
            -- upvalues: u26 (copy), Char (ref)
            local v27 = tick();

            while tick() - v27 < 1 do
                u26:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(0, 0, 1.5707963267948966) * CFrame.new(10, 0, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        task.spawn(function() -- Line: 304
            -- upvalues: script_vfx (ref), PlayMesh (ref), Char (ref)
            local v28 = tick();

            while tick() - v28 < 0.5 do
                local v29 = script_vfx.Ring:Clone();
                v29:ScaleTo(0.7);
                PlayMesh({
                    T = 0,
                    EndT = 1,
                    Model = v29,
                    Anchor = CFrame.new(Char.Torso.Position) * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                });
                task.wait(0.1);
            end;
        end);
    end);
    wait(10);

    if not u25 then
        u25 = true;
        u24._maid:doCleaning();
    end;
end;

function v1.LandEvent(p30) -- Line: 328
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), PlayMesh (copy), QuickFX (copy), Random_new_ret (copy), PlayTween (copy), TweenService (copy), Able (copy), PlayAttachment (copy), LifeScale (copy), EFP (copy)
    local Char = p30.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u31 = setmetatable({}, u2);
    u31._maid = Maid.new();
    local u32 = false;

    local function _() -- Line: 338
        -- upvalues: u32 (ref), u31 (copy)
        if not u32 then
            u32 = true;
            u31._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 345
        -- upvalues: u32 (ref), u31 (copy)
        if not u32 then
            u32 = true;
            u31._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 351, Name: LandEvent
        -- upvalues: script_vfx (ref), PlayMesh (ref), Char (copy), QuickFX (ref), u31 (copy), Random_new_ret (ref), PlayTween (ref), TweenService (ref), Able (ref), HumanoidRootPart (copy), PlayAttachment (ref), LifeScale (ref), EFP (ref)
        local v33 = script_vfx.WindFloor:Clone();
        v33:ScaleTo(1);
        PlayMesh({
            T = 0.8,
            EndT = 1,
            Model = v33,
            Anchor = CFrame.new(Char.Torso.Position) * CFrame.new(0, 8, 0) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(4, Enum.EasingStyle.Exponential)
        });
        task.spawn(function() -- Line: 360
            -- upvalues: QuickFX (ref), script_vfx (ref), u31 (ref), Char (ref), Random_new_ret (ref), PlayTween (ref), TweenService (ref), Able (ref)
            for i = 1, 3 do
                local v34 = {
                    FX = script_vfx.DatSpin2,
                    Maid = u31._maid
                };
                local v35 = Char:GetPivot() * CFrame.new(0, 0, -6);
                local CFrame_Angles = CFrame.Angles;
                local v36 = Random_new_ret:NextNumber(-0, 0);
                local math_rad_ret = math.rad(v36);
                local v37 = Random_new_ret:NextNumber(-360, 360);
                local math_rad_ret2 = math.rad(v37);
                local v38 = Random_new_ret:NextNumber(-0, 0);
                v34.Anchor = v35 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v38))) * CFrame.new(0, i * 0.5 * 1, 0);
                local u39 = QuickFX(v34);
                u39:ScaleTo(i * 1.2 * 1);
                local u40 = i;

                for i2, descendant in pairs(u39:GetDescendants()) do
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
                        descendant.TextureSpeed = descendant.TextureSpeed * 0.5;
                        TweenService:Create(descendant, TweenInfo.new(0.5 * i2, Enum.EasingStyle.Sine), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    elseif descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                local u41 = u31._maid:give(Instance.new("NumberValue"));
                u31._maid:giveTask(u41.Changed:Connect(function() -- Line: 383
                    -- upvalues: u39 (copy), u41 (copy)
                    u39:ScaleTo(u41.Value);
                end));
                u41.Value = u39:GetScale();
                TweenService:Create(u41, TweenInfo.new(u40 * 1.5, Enum.EasingStyle.Exponential), {
                    Value = u40 * 7 * 1
                }):Play();
                task.delay(0.5, function() -- Line: 390
                    -- upvalues: u39 (copy), PlayTween (ref), u40 (copy), Able (ref)
                    for _, descendant in pairs(u39:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                EasingStyle = "Sine",
                                Time = u40 * 0.2,
                                Goal = {
                                    TextureSpeed = descendant.TextureSpeed * 0.1,
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                        end;
                    end;

                    Able({
                        On = false,
                        FX = u39
                    });
                end);
                task.wait(0.03);
            end;
        end);
        local v42 = QuickFX({
            FX = script_vfx.Slam,
            Maid = u31._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -6) * CFrame.Angles(-1.5707963267948966, 0, 0)
        });
        v42:ScaleTo(7);
        PlayAttachment(v42);
        local _, v43, _ = HumanoidRootPart.CFrame:ToOrientation();
        local u44 = QuickFX({
            FX = script_vfx.crack,
            Maid = u31._maid,
            Anchor = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v43, 0) * CFrame.new(0.1, -HumanoidRootPart.Size.Y * 1.49, -4.6) * CFrame.Angles(0, 1.5707963267948966, 0)
        });
        task.spawn(function() -- Line: 413
            -- upvalues: HumanoidRootPart (ref), u44 (copy)
            local v45 = tick();

            while tick() - v45 < 0.2 do
                local _, v46, _ = HumanoidRootPart.CFrame:ToOrientation();
                u44:PivotTo(CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v46, 0) * CFrame.new(0.1, -HumanoidRootPart.Size.Y * 1.49, -4.6) * CFrame.Angles(0, 1.5707963267948966, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        task.delay(1, function() -- Line: 423
            -- upvalues: u44 (copy), TweenService (ref)
            for _, descendant in pairs(u44:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
        end);
        task.spawn(function() -- Line: 431
            -- upvalues: QuickFX (ref), script_vfx (ref), u31 (ref), HumanoidRootPart (ref), LifeScale (ref), EFP (ref)
            local v47 = QuickFX({
                FX = script_vfx.Sparks,
                Maid = u31._maid,
                Anchor = HumanoidRootPart:GetPivot() * CFrame.new(0, 0, -6) * CFrame.Angles(-1.5707963267948966, 0, 0)
            });
            v47:ScaleTo(2);
            LifeScale({
                Scale = 1.5,
                FX = v47.ok
            });
            LifeScale({
                Scale = 2.5,
                FX = v47.more.eh
            });

            for _, child in pairs(v47:GetChildren()) do
                child:GetAttribute("EffectDuration");
            end;

            shared.vfx.emit(v47);
            local v48 = QuickFX({
                FX = script_vfx.Slash1,
                Maid = u31._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
            });
            shared.vfx.emit(v48);
            local v49 = u31._maid:give(script_vfx.FirstSlashmesh:Clone());
            v49.Parent = EFP;
            v49:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 0, -6) * CFrame.Angles(-0.7853981633974483, -1.5707963267948966, 0) * CFrame.new(20, 0, 0));
            shared.vfx.emit(v49);
        end);
        local v50 = script_vfx.Ring:Clone();
        v50:ScaleTo(1.4);
        PlayMesh({
            T = 0,
            EndT = 1,
            Model = v50,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -10, -6) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
        });
        local v51 = script_vfx.Ring2:Clone();
        v51:ScaleTo(3.25);
        PlayMesh({
            T = 0.9,
            EndT = 1,
            Model = v51,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 5, -6) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(1.3, Enum.EasingStyle.Sine)
        });
        local v52 = QuickFX({
            FX = script_vfx.Extra,
            Maid = u31._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, -6)
        });
        v52:ScaleTo(5);
        LifeScale({
            Scale = 4,
            FX = v52.Part.Attachment
        });
        PlayAttachment(v52);
        local v53 = QuickFX({
            FX = script_vfx.Bems,
            Maid = u31._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 10, 15) * CFrame.Angles(-0.6108652381980153, 1.5707963267948966, 0)
        });
        v53:ScaleTo(1);

        for _, descendant in pairs(v53:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = NumberSequence.new(1);
                PlayTween(descendant, {
                    Time = 0.075,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
                descendant.TextureSpeed = descendant.TextureSpeed * 4;
                task.delay(0.1425, function() -- Line: 483
                    -- upvalues: TweenService (ref), descendant (copy), PlayTween (ref)
                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TextureSpeed = descendant.TextureSpeed * 0.1
                    }):Play();
                    PlayTween(descendant, {
                        Time = 0.825,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                end);
            end;
        end;
    end);
    wait(10);

    if not u32 then
        u32 = true;
        u31._maid:doCleaning();
    end;
end;

return v1;