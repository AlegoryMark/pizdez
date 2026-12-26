-- ModuleScript: FajinAdditions
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinAdditions

-- Decompiled with Potassium's decompiler.

local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local _ = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
local script_vfx = script.vfx;
local u1 = {};
u1.__index = u1;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local script_LightningModule = require(script.LightningModule);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
local v2 = { workspace.Built };
local v3 = {};

for _, child in pairs(workspace.Map:GetChildren()) do
    if tostring(child) ~= "Benchs" then
        table.insert(v2, child);
    end;
end;

RaycastParams_new_ret.FilterDescendantsInstances = v2;

function v3.FirstEvent(u4) -- Line: 53
    -- upvalues: u1 (copy), Maid (copy), TweenService (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), PlayMesh (copy), dtwait (copy), Able (copy)
    local Char = u4.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u5 = setmetatable({}, u1);
    u5._maid = Maid.new();
    local u6 = false;

    local function Clean() -- Line: 64
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end;

    task.delay(7, function() -- Line: 71
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end);

    local function _(u7) -- Line: 75
        task.delay(8, function() -- Line: 76
            -- upvalues: u7 (copy)
            if u7 and u7.Parent then
                u7:Destroy();
            end;
        end);
    end;

    task.spawn(function() -- Line: 83, Name: FirstEvent
        -- upvalues: u4 (copy), HumanoidRootPart (copy), u5 (copy), Char (copy), TweenService (ref), QuickFX (ref), script_vfx (ref), PlayAttachment (ref), PlayMesh (ref), dtwait (ref), Able (ref)
        local Charging = u4.Charging;
        local CFrame2 = HumanoidRootPart.CFrame;
        local v8 = CFrame2 * CFrame.new(0, 3.5, 0);
        local u9 = u5._maid:give(Instance.new("Highlight"));
        u9.FillColor = Color3.new(255, 0, 0);
        u9.FillTransparency = -3;
        u9.OutlineTransparency = 1;
        u9.Parent = Char;
        TweenService:Create(u9, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        task.delay(5, function() -- Line: 95
            -- upvalues: u9 (copy)
            if u9 and u9.Parent then
                u9:Destroy();
            end;
        end);
        local u10 = QuickFX({
            FX = script_vfx.Start,
            Maid = u5._maid,
            Anchor = CFrame2 * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        });
        PlayAttachment(u10);
        task.delay(8, function() -- Line: 76
            -- upvalues: u10 (copy)
            if u10 and u10.Parent then
                u10:Destroy();
            end;
        end);
        local u11 = script_vfx.Ring1:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u11 (copy)
            if u11 and u11.Parent then
                u11:Destroy();
            end;
        end);
        u11:ScaleTo(1);
        u11:PivotTo(v8 * CFrame.Angles(1.5707963267948966, 0, 0));
        PlayMesh({
            Model = u11,
            Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
        });
        local u12 = script_vfx.Ring2:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u12 (copy)
            if u12 and u12.Parent then
                u12:Destroy();
            end;
        end);
        u12:ScaleTo(0.3);
        u12:PivotTo(v8 * CFrame.Angles(3.141592653589793, 0, 0));
        PlayMesh({
            Model = u12,
            Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
        });
        local u13 = script_vfx.Orb:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u13 (copy)
            if u13 and u13.Parent then
                u13:Destroy();
            end;
        end);
        u13:ScaleTo(0.7);
        u13:PivotTo(CFrame2 * CFrame.Angles(1.5707963267948966, 0, 0));
        PlayMesh({
            Model = u13,
            Info = TweenInfo.new(0.8, Enum.EasingStyle.Sine)
        });
        local u14 = script_vfx.WindDecal2:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u14 (copy)
            if u14 and u14.Parent then
                u14:Destroy();
            end;
        end);
        u14:ScaleTo(1);
        u14:PivotTo(v8 * CFrame.Angles(0, 0, 1.5707963267948966));
        PlayMesh({
            Model = u14,
            Info = TweenInfo.new(2.4, Enum.EasingStyle.Exponential)
        });
        local u15 = u5._maid:give(Instance.new("PointLight"));
        task.delay(8, function() -- Line: 76
            -- upvalues: u15 (copy)
            if u15 and u15.Parent then
                u15:Destroy();
            end;
        end);
        u15.Brightness = 5;
        u15.Range = 20;
        u15.Color = Color3.new(1, 0, 0);
        u15.Parent = Char.Torso;
        TweenService:Create(u15, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Range = 0
        }):Play();
        local u16 = script_vfx.SPur:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u16 (copy)
            if u16 and u16.Parent then
                u16:Destroy();
            end;
        end);
        u16:ScaleTo(0.65);
        u16:PivotTo(CFrame2 * CFrame.Angles(3.141592653589793, 0, 0));
        PlayMesh({
            Model = u16,
            Info = TweenInfo.new(1.8, Enum.EasingStyle.Exponential)
        });
        local u17 = script_vfx.Wind:Clone();
        task.delay(8, function() -- Line: 76
            -- upvalues: u17 (copy)
            if u17 and u17.Parent then
                u17:Destroy();
            end;
        end);
        u17:ScaleTo(0.45);
        u17:PivotTo(CFrame2 * CFrame.new(0, -1, 0) * CFrame.Angles(3.141592653589793, 0, 0));
        PlayMesh({
            Model = u17,
            Info = TweenInfo.new(2.8, Enum.EasingStyle.Exponential)
        });
        task.wait(0.1);
        local u18 = Char == game.Players.LocalPlayer.Character;
        local CFrame_Angles_ret = CFrame.Angles(0, -0.2617993877991494, 0);
        local u19 = {
            Effect = "Camshake",
            Intensity = 0.3
        };

        local function Secondary() -- Line: 154
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), CFrame2 (copy), TweenService (ref), Charging (copy), CFrame_Angles_ret (copy), u18 (copy), u19 (copy), dtwait (ref), Able (ref)
            local u20 = QuickFX({
                FX = script_vfx.Suck,
                Maid = u5._maid,
                Anchor = CFrame2 * CFrame.new(0, -1.5, 0)
            });
            task.delay(8, function() -- Line: 76
                -- upvalues: u20 (copy)
                if u20 and u20.Parent then
                    u20:Destroy();
                end;
            end);

            for _, descendant in ipairs(u20:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.TimeScale = 0.3;
                    TweenService:Create(descendant, TweenInfo.new(6, Enum.EasingStyle.Sine), {
                        TimeScale = 1
                    }):Play();
                end;
            end;

            local u21 = QuickFX({
                FX = script_vfx.Second,
                Maid = u5._maid,
                Anchor = CFrame2 * CFrame.new(0, -2.4, 0)
            });
            task.delay(8, function() -- Line: 76
                -- upvalues: u21 (copy)
                if u21 and u21.Parent then
                    u21:Destroy();
                end;
            end);
            local u22 = 0;
            local u23 = {};
            local u24 = 0;
            local u25 = {};

            for _, descendant in ipairs(u21:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                    u22 = u22 + 1;
                    u23[u22] = descendant;
                elseif descendant:IsA("ObjectValue") then
                    descendant:SetAttribute("Enabled", true);
                    u24 = u24 + 1;
                    u25[u24] = descendant;
                end;
            end;

            task.spawn(function() -- Line: 183
                -- upvalues: Charging (ref), u21 (copy), CFrame_Angles_ret (ref), u18 (ref), u19 (ref), dtwait (ref)
                local v26 = tick();
                local v27 = 0;

                while tick() - v26 < 3 and (Charging and Charging.Parent) do
                    v27 = v27 + 1;
                    u21:PivotTo(u21:GetPivot() * CFrame_Angles_ret);

                    if u18 and v27 % 2 == 0 then
                        shared.repfire(u19);
                    end;

                    dtwait(0.15);
                end;
            end);

            local function v32() -- Line: 199
                -- upvalues: u22 (ref), u23 (copy), u24 (ref), u25 (copy), Able (ref), u20 (copy)
                for i = 1, u22 do
                    local v28 = u23[i];
                    local v29;

                    if v28 and v28.Parent then
                        v28.Enabled = false;
                        v29 = i;
                    else
                        v29 = i;
                    end;
                end;

                for i = 1, u24 do
                    local v30 = u25[i];
                    local v31;

                    if v30 and v30.Parent then
                        v30:SetAttribute("Enabled", false);
                        v31 = i;
                    else
                        v31 = i;
                    end;
                end;

                Able({
                    On = false,
                    FX = u20
                });
            end;

            if Charging and Charging.Parent then
                u5._maid:give(Charging.Destroying:Once(v32));
            else
                v32();
            end;
        end;

        (function() -- Line: 218
            -- upvalues: Char (ref), u5 (ref), script_vfx (ref), Charging (copy)
            local v33 = { Char["Right Arm"], Char["Left Arm"] };
            local u34 = 0;
            local u35 = {};

            for i = 1, 2 do
                local u36 = u5._maid:give(script_vfx.Spin.Spin:Clone());
                task.delay(8, function() -- Line: 76
                    -- upvalues: u36 (copy)
                    if u36 and u36.Parent then
                        u36:Destroy();
                    end;
                end);
                u36.Parent = v33[i];
                local _ = i;

                for _, descendant in ipairs(u36:GetDescendants()) do
                    if descendant:IsA("ObjectValue") then
                        descendant:SetAttribute("Emit", true);
                        u34 = u34 + 1;
                        u35[u34] = descendant;
                    end;
                end;
            end;

            local function v39() -- Line: 239
                -- upvalues: u34 (ref), u35 (copy)
                for i = 1, u34 do
                    local v37 = u35[i];
                    local v38;

                    if v37 and v37.Parent then
                        v37:SetAttribute("Enabled", false);
                        v38 = i;
                    else
                        v38 = i;
                    end;
                end;
            end;

            if Charging and Charging.Parent then
                u5._maid:give(Charging.Destroying:Once(v39));
            else
                v39();
            end;
        end)();
        Secondary();
    end);
    wait(6);

    if not u6 then
        u6 = true;
        u5._maid:doCleaning();
    end;
end;

function v3.DashEvent(p40) -- Line: 263
    -- upvalues: u1 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), Able (copy), PlayAttachment (copy), Random_new_ret (copy), script_LightningModule (copy), dtwait (copy)
    local Char = p40.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u41 = setmetatable({}, u1);
    u41._maid = Maid.new();
    local u42 = false;

    local function _() -- Line: 274
        -- upvalues: u42 (ref), u41 (copy)
        if not u42 then
            u42 = true;
            u41._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 281
        -- upvalues: u42 (ref), u41 (copy)
        if not u42 then
            u42 = true;
            u41._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 287, Name: DashEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u41 (copy), HumanoidRootPart (copy), Able (ref), PlayAttachment (ref), Random_new_ret (ref), script_LightningModule (ref), Char (copy), dtwait (ref)
        local function _(p43) -- Line: 289
            game.Debris:AddItem(p43, 8);
        end;

        warn("Yo g");
        local v44 = QuickFX({
            FX = script_vfx.Dash,
            Maid = u41._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -10)
        });
        Able({
            On = false,
            FX = v44
        });
        PlayAttachment(v44);
        game.Debris:AddItem(v44, 8);
        local u45 = QuickFX({
            FX = script_vfx.Proj2,
            Maid = u41._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local v46 = QuickFX({
            FX = script_vfx.EZ,
            Maid = u41._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0)
        });
        game.Debris:AddItem(u45, 8);
        game.Debris:AddItem(v46, 8);
        PlayAttachment(v46);
        task.delay(0.4, function() -- Line: 315
            -- upvalues: u45 (copy)
            for _, descendant in pairs(u45:GetDescendants()) do
                if descendant:IsA("ObjectValue") then
                    descendant:SetAttribute("Enabled", false);
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end);
        task.spawn(function() -- Line: 324
            -- upvalues: u45 (copy), Random_new_ret (ref), script_LightningModule (ref), Char (ref), HumanoidRootPart (ref), dtwait (ref)
            local v47 = tick();
            local v48 = 0;

            while tick() - v47 < 1 do
                if not (u45 and u45.Parent) then
                    return;
                end;

                v48 = v48 + 1;

                if v48 % 3 == 0 and tick() - v47 < 0.45 then
                    local Color3_fromRGB_ret = Color3.fromRGB(203, 18, 18);
                    local v49 = Random_new_ret:NextNumber(0.3, 0.5) * 0.5;
                    script_LightningModule.new(Char.Torso, HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-50, 50), 0, Random_new_ret:NextNumber(-30, -20)).Position, {
                        ArcSway = 11,
                        WanderRadius = 6,
                        WanderSpeed = 0.1,
                        ThicknessJitter = 0.5,
                        SegmentCount = 6,
                        JitterIntensity = 5,
                        Width = 1,
                        Color = Color3_fromRGB_ret,
                        SecondaryColor = Color3_fromRGB_ret,
                        Duration = v49,
                        CylinderSize = Random_new_ret:NextNumber(3, 5)
                    });
                end;

                u45:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 3.141592653589793, 0));
                dtwait(0.04);
            end;
        end);
    end);
    wait(10);

    if not u42 then
        u42 = true;
        u41._maid:doCleaning();
    end;
end;

return v3;