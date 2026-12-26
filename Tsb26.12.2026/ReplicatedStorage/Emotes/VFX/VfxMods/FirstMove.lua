-- ModuleScript: FirstMove
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FirstMove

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
local Utility = require(game.ReplicatedStorage.Utility);
local FirstMonsterVFX = game.ReplicatedStorage.Resources.FirstMonsterVFX;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

local function tween(u3, u4, u5) -- Line: 37
    -- upvalues: TweenService (copy)
    task.spawn(function() -- Line: 38
        -- upvalues: u5 (copy), TweenService (ref), u3 (copy), u4 (copy)
        if u5.size then
            TweenService:Create(u3, u4, {
                CFrame = u5.cframe,
                Size = u5.size
            }):Play();
        else
            TweenService:Create(u3, u4, {
                CFrame = u5.cframe
            }):Play();
        end;

        for _, child in pairs(u3:GetChildren()) do
            if child:IsA("Decal") then
                TweenService:Create(child, u4, {
                    Transparency = u5.transparency
                }):Play();
            end;
        end;

        TweenService:Create(u3:FindFirstChildWhichIsA("SpecialMesh"), u4, {
            Scale = u5.scale
        }):Play();
    end);
end;

local function u8(p6, p7) -- Line: 54
    local shared_ray_ret = shared.ray({
        dir = Vector3.new(0, -100, 0),
        orig = p6.Position
    });

    if shared_ray_ret then
        for _, descendant in pairs(p6:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and tostring(descendant) == "smoke" then
                descendant.Color = ColorSequence.new(shared_ray_ret.Color);
            end;
        end;
    end;
end;

function v1.Start(p9) -- Line: 69
    -- upvalues: u2 (copy), Maid (copy), dtwait (copy), QuickWeld (copy), PlayAttachment (copy), u8 (copy), Able (copy)
    local Char = p9.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u10 = setmetatable({}, u2);
    u10._maid = Maid.new();
    local u11 = false;

    local function Clean() -- Line: 81
        -- upvalues: u11 (ref), u10 (copy)
        if not u11 then
            u11 = true;
            u10._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 91
        -- upvalues: u11 (ref), u10 (copy)
        if not u11 then
            u11 = true;
            u10._maid:doCleaning();
        end;
    end);

    local function makemesh(p12) -- Line: 95
        -- upvalues: u10 (copy)
        local v13 = p12.mesh:Clone();
        game.Debris:AddItem(v13, 15);
        v13.Parent = workspace.Thrown;
        u10._maid:give(v13);
        v13.CFrame = p12.cframe;
        v13:FindFirstChildWhichIsA("SpecialMesh").Scale = p12.scale;

        for _, child in pairs(v13:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = p12.transparency;
            end;
        end;

        return v13;
    end;

    task.spawn(function() -- Line: 113, Name: FirstEvent
        -- upvalues: dtwait (ref), Char (copy), QuickWeld (ref), u10 (copy), PlayAttachment (ref), u8 (ref), Able (ref)
        dtwait(0.35);
        local v14 = Char;
        local script_vfx = script.vfx;
        local v15 = QuickWeld({
            FX = script_vfx.jump,
            Maid = u10._maid,
            P = v14.PrimaryPart,
            C0 = CFrame.new(0, 3.5, 0)
        });
        PlayAttachment(v15);
        u8(v15);
        local v16 = QuickWeld({
            FX = script_vfx.spin,
            Maid = u10._maid,
            P = v14.Torso,
            C0 = CFrame.new(0, 0, 0)
        });
        Able({
            On = true,
            FX = v16
        });
        v16.Parent = v14;
        v16.Name = "DoomSpin";
        dtwait(0.5);
        Able({
            On = false,
            FX = v16
        });
    end);
    wait(18);

    if not u11 then
        u11 = true;
        u10._maid:doCleaning();
    end;
end;

function v1.FirstEvent(p17) -- Line: 148
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), FirstMonsterVFX (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), dtwait (copy), EFP (copy), Utility (copy)
    local Char = p17.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local u18 = setmetatable({}, u2);
    u18._maid = Maid.new();
    local u19 = false;

    local function _() -- Line: 159
        -- upvalues: u19 (ref), u18 (copy)
        if not u19 then
            u19 = true;
            u18._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 169
        -- upvalues: u19 (ref), u18 (copy)
        if not u19 then
            u19 = true;
            u18._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 175, Name: FirstEvent
        -- upvalues: PrimaryPart (copy), QuickFX (ref), FirstMonsterVFX (ref), u18 (copy), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), dtwait (ref), EFP (ref), Utility (ref)
        local CFrame2 = PrimaryPart.CFrame;
        local v20 = QuickFX({
            FX = FirstMonsterVFX.Jump,
            Maid = u18._maid,
            Anchor = CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.5)
        });
        LifeScale({
            Scale = 1,
            FX = v20
        });
        v20:ScaleTo(1.8);
        PlayAttachment(v20);
        local v21 = QuickFX({
            FX = FirstMonsterVFX.Smoke,
            Maid = u18._maid,
            Anchor = CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.5)
        });
        LifeScale({
            Scale = 1,
            FX = v21
        });
        PlayAttachment(v21);
        local v22 = FirstMonsterVFX.Ring2:Clone();
        v22:ScaleTo(1.5);
        PlayMesh({
            T = 0,
            Model = v22,
            Anchor = CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 0),
            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
        });
        local v23 = FirstMonsterVFX.Wind:Clone();
        v23:ScaleTo(1.3);
        PlayMesh({
            T = 0.85,
            Model = v23,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 2) * CFrame.Angles(0.7853981633974483, 0, 0) * CFrame.new(0, -20, 0),
            Info = TweenInfo.new(0.5, Enum.EasingStyle.Quad)
        });
        local v24 = FirstMonsterVFX.Another:Clone();
        v24:ScaleTo(1);
        PlayMesh({
            EndT = 0,
            Model = v24,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 2) * CFrame.Angles(-2.530727415391778, 0, 0) * CFrame.new(0, 10, 0),
            Info = TweenInfo.new(0.05, Enum.EasingStyle.Quad)
        });
        dtwait(0.05);
        local v25 = FirstMonsterVFX.Ring1:Clone();
        v25:ScaleTo(1.5);
        PlayMesh({
            T = 0.5,
            Model = v25,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(-2.530727415391778, 0, 0),
            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
        });
        task.spawn(function() -- Line: 212
            -- upvalues: FirstMonsterVFX (ref), CFrame2 (copy), PrimaryPart (ref), EFP (ref), Utility (ref)
            local Effects = FirstMonsterVFX.Effects;
            local v26 = Effects.JumpDust1:Clone();
            v26.CFrame = CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
            v26.Parent = EFP;
            Utility.Debris(v26, 2);
            local v27 = Effects.JumpVFX:Clone();
            local Start = v27.Distortion.Start;
            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.fromRGB(255, 0, 0);
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 1;
            Highlight.Enabled = true;
            Highlight.Parent = Start;
            v27.Parent = EFP;
            Utility.Debris(v27, 0.5);
            Utility.vfxTween(v27.Wind, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            Utility.vfxTween(v27.Main, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            Utility.vfxTween(v27.Distortion, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
        end);
    end);
    wait(4);

    if not u19 then
        u19 = true;
        u18._maid:doCleaning();
    end;
end;

function v1.PreDive(p28) -- Line: 254
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), dtwait (copy), QuickWeld (copy), Able (copy), PlayAttachment (copy)
    local Char = p28.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u29 = setmetatable({}, u2);
    u29._maid = Maid.new();
    local u30 = false;

    local function _() -- Line: 269
        -- upvalues: u30 (ref), u29 (copy)
        if not u30 then
            u30 = true;
            u29._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 279
        -- upvalues: u30 (ref), u29 (copy)
        if not u30 then
            u30 = true;
            u29._maid:doCleaning();
        end;
    end);

    local function u33(p31) -- Line: 284
        -- upvalues: u29 (copy)
        local v32 = p31.mesh:Clone();
        game.Debris:AddItem(v32, 15);
        v32.Parent = workspace.Thrown;
        u29._maid:give(v32);
        v32.CFrame = p31.cframe;
        v32:FindFirstChildWhichIsA("SpecialMesh").Scale = p31.scale;

        for _, child in pairs(v32:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = p31.transparency;
            end;
        end;

        return v32;
    end;

    task.spawn(function() -- Line: 302, Name: FirstEvent
        -- upvalues: Char (copy), PrimaryPart (copy), u33 (copy), TweenService (ref), dtwait (ref), QuickWeld (ref), u29 (copy), Able (ref), PlayAttachment (ref)
        local MonsterPosConfrim = Char:FindFirstChild("MonsterPosConfrim");
        local _ = PrimaryPart.CFrame;

        if MonsterPosConfrim then
            CFrame.new(PrimaryPart.Position, MonsterPosConfrim.Value.Position);
        end;

        local script_vfx = script.vfx;
        local u34 = Char;
        local u35 = u33({
            scale = Vector3.new(1.88, 4.769, 1.869),
            transparency = 0,
            mesh = script_vfx.Spiral2,
            cframe = u34.PrimaryPart.CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(0.8377580409572782, 0, 0)
        });
        local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
        local u36 = {
            transparency = 1,
            scale = Vector3.new(1.88, 14.029, 1.869),
            cframe = u35.CFrame * CFrame.new(0, -8, 0) * CFrame.Angles(-3.158836506599497, 1.4354634965952562, 3.141592653589793)
        };
        task.spawn(function() -- Line: 38
            -- upvalues: u36 (copy), TweenService (ref), u35 (copy), TweenInfo_new_ret (copy)
            if u36.size then
                TweenService:Create(u35, TweenInfo_new_ret, {
                    CFrame = u36.cframe,
                    Size = u36.size
                }):Play();
            else
                TweenService:Create(u35, TweenInfo_new_ret, {
                    CFrame = u36.cframe
                }):Play();
            end;

            for _, child in pairs(u35:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, TweenInfo_new_ret, {
                        Transparency = u36.transparency
                    }):Play();
                end;
            end;

            TweenService:Create(u35:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                Scale = u36.scale
            }):Play();
        end);
        local u37 = u33({
            scale = Vector3.new(0.006, 0.003, 0.006),
            transparency = 0,
            mesh = script_vfx.windJ,
            cframe = u34.PrimaryPart.CFrame * CFrame.new(-0.52, -1, 0) * CFrame.Angles(0.8377580409572782, 0, 0)
        });
        local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
        local u38 = {
            transparency = 1,
            scale = Vector3.new(0.013, 0.003, 0.013),
            cframe = u37.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.4354634965952562, 0)
        };
        task.spawn(function() -- Line: 38
            -- upvalues: u38 (copy), TweenService (ref), u37 (copy), TweenInfo_new_ret2 (copy)
            if u38.size then
                TweenService:Create(u37, TweenInfo_new_ret2, {
                    CFrame = u38.cframe,
                    Size = u38.size
                }):Play();
            else
                TweenService:Create(u37, TweenInfo_new_ret2, {
                    CFrame = u38.cframe
                }):Play();
            end;

            for _, child in pairs(u37:GetChildren()) do
                if child:IsA("Decal") then
                    TweenService:Create(child, TweenInfo_new_ret2, {
                        Transparency = u38.transparency
                    }):Play();
                end;
            end;

            TweenService:Create(u37:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                Scale = u38.scale
            }):Play();
        end);
        task.delay(0.25, function() -- Line: 319
            -- upvalues: u33 (ref), script_vfx (copy), u34 (copy), TweenService (ref)
            local u39 = u33({
                scale = Vector3.new(0.006, 0.003, 0.006),
                transparency = 0,
                mesh = script_vfx.windJ,
                cframe = u34.PrimaryPart.CFrame * CFrame.new(-0.52, -1, 0) * CFrame.Angles(0.8377580409572782, 0, 0)
            });
            local TweenInfo_new_ret3 = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
            local u40 = {
                transparency = 1,
                scale = Vector3.new(0.013, 0.003, 0.013),
                cframe = u39.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.4354634965952562, 0)
            };
            task.spawn(function() -- Line: 38
                -- upvalues: u40 (copy), TweenService (ref), u39 (copy), TweenInfo_new_ret3 (copy)
                if u40.size then
                    TweenService:Create(u39, TweenInfo_new_ret3, {
                        CFrame = u40.cframe,
                        Size = u40.size
                    }):Play();
                else
                    TweenService:Create(u39, TweenInfo_new_ret3, {
                        CFrame = u40.cframe
                    }):Play();
                end;

                for _, child in pairs(u39:GetChildren()) do
                    if child:IsA("Decal") then
                        TweenService:Create(child, TweenInfo_new_ret3, {
                            Transparency = u40.transparency
                        }):Play();
                    end;
                end;

                TweenService:Create(u39:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                    Scale = u40.scale
                }):Play();
            end);
        end);
        task.spawn(function() -- Line: 325
            -- upvalues: u33 (ref), script_vfx (copy), u34 (copy), TweenService (ref), dtwait (ref)
            for i = 1, 3 do
                local u41 = u33({
                    scale = Vector3.new(0.326, 0.272, 0.234),
                    transparency = 0,
                    mesh = script_vfx.WINDM,
                    cframe = u34.PrimaryPart.CFrame * CFrame.new(0, 1, 1) * CFrame.Angles(-2.251474735072685, 1.5707963267948966, -1.5707963267948966)
                });
                local TweenInfo_new_ret3 = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                local u42 = {
                    transparency = 1,
                    scale = Vector3.new(1.137, 0.272, 0.234),
                    cframe = u41.CFrame * CFrame.new(-4, 0, 0) * CFrame.Angles(0, 0, 0)
                };
                task.spawn(function() -- Line: 38
                    -- upvalues: u42 (copy), TweenService (ref), u41 (copy), TweenInfo_new_ret3 (copy)
                    if u42.size then
                        TweenService:Create(u41, TweenInfo_new_ret3, {
                            CFrame = u42.cframe,
                            Size = u42.size
                        }):Play();
                    else
                        TweenService:Create(u41, TweenInfo_new_ret3, {
                            CFrame = u42.cframe
                        }):Play();
                    end;

                    for _, child in pairs(u41:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u42.transparency
                            }):Play();
                        end;
                    end;

                    TweenService:Create(u41:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u42.scale
                    }):Play();
                end);
                dtwait(0.15);
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 335
            -- upvalues: u33 (ref), script_vfx (copy), u34 (copy), TweenService (ref), dtwait (ref)
            for i = 1, 4 do
                local u43 = u33({
                    scale = Vector3.new(0.326, 0.124, 0.124),
                    transparency = 0,
                    mesh = script_vfx.Reda,
                    cframe = u34.PrimaryPart.CFrame * CFrame.new(0, 0.5, 2.45) * CFrame.Angles(2.3722515193106926, 1.5707963267948966, 0)
                });
                local TweenInfo_new_ret3 = TweenInfo.new(0.08, Enum.EasingStyle.Sine);
                local u44 = {
                    transparency = 1,
                    scale = Vector3.new(0.614, 0.1, 0.1),
                    size = Vector3.new(14.035, 0.001, 0.001),
                    cframe = u43.CFrame * CFrame.new(-2, -1, 0) * CFrame.Angles(0, 0, -0.13962634015954636)
                };
                task.spawn(function() -- Line: 38
                    -- upvalues: u44 (copy), TweenService (ref), u43 (copy), TweenInfo_new_ret3 (copy)
                    if u44.size then
                        TweenService:Create(u43, TweenInfo_new_ret3, {
                            CFrame = u44.cframe,
                            Size = u44.size
                        }):Play();
                    else
                        TweenService:Create(u43, TweenInfo_new_ret3, {
                            CFrame = u44.cframe
                        }):Play();
                    end;

                    for _, child in pairs(u43:GetChildren()) do
                        if child:IsA("Decal") then
                            TweenService:Create(child, TweenInfo_new_ret3, {
                                Transparency = u44.transparency
                            }):Play();
                        end;
                    end;

                    TweenService:Create(u43:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                        Scale = u44.scale
                    }):Play();
                end);
                dtwait(0.08);
                local _ = i;
            end;
        end);
        local v45 = QuickWeld({
            FX = script_vfx.Legaura,
            Maid = u29._maid,
            P = u34["Right Leg"],
            C0 = CFrame.new(0, 1, 0)
        });
        Able({
            On = true,
            FX = v45
        });
        PlayAttachment((QuickWeld({
            FX = script_vfx.pre,
            Maid = u29._maid,
            P = u34.PrimaryPart,
            C0 = CFrame.new(0, 0, -1)
        })));
        dtwait(0.3);
        Able({
            On = false,
            FX = v45
        });
    end);
    wait(4);

    if not u30 then
        u30 = true;
        u29._maid:doCleaning();
    end;
end;

function v1.Dive(p46) -- Line: 373
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), FirstMonsterVFX (copy), Random_new_ret (copy), TweenService (copy), PlayMesh (copy), dtwait (copy)
    local Char = p46.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local u47 = setmetatable({}, u2);
    u47._maid = Maid.new();
    local u48 = false;

    local function _() -- Line: 385
        -- upvalues: u48 (ref), u47 (copy)
        if not u48 then
            u48 = true;
            u47._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 395
        -- upvalues: u48 (ref), u47 (copy)
        if not u48 then
            u48 = true;
            u47._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 401, Name: FirstEvent
        -- upvalues: PrimaryPart (copy), QuickFX (ref), FirstMonsterVFX (ref), u47 (copy), Random_new_ret (ref), TweenService (ref), PlayMesh (ref), dtwait (ref)
        local _ = PrimaryPart.CFrame;
        local u49 = 0;
        local u50 = {};
        task.spawn(function() -- Line: 417
            -- upvalues: u49 (ref), QuickFX (ref), FirstMonsterVFX (ref), u47 (ref), PrimaryPart (ref), Random_new_ret (ref), u50 (copy), TweenService (ref), PlayMesh (ref), dtwait (ref)
            local v51 = tick();

            while tick() - v51 < 1.1 do
                u49 = u49 + 1;

                if u49 % 5 == 0 and tick() - v51 < 0.2 then
                    local v52 = {
                        FX = FirstMonsterVFX.Spiralll,
                        Maid = u47._maid
                    };
                    local v53 = PrimaryPart.CFrame * CFrame.new(0, -4.5, -5) * CFrame.Angles(0, -1.5707963267948966, -2.356194490192345) * CFrame.new(-1.5, 0, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v52.Anchor = v53 * CFrame_Angles(math.rad(math_random_ret), 0, 0);
                    local v54 = QuickFX(v52);
                    v54:ScaleTo(v54:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 0.3);
                    game.Debris:AddItem(v54, 1.5);
                    table.insert(u50, v54);

                    for _, descendant in pairs(v54:GetDescendants()) do
                        if descendant:IsA("Decal") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = 1;
                            TweenService:Create(descendant, TweenInfo.new(0.020000000000000004, Enum.EasingStyle.Sine), {
                                Transparency = Transparency
                            }):Play();
                            task.delay(0.021, function() -- Line: 434
                                -- upvalues: TweenService (ref), descendant (copy)
                                TweenService:Create(descendant, TweenInfo.new(0.03, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end);
                        elseif descendant:IsA("SpecialMesh") then
                            TweenService:Create(descendant, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                Scale = descendant.Scale * 2
                            }):Play();
                        end;
                    end;

                    local v55 = {
                        FX = FirstMonsterVFX.Real,
                        Maid = u47._maid
                    };
                    local v56 = PrimaryPart.CFrame * CFrame.new(0, -4.5, -5) * CFrame.Angles(0, -1.5707963267948966, -2.356194490192345) * CFrame.new(-1.5, 0, 0);
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret2 = math.random(0, 360);
                    v55.Anchor = v56 * CFrame_Angles2(math.rad(math_random_ret2), 0, 0);
                    local v57 = QuickFX(v55);
                    v57:ScaleTo(v57:GetScale() * Random_new_ret:NextNumber(1, 1.2) * 0.3);
                    game.Debris:AddItem(v57, 1.5);
                    table.insert(u50, v57);

                    for _, descendant in pairs(v57:GetDescendants()) do
                        if descendant:IsA("Decal") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = 1;
                            TweenService:Create(descendant, TweenInfo.new(0.03, Enum.EasingStyle.Sine), {
                                Transparency = Transparency
                            }):Play();
                            task.delay(0.031, function() -- Line: 456
                                -- upvalues: TweenService (ref), descendant (copy)
                                TweenService:Create(descendant, TweenInfo.new(0.04000000000000001, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end);
                        elseif descendant:IsA("SpecialMesh") then
                            TweenService:Create(descendant, TweenInfo.new(0.06, Enum.EasingStyle.Sine), {
                                Scale = descendant.Scale * 2
                            }):Play();
                        end;
                    end;

                    local v58 = FirstMonsterVFX.Dive4:Clone();
                    v58:ScaleTo(0.44999999999999996);
                    v58.Start.Material = Enum.Material.Neon;
                    v58.Start.Color = Color3.new(1, 0.254902, 0.00392157);
                    TweenService:Create(v58.Start, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Color = Color3.fromRGB(0, 0, 0)
                    }):Play();
                    PlayMesh({
                        T = 0,
                        Model = v58,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -3.5, -4) * CFrame.Angles(-2.356194490192345, 0, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                end;

                for _, v in pairs(u50) do
                    if v:IsA("Model") then
                        if v.Name == "Spiralll" then
                            v:PivotTo(v:GetPivot() * CFrame.Angles(0.20943951023931956, 0, 0));
                        else
                            v:PivotTo(v:GetPivot() * CFrame.Angles(0.06981317007977318, 0, 0));
                        end;
                    end;
                end;

                dtwait(0.01);
            end;
        end);
    end);
    wait(4);

    if not u48 then
        u48 = true;
        u47._maid:doCleaning();
    end;
end;

function v1.DiveImpact(u59) -- Line: 534
    -- upvalues: u2 (copy), Maid (copy), QuickWeld (copy), PlayAttachment (copy), u8 (copy)
    local Char = u59.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local u60 = setmetatable({}, u2);
    u60._maid = Maid.new();
    local u61 = false;

    local function _() -- Line: 545
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 555
        -- upvalues: u61 (ref), u60 (copy)
        if not u61 then
            u61 = true;
            u60._maid:doCleaning();
        end;
    end);

    local function thingable(p62, p63, p64) -- Line: 560
        for _, descendant in pairs(p62:GetDescendants()) do
            if descendant:IsA(p64) then
                descendant.Enabled = p63;
            end;
        end;
    end;

    local function _(p65) -- Line: 567
        -- upvalues: u60 (copy)
        local v66 = p65.mesh:Clone();
        game.Debris:AddItem(v66, 15);
        v66.Parent = workspace.Thrown;
        u60._maid:give(v66);
        v66.CFrame = p65.cframe;
        local v67 = v66:FindFirstChildWhichIsA("SpecialMesh");

        if v67 then
            v67.Scale = p65.scale;

            for _, child in pairs(v66:GetChildren()) do
                if child:IsA("Decal") then
                    child.Transparency = p65.transparency;
                end;
            end;
        end;

        return v66;
    end;

    task.spawn(function() -- Line: 590, Name: DiveImpact
        -- upvalues: u59 (copy), QuickWeld (ref), u60 (copy), Char (copy), PlayAttachment (ref), u8 (ref)
        local _ = u59.Data.Anchor;
        local v68 = QuickWeld({
            FX = script.vfx.impact,
            Maid = u60._maid,
            P = Char.PrimaryPart,
            C0 = CFrame.new(0, 0.9, 1)
        });
        PlayAttachment(v68);
        u8(v68);
    end);
    wait(4);

    if not u61 then
        u61 = true;
        u60._maid:doCleaning();
    end;
end;

function v1.SecondJump(p69) -- Line: 612
    -- upvalues: u2 (copy), Maid (copy), FirstMonsterVFX (copy), Utility (copy), PlayTween (copy)
    local Char = p69.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u70 = setmetatable({}, u2);
    u70._maid = Maid.new();
    local u71 = false;

    local function _() -- Line: 624
        -- upvalues: u71 (ref), u70 (copy)
        if not u71 then
            u71 = true;
            u70._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 634
        -- upvalues: u71 (ref), u70 (copy)
        if not u71 then
            u71 = true;
            u70._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 640, Name: SecondJump
        -- upvalues: FirstMonsterVFX (ref), Char (copy), Utility (ref), PlayTween (ref)
        task.spawn(function() -- Line: 644
            -- upvalues: FirstMonsterVFX (ref), Char (ref), Utility (ref), PlayTween (ref)
            task.spawn(function() -- Line: 645
                -- upvalues: FirstMonsterVFX (ref), Char (ref), Utility (ref), PlayTween (ref)
                local Effects = FirstMonsterVFX.Effects;
                local u72 = {};
                local u73 = Effects.Trails.Attachment:Clone();
                u73.Parent = Char["Right Arm"];
                task.delay(0.9, function() -- Line: 669
                    -- upvalues: Utility (ref), u73 (copy)
                    Utility.ToggleVFX(u73, false);
                end);
                table.insert(u72, u73);
                local u74 = Effects.Trails.Attachment:Clone();
                u74.Parent = Char["Left Arm"];
                task.delay(0.9, function() -- Line: 677
                    -- upvalues: Utility (ref), u74 (copy)
                    Utility.ToggleVFX(u74, false);
                end);
                table.insert(u72, u74);
                local u75 = Effects.Trails.Attachment:Clone();
                u75.Parent = Char["Right Leg"];
                task.delay(0.9, function() -- Line: 685
                    -- upvalues: Utility (ref), u75 (copy)
                    Utility.ToggleVFX(u75, false);
                end);
                table.insert(u72, u75);
                local u76 = Effects.Trails.Attachment:Clone();
                u76.Parent = Char["Left Leg"];
                task.delay(0.9, function() -- Line: 693
                    -- upvalues: Utility (ref), u76 (copy)
                    Utility.ToggleVFX(u76, false);
                end);
                table.insert(u72, u76);
                task.delay(0.9, function() -- Line: 699
                    -- upvalues: u72 (copy), PlayTween (ref)
                    for _, v in pairs(u72) do
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("Trail") then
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

                        game.Debris:AddItem(v, 0.5);
                    end;
                end);
            end);
        end);
    end);
    wait(4);

    if not u71 then
        u71 = true;
        u70._maid:doCleaning();
    end;
end;

function v1.SecondDive(p77) -- Line: 732
    -- upvalues: u2 (copy), Maid (copy), FirstMonsterVFX (copy), dtwait (copy), EFP (copy), Utility (copy)
    local Char = p77.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u78 = setmetatable({}, u2);
    u78._maid = Maid.new();
    local u79 = false;

    local function _() -- Line: 744
        -- upvalues: u79 (ref), u78 (copy)
        if not u79 then
            u79 = true;
            u78._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 754
        -- upvalues: u79 (ref), u78 (copy)
        if not u79 then
            u79 = true;
            u78._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 760, Name: SecondDive
        -- upvalues: FirstMonsterVFX (ref), dtwait (ref), PrimaryPart (copy), EFP (ref), Utility (ref)
        task.spawn(function() -- Line: 764
            -- upvalues: FirstMonsterVFX (ref), dtwait (ref), PrimaryPart (ref), EFP (ref), Utility (ref)
            local Effects = FirstMonsterVFX.Effects;
            dtwait(0.15);
            local v80 = Effects.DiveVFX2:Clone();
            v80:PivotTo(PrimaryPart.CFrame);
            v80.Parent = EFP;
            Utility.Debris(v80, 2);
            Utility.Emit(v80);

            for _, v in pairs({ v80.Distortion.Start, v80.ShockwaveGlass.Start }) do
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = Color3.fromRGB(255, 0, 0);
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 1;
                Highlight.Enabled = true;
                Highlight.Parent = v;
            end;

            Utility.vfxTween(v80.Distortion, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.Shockwave, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.Shockwave2, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.ShockwaveGlass, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.WindRing, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.Wind, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.Wind3, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            Utility.vfxTween(v80.WindDecal2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
        end);
    end);
    wait(4);

    if not u79 then
        u79 = true;
        u78._maid:doCleaning();
    end;
end;

function v1.SecondImpact(u81) -- Line: 813
    -- upvalues: u2 (copy), Maid (copy), FirstMonsterVFX (copy), EFP (copy), Utility (copy)
    local Char = u81.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u82 = setmetatable({}, u2);
    u82._maid = Maid.new();
    local u83 = false;

    local function _() -- Line: 825
        -- upvalues: u83 (ref), u82 (copy)
        if not u83 then
            u83 = true;
            u82._maid:doCleaning();
        end;
    end;

    task.delay(4, function() -- Line: 835
        -- upvalues: u83 (ref), u82 (copy)
        if not u83 then
            u83 = true;
            u82._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 841, Name: SecondImpact
        -- upvalues: u81 (copy), FirstMonsterVFX (ref), PrimaryPart (copy), EFP (ref), Utility (ref)
        task.spawn(function() -- Line: 845
            -- upvalues: u81 (ref), FirstMonsterVFX (ref), PrimaryPart (ref), EFP (ref), Utility (ref)
            local Anchor = u81.Data.Anchor;
            local Effects = FirstMonsterVFX.Effects;
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };
            local v84 = game.Workspace:Raycast(Anchor.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);
            local v85 = Effects.Slam2:Clone();
            local _, v86, _ = PrimaryPart.CFrame:ToOrientation();

            if v84 then
                v85.CFrame = CFrame.new(v84.Position) * CFrame.new(0, v86, 0) * CFrame.new(0, 0, -4);
            end;

            v85.Parent = EFP;
            Utility.Emit(v85);
            Utility.Debris(v85, 2.5);
            Utility.Tween(v85.Attachment2.PointLight, TweenInfo.new(0.3), {
                Brightness = 0
            });
            local CFrame_new_ret = CFrame.new(v85.Position + Vector3.new(0, 15, 0));
            local Position = CFrame_new_ret.Position;
            local LookVector = CFrame_new_ret.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            local v87 = Effects.Ring:Clone();
            v87.Size = Vector3.new(0, 14, 0);
            v87.Color = Color3.fromRGB(248, 25, 25);
            v87.CFrame = CFrame.new(Position, Position + Vector3_new_ret) * CFrame.Angles(0, 1.5707963267948966, 0);
            v87.Parent = EFP;
            v87.Transparency = 0.75;
            Utility.Tween(v87, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = Vector3.new(35, 0.001, 35),
                Transparency = 1,
                CFrame = v87.CFrame + Vector3.new(0, -15, 0)
            });
            Utility.Debris(v87, 0.2);
            local v88 = Effects.Shockwave:Clone();
            v88.Parent = EFP;
            v88:PivotTo(v85.CFrame);
            Utility.Debris(v88, 0.45);
            Utility.vfxTween(v88, TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
            local v89 = Effects.Shockwave2:Clone();
            v89.Parent = EFP;
            v89:PivotTo(v85.CFrame);
            Utility.Debris(v89, 0.45);
            Utility.vfxTween(v89, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            local v90 = Effects.Wind:Clone();
            v90.Parent = EFP;
            v90:PivotTo(v85.CFrame);
            Utility.Debris(v90, 0.25);
            Utility.vfxTween(v90, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
        end);
    end);
    wait(4);

    if not u83 then
        u83 = true;
        u82._maid:doCleaning();
    end;
end;

return v1;