-- ModuleScript: MetalBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/MetalBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local _ = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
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
local Camera = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);

function v1.FirstEvent(p3) -- Line: 40
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), PlayTween (copy), Random_new_ret (copy), Camera (copy), TweenService (copy), FrameMarker (copy), QuickFX (copy), libraryNew (copy), LifeScale (copy)
    local Char = p3.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 51
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(7, function() -- Line: 58
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local u6 = nil;

    for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
        if v.Animation.AnimationId == "rbxassetid://127386796069137" then
            u6 = v;
            break;
        end;
    end;

    local u7 = Char:FindFirstChild("#BATWEAPON");
    local u8 = {};

    if u7 then
        local u9 = u4._maid:give(script_vfx.BatTemplate:Clone());
        task.delay(0.25, function() -- Line: 75
            -- upvalues: u6 (ref), Clean (copy), u9 (copy), u7 (copy), u4 (copy), u8 (copy)
            if u6 and (not u6 or u6.IsPlaying) then
                for _, child in pairs(u9:GetChildren()) do
                    local v10 = u7:FindFirstChild(child.Name);

                    if v10 then
                        for _, child2 in pairs(child:GetChildren()) do
                            local v11 = u4._maid:give(child2);
                            v11.Parent = v10;
                            table.insert(u8, v11);
                        end;
                    end;
                end;

                return;
            end;

            task.delay(2, Clean);
        end);
    end;

    local u12 = 0;
    task.delay(2.5, function() -- Line: 98
        -- upvalues: u12 (ref), u6 (ref), Clean (copy), u8 (copy), PlayTween (ref)
        task.wait(u12);

        if u6 and (not u6 or u6.IsPlaying) then
            for _, v in pairs(u8) do
                local Descendants = v:GetDescendants();
                table.insert(Descendants, v);

                for _, v2 in pairs(Descendants) do
                    if v2:IsA("Trail") then
                        PlayTween(v2, {
                            Time = 0.3,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v2, 0.3);
                    end;
                end;
            end;

            return;
        end;

        task.delay(2, Clean);
    end);

    local function Swirl() -- Line: 118
        -- upvalues: HumanoidRootPart (copy), Random_new_ret (ref), Camera (ref), TweenService (ref), u6 (ref)
        local CollectionService = game:GetService("CollectionService");
        local LocalPlayer = game.Players.LocalPlayer;
        local u13 = (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and 25 or 90;
        local OverlapParams_new_ret = OverlapParams.new();
        OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Thrown };
        local u14 = {};
        local u15 = 0;
        local os_clock_ret = os.clock();
        local u16 = 0;

        local function grab() -- Line: 129
            -- upvalues: HumanoidRootPart (ref), OverlapParams_new_ret (copy), u15 (ref), u13 (copy), u14 (copy), CollectionService (copy), Random_new_ret (ref)
            for _, v in ipairs(workspace:GetPartBoundsInRadius(HumanoidRootPart.Position, 16, OverlapParams_new_ret)) do
                if u13 <= u15 then
                    break;
                end;

                if not (u14[v] or (v.Anchored or (v.Transparency >= 1 or (v.AssemblyRootPart ~= v or (v.Size.Magnitude <= 1 or (v.Size.Magnitude >= 20 or v.Name ~= "aa" and (v.Name ~= "SmallDebris" and (v.Name:sub(1, 12) ~= "breakedmodel" and not CollectionService:HasTag(v, "VoxelDebris"))))))))) then
                    local v17 = v;

                    for _, child in ipairs(v:GetChildren()) do
                        if child:IsA("BodyMover") then
                            child:Destroy();
                        end;
                    end;

                    local v18 = v17.Position - HumanoidRootPart.Position;
                    u14[v17] = {
                        Angle = math.atan2(-v18.X, -v18.Z),
                        Speed = Random_new_ret:NextNumber(9, 12),
                        Ring = Random_new_ret:NextNumber(0.55, 1.15),
                        Height = Random_new_ret:NextNumber(-1, 13),
                        Collide = v17.CanCollide
                    };
                    v17.CanCollide = false;
                    v17.AssemblyAngularVelocity = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(6, 14);
                    u15 = u15 + 1;
                end;
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
        local u19 = Random_new_ret:NextNumber(0, 6);
        local u20 = 0;
        local u21 = 0;

        local function lay(p22) -- Line: 160
            -- upvalues: u19 (ref), u20 (ref), u13 (copy), Camera (ref), HumanoidRootPart (ref), u21 (ref), Random_new_ret (ref), RaycastParams_new_ret (copy), TweenService (ref)
            u19 = u19 + 11 * p22;

            if os.clock() - u20 < ((u13 == 25 or (Camera.CFrame.Position - HumanoidRootPart.Position).Magnitude > 110) and 0.06 or 0.025) then
                return;
            end;

            u20 = os.clock();
            u21 = u21 + 1;

            for i = 0, 1 do
                local v23 = u19 + i * 3.141592653589793 + Random_new_ret:NextNumber(-0.3, 0.3);
                local v24 = -math.sin(v23);
                local v25 = -math.cos(v23);
                local Vector3_new_ret = Vector3.new(v24, 0, v25);
                local v26 = workspace:Raycast(HumanoidRootPart.Position + Vector3_new_ret * Random_new_ret:NextNumber(4, 8) + Vector3.new(0, 1, 0), Vector3.new(0, -9, 0), RaycastParams_new_ret);
                local v27;

                if v26 and v26.Instance.Transparency < 1 then
                    local v28;

                    if i == 1 then
                        v28 = u21 % 2 == 0;
                    else
                        v28 = false;
                    end;

                    local Part = Instance.new("Part");
                    local v29, v30, v31;

                    if v28 then
                        local v32 = Random_new_ret:NextNumber(0.2, 0.45);
                        local v33 = Random_new_ret:NextNumber(0.2, 0.4);
                        v29 = Vector3.new(v32, v33, Random_new_ret:NextNumber(0.2, 0.45));

                        if not v29 then
                            v30 = Random_new_ret:NextNumber(0.55, 1.1);
                            v31 = Random_new_ret:NextNumber(0.6, 1.1);
                            v29 = Vector3.new(v30, v31, Random_new_ret:NextNumber(0.4, 0.75));
                        end;
                    else
                        v30 = Random_new_ret:NextNumber(0.55, 1.1);
                        v31 = Random_new_ret:NextNumber(0.6, 1.1);
                        v29 = Vector3.new(v30, v31, Random_new_ret:NextNumber(0.4, 0.75));
                    end;

                    Part.Size = v29;
                    Part.Material = v26.Material;
                    Part.MaterialVariant = v26.Instance:IsA("BasePart") and v26.Instance ~= workspace.Terrain and (v26.Instance.MaterialVariant or "") or "";
                    Part.Color = v26.Instance == workspace.Terrain and workspace.Terrain:GetMaterialColor(v26.Material) or v26.Instance.Color;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.CanTouch = false;
                    Part.CanCollide = v28;
                    Part.Anchored = not v28;

                    if v28 then
                        Part.Name = "SmallDebris";
                        Part.CFrame = CFrame.new(v26.Position + Vector3.new(0, 0.8, 0)) * CFrame.Angles(Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6), 0);
                        Part.Parent = workspace.Thrown;
                        local v34 = Vector3.new(Vector3_new_ret.Z, 0, -Vector3_new_ret.X) * 25;
                        local v35 = Random_new_ret:NextNumber(20, 40);
                        Part.AssemblyLinearVelocity = v34 + Vector3.new(0, v35, 0);
                        task.delay(Random_new_ret:NextNumber(2.5, 3.5), Part.Destroy, Part);
                        v27 = i;
                    else
                        local CFrame_lookAlong_ret = CFrame.lookAlong(v26.Position, Vector3_new_ret);
                        local CFrame_Angles = CFrame.Angles;
                        local v36 = Random_new_ret:NextNumber(-45, -15);
                        local math_rad_ret = math.rad(v36);
                        local v37 = Random_new_ret:NextNumber(-25, 25);
                        local math_rad_ret2 = math.rad(v37);
                        local v38 = Random_new_ret:NextNumber(-20, 20);
                        local v39 = CFrame_lookAlong_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v38)));
                        local u40 = v39 - Vector3.new(0, Part.Size.Y + 1, 0);
                        Part.Name = "TornadoRock";
                        Part.CanQuery = false;
                        Part.CFrame = u40;
                        Part.Parent = workspace.Thrown;
                        TweenService:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.18), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            CFrame = v39
                        }):Play();
                        task.delay(Random_new_ret:NextNumber(1.8, 2.8), function() -- Line: 197
                            -- upvalues: TweenService (ref), Part (copy), u40 (copy)
                            TweenService:Create(Part, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                CFrame = u40
                            }):Play();
                            task.wait(0.5);
                            Part:Destroy();
                        end);
                        v27 = i;
                    end;
                else
                    v27 = i;
                end;
            end;
        end;

        local u41 = nil;
        u41 = game:GetService("RunService").Heartbeat:Connect(function(p42) -- Line: 208
            -- upvalues: os_clock_ret (copy), HumanoidRootPart (ref), u6 (ref), lay (copy), u16 (ref), grab (copy), u14 (copy), u15 (ref), Random_new_ret (ref), u41 (ref)
            local v43 = os.clock() - os_clock_ret;
            local v44 = not HumanoidRootPart.Parent or (not u6.IsPlaying or (u6.TimePosition >= 2.05 and true or v43 > 1.5));

            if not v44 and u6.TimePosition >= 1.36 then
                lay(p42);
            end;

            if not v44 and v43 - u16 > 0.05 then
                u16 = v43;
                grab();
            end;

            local v45 = math.min(v43 / 0.65, 1) * 9 + 8;
            local v46 = HumanoidRootPart.AssemblyLinearVelocity * Vector3.new(1, 0, 1);

            for i, v in pairs(u14) do
                if i.Parent and not i.Anchored then
                    local v47 = (i.Position - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);

                    if v44 then
                        i.CanCollide = v.Collide;
                        local v48 = v47.Magnitude > 0.1 and v47.Unit or Vector3.new(1, 0, 0);
                        local v49 = v48 * Random_new_ret:NextNumber(45, 85) + Vector3.new(v48.Z, 0, -v48.X) * Random_new_ret:NextNumber(30, 60);
                        local v50 = Random_new_ret:NextNumber(15, 40);
                        i.AssemblyLinearVelocity = v49 + Vector3.new(0, v50, 0);
                    else
                        v.Angle = v.Angle + v.Speed * p42;
                        local v51 = v45 * v.Ring;
                        local v52 = -math.sin(v.Angle) * v51;
                        local Height = v.Height;
                        local v53 = -math.cos(v.Angle) * v51;
                        local Vector3_new_ret = Vector3.new(v52, Height, v53);
                        local v54 = (HumanoidRootPart.Position + Vector3_new_ret - i.Position) * 14;

                        if v54.Magnitude > 220 then
                            v54 = v54.Unit * 220;
                        end;

                        i.AssemblyLinearVelocity = v54 + v46 + Vector3.new(Vector3_new_ret.Z, 0, -Vector3_new_ret.X) * v.Speed;
                    end;
                else
                    u14[i] = nil;
                    u15 = u15 - 1;
                end;
            end;

            if v44 then
                u41:Disconnect();
            end;
        end);
    end;

    local function FirstEvent() -- Line: 248
        -- upvalues: FrameMarker (ref), u6 (ref), Clean (copy), script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy), libraryNew (ref), Camera (ref), HumanoidRootPart (copy), Swirl (copy), LifeScale (ref), TweenService (ref)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [1] = function() -- Line: 251
                -- upvalues: u6 (ref), Clean (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref)
                if not (u6 and (not u6 or u6.IsPlaying)) then
                    task.delay(3, Clean);

                    return;
                end;

                local stab = script_vfx.stab;
                local v55 = QuickFX({
                    FX = stab,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * stab:GetAttribute("Offset"):Inverse()
                });
                libraryNew.ChangeParticleColor({
                    Particle = v55
                });
                shared.vfx.emit(v55);
            end,

            [14] = function() -- Line: 265
                -- upvalues: u6 (ref), Clean (ref), Char (ref)
                if not (u6 and (not u6 or u6.IsPlaying)) then
                    task.delay(3, Clean);

                    return;
                end;

                local v56 = Char:FindFirstChild("#BATWEAPON");

                if v56 then
                    shared.vfx.emit(v56.Head.EZ);
                end;
            end,

            [37] = function() -- Line: 278
                -- upvalues: u6 (ref), Clean (ref), Camera (ref), HumanoidRootPart (ref), Swirl (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref)
                if not (u6 and (not u6 or u6.IsPlaying)) then
                    task.delay(3, Clean);

                    return;
                end;

                if (Camera.CFrame.Position - HumanoidRootPart.Position).Magnitude < 300 then
                    Swirl();
                end;

                local TO1 = script_vfx.TO1;
                local u57 = QuickFX({
                    FX = TO1,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * TO1:GetAttribute("Offset"):Inverse()
                });
                libraryNew.ChangeParticleColor({
                    Particle = u57
                });

                for _, descendant in pairs(u57:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
                        descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") * 1.5);
                    end;
                end;

                shared.vfx.emit(u57);
                task.spawn(function() -- Line: 300
                    -- upvalues: u6 (ref), Clean (ref), u57 (copy), Char (ref), TO1 (copy)
                    local v58 = tick();

                    while tick() - v58 < 2 do
                        if not (u6 and (not u6 or u6.IsPlaying)) then
                            task.delay(3, Clean);

                            return;
                        end;

                        u57:PivotTo(Char:GetPivot() * TO1:GetAttribute("Offset"):Inverse());
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
            end,

            [61] = function() -- Line: 315
                -- upvalues: u6 (ref), Clean (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref), LifeScale (ref), TweenService (ref)
                if not (u6 and (not u6 or u6.IsPlaying)) then
                    task.delay(3, Clean);

                    return;
                end;

                local TO2 = script_vfx.TO2;
                local u59 = QuickFX({
                    FX = TO2,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * TO2:GetAttribute("Offset"):Inverse()
                });
                libraryNew.ChangeParticleColor({
                    Particle = u59
                });
                LifeScale({
                    Scale = 0.6,
                    FX = u59.SpinModel
                });
                shared.vfx.emit(u59);
                local u60 = u4._maid:give(Instance.new("NumberValue"));
                u60.Value = 3;
                TweenService:Create(u60, TweenInfo.new(1.15, Enum.EasingStyle.Sine), {
                    Value = 0.01
                }):Play();
                task.spawn(function() -- Line: 332
                    -- upvalues: u59 (copy), Char (ref), TO2 (copy), u60 (copy)
                    local v61 = tick();

                    while tick() - v61 < 1.65 and (u59 and u59.Parent) do
                        if tick() - v61 < 0.755 then
                            Char:GetPivot();
                            u59:PivotTo(Char:GetPivot() * TO2:GetAttribute("Offset"):Inverse());
                        end;

                        u59.SpinModel:PivotTo(u59.SpinModel:GetPivot() * CFrame.Angles(0, math.rad(u60.Value), 0));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
            end
        });
    end;

    task.spawn(function() -- Line: 356
        -- upvalues: u6 (ref), u12 (ref), FirstEvent (copy)
        local os_clock_ret = os.clock();

        while u6 and (u6.IsPlaying and u6.TimePosition < 0.7) do
            game:GetService("RunService").Heartbeat:Wait();
        end;

        local v62 = os.clock() - os_clock_ret - 0.7;
        u12 = math.max(v62, 0);
        FirstEvent();
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;