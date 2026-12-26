-- ModuleScript: IronOnslaught
-- Path: ReplicatedStorage/Resources/Shinji/Effects/IronOnslaught

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceMap = ClientHooks.WorkspaceMap;
local WorkspaceBorders = ClientHooks.WorkspaceBorders;
local RockParams = ClientHooks.RockParams;
local GroundLooks = ClientHooks.GroundLooks;
local LocalSettings = ClientHooks.LocalSettings;
local PlayerGui = ClientHooks.PlayerGui;
local AwakeningBarFrame = ClientHooks.AwakeningBarFrame;
local SkillsUI = ClientHooks.SkillsUI;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local VoxelShared = ClientHooks.VoxelShared;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local BezierCurve = ClientHooks.BezierCurve;
local ConsoleLockOnHandler = ClientHooks.ConsoleLockOnHandler;
local _ = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = nil;
local u2 = nil;
local u3 = nil;
local u4 = nil;
ClientHooks.OnCharacter(function(p5) -- Line: 32
    -- upvalues: u1 (ref), u2 (ref), u3 (ref), u4 (ref)
    u1 = p5;
    u2 = p5:WaitForChild("HumanoidRootPart");
    u3 = p5:WaitForChild("Humanoid");
    u4 = p5:WaitForChild("Head");
end);

return {
    IOU1FC = function(p6) -- Line: 41, Name: IOU1FC
        -- upvalues: SFXService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), u1 (ref), TweenService (copy), u2 (ref)
        local U = p6.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtPreCutsceneUserHit1");
        local CFrame2 = U.HumanoidRootPart.CFrame;
        local u7 = CFrame2 * CFrame.new(0, 2.15, 0);
        local u8 = nil;

        local function Preset1() -- Line: 49
            -- upvalues: Assets (ref), u7 (copy), CFrame2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u8 (ref)
            local Preset1 = Assets.Particles.Shinji.IronOnslaughtGrab.Preset1;
            local v9 = Preset1.LightWind1:Clone();
            v9.CFrame = u7 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v10 = Preset1.GroundSw:Clone();
            v10.CFrame = u7;
            local v11 = Preset1.ring:Clone();
            v11.CFrame = CFrame2 * CFrame.new(0, 6.445, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
            local v12 = Preset1.mesh:Clone();
            v12.CFrame = CFrame2 * CFrame.new(0, -2.15, 0);
            v9.Parent = WorkspaceVFX;
            v10.Parent = WorkspaceVFX;
            v11.Parent = WorkspaceVFX;
            v12.Parent = WorkspaceVFX;
            VFXService.Wind1(v9, 0.075, 1.075, "Y", "Y", false, false, true);
            VFXService.Wind4(v10, 0.5, 2.15, "Y", false, false, true);
            VFXService.Wind1(v11, 0.175, 1.075, "Y", "Y", true, true, true);
            VFXService.Wind1(v12, 1.175, 1.6125, "Y", "Y", false, false, true);
            Debris.AddItem(v9, 4);
            Debris.AddItem(v10, 4);
            Debris.AddItem(v11, 4);
            Debris.AddItem(v12, 4);
            Debris.AddItem(u8, 4);
        end;

        local User1 = Assets.Particles.Shinji.IronOnslaughtGrab.User1;
        User1.Trail.Trails:Clone().Parent = U.Torso;
        u8 = User1.Contact:Clone();
        u8.CFrame = CFrame2;
        u8.Parent = WorkspaceVFX;
        Preset1();
        VFXService.EmitParticlesInInstance(u8);

        if U == u1 then
            local u13 = SFXService.PlaySound("IronOnslaughtCutsceneMusicHit1");
            local u14 = SFXService.PlaySound("IronOnslaughtBuildupHit1");
            local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v15 = {
                Volume = 0
            };
            local u16 = TweenService:Create(u13, TweenInfo_new_ret, v15);
            local u17 = TweenService:Create(u14, TweenInfo_new_ret, v15);
            u16.Completed:Once(function() -- Line: 88
                -- upvalues: u13 (copy)
                if u13 ~= nil and u13.Parent ~= nil then
                    u13:Destroy();
                end;
            end);
            u17.Completed:Once(function() -- Line: 91
                -- upvalues: u14 (copy)
                if u14 ~= nil and u14.Parent ~= nil then
                    u14:Destroy();
                end;
            end);
            VFXService.CreateBind(u1, "IronOnslaughtSFX", function() -- Line: 94
                -- upvalues: u16 (copy), u17 (copy)
                if u16 ~= nil then
                    u16:Play();
                end;

                if u17 ~= nil then
                    u17:Play();
                end;
            end);
            VFXService.ShakeCamera(0, 0.35, 25, 0.3, 0.3, 0.3);
        else
            if not p6.N then
                SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtCutsceneMusicHit1");
            end;

            if (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
                VFXService.ShakeCamera(0, 0.35, 25, 0.3, 0.3, 0.3);
            end;
        end;
    end,

    IOH1S = function(p18) -- Line: 110, Name: IOH1S
        -- upvalues: SFXService (copy), u1 (ref), TweenService (copy), VFXService (copy)
        local V = p18.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(V.Torso, "IronOnslaughtPreCutsceneVictimHit1");

        if V == u1 then
            local u19 = SFXService.PlaySound("IronOnslaughtCutsceneMusicHit1");
            local u20 = SFXService.PlaySound("IronOnslaughtBuildupHit1");
            local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v21 = {
                Volume = 0
            };
            local u22 = TweenService:Create(u19, TweenInfo_new_ret, v21);
            local u23 = TweenService:Create(u20, TweenInfo_new_ret, v21);
            u22.Completed:Once(function() -- Line: 122
                -- upvalues: u19 (copy)
                if u19 ~= nil and u19.Parent ~= nil then
                    u19:Destroy();
                end;
            end);
            u23.Completed:Once(function() -- Line: 125
                -- upvalues: u20 (copy)
                if u20 ~= nil and u20.Parent ~= nil then
                    u20:Destroy();
                end;
            end);
            VFXService.CreateBind(u1, "IronOnslaughtSFX", function() -- Line: 128
                -- upvalues: u22 (copy), u23 (copy)
                if u22 ~= nil then
                    u22:Play();
                end;

                if u23 ~= nil then
                    u23:Play();
                end;
            end);
        end;
    end,

    EIOSFX = function(p24) -- Line: 136, Name: EIOSFX
        -- upvalues: VFXService (copy), u1 (ref)
        VFXService.DestroyBind(u1, "IronOnslaughtSFX", true);
    end,

    IOLaunch = function(p25) -- Line: 142, Name: IOLaunch
        -- upvalues: SFXService (copy), Assets (copy), TweenService (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local C = p25.C;

        if not p25.N then
            SFXService.PlaySoundAtCFrame(C, "IronOnslaughtLaunch");
        end;

        local Finish = Assets.Particles.Shinji.IronOnslaughtGrab.Finish;
        local v26 = Finish.BeamSet:Clone();
        local Main = v26.Main;
        v26:PivotTo(C * CFrame.Angles(-1.5707963267948966, math.random(-3, 3), 0) * CFrame.new(0, -10, 0));
        local v27 = math.random(75, 125) * 0.01 / 0.35;
        local v28 = math.random(75, 125) * 0.01 / 0.35;
        local TweenInfo_new_ret = TweenInfo.new(2.142857142857143, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(v27, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret3 = TweenInfo.new(v28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret4 = TweenInfo.new(0.7142857142857143, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret5 = TweenInfo.new(v27 / 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret6 = TweenInfo.new(v28 / 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret7 = TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret8 = TweenInfo.new(1.6666666666666667, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret9 = TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local TweenInfo_new_ret10 = TweenInfo.new(0.5833333333333334, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local v29 = TweenService:Create(Main.LongBeams, TweenInfo_new_ret, {
            Orientation = Vector3.new(0, -180, 0)
        });
        local B1 = Main.B1;
        local v30 = {};
        local Position = Main.B1.Position;
        local v31 = math.random(1, 5) * 4;
        v30.Position = Position + vector.create(0, v31, 0);
        local Orientation = Main.B1.Orientation;
        local v32 = -math.random(75, 270);
        v30.Orientation = Orientation + vector.create(0, v32, 0);
        local v33 = TweenService:Create(B1, TweenInfo_new_ret2, v30);
        local B2 = Main.B2;
        local v34 = {};
        local Position2 = Main.B2.Position;
        local v35 = math.random(1, 5) * 4;
        v34.Position = Position2 + vector.create(0, v35, 0);
        local Orientation2 = Main.B2.Orientation;
        local v36 = -math.random(75, 270);
        v34.Orientation = Orientation2 + vector.create(0, v36, 0);
        local v37 = TweenService:Create(B2, TweenInfo_new_ret3, v34);
        local v38 = Finish.Start:Clone();
        v38.CFrame = C * CFrame.new(0, -8, 0) * CFrame.Angles(-1.5707963267948966, math.random(-3, 3), 0);
        local v39 = Finish.LightWind1:Clone();
        v39.CFrame = C * CFrame.new(0, 4, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v40 = Finish.ring:Clone();
        v40.CFrame = C * CFrame.new(0, 12, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v41 = Finish.mesh:Clone();
        v41.CFrame = C * CFrame.new(0, -4, 0);
        local v42 = Finish.Emit:Clone();
        v42.CFrame = C;
        local v43 = Finish.KickBeams:Clone();
        v43.CFrame = C * CFrame.new(0, 0, -105);
        v38.Parent = WorkspaceVFX;
        v39.Parent = WorkspaceVFX;
        v40.Parent = WorkspaceVFX;
        v41.Parent = WorkspaceVFX;
        v42.Parent = WorkspaceVFX;
        v43.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v42);
        VFXService.Wind7(v38, 0.1225, 1, "Y", "Y", "Y", false, false, true, true);
        VFXService.Wind1(v39, 0.0525, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind1(v40, 0.1225, 0.5, "Y", "Y", true, true, true);
        VFXService.Wind1(v41, 0.5075, 0.75, "Y", "Y", false, false, true);
        TweenService:Create(v43, TweenInfo.new(1.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            CFrame = v43.CFrame * CFrame.Angles(0, 0, 3.141592653589793)
        }):Play();
        local v44 = {
            Width0 = 0,
            Width1 = 0
        };

        for _, v in Main.LongBeams:QueryDescendants("Beam") do
            if v.Texture == "rbxassetid://91080988765384" then
                TweenService:Create(v, TweenInfo_new_ret4, v44):Play();
            else
                TweenService:Create(v, TweenInfo_new_ret, v44):Play();
            end;
        end;

        for _, v in Main.B1:QueryDescendants("Beam") do
            if v.Texture == "rbxassetid://91080988765384" then
                TweenService:Create(v, TweenInfo_new_ret5, v44):Play();
            else
                TweenService:Create(v, TweenInfo_new_ret2, v44):Play();
            end;
        end;

        for _, v in Main.B2:QueryDescendants("Beam") do
            if v.Texture == "rbxassetid://91080988765384" then
                TweenService:Create(v, TweenInfo_new_ret6, v44):Play();
            else
                TweenService:Create(v, TweenInfo_new_ret3, v44):Play();
            end;
        end;

        for _, v in v42.BeamSetV2:QueryDescendants("Beam") do
            if v.Texture == "rbxassetid://91080988765384" then
                TweenService:Create(v, TweenInfo_new_ret8, v44):Play();
            else
                TweenService:Create(v, TweenInfo_new_ret7, v44):Play();
            end;

            VFXService.TweenBeamTransparency(v, 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
        end;

        for _, v in v43:QueryDescendants("Beam") do
            if v.Texture == "rbxassetid://91080988765384" then
                TweenService:Create(v, TweenInfo_new_ret10, v44):Play();
            else
                TweenService:Create(v, TweenInfo_new_ret9, v44):Play();
            end;
        end;

        v29:Play();
        v33:Play();
        v37:Play();
        task.spawn(function() -- Line: 242
            -- upvalues: WorkspaceVFX (ref), TweenService (ref), Finish (copy), C (copy), Debris (ref)
            local function ScaleTo(p45, p46) -- Line: 243
                -- upvalues: WorkspaceVFX (ref)
                local Model = Instance.new("Model");
                Model.Parent = WorkspaceVFX;
                local Parent = p46.Parent;
                p46.Parent = Model;
                Model:ScaleTo(p45);
                p46.Parent = Parent;
                Model:Destroy();
            end;

            local function PlayTextures(u47, u48, p49) -- Line: 252
                -- upvalues: TweenService (ref)
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 1;
                local u50 = #u47;
                local v51 = TweenService:Create(NumberValue, TweenInfo.new(p49, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Value = u50
                });
                task.spawn(function() -- Line: 257
                    -- upvalues: u48 (copy), NumberValue (copy), u47 (copy), u50 (copy)
                    while u48 ~= nil and u48.Parent ~= nil do
                        local math_round_ret = math.round(NumberValue.Value);
                        u48.Texture = u47[math_round_ret];

                        if math_round_ret == u50 then
                            break;
                        end;

                        task.wait();
                    end;
                end);
                v51:Play();
            end;

            local TweenInfo_new_ret11 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local TweenInfo_new_ret12 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local CFrame_new_ret = CFrame.new(0, 1.5707963267948966, 0);
            local v52 = { "rbxassetid://76508773890396", "rbxassetid://114259281325560", "rbxassetid://101720521107808", "rbxassetid://84740039985978", "rbxassetid://80824117863253", "rbxassetid://92987444224720", "rbxassetid://136900352509079", "rbxassetid://136900352509079", "rbxassetid://109959947533044", "rbxassetid://127377617421166", "rbxassetid://106210381914505", "rbxassetid://110366006505219", "rbxassetid://88639831732486", "rbxassetid://131563362551552", "rbxassetid://114856855353731" };
            local v53 = { "rbxassetid://118298936836112", "rbxassetid://118835598129843", "rbxassetid://92817072803277", "rbxassetid://134123708718713", "rbxassetid://120042390640635", "rbxassetid://81421836228236", "rbxassetid://124863242469257", "rbxassetid://102502021025669", "rbxassetid://92316323106851", "rbxassetid://117725045016229", "rbxassetid://106394482953619", "rbxassetid://82455815260404", "rbxassetid://92010931864898" };
            local v54 = { "rbxassetid://101693828539984", "rbxassetid://93970305700030", "rbxassetid://100639059859540", "rbxassetid://138220376901517", "rbxassetid://128277394368311", "rbxassetid://89927134165383", "rbxassetid://102530277029510", "rbxassetid://75387589876413", "rbxassetid://100750754616171", "rbxassetid://124517014484327", "rbxassetid://101289929391275" };

            for i = 1, 8 do
                local v55 = -math.random(0, 80);
                local v56 = Finish.Lightning1:Clone();
                v56.Parent = WorkspaceVFX;
                local v57 = math.random(14, 26) * 0.1;
                local Model = Instance.new("Model");
                Model.Parent = WorkspaceVFX;
                local Parent = v56.Parent;
                v56.Parent = Model;
                Model:ScaleTo(v57);
                v56.Parent = Parent;
                Model:Destroy();
                local v58 = C * CFrame.new(0, 4.125, v55);
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(-180, 180);
                local math_rad_ret = math.rad(math_random_ret);
                local math_random_ret2 = math.random(-35, 35);
                v56.CFrame = v58 * CFrame_Angles(-1.5707963267948966, math_rad_ret, (math.rad(math_random_ret2)));
                local v59 = -math.random(0, 80);
                local v60 = Finish.Lightning2:Clone();
                v60.Parent = WorkspaceVFX;
                local v61 = math.random(14, 26) * 0.1;
                local Model2 = Instance.new("Model");
                Model2.Parent = WorkspaceVFX;
                local Parent2 = v60.Parent;
                v60.Parent = Model2;
                Model2:ScaleTo(v61);
                v60.Parent = Parent2;
                Model2:Destroy();
                local v62 = C * CFrame.new(0, 6.6, v59);
                local CFrame_Angles2 = CFrame.Angles;
                local math_random_ret3 = math.random(-180, 180);
                local math_rad_ret2 = math.rad(math_random_ret3);
                local math_random_ret4 = math.random(-35, 35);
                v60.CFrame = v62 * CFrame_Angles2(-1.5707963267948966, math_rad_ret2, (math.rad(math_random_ret4)));
                local v63 = -math.random(15, 90);
                local v64 = Finish.Wind1:Clone();
                v64.Parent = WorkspaceVFX;
                local v65 = math.random(15, 30) * 0.1;
                local Model3 = Instance.new("Model");
                Model3.Parent = WorkspaceVFX;
                local Parent3 = v64.Parent;
                v64.Parent = Model3;
                Model3:ScaleTo(v65);
                v64.Parent = Parent3;
                Model3:Destroy();
                local Scale = v64.Mesh.Scale;
                local v66 = C * CFrame.new(0, 0, v63);
                local CFrame_Angles3 = CFrame.Angles;
                local math_random_ret5 = math.random(-180, 180);
                local math_rad_ret3 = math.rad(math_random_ret5);
                local math_random_ret6 = math.random(-25, 25);
                v64.CFrame = v66 * CFrame_Angles3(-1.5707963267948966, math_rad_ret3, (math.rad(math_random_ret6)));
                TweenService:Create(v56.Mesh, TweenInfo_new_ret11, {
                    Scale = v56.Mesh.Scale * 1.35
                }):Play();
                TweenService:Create(v64.Mesh, TweenInfo_new_ret12, {
                    Scale = vector.create(Scale.X, Scale.Y / 1.5, Scale.Z)
                }):Play();
                TweenService:Create(v64, TweenInfo_new_ret11, {
                    CFrame = v64.CFrame * CFrame_new_ret
                }):Play();
                PlayTextures(v52, v56.Decal, 0.35);
                PlayTextures(v53, v60.Decal, 0.35);
                PlayTextures(v54, v64.Decal, 0.5);
                Debris.AddItem(v56, 0.6);
                Debris.AddItem(v60, 0.6);
                Debris.AddItem(v64, 0.6);
                task.wait(0.1);
                local _ = i;
            end;
        end);
        Debris.AddItem(v26, 8.5);
        Debris.AddItem(v38, 8.5);
        Debris.AddItem(v39, 8.5);
        Debris.AddItem(v40, 8.5);
        Debris.AddItem(v41, 8.5);
        Debris.AddItem(v42, 8.5);
        Debris.AddItem(v43, 8.5);
    end,

    IOU1FR = function(p67) -- Line: 359, Name: IOU1FR
        -- upvalues: Assets (copy), WorkspaceVFX (copy), u1 (ref), u2 (ref), VFXService (copy), Debris (copy)
        local U = p67.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local FirstRelease = Assets.Particles.Shinji.IronOnslaughtGrab.FirstRelease;
        local v68 = FirstRelease.GroundSw:Clone();
        v68.CFrame = CFrame2 * CFrame.new(0, 2.35, 0);
        local v69 = FirstRelease.ThrustMesh:Clone();
        v69.CFrame = CFrame2 * CFrame.new(0, 0, -3.525) * CFrame.Angles(0, 3.141592653589793, 0);
        local v70 = FirstRelease.WindSwirl:Clone();
        local CFrame_new_ret = CFrame.new(0, 0, -2.35);
        v70.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v71 = FirstRelease.SW:Clone();
        v71.CFrame = CFrame2 * CFrame.new(0, 0, -1.175) * CFrame.Angles(1.5707963267948966, 0, 0);
        local v72 = FirstRelease.ring:Clone();
        v72.CFrame = CFrame2 * CFrame.new(0, 0, -21.15) * CFrame.Angles(-1.5707963267948966, math.random(-3, 3), 0);
        local v73 = FirstRelease.LightWind1:Clone();
        v73.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v74 = FirstRelease.Emit:Clone();
        v74.CFrame = CFrame2;
        v68.Parent = WorkspaceVFX;
        v69.Parent = WorkspaceVFX;
        v70.Parent = WorkspaceVFX;
        v71.Parent = WorkspaceVFX;
        v72.Parent = WorkspaceVFX;
        v73.Parent = WorkspaceVFX;
        v74.Parent = WorkspaceVFX;

        if U == u1 or (u2.Position - U.HumanoidRootPart.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.4, 29, 0.375, 0.375, 0.375);
        end;

        VFXService.EmitParticlesInInstance(v74);
        VFXService.Wind4(v68, 0.85, 2.35, "Y", false, false, true);
        VFXService.Wind5(v69, 0.425, 2.35, "Z", "Z", false, false, true, true);
        VFXService.Wind7(v70, 0.2975, 2.35, "Y", "Y", "Y", false, false, true, false);
        VFXService.Wind6(v71, 0.425, 2.35, "Y", false, false, true);
        VFXService.Wind1(v72, 0.2975, 2.35, "Y", "Y", true, true, true);
        VFXService.Wind7(v73, 0.14875, 2.35, "Y", "Y", "Y", false, false, true, false);
        Debris.AddItem(v68, 4);
        Debris.AddItem(v69, 4);
        Debris.AddItem(v70, 4);
        Debris.AddItem(v71, 4);
        Debris.AddItem(v72, 4);
        Debris.AddItem(v73, 4);
        Debris.AddItem(v74, 4);
    end,

    IOU1C2 = function(p75) -- Line: 408, Name: IOU1C2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), u2 (ref), Debris (copy)
        local U = p75.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v76 = Assets.Particles.Shinji.IronOnslaughtGrab.User1.Contact2:Clone();
        v76.CFrame = U.HumanoidRootPart.CFrame;
        v76.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v76);

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.35, 25, 0.3, 0.3, 0.3);
        end;

        Debris.AddItem(v76, 4.25);
    end,

    IOU1RS = function(p77) -- Line: 423, Name: IOU1RS
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), u2 (ref), Debris (copy)
        local U = p77.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local RunStart = Assets.Particles.Shinji.IronOnslaughtGrab.RunStart;
        local v78 = RunStart.Emit:Clone();
        v78.CFrame = CFrame2;
        local v79 = RunStart.LightWind1:Clone();
        v79.CFrame = CFrame2 * CFrame.new(0, 3, -5) * CFrame.Angles(0, 0, 3.141592653589793);
        local v80 = RunStart.MeshPart1:Clone();
        v80.CFrame = CFrame2 * CFrame.new(0, 1.5, -5);
        local v81 = RunStart.Shock3:Clone();
        v81.CFrame = CFrame2 * CFrame.new(0, 0, -5) * CFrame.Angles(0, math.random(-3, 3), 3.141592653589793);
        local v82 = RunStart.ring:Clone();
        v82.CFrame = CFrame2 * CFrame.new(0, 6.75, -5);
        v79.Parent = WorkspaceVFX;
        v80.Parent = WorkspaceVFX;
        v81.Parent = WorkspaceVFX;
        v82.Parent = WorkspaceVFX;
        v78.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v78);
        VFXService.Wind1(v79, 0.15, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind1(v80, 0.35, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind9(v81, 0.25, 1.5, "Y", false, false, true, true);
        VFXService.Wind1(v82, 0.35, 1, "Y", "Y", true, true, true);

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.4, 35, 0.08, 0.08, 0.08);
        end;

        Debris.AddItem(v79, 4);
        Debris.AddItem(v80, 4);
        Debris.AddItem(v81, 4);
        Debris.AddItem(v82, 4);
        Debris.AddItem(v78, 4);
    end,

    IOU1K2 = function(p83) -- Line: 460, Name: IOU1K2
        -- upvalues: SFXService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), TweenService (copy), u2 (ref), Debris (copy)
        local U = p83.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if not p83.f then
            SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtPreCutsceneUserHit3");
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
        local Kick2 = Assets.Particles.Shinji.IronOnslaughtGrab.Kick2;
        local v84 = Kick2.ring:Clone();
        v84.CFrame = CFrame2 * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v85 = Kick2.ring2:Clone();
        v85.CFrame = CFrame2 * CFrame.new(0, 0, -3.75) * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v86 = Kick2.mesh:Clone();
        v86.CFrame = CFrame2 * CFrame.new(0, 0, -31.5) * CFrame_Angles_ret;
        local v87 = Kick2.ring3:Clone();
        v87.CFrame = CFrame2 * CFrame.new(0, 0, -38.25) * CFrame_Angles_ret;
        local v88 = Kick2.Emit:Clone();
        v88.CFrame = CFrame2;
        v84.Parent = WorkspaceVFX;
        v85.Parent = WorkspaceVFX;
        v86.Parent = WorkspaceVFX;
        v87.Parent = WorkspaceVFX;
        v88.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v88);
        VFXService.Wind6(v84, 3.75, -1.125, "Y", true, true, true);
        VFXService.Wind6(v85, 0.75, 4.5, "Y", true, true, true);
        VFXService.Wind1(v86, 1, -3.375, "Y", "Y", false, false, true);
        VFXService.Wind1(v87, 0.5, -3.375, "Y", "Y", true, true, true);

        if U == u1 then
            if not p83.f then
                local u89 = SFXService.PlaySound("IronOnslaughtCutsceneMusicHit3");
                local u90 = SFXService.PlaySound("IronOnslaughtBuildupHit3");
                local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local v91 = {
                    Volume = 0
                };
                local u92 = TweenService:Create(u89, TweenInfo_new_ret, v91);
                local u93 = TweenService:Create(u90, TweenInfo_new_ret, v91);
                u92.Completed:Once(function() -- Line: 499
                    -- upvalues: u89 (copy)
                    if u89 ~= nil and u89.Parent ~= nil then
                        u89:Destroy();
                    end;
                end);
                u93.Completed:Once(function() -- Line: 502
                    -- upvalues: u90 (copy)
                    if u90 ~= nil and u90.Parent ~= nil then
                        u90:Destroy();
                    end;
                end);
                VFXService.CreateBind(u1, "IronOnslaughtSFX", function() -- Line: 505
                    -- upvalues: u92 (copy), u93 (copy)
                    if u92 ~= nil then
                        u92:Play();
                    end;

                    if u93 ~= nil then
                        u93:Play();
                    end;
                end);
            end;

            VFXService.ShakeCamera(0, 0.4, 31, 0.35, 0.35, 0.35);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
            if not (p83.f or p83.N) then
                SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtCutsceneMusicHit3");
            end;

            VFXService.ShakeCamera(0, 0.4, 31, 0.35, 0.35, 0.35);
        elseif not (p83.f or p83.N) then
            SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtCutsceneMusicHit3");
        end;

        Debris.AddItem(v84, 4);
        Debris.AddItem(v85, 4);
        Debris.AddItem(v86, 4);
        Debris.AddItem(v87, 4);
        Debris.AddItem(v88, 4);
    end,

    IOU1K2S = function(p94) -- Line: 529, Name: IOU1K2S
        -- upvalues: SFXService (copy), u1 (ref), TweenService (copy), VFXService (copy)
        local V = p94.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(V.Torso, "IronOnslaughtPreCutsceneVictimHit3");

        if V == u1 then
            local u95 = SFXService.PlaySound("IronOnslaughtCutsceneMusicHit3");
            local u96 = SFXService.PlaySound("IronOnslaughtBuildupHit3");
            local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v97 = {
                Volume = 0
            };
            local u98 = TweenService:Create(u95, TweenInfo_new_ret, v97);
            local u99 = TweenService:Create(u96, TweenInfo_new_ret, v97);
            u98.Completed:Once(function() -- Line: 541
                -- upvalues: u95 (copy)
                if u95 ~= nil and u95.Parent ~= nil then
                    u95:Destroy();
                end;
            end);
            u99.Completed:Once(function() -- Line: 544
                -- upvalues: u96 (copy)
                if u96 ~= nil and u96.Parent ~= nil then
                    u96:Destroy();
                end;
            end);
            VFXService.CreateBind(u1, "IronOnslaughtSFX", function() -- Line: 547
                -- upvalues: u98 (copy), u99 (copy)
                if u98 ~= nil then
                    u98:Play();
                end;

                if u99 ~= nil then
                    u99:Play();
                end;
            end);
            VFXService.ShakeCamera(0, 0.4, 31, 0.35, 0.35, 0.35);
        end;
    end,

    IOU1T = function(p100) -- Line: 556, Name: IOU1T
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), u2 (ref), Debris (copy)
        local U = p100.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v101 = Assets.Particles.Shinji.IronOnslaughtGrab.Twitch:Clone();
        v101.CFrame = U.HumanoidRootPart.CFrame;
        v101.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v101);

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.275, 35, 0.08, 0.08, 0.08);
        end;

        Debris.AddItem(v101, 4);
    end,

    IOContact2 = function(p102) -- Line: 571, Name: IOContact2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p102.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local u103 = CFrame2 * CFrame.new(0, 2.15, 0);
        local u104 = nil;

        local function v109() -- Line: 579
            -- upvalues: Assets (ref), u103 (copy), CFrame2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u104 (ref)
            local Preset1 = Assets.Particles.Shinji.IronOnslaughtGrab.Preset1;
            local v105 = Preset1.LightWind1:Clone();
            v105.CFrame = u103 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v106 = Preset1.GroundSw:Clone();
            v106.CFrame = u103;
            local v107 = Preset1.ring:Clone();
            v107.CFrame = CFrame2 * CFrame.new(0, 6.445, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
            local v108 = Preset1.mesh:Clone();
            v108.CFrame = CFrame2 * CFrame.new(0, -2.15, 0);
            v105.Parent = WorkspaceVFX;
            v106.Parent = WorkspaceVFX;
            v107.Parent = WorkspaceVFX;
            v108.Parent = WorkspaceVFX;
            VFXService.Wind1(v105, 0.075, 1.075, "Y", "Y", false, false, true);
            VFXService.Wind4(v106, 0.5, 2.15, "Y", false, false, true);
            VFXService.Wind1(v107, 0.175, 1.075, "Y", "Y", true, true, true);
            VFXService.Wind1(v108, 1.175, 1.6125, "Y", "Y", false, false, true);
            Debris.AddItem(v105, 4);
            Debris.AddItem(v106, 4);
            Debris.AddItem(v107, 4);
            Debris.AddItem(v108, 4);
            Debris.AddItem(u104, 4);
            Debris.AddItem(nil, 4);
        end;

        local IronOnslaughtGrab = Assets.Particles.Shinji.IronOnslaughtGrab;
        local v110 = IronOnslaughtGrab.Kick.LightWind2:Clone();
        v110.CFrame = CFrame2 * CFrame.new(0, 1, 3) * CFrame.Angles(math.random(-3, 3), math.random(-3, 3), math.random(-3, 3));
        u104 = IronOnslaughtGrab.PunchContactEndOut:Clone();
        u104.CFrame = CFrame2;
        v110.Parent = WorkspaceVFX;
        u104.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(u104);
        v109();
        VFXService.Wind9(v110, 4, 1.5, "Y", false, false, true, true);
        Debris.AddItem(v110, 2.75);
    end,

    IOOut = function(p111) -- Line: 618, Name: IOOut
        -- upvalues: Animations (copy), SFXService (copy)
        local U = p111.U;
        local V = p111.V;

        if U ~= nil and U.Parent ~= nil then
            for _, v in U.Humanoid.Animator:GetPlayingAnimationTracks() do
                v:Stop();
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. Animations.IronOnslaughtOutUser;
            local v112 = U.Humanoid.Animator:LoadAnimation(Animation);
            Animation:Destroy();
            v112.Priority = Enum.AnimationPriority.Action4;
            v112:Play(0);
            SFXService.PlaySoundInInstance(U.Torso, "IronOnslaughtCutsceneOutsideUser");
        end;

        if V ~= nil and V.Parent ~= nil then
            for _, v in V.Humanoid.Animator:GetPlayingAnimationTracks() do
                v:Stop();
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. Animations.IronOnslaughtOutVictim;
            Animation.Name = "IOVictimAnimation";
            local v113 = V.Humanoid.Animator:LoadAnimation(Animation);
            Animation:Destroy();
            v113.Priority = Enum.AnimationPriority.Action4;
            v113:Play(0);
            SFXService.PlaySoundInInstance(V.Torso, "IronOnslaughtCutsceneOutsideVictim");
        end;
    end,

    IOOutStop = function(p114) -- Line: 652, Name: IOOutStop
        -- upvalues: TweenService (copy)
        local V = p114.V;

        if V ~= nil and V.Parent ~= nil then
            for _, v in V.Humanoid.Animator:GetPlayingAnimationTracks() do
                if v.Animation.Name == "IOVictimAnimation" then
                    v:Stop(0);
                end;
            end;

            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v115 = {
                Volume = 0
            };

            for _, child in V.Torso:GetChildren() do
                if child:IsA("Sound") and (child.Name == "IronOnslaughtCutsceneOutsideVictim" or (child.Name == "IronOnslaughtCutsceneMusicHit1" or child.Name == "IronOnslaughtCutsceneMusicHit3")) then
                    local v116 = TweenService:Create(child, TweenInfo_new_ret, v115);
                    v116.Completed:Once(function() -- Line: 668
                        -- upvalues: child (copy)
                        if child ~= nil and child.Parent ~= nil then
                            child:Destroy();
                        end;
                    end);
                    v116:Play();
                end;
            end;
        end;
    end,

    IOContact = function(p117) -- Line: 678, Name: IOContact
        -- upvalues: TweenService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), RockParams (copy), PartCache (copy), GroundLooks (copy), u1 (ref)
        local U = p117.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u118 = { "rbxassetid://76508773890396", "rbxassetid://114259281325560", "rbxassetid://101720521107808", "rbxassetid://84740039985978", "rbxassetid://80824117863253", "rbxassetid://92987444224720", "rbxassetid://136900352509079", "rbxassetid://136900352509079", "rbxassetid://109959947533044", "rbxassetid://127377617421166", "rbxassetid://106210381914505", "rbxassetid://110366006505219", "rbxassetid://88639831732486", "rbxassetid://131563362551552", "rbxassetid://114856855353731" };
        local u119 = { "rbxassetid://118298936836112", "rbxassetid://118835598129843", "rbxassetid://92817072803277", "rbxassetid://134123708718713", "rbxassetid://120042390640635", "rbxassetid://81421836228236", "rbxassetid://124863242469257", "rbxassetid://102502021025669", "rbxassetid://92316323106851", "rbxassetid://117725045016229", "rbxassetid://106394482953619", "rbxassetid://82455815260404", "rbxassetid://92010931864898" };

        local function u125(u120, u121, p122) -- Line: 717
            -- upvalues: TweenService (ref)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local u123 = #u120;
            local v124 = TweenService:Create(NumberValue, TweenInfo.new(p122, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = u123
            });
            task.spawn(function() -- Line: 722
                -- upvalues: u121 (copy), NumberValue (copy), u120 (copy), u123 (copy)
                while u121 ~= nil and u121.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u121.Texture = u120[math_round_ret];

                    if math_round_ret == u123 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v124:Play();
        end;

        local Contact = Assets.Particles.Shinji.IronOnslaughtGrab.Contact;
        local v126 = Contact.Part2Contact:Clone();
        v126.Attach.Part0 = U.HumanoidRootPart;
        v126.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v126);
        local CFrame_new_ret = CFrame.new(0, 4.5, -23.5);
        local v127 = Contact.ring:Clone();
        v127.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
        v127.Parent = WorkspaceVFX;
        VFXService.Wind1(v127, 0.35, 0.75, "Y", "Y", true, true, true);
        local CFrame_new_ret2 = CFrame.new(0, -1.5, -23.5);
        local CFrame_new_ret3 = CFrame.new(0, 6, -23.5);

        local function Function1() -- Line: 752
            -- upvalues: U (copy), CFrame_new_ret (copy), Contact (copy), WorkspaceVFX (ref), CFrame_new_ret2 (copy), VFXService (ref), Debris (ref)
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v128 = CFrame2 * CFrame_new_ret;
            local v129 = Contact.LightWind1:Clone();
            v129.CFrame = v128 * CFrame.Angles(0, math.random(-3, 3), 0);
            v129.Parent = WorkspaceVFX;
            local v130 = Contact.Wave:Clone();
            v130.CFrame = v128;
            local v131 = Contact.mesh:Clone();
            v131.CFrame = CFrame2 * CFrame_new_ret2;
            v129.Parent = WorkspaceVFX;
            v130.Parent = WorkspaceVFX;
            v131.Parent = WorkspaceVFX;
            VFXService.Wind1(v129, 0.45, 0.75, "Y", "Y", false, false, true);
            VFXService.Wind2(v130, 1, 1.5, "Y", false, false, true);
            VFXService.Wind1(v131, 1.45, 1.125, "Y", "Y", false, false, true);
            Debris.AddItem(v129, 3.5);
            Debris.AddItem(v130, 3.5);
            Debris.AddItem(v131, 3.5);
        end;

        local function Function2() -- Line: 773
            -- upvalues: U (copy), Contact (copy), CFrame_new_ret3 (copy), CFrame_new_ret (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v132 = Contact.mesh:Clone();
            v132.CFrame = CFrame2 * CFrame_new_ret3;
            local v133 = Contact.ring:Clone();
            v133.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.random(-3, 3), 0);
            v132.Parent = WorkspaceVFX;
            v133.Parent = WorkspaceVFX;
            VFXService.Wind3(v132, 0.75, 2.175, false, false, true);
            VFXService.Wind1(v133, 0.35, 0.75, "Y", "Y", true, true, true);
            Debris.AddItem(v132, 3.5);
            Debris.AddItem(v133, 3.5);
        end;

        local function _(p134, p135) -- Line: 787
            -- upvalues: WorkspaceVFX (ref)
            local Model = Instance.new("Model");
            Model.Parent = WorkspaceVFX;
            local Parent = p135.Parent;
            p135.Parent = Model;
            Model:ScaleTo(p134);
            p135.Parent = Parent;
            Model:Destroy();
        end;

        local CFrame_new_ret4 = CFrame.new(0, 4.125, -23.5);
        local CFrame_new_ret5 = CFrame.new(0, 6.6, -23.5);

        local function Function3() -- Line: 799
            -- upvalues: U (copy), Contact (copy), WorkspaceVFX (ref), CFrame_new_ret4 (copy), CFrame_new_ret5 (copy), u125 (copy), u118 (copy), u119 (copy), Debris (ref)
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v136 = Contact.Lightning1:Clone();
            v136.Parent = WorkspaceVFX;
            local v137 = math.random(7, 13) * 0.1;
            local Model = Instance.new("Model");
            Model.Parent = WorkspaceVFX;
            local Parent = v136.Parent;
            v136.Parent = Model;
            Model:ScaleTo(v137);
            v136.Parent = Parent;
            Model:Destroy();
            local v138 = Contact.Lightning2:Clone();
            v138.Parent = WorkspaceVFX;
            local v139 = math.random(7, 13) * 0.1;
            local Model2 = Instance.new("Model");
            Model2.Parent = WorkspaceVFX;
            local Parent2 = v138.Parent;
            v138.Parent = Model2;
            Model2:ScaleTo(v139);
            v138.Parent = Parent2;
            Model2:Destroy();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-35, 35);
            v136.CFrame = CFrame2 * CFrame_new_ret4 * CFrame_Angles(0, math_rad_ret, (math.rad(math_random_ret2)));
            local CFrame_Angles2 = CFrame.Angles;
            local math_random_ret3 = math.random(-180, 180);
            local math_rad_ret2 = math.rad(math_random_ret3);
            local math_random_ret4 = math.random(-35, 35);
            v138.CFrame = CFrame2 * CFrame_new_ret5 * CFrame_Angles2(0, math_rad_ret2, (math.rad(math_random_ret4)));
            v136.Parent = WorkspaceVFX;
            v138.Parent = WorkspaceVFX;
            u125(u118, v136.Decal, 0.35);
            u125(u119, v138.Decal, 0.35);
            Debris.AddItem(v136, 0.4);
            Debris.AddItem(v138, 0.4);
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 818
            -- upvalues: U (copy), Function1 (copy), Function2 (copy), Function3 (copy)
            local v140 = 0;

            while U ~= nil and U.Parent ~= nil do
                local v141 = v140 + 1;

                if v141 % 2 == 0 then
                    task.spawn(Function1);
                end;

                if v141 % 4 == 0 then
                    task.spawn(Function2);
                end;

                task.spawn(Function3);
                v140 = v141 >= 4 and 0 or v141;
                task.wait(0.25);
            end;
        end);
        local CFrame_new_ret6 = CFrame.new(0.5, 2, -24.5);
        local task_spawn_ret2 = task.spawn(function() -- Line: 839
            -- upvalues: U (copy), CFrame_new_ret6 (copy), RockParams (ref), PartCache (ref), GroundLooks (ref), TweenService (ref)
            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

            while U ~= nil and U.Parent ~= nil do
                local CFrame2 = U.HumanoidRootPart.CFrame;
                local math_random_ret = math.random(-180, 180);
                local v142 = -math.random(8, 25);
                local v143 = CFrame2 * CFrame_new_ret6 * CFrame.Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 0, v142);
                local v144 = workspace:Raycast(v143.Position, Vector3.new(0, -300, 0), RockParams);

                if v144 then
                    local math_random_ret2 = math.random(2, 4);
                    local math_random_ret3 = math.random(-360, 360);
                    local math_random_ret4 = math.random(-360, 360);
                    local math_random_ret5 = math.random(-360, 360);
                    local v145 = math.random(5, 12) * 0.1;
                    local Part = PartCache:GetPart();
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = true;
                    Part.Position = v144.Position;
                    Part.Orientation = vector.create(math_random_ret3, math_random_ret4, math_random_ret5);
                    local Instance2 = v144.Instance;

                    if GroundLooks[Instance2.Material] then
                        Part.Material = GroundLooks[Instance2.Material].Material;
                        Part.Color = GroundLooks[Instance2.Material].Color;
                    else
                        Part.Color = Instance2.Color;
                        Part.Material = Instance2.Material;
                    end;

                    Part.Transparency = 0;
                    Part.Size = Vector3.new(0, 0, 0);
                    TweenService:Create(Part, TweenInfo_new_ret, {
                        Size = vector.create(math_random_ret2, math_random_ret2, math_random_ret2)
                    }):Play();
                    local TweenInfo_new_ret2 = TweenInfo.new(v145, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local v146 = {};
                    local Position = Part.Position;
                    local math_random_ret6 = math.random(5, 25);
                    v146.Position = Position + vector.create(0, math_random_ret6, 0);
                    v146.Orientation = vector.create(math_random_ret3, math_random_ret4, math_random_ret5);
                    local v147 = TweenService:Create(Part, TweenInfo_new_ret2, v146);
                    v147.Completed:Once(function() -- Line: 873
                        -- upvalues: PartCache (ref), Part (copy)
                        PartCache:ReturnPart(Part);
                    end);
                    v147:Play();
                    local u148 = TweenService:Create(Part, TweenInfo.new(v145 - 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = Vector3.new(0, 0, 0)
                    });
                    task.delay(0.25, function() -- Line: 878
                        -- upvalues: u148 (copy)
                        if u148 ~= nil then
                            u148:Play();
                        end;
                    end);
                end;

                task.wait(0.1);
            end;
        end);

        if U == u1 then
            local Configuration = Instance.new("Configuration");
            Configuration.Name = "IOCamFX1";
            Configuration.Parent = u1;
            Configuration:Destroy();
        end;

        task.delay(1.85, function() -- Line: 893
            -- upvalues: task_spawn_ret (ref), task_spawn_ret2 (ref)
            pcall(function() -- Line: 894
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;
            pcall(function() -- Line: 898
                -- upvalues: task_spawn_ret2 (ref)
                task.cancel(task_spawn_ret2);
            end);
            task_spawn_ret2 = nil;
        end);
        Debris.AddItem(v126, 4);
        Debris.AddItem(v127, 4);

        for _, child in U.Torso:GetChildren() do
            if child:GetAttribute("IO") then
                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("Trail") then
                        descendant.Enabled = false;
                    end;
                end;

                Debris.AddItem(child, 2);
            end;
        end;
    end,

    IOContactV = function(p149) -- Line: 917, Name: IOContactV
        -- upvalues: u1 (ref)
        local Configuration = Instance.new("Configuration");
        Configuration.Name = "IOCamFX1";
        Configuration.Parent = u1;
        Configuration:Destroy();
    end,

    IOAuraFarm = function(p150) -- Line: 926, Name: IOAuraFarm
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p150.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v151 = Assets.Particles.Shinji.IronOnslaughtGrab.AuraFarm:Clone();
        v151.Attach.Part0 = U.HumanoidRootPart;
        v151.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v151);

        if U == u1 then
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.275, 35, 0.08, 0.08, 0, true, true);
        end;

        Debris.AddItem(v151, 4);
    end,

    IOAFS = function(p152) -- Line: 942, Name: IOAFS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.275, 35, 0.08, 0.08, 0, true, true);
    end,

    IOInvis = function(p153) -- Line: 948, Name: IOInvis
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy), VFXService (copy), u1 (ref), workspace_CurrentCamera (copy), BezierCurve (copy)
        local U = p153.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Invisible = Assets.Particles.Shinji.IronOnslaughtGrab.Invisible;
        local N = p153.N;

        local function RandomBeamsSlash(p154) -- Line: 954
            -- upvalues: Invisible (copy), WorkspaceVFX (ref), TweenService (ref), Debris (ref)
            local math_random_ret = math.random(-7, 7);
            local math_random_ret2 = math.random(-360, 360);
            local math_random_ret3 = math.random(-7, 7);
            local v155 = Invisible.BeamSlash:Clone();
            v155.CFrame = p154 * CFrame.Angles(math.rad(math_random_ret), math.rad(math_random_ret2), (math.rad(math_random_ret3)));
            v155.Parent = WorkspaceVFX;
            TweenService:Create(v155.Beam, TweenInfo.new(0.04875, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Width0 = 0,
                Width1 = 0
            }):Play();
            local Attachment = v155.Attachment;
            local TweenInfo_new_ret = TweenInfo.new(0.11375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local v156 = {};
            local Orientation = v155.Attachment.Orientation;
            local math_random_ret4 = math.random(180, 360);
            v156.Orientation = Orientation + vector.create(0, math_random_ret4, 0);
            TweenService:Create(Attachment, TweenInfo_new_ret, v156):Play();
            Debris.AddItem(v155, 0.5);
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;

        if N > 3 then
            if N > 3 then
                local u157 = Invisible.TrailPart:Clone();
                local TweenInfo_new_ret = TweenInfo.new(0.07, Enum.EasingStyle.Linear);
                local v158 = nil;
                local v159 = nil;

                if N == 4 then
                    v158 = CFrame.new(
                        -0.0760498047,
                        -1.49001002,
                        14.7357187,
                        0.729808509,
                        -0.0650058687,
                        -0.680554092,
                        0.522754073,
                        0.69458878,
                        0.494241476,
                        0.440576613,
                        -0.716464043,
                        0.54089886
                    );
                    v159 = CFrame.new(
                        -1.97996521,
                        2.5678854,
                        5.51344681,
                        -0.256187558,
                        -0.591772079,
                        0.764312625,
                        -0.603960633,
                        0.715354025,
                        0.351426095,
                        -0.754718184,
                        -0.37158373,
                        -0.540671825
                    );
                elseif N == 5 then
                    v158 = CFrame.new(
                        -1.79220581,
                        1.73927927,
                        8.81377602,
                        -0.358099908,
                        0.37440598,
                        -0.855327129,
                        -0.562034607,
                        0.645077407,
                        0.517679513,
                        0.745574594,
                        0.666104496,
                        -0.0205730796
                    );
                    v159 = CFrame.new(
                        -0.451644897,
                        -0.872067451,
                        14.8670692,
                        -0.477156997,
                        0.34849444,
                        -0.806766987,
                        -0.50168097,
                        0.645717978,
                        0.575642943,
                        0.721552134,
                        0.67941165,
                        -0.133275777
                    );
                elseif N == 6 then
                    v158 = CFrame.new(
                        -0.131072998,
                        -0.92888546,
                        12.6969633,
                        -0.202088848,
                        0.149877518,
                        -0.967831016,
                        -0.933930755,
                        0.268018216,
                        0.236515373,
                        0.294844627,
                        0.951684237,
                        0.085811764
                    );
                    v159 = CFrame.new(
                        -0.0547180176,
                        -0.503454924,
                        5.62677193,
                        -0.137805194,
                        -0.435652137,
                        0.889503777,
                        -0.307460725,
                        0.872521877,
                        0.379701912,
                        -0.941529453,
                        -0.221162543,
                        -0.254183948
                    );
                elseif N == 7 then
                    v158 = CFrame.new(
                        0.617996216,
                        -0.858943701,
                        7.70396996,
                        -0.558920681,
                        0.388968498,
                        -0.732332706,
                        -0.468542904,
                        0.58052057,
                        0.665930331,
                        0.684160233,
                        0.715331495,
                        -0.142216593
                    );
                    v159 = CFrame.new(
                        -1.24636841,
                        1.62440872,
                        8.72194672,
                        0.789147019,
                        -0.35374999,
                        0.502103567,
                        -0.306056023,
                        0.482285917,
                        0.820810556,
                        -0.532519221,
                        -0.801411986,
                        0.272327155
                    );
                elseif N == 8 then
                    v158 = CFrame.new(
                        -0.906448364,
                        1.4281435,
                        9.09214878,
                        0.868425488,
                        -0.335986584,
                        0.364623338,
                        -0.211774692,
                        0.41358918,
                        0.885491729,
                        -0.448317558,
                        -0.846201539,
                        0.288017958
                    );
                    v159 = CFrame.new(
                        -1.17774963,
                        2.5858736,
                        7.64095402,
                        0.971651077,
                        -0.120054722,
                        0.203668907,
                        -4.09781933e-8,
                        0.861472607,
                        0.507803977,
                        -0.236419454,
                        -0.493408263,
                        0.837050796
                    );
                elseif N == 9 then
                    v158 = CFrame.new(
                        -0.612518311,
                        1.18998289,
                        8.41591549,
                        -0.956371605,
                        -0.165968746,
                        -0.240432501,
                        -0.20538196,
                        0.967230439,
                        0.149278983,
                        0.207777917,
                        0.192146674,
                        -0.959118366
                    );
                    v159 = CFrame.new(
                        -0.34677124,
                        -0.76214385,
                        15.4849701,
                        0.68157959,
                        7.4505806e-9,
                        -0.731743991,
                        -0.230289102,
                        0.94918704,
                        -0.214501694,
                        0.694561899,
                        0.314712644,
                        0.64694649
                    );
                elseif N == 10 then
                    v158 = CFrame.new(
                        -0.657150269,
                        -1.20274401,
                        12.7179394,
                        -0.446706295,
                        -0.729295313,
                        0.518248856,
                        -0.425607026,
                        0.682735264,
                        0.593911946,
                        -0.78696388,
                        0.044733882,
                        -0.61537528
                    );
                    v159 = CFrame.new(
                        0.0000762939453,
                        -0.889528275,
                        5.20925808,
                        -0.851779103,
                        0.0343166515,
                        -0.522776008,
                        -0.249989599,
                        0.850301266,
                        0.46313414,
                        0.460410237,
                        0.525176525,
                        -0.715689898
                    );
                elseif N == 11 then
                    v158 = CFrame.new(
                        -0.489318848,
                        0.225959063,
                        8.29433918,
                        -0.678263426,
                        -0.293915927,
                        0.673477769,
                        -0.624408245,
                        0.713717163,
                        -0.317368478,
                        -0.387392789,
                        -0.635784388,
                        -0.66761148
                    );
                    v159 = CFrame.new(
                        -0.0000457763672,
                        -0.230822563,
                        14.828413,
                        0.972279966,
                        -0.00187133625,
                        0.233812153,
                        -0.110839888,
                        0.876786292,
                        0.467931896,
                        -0.205878943,
                        -0.480876535,
                        0.852274358
                    );
                elseif N == 12 then
                    v158 = CFrame.new(
                        -0.0000457763672,
                        -0.230822563,
                        15.828413,
                        0.972279966,
                        -0.00187133625,
                        0.233812153,
                        -0.110839888,
                        0.876786292,
                        0.467931896,
                        -0.205878943,
                        -0.480876535,
                        0.852274358
                    );
                    v159 = CFrame.new(
                        -1.00007629,
                        -0.87906456,
                        20.5599537,
                        0.47770524,
                        5.50373547e-21,
                        -0.878520191,
                        -0.122029506,
                        0.990305901,
                        -0.0663549155,
                        0.87000376,
                        0.138903484,
                        0.473074347
                    );
                end;

                local Position = (CFrame2 * v158).Position;
                local Position2 = (CFrame2 * v159).Position;
                local CFrame_new_ret = CFrame.new(Position, Position2);
                local v160 = nil;
                local v161 = nil;

                if N == 12 or (N == 4 or (N == 7 or N == 8)) then
                    if N == 12 then
                        v160 = Position + CFrame_new_ret.LookVector * -29 - Vector3.new(0, 8, 0);
                        v161 = Position + CFrame_new_ret.LookVector * 3 + Vector3.new(0, 14, 0);
                    elseif N == 4 then
                        v160 = Position + CFrame_new_ret.LookVector * -7.5 + CFrame_new_ret.UpVector * 6;
                        v161 = Position + v159.Position / 2 + Vector3.new(0, 8, 0);
                    elseif N == 7 then
                        v160 = Position + CFrame_new_ret.RightVector * 20 + CFrame_new_ret.UpVector * 7;
                        v161 = Position + v159.Position / 2 + Vector3.new(0, 8, 0);
                    elseif N == 8 then
                        v160 = Position + CFrame_new_ret.RightVector * -20 + CFrame_new_ret.UpVector * 7;
                        v161 = Position + v159.Position / 2 + Vector3.new(0, 8, 0);
                    end;
                else
                    v160 = Position + CFrame_new_ret.RightVector * math.random(-14, 14) + CFrame_new_ret.LookVector * math.random(-14, 0) + CFrame_new_ret.UpVector * math.random(0, 10);
                    local v162 = Position + v159.Position / 2;
                    local math_random_ret = math.random(5, 10);
                    v161 = v162 + vector.create(0, math_random_ret, 0);
                end;

                local u163 = BezierCurve.new(Position);
                u163:AddBezierPoint(v160);
                u163:AddBezierPoint(v161);
                u163:AddBezierPoint(Position2);
                u157.Position = Position;
                u157.Parent = WorkspaceVFX;
                local v164 = u163:CreateVector3Tween(u157, { "Position" }, TweenInfo_new_ret, true);
                v164.Completed:Once(function() -- Line: 1069
                    -- upvalues: u163 (ref), Debris (ref), u157 (copy)
                    u163:Destroy();
                    u163 = nil;
                    Debris.AddItem(u157, 1);
                end);
                v164:Play();
            end;

            return;
        end;

        local v165 = nil;

        if N == 1 then
            v165 = (CFrame2 * CFrame.new(
                0.492935181,
                -1.19174647,
                9.24544525,
                0.996456802,
                0.0153179131,
                0.0826993063,
                -0.00738583738,
                0.995413363,
                -0.0953815505,
                -0.0837810412,
                0.0944327936,
                0.991999567
            )).Position;
        elseif N == 2 then
            v165 = (CFrame2 * CFrame.new(
                0.0000457763672,
                -1.3547045,
                0.466545105,
                -0.821243227,
                -0.0741463006,
                -0.565740049,
                0.0144114736,
                0.988508523,
                -0.150474757,
                0.570396125,
                -0.131729513,
                -0.81073761
            )).Position;
        elseif N == 3 then
            v165 = (CFrame2 * CFrame.new(
                0.000183105469,
                -0.33864069,
                11.554245,
                0.727234364,
                -0.0326861888,
                -0.685610473,
                -0.163137317,
                0.962011814,
                -0.218904987,
                0.666720569,
                0.271043897,
                0.694275737
            )).Position;
        end;

        local v166 = CFrame.new(v165) * (CFrame2 - CFrame2.Position);
        local v167 = Invisible.LightWind1:Clone();
        local v168 = v166 * CFrame.new(0, 1.5, 0);
        v167.CFrame = v168 * CFrame.Angles(0, math.random(-3, 3), 0);
        local v169 = Invisible.ring:Clone();
        v169.CFrame = v168 * CFrame.Angles(0, math.random(-3, 3), 0);
        v167.Parent = WorkspaceVFX;
        v169.Parent = WorkspaceVFX;
        VFXService.Wind1(v167, 0.75, 0.25, "Y", "Y", false, false, true);
        VFXService.Wind1(v169, 0.75, 0.25, "Y", "Y", true, true, true);
        local v170, v171;

        if N ~= 1 and U == u1 or p153.F then
            v170 = Instance.new("ColorCorrectionEffect");
            v170.Brightness = 0.25;
            v170.Parent = workspace_CurrentCamera;
            v171 = Invisible.TPFX.A:Clone();
            v171.Parent = U.HumanoidRootPart;
            v171.WorldPosition = vector.create(v165.X, CFrame2.Position.Y, v165.Z);
            TweenService:Create(v170, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
            VFXService.EmitParticlesInInstance(v171);
            task.delay(0.07, function() -- Line: 996
                -- upvalues: u1 (ref)
                local Configuration = Instance.new("Configuration");
                Configuration.Name = "IOCamFX2";
                Configuration.Parent = u1;
                Configuration:Destroy();
            end);
        else
            v171 = nil;
            v170 = nil;
        end;

        RandomBeamsSlash(CFrame.new(v165) * CFrame.new(0, 3, 0));
        Debris.AddItem(v167, 4);
        Debris.AddItem(v169, 4);
        Debris.AddItem(v171, 4);
        Debris.AddItem(v170, 4);
    end,

    IOHit = function(p172) -- Line: 1079, Name: IOHit
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p172.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v173 = Assets.Particles.Shinji.IronOnslaughtGrab.BlockHit:Clone();
        v173.CFrame = CFrame2 * CFrame.new(
            -0.287063599,
            -0.589432001,
            5.91917877,
            0.994495869,
            0.10109245,
            0.0275381189,
            -0.104498886,
            0.937887013,
            0.330829173,
            0.0076166857,
            -0.331885964,
            0.943288803
        );
        v173.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v173);
        Debris.AddItem(v173, 2);
    end,

    IOHit2 = function(p174) -- Line: 1092, Name: IOHit2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p174.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v175 = Assets.Particles.Shinji.IronOnslaughtGrab.BlockHit:Clone();
        v175.CFrame = CFrame2 * CFrame.new(
            0.00987243652,
            0.264346886,
            7.2392643,
            0.989138186,
            0.00274982955,
            0.146962717,
            -0.0219586045,
            0.991369724,
            0.129243672,
            -0.145338997,
            -0.131066948,
            0.980662048
        );
        v175.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v175);
        Debris.AddItem(v175, 2);
    end,

    IOVis = function(p176) -- Line: 1105, Name: IOVis
        -- upvalues: u1 (ref), Assets (copy), VFXService (copy), TweenService (copy), Debris (copy)
        local U = p176.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v177 = nil;
        local HumanoidRootPart = U.HumanoidRootPart;
        local CFrame2 = HumanoidRootPart.CFrame;
        local N = p176.N;

        if N == 1 then
            v177 = (CFrame2 * CFrame.new(
                -1.19110107,
                -0.381299496,
                5.6416626,
                0.346193671,
                -0.086512439,
                -0.934165716,
                0.0629559234,
                0.99563694,
                -0.0688743293,
                0.936048388,
                -0.0349674076,
                0.350129664
            )).Position;
        elseif N == 2 then
            v177 = (CFrame2 * CFrame.new(
                0.0000457763672,
                -0.493270159,
                0.875320435,
                -0.662772,
                -0.0795321688,
                -0.744585693,
                -0.238480806,
                0.964987993,
                0.109202787,
                0.709831059,
                0.249945953,
                -0.658533871
            )).Position;
        elseif N == 3 then
            v177 = (CFrame2 * CFrame.new(
                0.000106811523,
                -0.424111366,
                11.0586548,
                0.743982971,
                -0.0685105771,
                -0.664677143,
                0.178958267,
                0.978820503,
                0.0994202122,
                0.643788218,
                -0.192916393,
                0.740486264
            )).Position;
        elseif N == 4 then
            v177 = (CFrame2 * CFrame.new(
                -1.05308533,
                -0.354251146,
                3.92951965,
                0.0481158346,
                0.0641302317,
                -0.996780932,
                0.0342621654,
                0.997243583,
                0.0658138692,
                0.998254001,
                -0.0373185575,
                0.0457859635
            )).Position;
        elseif N == 5 then
            v177 = (CFrame2 * CFrame.new(
                -1.97996521,
                2.5678854,
                5.51345062,
                -0.256187558,
                -0.591772079,
                0.764312625,
                -0.603960633,
                0.715354025,
                0.351426095,
                -0.754718184,
                -0.37158373,
                -0.540671825
            )).Position;
        elseif N == 6 then
            v177 = (CFrame2 * CFrame.new(
                -0.451644897,
                -0.872067451,
                14.8670654,
                -0.477156997,
                0.34849444,
                -0.806766987,
                -0.50168097,
                0.645717978,
                0.575642943,
                0.721552134,
                0.67941165,
                -0.133275777
            )).Position;
        elseif N == 7 then
            v177 = (CFrame2 * CFrame.new(
                -0.0547180176,
                -0.503454924,
                5.62677002,
                -0.137805194,
                -0.435652137,
                0.889503777,
                -0.307460725,
                0.872521877,
                0.379701912,
                -0.941529453,
                -0.221162543,
                -0.254183948
            )).Position;
        elseif N == 8 then
            v177 = (CFrame2 * CFrame.new(
                -1.24636841,
                1.62440872,
                8.72194672,
                0.789147019,
                -0.35374999,
                0.502103567,
                -0.306056023,
                0.482285917,
                0.820810556,
                -0.532519221,
                -0.801411986,
                0.272327155
            )).Position;
        elseif N == 9 then
            v177 = (CFrame2 * CFrame.new(
                -1.17774963,
                2.5858736,
                7.64095306,
                0.971651077,
                -0.120054722,
                0.203668907,
                -4.09781933e-8,
                0.861472607,
                0.507803977,
                -0.236419454,
                -0.493408263,
                0.837050796
            )).Position;
        elseif N == 10 then
            v177 = (CFrame2 * CFrame.new(
                -0.34677124,
                -0.76214385,
                15.4849701,
                0.68157959,
                7.4505806e-9,
                -0.731743991,
                -0.230289102,
                0.94918704,
                -0.214501694,
                0.694561899,
                0.314712644,
                0.64694649
            )).Position;
        elseif N == 11 then
            v177 = (CFrame2 * CFrame.new(
                0.0000762939453,
                -0.889528275,
                5.20925903,
                -0.851779103,
                0.0343166515,
                -0.522776008,
                -0.249989599,
                0.850301266,
                0.46313414,
                0.460410237,
                0.525176525,
                -0.715689898
            )).Position;
        elseif N == 12 then
            v177 = (CFrame2 * CFrame.new(
                -0.0000457763672,
                -0.230822563,
                14.8284149,
                0.972279966,
                -0.00187133625,
                0.233812153,
                -0.110839888,
                0.876786292,
                0.467931896,
                -0.205878943,
                -0.480876535,
                0.852274358
            )).Position;
        elseif N == 13 then
            v177 = (CFrame2 * CFrame.new(
                -1.00007629,
                -0.87906456,
                20.5599518,
                0.47770524,
                2.75186773e-21,
                -0.878520191,
                -0.122029506,
                0.990305901,
                -0.0663549155,
                0.87000376,
                0.138903484,
                0.473074347
            )).Position;
        elseif N == 14 then
            if U ~= u1 and p176.T ~= u1 then
                return;
            end;

            v177 = (CFrame2 * CFrame.new(
                -0.0000152587891,
                -0.49999094,
                33.8880463,
                0.551034749,
                -1.49011612e-8,
                -0.834482372,
                0.411661148,
                0.869851828,
                0.271832705,
                0.725876033,
                -0.493313193,
                0.479318559
            )).Position;
        end;

        local v178 = Assets.Particles.Shinji.IronOnslaughtGrab.Invisible.TPFX.A:Clone();
        v178.Parent = HumanoidRootPart;

        if N <= 4 then
            v177 = vector.create(v177.X, CFrame2.Position.Y, v177.Z);
        end;

        v178.WorldPosition = v177;
        VFXService.EmitParticlesInInstance(v178);
        local Highlight = Instance.new("Highlight");
        Highlight:SetAttribute("IOHighlight", true);
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.FillTransparency = 0.65;
        Highlight.OutlineTransparency = 0;
        local Color3_fromRGB_ret = Color3.fromRGB(85, 170, 255);
        Highlight.FillColor = Color3_fromRGB_ret;
        Highlight.OutlineColor = Color3_fromRGB_ret;

        if U:GetAttribute("IOKanji") then
            local u179 = nil;
            u179 = U:GetAttributeChangedSignal("IOKanji"):Once(function() -- Line: 1164
                -- upvalues: u179 (ref), U (copy), Highlight (copy)
                if u179 ~= nil then
                    u179:Disconnect();
                end;

                u179 = nil;

                if U ~= nil and U.Parent ~= nil then
                    for _, child in U:GetChildren() do
                        if child:GetAttribute("IOHighlight") then
                            child:Destroy();
                        end;
                    end;

                    Highlight.Parent = U;
                end;
            end);
            task.delay(0.6, function() -- Line: 1176
                -- upvalues: u179 (ref)
                pcall(function() -- Line: 1177
                    -- upvalues: u179 (ref)
                    u179:Disconnect();
                end);
                u179 = nil;
            end);
        else
            for _, child in U:GetChildren() do
                if child:GetAttribute("IOHighlight") then
                    child:Destroy();
                end;
            end;

            Highlight.Parent = U;
        end;

        TweenService:Create(Highlight, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1
        }):Play();
        TweenService:Create(Highlight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            OutlineTransparency = 1
        }):Play();
        Debris.AddItem(Highlight, 4);
        Debris.AddItem(v178, 4);
    end,

    IOBlock = function(p180) -- Line: 1190, Name: IOBlock
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p180.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v181 = Assets.Particles.Shinji.IronOnslaughtGrab.BlockKanji:Clone();
        v181.Attach.Part0 = U.HumanoidRootPart;
        v181.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v181);
        Debris.AddItem(v181, 4);
    end,

    IOBlockC = function(p182) -- Line: 1202, Name: IOBlockC
        -- upvalues: Assets (copy), workspace_CurrentCamera (copy), PlayerGui (copy), RunService (copy), VFXService (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p182.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p182.T;
        local IronOnslaughtGrab = Assets.Particles.Shinji.IronOnslaughtGrab;
        local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
        local Color3_fromRGB_ret2 = Color3.fromRGB();
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.TintColor = Color3_fromRGB_ret2;
        ColorCorrectionEffect.Parent = workspace_CurrentCamera;
        local u183 = IronOnslaughtGrab.BlockUI:Clone();
        local u184 = nil;
        local Highlight = Instance.new("Highlight");
        Highlight:SetAttribute("IOHighlight", true);
        Highlight.FillTransparency = 0;
        Highlight.OutlineTransparency = 1;
        Highlight.FillColor = Color3_fromRGB_ret;

        if T ~= nil and T.Parent ~= nil then
            u184 = Instance.new("Highlight");
            u184:SetAttribute("IOHighlight", true);
            u184.FillTransparency = 0;
            u184.OutlineTransparency = 1;
            u184.FillColor = Color3_fromRGB_ret;
            u184.Parent = T;
        end;

        Highlight.Parent = U;
        u183.Parent = PlayerGui;
        local K = u183.K;
        local u185 = "IOBlock" .. os.clock();
        local u186 = 0;
        local u187 = {};
        RunService:BindToRenderStep(u185, Enum.RenderPriority.First.Value, function(p188) -- Line: 1237
            -- upvalues: u186 (ref), K (copy), U (copy), Highlight (ref), u184 (ref), ColorCorrectionEffect (copy), u183 (copy), u187 (ref), RunService (ref), u185 (copy), T (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
            u186 = u186 + p188;

            if K ~= nil and K.Parent ~= nil then
                local v189 = (math.random() * 2 - 1) * 4 * p188;
                local v190 = (math.random() * 2 - 1) * 4 * p188;
                K.Position = UDim2.new(-0.108 + v189, 0, -0.209 + v190, 0);
            end;

            if U ~= nil and U.Parent ~= nil then
                for _, child in U.Head:GetChildren() do
                    if child:IsA("BillboardGui") and child.Enabled then
                        child.Enabled = false;

                        if not table.find(u187, child) then
                            table.insert(u187, child);
                        end;
                    end;
                end;

                for _, child in U.HumanoidRootPart:GetChildren() do
                    if child:IsA("BillboardGui") and child.Enabled then
                        child.Enabled = false;

                        if not table.find(u187, child) then
                            table.insert(u187, child);
                        end;
                    end;
                end;

                if T ~= nil and T.Parent ~= nil then
                    for _, child in T.Head:GetChildren() do
                        if child:IsA("BillboardGui") and child.Enabled then
                            child.Enabled = false;

                            if not table.find(u187, child) then
                                table.insert(u187, child);
                            end;
                        end;
                    end;

                    for _, child in T.HumanoidRootPart:GetChildren() do
                        if child:IsA("BillboardGui") and child.Enabled then
                            child.Enabled = false;

                            if not table.find(u187, child) then
                                table.insert(u187, child);
                            end;
                        end;
                    end;
                end;

                if u186 >= 0.041666666666666664 then
                    if Highlight ~= nil and Highlight.Parent ~= nil then
                        Highlight.FillColor = Color3_fromRGB_ret2;
                    end;

                    if u184 ~= nil and u184.Parent ~= nil then
                        u184.FillColor = Color3_fromRGB_ret2;
                    end;

                    if ColorCorrectionEffect ~= nil and ColorCorrectionEffect.Parent ~= nil then
                        ColorCorrectionEffect.TintColor = Color3_fromRGB_ret;
                        ColorCorrectionEffect.Brightness = 1;
                    end;

                    if K ~= nil and K.Parent ~= nil then
                        K.ImageColor3 = Color3_fromRGB_ret2;
                    end;

                    RunService:UnbindFromRenderStep(u185);
                    u186 = 0;
                    RunService:BindToRenderStep(u185, Enum.RenderPriority.First.Value, function(p191) -- Line: 1287
                        -- upvalues: u186 (ref), K (ref), U (ref), Highlight (ref), u184 (ref), ColorCorrectionEffect (ref), u183 (ref), u187 (ref), RunService (ref), u185 (ref)
                        u186 = u186 + p191;

                        if K ~= nil and K.Parent ~= nil then
                            local v192 = (math.random() * 2 - 1) * 4 * p191;
                            local v193 = (math.random() * 2 - 1) * 4 * p191;
                            K.Position = UDim2.new(-0.108 + v192, 0, -0.209 + v193, 0);
                        end;

                        if u186 >= 0.041666666666666664 or (U == nil or U.Parent == nil) then
                            if Highlight ~= nil and Highlight.Parent ~= nil then
                                Highlight:Destroy();
                            end;

                            if u184 ~= nil and u184.Parent ~= nil then
                                u184:Destroy();
                            end;

                            if ColorCorrectionEffect ~= nil and ColorCorrectionEffect.Parent ~= nil then
                                ColorCorrectionEffect:Destroy();
                            end;

                            if u183 ~= nil and u183.Parent ~= nil then
                                u183:Destroy();
                            end;

                            for _, v in u187 do
                                if v ~= nil and v.Parent ~= nil then
                                    v.Enabled = true;
                                end;
                            end;

                            RunService:UnbindFromRenderStep(u185);
                            u187 = nil;
                        end;
                    end);
                end;

                return;
            end;

            if Highlight ~= nil and Highlight.Parent ~= nil then
                Highlight:Destroy();
            end;

            if u184 ~= nil and u184.Parent ~= nil then
                u184:Destroy();
            end;

            if ColorCorrectionEffect ~= nil and ColorCorrectionEffect.Parent ~= nil then
                ColorCorrectionEffect:Destroy();
            end;

            if u183 ~= nil and u183.Parent ~= nil then
                u183:Destroy();
            end;

            for _, v in u187 do
                if v ~= nil and v.Parent ~= nil then
                    v.Enabled = true;
                end;
            end;

            RunService:UnbindFromRenderStep(u185);
            u187 = nil;
        end);
        VFXService.ShakeCamera(0, 0.33, 32, 0.05, 0.05, 0.05, true, true);
        local v194 = IronOnslaughtGrab.BlockKanji:Clone();
        v194.Attach.Part0 = U.HumanoidRootPart;
        v194.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v194);
        Debris.AddItem(v194, 4);
    end,

    IOKick2 = function(p195) -- Line: 1317, Name: IOKick2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p195.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v196 = Assets.Particles.Shinji.IronOnslaughtGrab.ContactEmit:Clone();
        v196.CFrame = U.HumanoidRootPart.CFrame;
        v196.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v196);
        Debris.AddItem(v196, 3.5);
    end,

    IORelease = function(p197) -- Line: 1329, Name: IORelease
        -- upvalues: Assets (copy), TweenService (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p197.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v198 = U.HumanoidRootPart.CFrame * CFrame.new(-0.3818187713623047, 0.567718505859375, 8.447212219238281) * CFrame.Angles(0, 3.141592653589793, 0);
        local Release = Assets.Particles.Shinji.IronOnslaughtGrab.Release;
        local v199 = Release.Emit:Clone();
        v199.CFrame = v198;
        local v200 = Release.WindMesh1:Clone();
        v200.CFrame = v198 * CFrame.Angles(-1.5707963267948966, 0, 0);
        local v201 = Release.Start:Clone();
        v201.CFrame = v198 * CFrame.new(0, 0, 3) * CFrame.Angles(1.5707963267948966, 0, 0);
        local v202 = Release.End:Clone();
        v202.CFrame = v198 * CFrame.new(0, 0, -6) * CFrame.Angles(0, 1.5707963267948966, 0);
        local v203 = Release.Ring:Clone();
        v203.CFrame = v198 * CFrame.new(0, 0, 10) * CFrame.Angles(1.5707963267948966, 0, 0);
        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad);
        local v204 = {
            Transparency = 1
        };
        local v205 = TweenService:Create(v200, TweenInfo_new_ret, {
            CFrame = v200.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(0, 2.5132741228718345, 0)
        });
        local v206 = TweenService:Create(v200.Decal, TweenInfo_new_ret, v204);
        local v207 = TweenService:Create(v200.Decal1, TweenInfo_new_ret, v204);
        local v208 = TweenService:Create(v201, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            CFrame = v201.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
        });
        local v209 = TweenService:Create(v202.Decal, TweenInfo_new_ret2, v204);
        local v210 = TweenService:Create(v202, TweenInfo_new_ret, {
            CFrame = v202.CFrame * CFrame.new(-22, 0, 0)
        });
        local v211 = TweenService:Create(v202.Mesh, TweenInfo_new_ret, {
            Scale = Vector3.new(0.2, 0.523, 0.505)
        });
        local v212 = TweenService:Create(v203, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = 1,
            Size = Vector3.new(14.469, 0.776, 14.469),
            CFrame = v203.CFrame * CFrame.new(0, -10, 0)
        });
        v199.Parent = WorkspaceVFX;
        v200.Parent = WorkspaceVFX;
        v201.Parent = WorkspaceVFX;
        v202.Parent = WorkspaceVFX;
        v203.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v199);
        v205:Play();
        v206:Play();
        v207:Play();
        v208:Play();
        v209:Play();
        v210:Play();
        v211:Play();
        v212:Play();
        Debris.AddItem(v199, 3.75);
        Debris.AddItem(v200, 3.75);
        Debris.AddItem(v201, 3.75);
        Debris.AddItem(v202, 3.75);
        Debris.AddItem(v203, 3.75);
    end,

    IOPreRelease = function(p213) -- Line: 1373, Name: IOPreRelease
        -- upvalues: Assets (copy), WorkspaceVFX (copy), u1 (ref), VFXService (copy), Debris (copy)
        local U = p213.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v214 = Assets.Particles.Shinji.IronOnslaughtGrab.PreRelease:Clone();
        v214.CFrame = U.HumanoidRootPart.CFrame * CFrame.new(-0.000366210938, -0.233326435, -18.11166, -1, 0, -0, -0, 1, -0, -0, 0, -1);
        v214.Parent = WorkspaceVFX;

        if U == u1 then
            VFXService.ShakeCamera(0, 0.4, 29, 0.375, 0.375, 0.375);
        end;

        VFXService.EmitParticlesInInstance(v214);
        Debris.AddItem(v214, 4);
    end,

    IOPreRelease2 = function(p215) -- Line: 1388, Name: IOPreRelease2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), u1 (ref), u2 (ref), VFXService (copy), Debris (copy)
        local U = p215.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v216 = Assets.Particles.Shinji.IronOnslaughtGrab.PreRelease:Clone();
        v216.CFrame = U.HumanoidRootPart.CFrame * CFrame.new(-0.00048828125, 1.01690483, -6.28004265, 1, 0, 0, 0, 1, 0, 0, 0, 1);
        v216.Parent = WorkspaceVFX;

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.4, 29, 0.375, 0.375, 0.375);
        end;

        VFXService.EmitParticlesInInstance(v216);
        Debris.AddItem(v216, 4);
    end,

    IOKick = function(p217) -- Line: 1403, Name: IOKick
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local U = p217.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if p217.S then
            VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local Kick = Assets.Particles.Shinji.IronOnslaughtGrab.Kick;
        local v218 = Kick.KickFX:Clone();
        v218.CFrame = CFrame2 * CFrame.new(0, -2.5, 10);
        local v219 = Kick.ring:Clone();
        v219.CFrame = CFrame2 * CFrame.new(0, -2.8, 10);
        local math_random_ret = math.random(28, 33);
        local v220 = CFrame2 * CFrame.new(0, 1, 10);
        local v221 = Kick.GroundSw:Clone();
        v221.CFrame = v220 * CFrame.new(0, 2, 0);
        local v222 = Kick.mesh:Clone();
        local v223 = CFrame2 * CFrame.new(0, 1, 0);
        local v224 = Kick.LightWind1_2:Clone();
        v224.CFrame = v223;
        local v225 = Kick.MeshPart1:Clone();
        v225.CFrame = CFrame2 * CFrame.new(0, 1.5, 10) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v226 = Kick.Shock3:Clone();
        v226.CFrame = CFrame2 * CFrame.new(0, 0, 10) * CFrame.Angles(0, math.random(-3, 3), 0);
        v222.CFrame = v220;
        v218.Parent = WorkspaceVFX;
        v219.Parent = WorkspaceVFX;
        v221.Parent = WorkspaceVFX;
        v222.Parent = WorkspaceVFX;
        v224.Parent = WorkspaceVFX;
        v225.Parent = WorkspaceVFX;
        v226.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v218);
        local TweenInfo_new_ret = TweenInfo.new(0.315, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local v227 = {
            Transparency = 1,
            Size = vector.create(math_random_ret, 0, math_random_ret)
        };
        local Position = v219.Position;
        local math_random_ret2 = math.random(2, 4);
        v227.Position = Position + vector.create(0, math_random_ret2, 0);
        TweenService:Create(v219, TweenInfo_new_ret, v227):Play();
        VFXService.Wind1(v224, 0.2966666666666667, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind1(v225, 0.6, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind9(v226, 0.375, 1.5, "Y", false, false, true, true);
        VFXService.Wind4(v221, 4.5, 1, "Y", false, false, true);
        VFXService.Wind1(v222, 2.175, 0.75, "Y", "Y", false, false, true);
        Debris.AddItem(v218, 2.5);
        Debris.AddItem(v219, 2.5);
        Debris.AddItem(v221, 2.5);
        Debris.AddItem(v222, 2.5);
        Debris.AddItem(v224, 2.5);
        Debris.AddItem(v225, 2.5);
        Debris.AddItem(v226, 2.5);
    end,

    EIOStartCam = function(p228) -- Line: 1454, Name: EIOStartCam
        -- upvalues: VFXService (copy)
        VFXService.EndCutscene();
    end,

    IronOnslaughtStartCam = function(p229) -- Line: 1460, Name: IronOnslaughtStartCam
        -- upvalues: SFXService (copy), u2 (ref), VFXService (copy), Animations (copy), Assets (copy), TweenService (copy), u1 (ref), u4 (ref), Debris (copy)
        SFXService.PlaySoundInInstance(u2, "IronOnslaughtStart");
        local _, v230 = VFXService.InitiateCutscene("IronOnslaughtStart", 360, Animations.IronOnslaughStartupCamera, u2, nil, {
            Time = 0.35
        }, {
            Time = 0.2
        }, nil, nil, false);
        local Color3_fromRGB_ret = Color3.fromRGB(85, 170, 255);
        local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local u231 = {
            FillTransparency = 1,
            OutlineTransparency = 1
        };
        local A = Assets.Particles.Shinji.IronOnslaught.EyeFlash.A;
        v230:GetMarkerReachedSignal("Flash"):Once(function() -- Line: 1468
            -- upvalues: VFXService (ref), Color3_fromRGB_ret (copy), TweenService (ref), TweenInfo_new_ret (copy), u231 (copy), u1 (ref), A (copy), u4 (ref), Debris (ref)
            VFXService.ScreenFlash(nil, nil, nil, 0.55);
            VFXService.ShakeCamera(0, 0.275, 35, 0.08, 0.08, 0, true, true);
            local Highlight = Instance.new("Highlight");
            Highlight.FillTransparency = 0.25;
            Highlight.OutlineTransparency = 0;
            Highlight.FillColor = Color3_fromRGB_ret;
            Highlight.OutlineColor = Color3_fromRGB_ret;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            local v232 = TweenService:Create(Highlight, TweenInfo_new_ret, u231);
            v232.Completed:Once(function() -- Line: 1478
                -- upvalues: Highlight (copy)
                if Highlight ~= nil and Highlight.Parent ~= nil then
                    Highlight:Destroy();
                end;
            end);
            Highlight.Parent = u1;
            v232:Play();
            local v233 = A:Clone();
            v233.Parent = u4;
            VFXService.EmitParticlesInInstance(v233);
            Debris.AddItem(v233, 2.25);
        end);
    end,

    IOStartS = function(p234) -- Line: 1493, Name: IOStartS
        -- upvalues: SFXService (copy)
        local U = p234.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "IronOnslaughtStart");
    end,

    EIOStartS = function(p235) -- Line: 1501, Name: EIOStartS
        -- upvalues: TweenService (copy)
        local U = p235.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v236;

        if p235.C then
            v236 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        else
            v236 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        end;

        local v237 = {
            Volume = 0
        };

        for _, child in U.HumanoidRootPart:GetChildren() do
            if child:IsA("Sound") and child.Name == "IronOnslaughtStart" then
                child:RemoveTag("NormalSFX");
                local v238 = TweenService:Create(child, v236, v237);
                v238.Completed:Once(function() -- Line: 1516
                    -- upvalues: child (copy)
                    if child ~= nil and child.Parent ~= nil then
                        child:Destroy();
                    end;
                end);
                v238:Play();
            end;
        end;
    end,

    IronOnslaughtEffect = function(p239) -- Line: 1525, Name: IronOnslaughtEffect
        -- upvalues: TweenService (copy), Assets (copy), VFXService (copy), Debris (copy)
        local U = p239.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Color3_fromRGB_ret = Color3.fromRGB(85, 170, 255);
        local Highlight = Instance.new("Highlight");
        Highlight.FillTransparency = 0.25;
        Highlight.OutlineTransparency = 0;
        Highlight.FillColor = Color3_fromRGB_ret;
        Highlight.OutlineColor = Color3_fromRGB_ret;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        local v240 = TweenService:Create(Highlight, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        });
        v240.Completed:Once(function() -- Line: 1537
            -- upvalues: Highlight (copy)
            if Highlight ~= nil and Highlight.Parent ~= nil then
                Highlight:Destroy();
            end;
        end);
        Highlight.Parent = U;
        v240:Play();
        local v241 = Assets.Particles.Shinji.IronOnslaught.EyeFlash.A:Clone();
        v241.Parent = U.Head;
        VFXService.EmitParticlesInInstance(v241);
        Debris.AddItem(v241, 2.25);
    end,

    IronOnslaughtTP = function(p242) -- Line: 1551, Name: IronOnslaughtTP
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), TweenService (copy)
        local C = p242.C;
        local IronOnslaught = Assets.Particles.Shinji.IronOnslaught;

        local function MeshPreset() -- Line: 1558
            -- upvalues: IronOnslaught (copy), C (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            local v243 = IronOnslaught.Start:Clone();
            v243.CFrame = C * CFrame.new(0, 0, -10) * CFrame.Angles(-1.5707963267948966, math.random(-3, 3), 0);
            local v244 = IronOnslaught.WindSwirl:Clone();
            v244.CFrame = C * CFrame.new(0, 0, 6) * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
            v243.Parent = WorkspaceVFX;
            v244.Parent = WorkspaceVFX;
            VFXService.Wind7(v243, 0.35, 2, "Y", "Y", "Y", false, false, true, true);
            VFXService.Wind7(v244, 0.35, 2, "Y", "Y", "Y", false, false, true, false);
            Debris.AddItem(v243, 3);
            Debris.AddItem(v244, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(1.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v245 = IronOnslaught.Dash1:Clone();
        local WindBeams = v245.WindBeams;
        local Beam = WindBeams.A.Beam;
        local Beam2 = WindBeams.B.Beam;
        local v246 = {
            TextureSpeed = -0.2
        };
        v245.CFrame = C * CFrame.new(0, 0, -14.5);
        v245.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v245);
        MeshPreset();
        VFXService.TweenBeamTransparency(Beam, 1.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
        VFXService.TweenBeamTransparency(Beam2, 1.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
        TweenService:Create(Beam, TweenInfo_new_ret, v246):Play();
        TweenService:Create(Beam2, TweenInfo_new_ret, v246):Play();
        Debris.AddItem(v245, 3.5);
    end,

    IronOnslaughtRFX = function(p247) -- Line: 1589, Name: IronOnslaughtRFX
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), GroundLooks (copy), Debris (copy)
        local U = p247.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local HumanoidRootPart = U.HumanoidRootPart;
        local CFrame2 = HumanoidRootPart.CFrame;
        local IronOnslaught = Assets.Particles.Shinji.IronOnslaught;
        local CFrame_new_ret = CFrame.new(0, 1, -2.5);
        local v248 = IronOnslaught.LightWind1:Clone();
        v248.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.random(-3, 3), 0);
        local v249 = IronOnslaught.GroundSw:Clone();
        v249.CFrame = CFrame2 * CFrame_new_ret;
        local v250 = IronOnslaught.ring:Clone();
        v250.CFrame = CFrame2 * CFrame.new(0, 3, -2.5) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v251 = IronOnslaught.mesh:Clone();
        v251.CFrame = CFrame2 * CFrame.new(0, -1, -2.5);
        local v252 = IronOnslaught.mesh2:Clone();
        v252.CFrame = CFrame2 * CFrame.new(0, -3, -2.5);
        local v253 = IronOnslaught.Roll.A:Clone();
        v248.Parent = WorkspaceVFX;
        v249.Parent = WorkspaceVFX;
        v250.Parent = WorkspaceVFX;
        v251.Parent = WorkspaceVFX;
        v252.Parent = WorkspaceVFX;
        v253.Parent = HumanoidRootPart;
        local v254 = VFXService.FindGroundPosition(CFrame2.Position, 15);

        if v254 then
            local v255;

            if GroundLooks[v254.Material] then
                v255 = GroundLooks[v254.Material].Sequence;
            else
                v255 = ColorSequence.new(v254.Instance.Color);
            end;

            for _, child in v253:GetChildren() do
                if child.Name == "Smoke" then
                    child.Color = v255;
                end;
            end;
        else
            for _, child in v253:GetChildren() do
                if child.Name == "Smoke" then
                    child:Destroy();
                end;
            end;
        end;

        VFXService.Wind1(v248, 0.15, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind4(v249, 1, 1, "Y", false, false, true);
        VFXService.Wind1(v250, 0.35, 0.5, "Y", "Y", true, true, true);
        VFXService.Wind1(v251, 1.45, 0.75, "Y", "Y", false, false, true);
        VFXService.Wind8(v252, 1, 1, "Y", "Y", false, false, true, false);
        VFXService.EmitParticlesInInstance(v253);
        Debris.AddItem(v248, 3);
        Debris.AddItem(v249, 3);
        Debris.AddItem(v250, 3);
        Debris.AddItem(v251, 3);
        Debris.AddItem(v252, 3);
        Debris.AddItem(v253, 3);
    end,

    IronOnslaughtMFX = function(p256) -- Line: 1647, Name: IronOnslaughtMFX
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p256.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local IronOnslaught = Assets.Particles.Shinji.IronOnslaught;
        local mesh3 = IronOnslaught.mesh3;
        local WindSwirl2 = IronOnslaught.WindSwirl2;
        local CFrame_new_ret = CFrame.new(0, 0, -6);
        CFrame.new(0, 0, -1);
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        for i = 1, 3 do
            if U == nil or U.Parent == nil then
                break;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v257 = mesh3:Clone();
            v257.CFrame = CFrame2 * CFrame_new_ret * CFrame_Angles_ret;
            local v258 = WindSwirl2:Clone();
            v258.CFrame = CFrame2 * CFrame.new(0, 0, -1) * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
            v257.Parent = WorkspaceVFX;
            v258.Parent = WorkspaceVFX;
            VFXService.Wind1(v257, 1.5, -0.75, "Y", "Y", false, false, true);
            VFXService.Wind7(v258, 0.525, 1, "Y", "Y", "Y", false, false, true, false);
            Debris.AddItem(v257, 1.5);
            Debris.AddItem(v258, 1.5);
            task.wait(0.25);
            local _ = i;
        end;
    end,

    IronOnslaughtWalk = function(p259) -- Line: 1679, Name: IronOnslaughtWalk
        -- upvalues: u2 (ref), TweenService (copy), VFXService (copy), u1 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 3.8;
        NumberValue.Parent = BodyVelocity;
        BodyVelocity.Parent = u2;
        TweenService:Create(NumberValue, TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
            Value = 5
        }):Play();
        local u260 = VFXService.CreateBind(u1, "IronOnslaughtMotion", function() -- Line: 1695
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 1701
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u260 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u260 == nil or u260.Parent == nil then
                return;
            end;

            u260:Destroy();
        end);
    end,

    IronOnslaughtTP1 = function(p261) -- Line: 1717, Name: IronOnslaughtTP1
        -- upvalues: u2 (ref), VFXService (copy), u1 (ref), TweenService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        VFXService.DestroyBind(u1, "IronOnslaughtMotion");
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 100;
        BodyVelocity.Parent = u2;
        local v262 = TweenService:Create(NumberValue, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 5
        });
        v262.Completed:Once(function() -- Line: 1733
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        v262:Play();
        local u263 = VFXService.CreateBind(u1, "IronOnslaughtMotion", function() -- Line: 1739
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 1745
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u263 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u263 == nil or u263.Parent == nil then
                return;
            end;

            u263:Destroy();
        end);
        VFXService.ShakeCamera(0, 0.4, 22, 0.25, 0.25, 0.25);
    end,

    IronOnslaughtR = function(p264) -- Line: 1763, Name: IronOnslaughtR
        -- upvalues: u2 (ref), VFXService (copy), u1 (ref), TweenService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        VFXService.DestroyBind(u1, "IronOnslaughtMotion");
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 100;
        NumberValue.Parent = BodyVelocity;
        BodyVelocity.Parent = u2;
        local v265 = TweenService:Create(NumberValue, TweenInfo.new(1.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 5
        });
        v265.Completed:Once(function() -- Line: 1780
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        v265:Play();
        local u266 = VFXService.CreateBind(u1, "IronOnslaughtMotion", function() -- Line: 1786
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 1792
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u266 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u266 == nil or u266.Parent == nil then
                return;
            end;

            u266:Destroy();
        end);
        VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
    end,

    IronOnslaughtTP2 = function(p267) -- Line: 1810, Name: IronOnslaughtTP2
        -- upvalues: u2 (ref), VFXService (copy), u1 (ref), TweenService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        VFXService.DestroyBind(u1, "IronOnslaughtMotion");
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 100;
        BodyVelocity.Parent = u2;
        local v268 = TweenService:Create(NumberValue, TweenInfo.new(1.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 5
        });
        v268.Completed:Once(function() -- Line: 1826
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        v268:Play();
        local u269 = VFXService.CreateBind(u1, "IronOnslaughtMotion", function() -- Line: 1832
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 1838
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u269 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u269 == nil or u269.Parent == nil then
                return;
            end;

            u269:Destroy();
        end);
        VFXService.ShakeCamera(0, 0.4, 22, 0.25, 0.25, 0.25);
    end,

    IronOnslaughtM = function(p270) -- Line: 1856, Name: IronOnslaughtM
        -- upvalues: u2 (ref), ConsoleLockOnHandler (copy), TweenService (copy), VFXService (copy), u1 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 11.7;
        BodyVelocity.Parent = u2;
        ConsoleLockOnHandler:Soften(BodyVelocity);
        TweenService:Create(NumberValue, TweenInfo.new(0.7, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 35
        }):Play();
        local u271 = VFXService.CreateBind(u1, "IronOnslaughtMotion", function() -- Line: 1872
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 1878
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u271 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u271 == nil or u271.Parent == nil then
                return;
            end;

            u271:Destroy();
        end);
    end,

    EIronOnslaughtM = function(u272) -- Line: 1894, Name: EIronOnslaughtM
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref), RunService (copy)
        VFXService.DestroyBind(u1, "IronOnslaughtMotion", true);

        if u272.C then
            local u273 = u2;
            local os_clock_ret = os.clock();
            local u274 = nil;
            u274 = RunService.RenderStepped:Connect(function() -- Line: 1901
                -- upvalues: os_clock_ret (copy), u273 (copy), u274 (ref), u272 (copy)
                if os.clock() - os_clock_ret > 0.5 or u273.Parent == nil then
                    u274:Disconnect();

                    return;
                end;

                if u273.Anchored then
                    u273.CFrame = u272.C;
                end;
            end);
        end;
    end,

    IronOnslaughtCam = function(p275) -- Line: 1912, Name: IronOnslaughtCam
        -- upvalues: VFXService (copy), Animations (copy), u1 (ref), SFXService (copy), TweenService (copy), Assets (copy), PlayerGui (copy), RunService (copy), LocalSettings (copy), Lighting (copy), WorkspaceVFX (copy), Debris (copy), workspace_CurrentCamera (copy)
        local U = p275.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u276, _, _, _ = VFXService.InitiateCutscene("IronOnslaught", 360, { Animations.IronOnslaughtCam, Animations.IronOnslaughtFOV }, U.HumanoidRootPart, CFrame.new(0, -3, 0), {
            Time = 0.5
        }, U == u1 and {
            Time = 1.3,
            EasingStyle = Enum.EasingStyle.Exponential
        } or {
            Time = 0
        });
        local u277 = SFXService.PlaySound("IronOnslaughtCutscene");
        VFXService.EndCameraShake();
        local u278 = TweenService:Create(u277, TweenInfo.new(0.225, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u278.Completed:Once(function() -- Line: 1923
            -- upvalues: u277 (copy)
            if u277 ~= nil and u277.Parent ~= nil then
                u277:Destroy();
            end;
        end);
        local V = p275.V;
        local IronOnslaughtGrab = Assets.Particles.Shinji.IronOnslaughtGrab;
        local Color3_fromRGB_ret = Color3.fromRGB();
        local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
        local u279 = nil;
        local u280 = nil;
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "IOKanji";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ResetOnSpawn = false;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Visible = false;
        ImageLabel.Size = UDim2.new(1, 0, 1, 0);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://84321395348235";
        ImageLabel.Parent = ScreenGui;
        ScreenGui.Parent = PlayerGui;
        local u281 = "IOKanjiShake" .. os.clock();
        local UDim2_new_ret = UDim2.new();

        local function ConnectKanjiShake() -- Line: 1947
            -- upvalues: ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
            if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                ImageLabel.Position = UDim2_new_ret;
                RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p282) -- Line: 1950
                    -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                    if ImageLabel == nil or ImageLabel.Parent == nil then
                        RunService:UnbindFromRenderStep(u281);

                        return;
                    end;

                    local v283 = (math.random() * 2 - 1) * 6 * p282;
                    local v284 = (math.random() * 2 - 1) * 6 * p282;
                    ImageLabel.Position = UDim2.new(v283, 0, v284, 0);
                end);
            end;
        end;

        local function BlackBackground() -- Line: 1962
            -- upvalues: LocalSettings (ref), Color3_fromRGB_ret (copy), Lighting (ref), U (copy), u279 (ref), Color3_fromRGB_ret2 (copy), V (copy), u280 (ref)
            local PhotosensitiveMode = LocalSettings.PhotosensitiveMode;

            if not PhotosensitiveMode then
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                ColorCorrectionEffect:SetAttribute("IronOnslaught", true);
                ColorCorrectionEffect.TintColor = Color3_fromRGB_ret;
                ColorCorrectionEffect.Parent = Lighting;
            end;

            if U ~= nil and U.Parent ~= nil then
                U:SetAttribute("IOKanji", true);

                for _, child in U:GetChildren() do
                    local Name = child.Name;

                    if child:IsA("Configuration") and Name == "IE" or child:GetAttribute("IOHighlight") then
                        local v285;

                        if Name == "IE" then
                            v285 = child;

                            for _, descendant in U:GetDescendants() do
                                if descendant:GetAttribute("IE") ~= nil then
                                    local Attribute = descendant:GetAttribute("IE");
                                    local v286 = typeof(Attribute);

                                    if v286 == "number" then
                                        descendant:SetAttribute("IE", nil);
                                        descendant.Transparency = Attribute;
                                    elseif v286 == "boolean" then
                                        descendant:SetAttribute("IE", nil);
                                        descendant.Enabled = Attribute;
                                    end;
                                end;
                            end;
                        else
                            v285 = child;
                        end;

                        v285:Destroy();
                    end;
                end;

                if not PhotosensitiveMode then
                    u279 = Instance.new("Highlight");
                    u279:SetAttribute("IOHighlight", true);
                    u279.FillTransparency = 0;
                    u279.OutlineTransparency = 1;
                    u279.FillColor = Color3_fromRGB_ret2;
                    u279.Parent = U;
                end;
            end;

            if V ~= nil and V.Parent ~= nil then
                if u280 ~= nil and u280.Parent ~= nil then
                    u280:Destroy();
                end;

                if not PhotosensitiveMode then
                    u280 = Instance.new("Highlight");
                    u280:SetAttribute("IOHighlight", true);
                    u280.FillTransparency = 0;
                    u280.OutlineTransparency = 1;
                    u280.FillColor = Color3_fromRGB_ret2;
                    u280.Parent = V;
                end;
            end;
        end;

        local function ClearBackground() -- Line: 2016
            -- upvalues: Lighting (ref), U (copy), u279 (ref), u280 (ref)
            for _, child in Lighting:GetChildren() do
                if child:GetAttribute("IronOnslaught") then
                    child:Destroy();
                end;
            end;

            if U ~= nil and U.Parent ~= nil then
                U:SetAttribute("IOKanji", nil);
            end;

            if u279 ~= nil and u279.Parent ~= nil then
                u279:Destroy();
            end;

            if u280 ~= nil and u280.Parent ~= nil then
                u280:Destroy();
            end;

            u279 = nil;
            u280 = nil;
        end;

        local u287 = { 91697025978519, 109126515958759, 117957685526953, 115780679496433, 122241648684384, 137622407414899, 109641384507967, 97305889588707, 119275369211559, 82544283850284, 120189141230509, 118605072316260, 134126997192371, 94254355363908, 85453934560240, 109505234812337, 88187175893785, 107694257422329, 71082206466395, 90625850099980, 80451333957460, 103328578616227, 133762209179933, 78612434541826, 140313224070703, 73021701921941, 124374604594686, 72487235822930, 96876639148254, 105518099150423, 76349166760430, 77723459221070, 136765105963302, 110774059504185, 136249103443099, 131011736365705, 78022499296546, 80529532067640, 102783040300458, 113490997923000 };
        local u351 = {
            ["187"] = function() -- Line: 2078
                -- upvalues: VFXService (ref)
                VFXService.ShakeCamera(0, 2.94, 27, 0.011, 0.011, 0.011, true, true);
            end,

            ["630"] = function() -- Line: 2082
                -- upvalues: VFXService (ref)
                VFXService.ShakeCamera(0, 0.4, 35, 0.08, 0.08, 0.08, true, true);
                VFXService.PreloadImages({ "rbxassetid://107982888087814", 6.5, true, false });
            end,

            ["1400"] = function() -- Line: 2087
                -- upvalues: U (copy), u287 (ref), VFXService (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v288 = { "rbxassetid://93868440184607", "rbxassetid://84321395348235", "rbxassetid://95636630474633", "rbxassetid://119859059926395", "rbxassetid://87630230516871", "rbxassetid://132486084009321", "rbxassetid://76845645767262", "rbxassetid://100853744721216", "rbxassetid://74991231887682", "rbxassetid://87742387542668", "rbxassetid://74084356862345" };

                for _, v in u287 do
                    table.insert(v288, "rbxassetid://" .. v);
                end;

                task.spawn(VFXService.PreloadImages, v288, 7, false, true, 0.1);
            end,

            ["3012"] = function() -- Line: 2107
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p289) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v290 = (math.random() * 2 - 1) * 6 * p289;
                            local v291 = (math.random() * 2 - 1) * 6 * p289;
                            ImageLabel.Position = UDim2.new(v290, 0, v291, 0);
                        end);
                    end;

                    ImageLabel.Visible = true;
                end;
            end,

            ["3042"] = function() -- Line: 2116
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3084"] = function() -- Line: 2124
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p292) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v293 = (math.random() * 2 - 1) * 6 * p292;
                            local v294 = (math.random() * 2 - 1) * 6 * p292;
                            ImageLabel.Position = UDim2.new(v293, 0, v294, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://95636630474633";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3114"] = function() -- Line: 2134
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3168"] = function() -- Line: 2142
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p295) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v296 = (math.random() * 2 - 1) * 6 * p295;
                            local v297 = (math.random() * 2 - 1) * 6 * p295;
                            ImageLabel.Position = UDim2.new(v296, 0, v297, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://119859059926395";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3198"] = function() -- Line: 2152
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3258"] = function() -- Line: 2160
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p298) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v299 = (math.random() * 2 - 1) * 6 * p298;
                            local v300 = (math.random() * 2 - 1) * 6 * p298;
                            ImageLabel.Position = UDim2.new(v299, 0, v300, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://87630230516871";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3288"] = function() -- Line: 2170
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3348"] = function() -- Line: 2178
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p301) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v302 = (math.random() * 2 - 1) * 6 * p301;
                            local v303 = (math.random() * 2 - 1) * 6 * p301;
                            ImageLabel.Position = UDim2.new(v302, 0, v303, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://132486084009321";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3378"] = function() -- Line: 2188
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3468"] = function() -- Line: 2196
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.475, 38, 0.095, 0.095, 0.095, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p304) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v305 = (math.random() * 2 - 1) * 6 * p304;
                            local v306 = (math.random() * 2 - 1) * 6 * p304;
                            ImageLabel.Position = UDim2.new(v305, 0, v306, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://76845645767262";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3498"] = function() -- Line: 2206
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3690"] = function() -- Line: 2214
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p307) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v308 = (math.random() * 2 - 1) * 6 * p307;
                            local v309 = (math.random() * 2 - 1) * 6 * p307;
                            ImageLabel.Position = UDim2.new(v308, 0, v309, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://100853744721216";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3720"] = function() -- Line: 2224
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3792"] = function() -- Line: 2232
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy)
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p310) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v311 = (math.random() * 2 - 1) * 6 * p310;
                            local v312 = (math.random() * 2 - 1) * 6 * p310;
                            ImageLabel.Position = UDim2.new(v311, 0, v312, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://74991231887682";
                    ImageLabel.Visible = true;
                end;
            end,

            ["3822"] = function() -- Line: 2242
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3888"] = function() -- Line: 2250
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy), U (copy), IronOnslaughtGrab (copy), WorkspaceVFX (ref), Debris (ref)
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p313) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v314 = (math.random() * 2 - 1) * 6 * p313;
                            local v315 = (math.random() * 2 - 1) * 6 * p313;
                            ImageLabel.Position = UDim2.new(v314, 0, v315, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://87742387542668";
                    ImageLabel.Visible = true;
                end;

                if U ~= nil and U.Parent ~= nil then
                    local v316 = IronOnslaughtGrab.ContactEmit:Clone();
                    v316.CFrame = U.HumanoidRootPart.CFrame;
                    v316.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v316);
                    Debris.AddItem(v316, 3.5);
                end;
            end,

            ["3918"] = function() -- Line: 2267
                -- upvalues: ClearBackground (copy), ImageLabel (copy), RunService (ref), u281 (copy)
                ClearBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    RunService:UnbindFromRenderStep(u281);
                    ImageLabel.Visible = false;
                end;
            end,

            ["3978"] = function() -- Line: 2275
                -- upvalues: VFXService (ref), BlackBackground (copy), ImageLabel (copy), UDim2_new_ret (copy), RunService (ref), u281 (copy), U (copy), Assets (ref), TweenService (ref), WorkspaceVFX (ref), Debris (ref)
                VFXService.ShakeCamera(0, 0.35, 35, 0.06, 0.06, 0.06, true, true);
                BlackBackground();

                if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                    if ImageLabel ~= nil and ImageLabel.Parent ~= nil then
                        ImageLabel.Position = UDim2_new_ret;
                        RunService:BindToRenderStep(u281, Enum.RenderPriority.First.Value, function(p317) -- Line: 1950
                            -- upvalues: ImageLabel (ref), RunService (ref), u281 (ref)
                            if ImageLabel == nil or ImageLabel.Parent == nil then
                                RunService:UnbindFromRenderStep(u281);

                                return;
                            end;

                            local v318 = (math.random() * 2 - 1) * 6 * p317;
                            local v319 = (math.random() * 2 - 1) * 6 * p317;
                            ImageLabel.Position = UDim2.new(v318, 0, v319, 0);
                        end);
                    end;

                    ImageLabel.Image = "rbxassetid://74084356862345";
                    ImageLabel.Visible = true;
                end;

                if U ~= nil and U.Parent ~= nil then
                    local v320 = U.HumanoidRootPart.CFrame * CFrame.new(-0.3818187713623047, 0.567718505859375, 8.447212219238281) * CFrame.Angles(0, 3.141592653589793, 0);
                    local Release = Assets.Particles.Shinji.IronOnslaughtGrab.Release;
                    local v321 = Release.Emit:Clone();
                    v321.CFrame = v320;
                    local v322 = Release.WindMesh1:Clone();
                    v322.CFrame = v320 * CFrame.Angles(-1.5707963267948966, 0, 0);
                    local v323 = Release.Start:Clone();
                    v323.CFrame = v320 * CFrame.new(0, 0, 3) * CFrame.Angles(1.5707963267948966, 0, 0);
                    local v324 = Release.End:Clone();
                    v324.CFrame = v320 * CFrame.new(0, 0, -6) * CFrame.Angles(0, 1.5707963267948966, 0);
                    local v325 = Release.Ring:Clone();
                    v325.CFrame = v320 * CFrame.new(0, 0, 10) * CFrame.Angles(1.5707963267948966, 0, 0);
                    local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad);
                    local v326 = {
                        Transparency = 1
                    };
                    local v327 = TweenService:Create(v322, TweenInfo_new_ret, {
                        CFrame = v322.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(0, 2.5132741228718345, 0)
                    });
                    local v328 = TweenService:Create(v322.Decal, TweenInfo_new_ret, v326);
                    local v329 = TweenService:Create(v322.Decal1, TweenInfo_new_ret, v326);
                    local v330 = TweenService:Create(v323, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = v323.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
                    });
                    local v331 = TweenService:Create(v324.Decal, TweenInfo_new_ret2, v326);
                    local v332 = TweenService:Create(v324, TweenInfo_new_ret, {
                        CFrame = v324.CFrame * CFrame.new(-22, 0, 0)
                    });
                    local v333 = TweenService:Create(v324.Mesh, TweenInfo_new_ret, {
                        Scale = Vector3.new(0.2, 0.523, 0.505)
                    });
                    local v334 = TweenService:Create(v325, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        Size = Vector3.new(14.469, 0.776, 14.469),
                        CFrame = v325.CFrame * CFrame.new(0, -10, 0)
                    });
                    v321.Parent = WorkspaceVFX;
                    v322.Parent = WorkspaceVFX;
                    v323.Parent = WorkspaceVFX;
                    v324.Parent = WorkspaceVFX;
                    v325.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v321);
                    v327:Play();
                    v328:Play();
                    v329:Play();
                    v330:Play();
                    v331:Play();
                    v332:Play();
                    v333:Play();
                    v334:Play();
                    Debris.AddItem(v321, 3.75);
                    Debris.AddItem(v322, 3.75);
                    Debris.AddItem(v323, 3.75);
                    Debris.AddItem(v324, 3.75);
                    Debris.AddItem(v325, 3.75);
                end;
            end,

            ["4008"] = function() -- Line: 2324
                -- upvalues: ClearBackground (copy), ScreenGui (ref)
                ClearBackground();

                if ScreenGui ~= nil and ScreenGui.Parent ~= nil then
                    ScreenGui:Destroy();
                end;

                ScreenGui = nil;
            end,

            ["5052"] = function() -- Line: 2332
                -- upvalues: VFXService (ref), u287 (ref)
                VFXService.ImpactFrameSequence(u287, nil, false);
            end,

            ["4368"] = function() -- Line: 2336
                -- upvalues: U (copy), VFXService (ref), Assets (ref), WorkspaceVFX (ref), Debris (ref), IronOnslaughtGrab (copy), u1 (ref)
                local CFrame2 = U.HumanoidRootPart.CFrame;
                VFXService.ScreenFlash(nil, nil, nil, 1);
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                local u335 = CFrame2 * CFrame.new(0, 2.15, 0);
                local u336 = nil;

                local function v340() -- Line: 2343
                    -- upvalues: Assets (ref), u335 (copy), CFrame2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u336 (ref)
                    local Preset1 = Assets.Particles.Shinji.IronOnslaughtGrab.Preset1;
                    local v337 = Preset1.LightWind1:Clone();
                    v337.CFrame = u335 * CFrame.Angles(0, math.random(-3, 3), 0);
                    local v338 = Preset1.GroundSw:Clone();
                    v338.CFrame = u335;
                    local v339 = Preset1.mesh:Clone();
                    v339.CFrame = CFrame2 * CFrame.new(0, -2.15, 0);
                    v337.Parent = WorkspaceVFX;
                    v338.Parent = WorkspaceVFX;
                    v339.Parent = WorkspaceVFX;
                    VFXService.Wind1(v337, 0.075, 1.075, "Y", "Y", false, false, true);
                    VFXService.Wind4(v338, 0.5, 2.15, "Y", false, false, true);
                    VFXService.Wind1(v339, 1.175, 1.6125, "Y", "Y", false, false, true);
                    Debris.AddItem(v337, 4);
                    Debris.AddItem(v338, 4);
                    Debris.AddItem(v339, 4);
                    Debris.AddItem(u336, 4);
                    Debris.AddItem(nil, 4);
                end;

                local v341 = IronOnslaughtGrab.Kick.LightWind2:Clone();
                v341.CFrame = CFrame2 * CFrame.new(0, 1, 3) * CFrame.Angles(math.random(-3, 3), math.random(-3, 3), math.random(-3, 3));
                u336 = IronOnslaughtGrab.PunchContactEnd:Clone();
                u336.CFrame = CFrame2;
                v341.Parent = WorkspaceVFX;
                u336.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(u336);
                v340();
                VFXService.Wind9(v341, 4, 1.5, "Y", false, false, true, true);
                local Configuration = Instance.new("Configuration");
                Configuration.Name = "IOCamFX3";
                Configuration.Parent = u1;
                Configuration:Destroy();
                Debris.AddItem(v341, 2.75);
            end,

            ["4476"] = function() -- Line: 2379
                -- upvalues: U (copy), VFXService (ref), IronOnslaughtGrab (copy), WorkspaceVFX (ref), Debris (ref)
                if U ~= nil and U.Parent ~= nil then
                    VFXService.ScreenFlash(nil, nil, nil, 1);
                    VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                    local v342 = IronOnslaughtGrab.Release.R1:Clone();
                    v342.CFrame = U.HumanoidRootPart.CFrame;
                    v342.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v342);
                    Debris.AddItem(v342, 3.5);
                end;
            end,

            ["4680"] = function() -- Line: 2391
                -- upvalues: U (copy), VFXService (ref), Assets (ref), WorkspaceVFX (ref), Debris (ref), IronOnslaughtGrab (copy), u1 (ref)
                local CFrame2 = U.HumanoidRootPart.CFrame;
                VFXService.ScreenFlash(nil, nil, nil, 1);
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                local u343 = CFrame2 * CFrame.new(0, 2.15, 0);
                local u344 = nil;

                local function v348() -- Line: 2398
                    -- upvalues: Assets (ref), u343 (copy), CFrame2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u344 (ref)
                    local Preset1 = Assets.Particles.Shinji.IronOnslaughtGrab.Preset1;
                    local v345 = Preset1.LightWind1:Clone();
                    v345.CFrame = u343 * CFrame.Angles(0, math.random(-3, 3), 0);
                    local v346 = Preset1.GroundSw:Clone();
                    v346.CFrame = u343;
                    local v347 = Preset1.mesh:Clone();
                    v347.CFrame = CFrame2 * CFrame.new(0, -2.15, 0);
                    v345.Parent = WorkspaceVFX;
                    v346.Parent = WorkspaceVFX;
                    v347.Parent = WorkspaceVFX;
                    VFXService.Wind1(v345, 0.075, 1.075, "Y", "Y", false, false, true);
                    VFXService.Wind4(v346, 0.5, 2.15, "Y", false, false, true);
                    VFXService.Wind1(v347, 1.175, 1.6125, "Y", "Y", false, false, true);
                    Debris.AddItem(v345, 4);
                    Debris.AddItem(v346, 4);
                    Debris.AddItem(v347, 4);
                    Debris.AddItem(u344, 4);
                    Debris.AddItem(nil, 4);
                end;

                local v349 = IronOnslaughtGrab.Kick.LightWind2:Clone();
                v349.CFrame = CFrame2 * CFrame.new(0, 1, 3) * CFrame.Angles(math.random(-3, 3), math.random(-3, 3), math.random(-3, 3));
                u344 = IronOnslaughtGrab.PunchContactEnd:Clone();
                u344.CFrame = CFrame2;
                v349.Parent = WorkspaceVFX;
                u344.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(u344);
                v348();
                VFXService.Wind9(v349, 4, 1.5, "Y", false, false, true, true);
                local Configuration = Instance.new("Configuration");
                Configuration.Name = "IOCamFX4";
                Configuration.Parent = u1;
                Configuration:Destroy();
                Debris.AddItem(v349, 2.75);
            end,

            ["4788"] = function() -- Line: 2434
                -- upvalues: U (copy), VFXService (ref), IronOnslaughtGrab (copy), WorkspaceVFX (ref), Debris (ref)
                if U ~= nil and U.Parent ~= nil then
                    VFXService.ScreenFlash(nil, nil, nil, 1);
                    VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                    local v350 = IronOnslaughtGrab.Release.R2:Clone();
                    v350.CFrame = U.HumanoidRootPart.CFrame;
                    v350.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v350);
                    Debris.AddItem(v350, 3.5);
                end;
            end,

            ["5034"] = function() -- Line: 2446
                -- upvalues: VFXService (ref), u278 (ref)
                VFXService.ScreenFlash(nil, nil, nil, 0.65);
                VFXService.ShakeCamera(0, 0.4, 36.5, 0.065, 0.065, 0.065, true, true);
                u278 = nil;
            end
        };
        local u352 = {};

        for i, _ in u351 do
            local v353 = tonumber(i);
            table.insert(u352, v353);
        end;

        table.sort(u352);
        local u354 = nil;
        u354 = u276:GetAttributeChangedSignal("Frame"):Connect(function() -- Line: 2463
            -- upvalues: u276 (copy), u351 (ref), u354 (ref), u352 (copy)
            local Attribute = u276:GetAttribute("Frame");
            local v355 = 0;

            if typeof(u351) == "table" then
                for _, _ in u351 do
                    v355 = v355 + 1;
                end;
            end;

            if v355 <= 0 then
                if u354 ~= nil then
                    u354:Disconnect();
                end;

                u354 = nil;

                if typeof(u351) == "table" then
                    table.clear(u351);
                end;

                u351 = nil;

                return;
            end;

            for _, v in u352 do
                if v <= Attribute then
                    local v356 = tostring(v);

                    if typeof(u351[v356]) == "function" then
                        local success, result = pcall(u351[v356]);

                        if not success then
                            warn(result, v356);
                        end;

                        if typeof(u351) == "table" and u351[v356] ~= nil then
                            u351[v356] = nil;
                        end;
                    end;
                end;
            end;

            local v357 = 0;

            if typeof(u351) == "table" then
                for _, _ in u351 do
                    v357 = v357 + 1;
                end;
            end;

            if v357 > 0 then
                return;
            end;

            if u354 ~= nil then
                u354:Disconnect();
            end;

            u354 = nil;

            if typeof(u351) == "table" then
                table.clear(u351);
            end;

            u351 = nil;
        end);
        local u358 = nil;
        u276.Destroying:Once(function() -- Line: 2515
            -- upvalues: VFXService (ref), U (copy), V (copy), u358 (ref), ScreenGui (ref), u1 (ref), ClearBackground (copy), u278 (ref), u351 (ref), u287 (ref), u354 (ref)
            VFXService.EndImpactFrameSequences();
            VFXService.SetCharacterVisible(U);
            VFXService.SetCharacterVisible(V);

            if u358 ~= nil then
                u358:Disconnect();
            end;

            if U ~= nil and U.Parent ~= nil then
                U:SetAttribute("IOKanji", nil);
            end;

            if ScreenGui ~= nil and ScreenGui.Parent ~= nil then
                ScreenGui:Destroy();
            end;

            ScreenGui = nil;
            u358 = nil;
            VFXService.DestroyBind(u1, "IOCamFX", true);
            VFXService.DestroyBind(u1, "IronOnslaughtSFX", true);
            ClearBackground();

            if U ~= nil and U.Parent ~= nil then
                U:SetAttribute("IOKanji", nil);
            end;

            if u278 ~= nil then
                u278:Play();
            end;

            u278 = nil;

            if typeof(u351) == "table" then
                table.clear(u351);
            end;

            u351 = nil;
            table.clear(u287);
            u287 = nil;

            if u354 ~= nil then
                u354:Disconnect();
            end;

            u354 = nil;
        end);
        u358 = u1.ChildAdded:Connect(function(p359) -- Line: 2550
            -- upvalues: VFXService (ref), Assets (ref), u276 (copy), WorkspaceVFX (ref), TweenService (ref), workspace_CurrentCamera (ref), u1 (ref), Debris (ref), IronOnslaughtGrab (copy), u358 (ref)
            if not p359:IsA("Configuration") then
                return;
            end;

            local Name = p359.Name;

            if Name ~= "IOCamFX1" then
                if Name == "IOCamFX2" then
                    local v360 = IronOnslaughtGrab.InvisWind:Clone();
                    v360.Attach.Part0 = u276.Camera;
                    v360.Parent = WorkspaceVFX;
                    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local v361 = {
                        TextureSpeed = 0.1
                    };

                    for _, v in v360:QueryDescendants("Beam") do
                        VFXService.TweenBeamTransparency(v, 1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                        TweenService:Create(v, TweenInfo_new_ret, v361):Play();
                    end;

                    Debris.AddItem(v360, 1.1);

                    return;
                end;

                if Name ~= "IOCamFX3" then
                    if Name == "IOCamFX4" then
                        if u358 ~= nil then
                            u358:Disconnect();
                        end;

                        u358 = nil;
                        local v362 = IronOnslaughtGrab.WindBeams:Clone();
                        v362.Attach.Part0 = u276.Camera;
                        v362.Parent = WorkspaceVFX;
                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        local v363 = {
                            TextureSpeed = 0.5
                        };

                        for _, v in v362:QueryDescendants("Beam") do
                            VFXService.TweenBeamTransparency(v, 1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                            TweenService:Create(v, TweenInfo_new_ret, v363):Play();
                        end;

                        Debris.AddItem(v362, 1.6);
                    end;

                    return;
                end;

                local v364 = IronOnslaughtGrab.WindBeams:Clone();
                v364.Attach.Part0 = u276.Camera;
                v364.Parent = WorkspaceVFX;
                local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v365 = {
                    TextureSpeed = 0.5
                };

                for _, v in v364:QueryDescendants("Beam") do
                    VFXService.TweenBeamTransparency(v, 1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                    TweenService:Create(v, TweenInfo_new_ret, v365):Play();
                end;

                Debris.AddItem(v364, 1.6);

                return;
            end;

            VFXService.ShakeCamera(0, 0.32, 37, 0.31, 0.31, 0.31, true, true);
            local u366 = Assets.Particles.Shinji.IronOnslaughtGrab.Contact.CamFX:Clone();
            u366.Attach.Part0 = u276.Camera;
            u366.Parent = WorkspaceVFX;
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Brightness = 0.275;
            local v367 = TweenService:Create(ColorCorrectionEffect, TweenInfo.new(1.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            });
            local u368 = TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            });
            ColorCorrectionEffect.Parent = workspace_CurrentCamera;
            local v369 = VFXService.CreateBind(u1, "IOCamFX", function() -- Line: 2565
                -- upvalues: u366 (copy), u368 (copy), Debris (ref), ColorCorrectionEffect (copy)
                if u366 ~= nil and u366.Parent ~= nil then
                    u366.Attach:Destroy();
                    u366.Primary.Anchored = true;

                    for _, descendant in u366:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    if u368 ~= nil then
                        u368:Play();
                    end;

                    Debris.AddItem(u366, 2);
                    Debris.AddItem(ColorCorrectionEffect, 2);
                end;
            end);
            VFXService.EmitParticlesInInstance(u366);
            v367:Play();
            Debris.AddItem(v369, 1.75);
            Debris.AddItem(ColorCorrectionEffect, 1.75);
        end);
        task.delay(20, function() -- Line: 2621
            -- upvalues: u358 (ref)
            if u358 ~= nil then
                u358:Disconnect();
            end;

            u358 = nil;
        end);
    end,

    IronOnslaughtCut = function(p370) -- Line: 2627, Name: IronOnslaughtCut
        -- upvalues: u1 (ref), VFXService (copy), Animations (copy)
        if p370.U == u1 or p370.V == u1 then
            VFXService.EndCutscene();
            VFXService.UnfadeCooldowns();

            return;
        end;

        local v371 = p370.U and p370.U.Parent and p370.U:FindFirstChild("Animator", true);

        for _, v in v371 and v371:GetPlayingAnimationTracks() or {} do
            if v.Animation and string.find(v.Animation.AnimationId, tostring(Animations.IronOnslaughtOutUser), 1, true) then
                v:Stop(0.1);
            end;
        end;
    end,

    EIronOnslaughtCam = function(p372) -- Line: 2643, Name: EIronOnslaughtCam
        -- upvalues: u3 (ref), VFXService (copy), workspace_CurrentCamera (copy), u2 (ref), TweenService (copy), AwakeningBarFrame (copy), SkillsUI (copy)
        u3.CameraOffset = p372.V and Vector3.new(0, 60, 0) or Vector3.new(0, 130, 0);
        VFXService.ScreenFlash(nil, nil, nil, 1);
        VFXService.PushZoom(78);
        workspace_CurrentCamera.CFrame = u2.CFrame * CFrame.Angles(-0.39269908169872414, 0, 0);
        VFXService.EndCutscene();
        VFXService.ShakeCamera(0, 0.85, 45, 0.725, 0.75, 0.725);
        VFXService.PopZoom();
        VFXService.UnfadeCooldowns();
        local v373 = TweenService:Create(AwakeningBarFrame, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 1, -75)
        });
        local v374 = TweenService:Create(SkillsUI:WaitForChild("Container"), TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, 0, 1, -3)
        });
        v373:Play();
        v374:Play();
    end,

    DragonBlitzHitEnvironment = function(p375) -- Line: 2660, Name: DragonBlitzHitEnvironment
        -- upvalues: WorkspaceMap (copy), VoxelShared (copy), VFXService (copy), u1 (ref), SFXService (copy), Assets (copy), WorkspaceBorders (copy)
        local On = p375.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local S = p375.S;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        VoxelShared.IncludeVoxels(RaycastParams_new_ret);
        local u376 = nil;
        u376 = task.spawn(function() -- Line: 2674
            -- upvalues: On (copy), VFXService (ref), RaycastParams_new_ret (copy), S (copy), u1 (ref), SFXService (ref), Assets (ref), WorkspaceBorders (ref), u376 (ref)
            local Position = On.HumanoidRootPart.Position;
            local v377 = 0;
            local v378 = nil;

            while true do
                while v377 < 0.4 do
                    v377 = v377 + task.wait();
                end;

                if On == nil or (On.Parent == nil or not VFXService.IsRagdolled(On)) then
                    break;
                end;

                local Position2 = On.HumanoidRootPart.Position;
                local v379 = v378 and ((Position2 - Position) / v378 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local math_clamp_ret = math.clamp(v379.X, -5.3, 5.3);
                local math_clamp_ret2 = math.clamp(v379.Y, -5.3, 5.3);
                local math_clamp_ret3 = math.clamp(v379.Z, -5.3, 5.3);
                local vector_create_ret = vector.create(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
                local v380 = workspace:Raycast(On.HumanoidRootPart.Position, vector_create_ret, RaycastParams_new_ret);

                if v380 then
                    local Position3 = v380.Position;
                    local Tile = VFXService.GetTile(Position3 + Vector3.new(0, 0.5, 0));
                    VFXService.DestroyTile(Tile);

                    if S == true or On ~= nil and (On.Parent ~= nil and u1 == On) then
                        VFXService.ShakeCamera(0, 0.6, 25, 0.4, 0.4, 0.4);
                        SFXService.PlaySound("OneInchPunchBodyImpact");
                    else
                        SFXService.PlaySoundAtCFrame(CFrame.new(Position3), "OneInchPunchBodyImpact");
                    end;

                    VFXService.EmitFromCFrame(CFrame.new(Position3), Assets.Particles.ImpactSmokeBig:GetChildren(), 3, nil, { 30 }, v380.Instance.Color);
                    local v381 = {};

                    if v380.Instance:IsDescendantOf(WorkspaceBorders) then
                        local v382 = CFrame.new(v380.Position, v380.Position + v380.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
                        VFXService.GetCircularWallRocksProperties(v381, v382, { 4, 9 }, math.random(6, 8), { 2, 4.5 }, { 0.65, 1 }, { 1, 1.5 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                        VFXService.GetCircularWallRocksProperties(v381, v382 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 4, 9 }, math.random(6, 8), { 3, 4 }, { 1, 1.5 }, { 1.75, 2.25 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                        VFXService.GetCircularWallRocksProperties(v381, v382 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 2.5, 5 }, 5, { 2.5, 3 }, { 0.7, 1 }, { 0.7, 1 }, { -2, 2 }, { -2, 2 }, { -2, 2 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true,
                            RadiusOffset = 0.15
                        });
                        VFXService.GetCircularWallRocksProperties(v381, v382, { 10, 15 }, math.random(8, 9), { 7, 10.5 }, { 2, 2.25 }, { 2, 2.25 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                    else
                        local v383 = CFrame.new(Position3) + Vector3.new(0, 0.3, 0);
                        VFXService.GetCircularRocksProperties(v381, v383, { 4, 9 }, math.random(6, 8), { 2, 4.5 }, { 0.65, 1 }, { 1, 1.5 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                        VFXService.GetCircularRocksProperties(v381, v383 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 4, 9 }, math.random(6, 8), { 3, 4 }, { 1, 1.5 }, { 1.75, 2.25 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                        VFXService.GetCircularRocksProperties(v381, v383 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 2.5, 5 }, 5, { 2.5, 3 }, { 0.7, 1 }, { 0.7, 1 }, { -2, 2 }, { -2, 2 }, { -2, 2 }, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = true,
                            RadiusOffset = 0.15
                        });
                        VFXService.GetCircularRocksProperties(v381, v383, { 10, 15 }, math.random(5, 6), { 5, 8.5 }, { 1.5, 1.75 }, { 1.5, 1.75 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = true,
                            RadiusOffset = 2
                        });
                        VFXService.GetCircularRocksProperties(v381, v383, { 10, 15 }, math.random(8, 9), { 7, 10.5 }, { 2, 2.25 }, { 2, 2.25 }, { -5, 5 }, { -5, 5 }, { -5, 5 }, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = true
                        });
                    end;

                    VFXService.ApplyCircularRocksProperties(v381);
                    break;
                end;

                v378 = task.wait();
                Position = Position2;
            end;

            u376 = nil;
        end);
        task.delay(6, function() -- Line: 2740
            -- upvalues: u376 (ref)
            pcall(function() -- Line: 2741
                -- upvalues: u376 (ref)
                task.cancel(u376);
            end);
            u376 = nil;
        end);
    end
};