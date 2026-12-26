-- ModuleScript: Nuclear
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear

-- Decompiled with Potassium's decompiler.

local u1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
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
local Camera = game.Workspace.Camera;

local function u4(p3) -- Line: 39
    if p3 == 0 then
        workspace:SetAttribute("MapInvis", nil);

        for _, descendant in pairs(workspace.Map:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0;
            end;
        end;

        return;
    end;

    for _, descendant in pairs(workspace.Thrown:GetDescendants()) do
        if tostring(descendant) == "Debris" and (descendant:IsA("BasePart") and (game.Players.LocalPlayer.Character.PrimaryPart.Position - descendant.Position).Magnitude <= 170) then
            descendant.CFrame = CFrame.new(40000, 40000, 40000);
        end;
    end;

    for _, descendant in pairs(workspace.Map:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function getCharEFP(p5) -- Line: 72
    -- upvalues: EFP (copy)
    if not p5 then
        return EFP;
    end;

    local v6 = "EFPNUCLEAR_" .. p5.Name;
    local u7 = EFP:FindFirstChild(v6);

    if not u7 then
        u7 = Instance.new("Folder");
        u7.Name = v6;
        u7.Parent = EFP;
    end;

    local u8 = (u7:GetAttribute("_killToken") or 0) + 1;
    u7:SetAttribute("_killToken", u8);
    task.delay(30, function() -- Line: 83
        -- upvalues: u7 (ref), u8 (copy)
        if u7 and (u7.Parent and u7:GetAttribute("_killToken") == u8) then
            u7:Destroy();
        end;
    end);

    return u7;
end;

local PortalSpawner = require(script.Parent.PortalSpawner);
local ZLib = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib);
local mesh_emit = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.mesh_emit);

local function u12(p9: userdata, p10: userdata, p11: number) -- Line: 97
    local Model = Instance.new("Model", workspace.Thrown);
    p9.Parent = Model;
    game.Debris:AddItem(Model, 5);
    local NumberValue = Instance.new("NumberValue", Model);
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 104
        -- upvalues: Model (copy), NumberValue (copy)
        Model:ScaleTo(NumberValue.Value);
    end);
    game:GetService("TweenService"):Create(NumberValue, p10, {
        Value = p11
    }):Play();
end;

local function u24(p13: userdata, u14: any, p15: any) -- Line: 109
    local u16 = p13:Clone();
    u16.Parent = workspace.Thrown;
    local v17 = p15 or u16.CFrame;

    for _, descendant in u16:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local u18 = {
                Width0 = descendant.Width0,
                Width1 = descendant.Width1,
                TextureSpeed = descendant.TextureSpeed,
                Brightness = descendant.Brightness,
                LightEmission = descendant.LightEmission
            };
            local v19 = game:GetService("TweenService"):Create(descendant, TweenInfo.new(u14.Duration, Enum.EasingStyle[u14.Easing], Enum.EasingDirection[u14.EasingDirection]), u14.Properties);
            v19:Play();
            v19.Completed:Once(function() -- Line: 137
                -- upvalues: descendant (copy), u18 (copy)
                descendant.Enabled = false;

                for i, v in u18 do
                    descendant[i] = v;
                end;
            end);
        end;
    end;

    game:GetService("TweenService"):Create(u16, TweenInfo.new(u14.Duration, Enum.EasingStyle[u14.Easing], Enum.EasingDirection[u14.EasingDirection]), {
        Position = (v17 * u14.Offset).Position
    }):Play();

    if u14.RotationSpeed ~= 0 then
        local u20 = 0;
        local u21 = nil;
        u21 = game:GetService("RunService").Heartbeat:Connect(function(p22) -- Line: 157
            -- upvalues: u16 (copy), u14 (copy), u20 (ref), u21 (ref)
            local v23 = u16;
            v23.CFrame = v23.CFrame * CFrame.Angles(0, 0, (math.rad(u14.RotationSpeed)));
            u20 = u20 + p22;

            if u20 > 5 and u21 then
                u21:Disconnect();
            end;
        end);
    end;

    game.Debris:AddItem(u16, 5);

    return u16;
end;

local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
local Crater = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib.Crater);
local u25 = {
    "https://assetgame.roblox.com/asset/?id=83828304622515&assetName=0134",
    "https://assetgame.roblox.com/asset/?id=103666199441235&assetName=0135",
    "https://assetgame.roblox.com/asset/?id=107039165912486&assetName=0136",
    "https://assetgame.roblox.com/asset/?id=85341884749537&assetName=0137",
    "https://assetgame.roblox.com/asset/?id=90666697688210&assetName=0138",
    "https://assetgame.roblox.com/asset/?id=102920664048244&assetName=0139",
    "https://assetgame.roblox.com/asset/?id=131996231376690&assetName=0140",
    "https://assetgame.roblox.com/asset/?id=90324575889361&assetName=0141",
    "https://assetgame.roblox.com/asset/?id=125981207131483&assetName=0142",
    "https://assetgame.roblox.com/asset/?id=116659607211929&assetName=0143",
    "https://assetgame.roblox.com/asset/?id=90933758948117&assetName=0144",
    "https://assetgame.roblox.com/asset/?id=127450234635554&assetName=0145",
    "https://assetgame.roblox.com/asset/?id=105602570820604&assetName=0146",
    "https://assetgame.roblox.com/asset/?id=98756122841714&assetName=0147",
    "https://assetgame.roblox.com/asset/?id=134978022502817&assetName=0148",
    "https://assetgame.roblox.com/asset/?id=102402509074991&assetName=0149",
    "https://assetgame.roblox.com/asset/?id=77926947495133&assetName=0150"
};
local RunService = game:GetService("RunService");

local function BuildScaleCache(p26) -- Line: 201
    local Pivot = p26:GetPivot();
    local v27 = {};
    local v28 = {};
    local v29 = {};

    for _, descendant in pairs(p26:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v30 = Pivot:ToObjectSpace(descendant.CFrame);
            v27[#v27 + 1] = {
                inst = descendant,
                size = descendant.Size,
                offsetPos = v30.Position,
                offsetRot = v30 - v30.Position
            };
        elseif descendant:IsA("SpecialMesh") then
            v28[#v28 + 1] = {
                inst = descendant,
                scale = descendant.Scale
            };
        elseif descendant:IsA("ParticleEmitter") then
            local Keypoints = descendant.Size.Keypoints;
            local table_create_ret = table.create(#Keypoints);
            local v31 = descendant;

            for i = 1, #Keypoints do
                local v32 = Keypoints[i];
                table_create_ret[i] = {
                    t = v32.Time,
                    v = v32.Value,
                    e = v32.Envelope
                };
                local _ = i;
            end;

            local Speed = v31.Speed;
            v29[#v29 + 1] = {
                inst = v31,
                sizeKps = table_create_ret,
                speedMin = Speed.Min,
                speedMax = Speed.Max
            };
        end;
    end;

    return {
        parts = v27,
        meshes = v28,
        particles = v29
    };
end;

local function ApplyCachedScale(p33, p34, p35) -- Line: 249
    for i = 1, #p33.parts do
        local v36 = p33.parts[i];
        local inst = v36.inst;
        inst.Size = v36.size * p34;
        inst.CFrame = p35 * CFrame.new(v36.offsetPos * p34) * v36.offsetRot;
        local _ = i;
    end;

    for i = 1, #p33.meshes do
        local v37 = p33.meshes[i];
        v37.inst.Scale = v37.scale * p34;
        local _ = i;
    end;

    local particles = p33.particles;

    if particles then
        for i = 1, #particles do
            local v38 = particles[i];
            local sizeKps = v38.sizeKps;
            local table_create_ret = table.create(#sizeKps);
            local _ = i;

            for i2 = 1, #sizeKps do
                local v39 = sizeKps[i2];
                table_create_ret[i2] = NumberSequenceKeypoint.new(v39.t, v39.v * p34, v39.e * p34);
                local _ = i2;
            end;

            v38.inst.Size = NumberSequence.new(table_create_ret);
            v38.inst.Speed = NumberRange.new(v38.speedMin * p34, v38.speedMax * p34);
        end;
    end;
end;

function u1.FirstEvent(p40) -- Line: 283
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), script_vfx (copy), TweenService (copy), PortalSpawner (copy), dtwait (copy), QuickFX (copy), Able (copy), Random_new_ret (copy)
    local Data = p40.Data;
    local Char = Data.Char;
    local u41 = getCharEFP(Char);
    local Bind = Data.Bind;
    local hitbox = Data.hitbox;
    local HoldBind = Data.HoldBind;
    local u42 = Data.PortalHoldExtra or 1;
    local u43 = Data.PortalCloseDelay or 0.7;
    local u44 = Data.PortalMoveEndDelay or u43 + 0.35;
    local u45 = Data.PortalReleaseGlideDuration or 0.2;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u46 = setmetatable({}, u2);
    u46._maid = Maid.new();
    local u47 = false;

    local function Clean() -- Line: 315
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 322
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 326, Name: FirstEvent
        -- upvalues: u46 (copy), script_vfx (ref), HumanoidRootPart (copy), HoldBind (copy), TweenService (ref), Bind (copy), Char (copy), PortalSpawner (ref), u43 (copy), u44 (copy), u42 (copy), u45 (copy), hitbox (copy), dtwait (ref), u41 (copy), QuickFX (ref), Able (ref), Random_new_ret (ref), Clean (copy), Victim (ref)
        task.delay(0.1, function() -- Line: 328
            -- upvalues: u46 (ref), script_vfx (ref), HumanoidRootPart (ref), HoldBind (ref), TweenService (ref), Bind (ref), Char (ref), PortalSpawner (ref), u43 (ref), u44 (ref), u42 (ref), u45 (ref), hitbox (ref), dtwait (ref), u41 (ref), QuickFX (ref), Able (ref), Random_new_ret (ref)
            local u48 = u46._maid:give(script_vfx["4"]:Clone());

            for _, descendant in pairs(u48:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Rate = descendant.Rate * 5;
                    local Lifetime = descendant.Lifetime;
                    descendant.Lifetime = NumberRange.new(Lifetime.Min / 5, Lifetime.Max / 5);
                end;
            end;

            task.spawn(function() -- Line: 341
                -- upvalues: HumanoidRootPart (ref), HoldBind (ref), TweenService (ref)
                local v49 = require(script.Effectv2b2):Attack(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 2.5, 0), 0.5, nil, HoldBind);

                for _, descendant in pairs(v49:GetDescendants()) do
                    if descendant:IsA("PointLight") then
                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;
                end;

                v49:FindFirstChild("Spheres"):Destroy();
            end);
            task.spawn(function() -- Line: 358
                -- upvalues: Bind (ref), Char (ref), PortalSpawner (ref), HoldBind (ref), u43 (ref), u44 (ref), TweenService (ref), u42 (ref), u45 (ref), hitbox (ref), HumanoidRootPart (ref), dtwait (ref)
                task.wait(0.3);

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = {
                    game.Workspace.Live,
                    game.Workspace.Thrown,
                    game.Workspace.Map:FindFirstChild("Benchs") or game.Workspace.Thrown,
                    game.Workspace.Map:FindFirstChild("Trash") or game.Workspace.Thrown
                };
                local v50 = game.Workspace:Raycast(Char.Torso.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);
                local v51 = Char.PrimaryPart.Position - Vector3.new(0, Char.PrimaryPart.Size.Y * 1.5, 0);

                if v50 then
                    v51 = v50.Position;
                end;

                local u52 = PortalSpawner.Spawnportal({
                    Scale = 0.7,
                    Lightning = true,
                    TimeScale = 3,
                    Bind = HoldBind,
                    Anchor = CFrame.new(v51 + Vector3.new(0, 0.1, 0))
                });
                local v53 = tick();
                local u54 = nil;
                local v55 = u43;
                local v56 = u44 + 0.1;
                local v57 = nil;
                local u58 = nil;

                local function PortalMoveOpen() -- Line: 381
                    -- upvalues: HoldBind (ref)
                    local v59 = HoldBind and HoldBind.Parent and (HoldBind:GetAttribute("Pending") == true and true or HoldBind:GetAttribute("Holding") == true);

                    return v59;
                end;

                local function PortalMoveHolding() -- Line: 387
                    -- upvalues: HoldBind (ref)
                    local v60 = HoldBind and HoldBind.Parent and HoldBind:GetAttribute("Holding") == true;

                    return v60;
                end;

                local function FoundVictim() -- Line: 393
                    -- upvalues: Bind (ref), PortalSpawner (ref), u52 (copy), u54 (ref), u58 (ref), RaycastParams_new_ret (copy), TweenService (ref)
                    if not (Bind and Bind.Parent) then
                        PortalSpawner.ClosePortal(u52);

                        return;
                    end;

                    if not (u54 and (u54.Value and (u54.Value.PrimaryPart and not u58))) then
                        PortalSpawner.ClosePortal(u52);

                        return;
                    end;

                    local v61 = CFrame.new(u54.Value:GetPivot().Position) * CFrame.new(0, -u54.Value.PrimaryPart.Size.Y * 1.45, 0);
                    local v62 = game.Workspace:Raycast(v61.Position + Vector3.new(0, 1, 0), Vector3.new(0, -11, 0), RaycastParams_new_ret);

                    if v62 then
                        v61 = CFrame.new(v62.Position + Vector3.new(0, 0.1, 0));
                    end;

                    u58 = true;
                    TweenService:Create(u52.PrimaryPart, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        CFrame = v61
                    }):Play();
                    task.delay(0.5, function() -- Line: 406
                        -- upvalues: PortalSpawner (ref), u52 (ref)
                        PortalSpawner.ClosePortal(u52);
                    end);
                end;

                while tick() - v53 < v56 do
                    local v63 = HoldBind and HoldBind.Parent and HoldBind:GetAttribute("Holding") == true;

                    if v63 then
                        v56 = math.max(v56, u44 + u42 + u45 + 0.1);
                    end;

                    u54 = Char:FindFirstChild("FindVictim");

                    if u54 and Bind.Parent then
                        FoundVictim();
                        break;
                    end;

                    if hitbox and hitbox.Parent then
                        local Y = HumanoidRootPart.Position.Y;
                        local v64 = game.Workspace:Raycast(hitbox.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if v64 and (u52 and (u52.Parent and u52.PrimaryPart)) then
                            if math.abs(Y - v64.Position.Y) > 0.1 then
                                u52:PivotTo(CFrame.new(v64.Position + Vector3.new(0, 0.1, 0)));
                            end;

                            local _ = v64.Position.Y;
                        end;
                    end;

                    if v55 <= tick() - v53 then
                        local v65 = HoldBind and HoldBind.Parent and (HoldBind:GetAttribute("Pending") == true and true or HoldBind:GetAttribute("Holding") == true);

                        if not (v65 or v57) then
                            PortalSpawner.ClosePortal(u52);
                            v57 = true;
                        end;
                    end;

                    dtwait(0.01);
                end;

                if not (u58 or v57) then
                    u54 = Char:FindFirstChild("FindVictim");
                    FoundVictim();
                end;
            end);
            local u66 = u46._maid:give(Instance.new("NumberValue"));
            u48:ScaleTo(0.001);
            u66.Value = u48:GetScale();
            TweenService:Create(u66, TweenInfo.new(1.5, Enum.EasingStyle.Bounce), {
                Value = 3
            }):Play();
            u46._maid:giveTask(u66.Changed:Connect(function() -- Line: 457
                -- upvalues: u48 (copy), u66 (copy)
                u48:ScaleTo(u66.Value);
            end));
            u48.Parent = u41;
            task.delay(0.15, function() -- Line: 464
                -- upvalues: Bind (ref), QuickFX (ref), script_vfx (ref), u46 (ref), HumanoidRootPart (ref), TweenService (ref), Able (ref), HoldBind (ref)
                if not (Bind and Bind.Parent) then
                    return;
                end;

                local u67 = QuickFX({
                    FX = script_vfx.umok2,
                    Maid = u46._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 1, 0)
                });
                local u68 = u46._maid:give(Instance.new("NumberValue"));
                u68.Value = 0.1;
                local u69 = nil;

                local function updatescale() -- Line: 474
                    -- upvalues: u69 (ref), u67 (copy), u68 (copy)
                    local v70 = u69;

                    if not v70 then
                        v70 = {};

                        for _, descendant in pairs(u67:GetDescendants()) do
                            if descendant:HasTag("MeshEmitter") then
                                table.insert(v70, descendant);
                            end;
                        end;

                        u69 = v70;
                    end;

                    for _, v in pairs(v70) do
                        local Attribute = v:GetAttribute("ogsize");

                        if not Attribute then
                            Attribute = v:GetAttribute("MaxSize");
                            v:SetAttribute("ogsize", Attribute);
                        end;

                        v:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * u68.Value, Attribute.Max * u68.Value));
                    end;
                end;

                updatescale();
                u46._maid:giveTask(u68.Changed:Connect(updatescale));
                TweenService:Create(u68, TweenInfo.new(0.3, Enum.EasingStyle.Bounce), {
                    Value = 1
                }):Play();
                Able({
                    On = true,
                    FX = u67
                });
                task.wait(0.6);

                while HoldBind.Parent do
                    wait();
                end;

                Able({
                    On = false,
                    FX = u67
                });
            end);
            task.delay(0.8, function() -- Line: 511
                -- upvalues: Bind (ref), HoldBind (ref), QuickFX (ref), script_vfx (ref), u46 (ref), HumanoidRootPart (ref), Able (ref), u48 (copy)
                if not (Bind and Bind.Parent) then
                    return;
                end;

                while HoldBind.Parent do
                    wait();
                end;

                QuickFX({
                    FX = script_vfx.Floor,
                    Maid = u46._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, 0)
                });
                Able({
                    On = false,
                    FX = u48
                });
                game.Debris:AddItem(u48, 0.3);
            end);
            local u71 = u46._maid:give(Instance.new("NumberValue"));
            u71.Value = 0.3;
            TweenService:Create(u71, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 0.1
            }):Play();
            task.spawn(function() -- Line: 522
                -- upvalues: Bind (ref), u48 (copy), Char (ref), Random_new_ret (ref), u71 (copy), dtwait (ref)
                local v72 = tick();

                while tick() - v72 < 4 do
                    if not (Bind and Bind.Parent) then
                        u48:Destroy();

                        return;
                    end;

                    u48:PivotTo(Char["Right Arm"].CFrame * CFrame.new(0, -1 * u48:GetScale(), 0) * CFrame.new(Random_new_ret:NextNumber(-u71.Value, u71.Value), Random_new_ret:NextNumber(-u71.Value, u71.Value), Random_new_ret:NextNumber(-u71.Value, u71.Value)));
                    dtwait(0.01);
                end;
            end);
        end);
        task.wait(0.6);

        if not (Bind and Bind.Parent) then
            return Clean();
        end;

        local FindVictim = Char:WaitForChild("FindVictim", 3);

        if not FindVictim then
            return;
        end;

        if FindVictim then
            Victim = FindVictim.Value;
        end;

        if not FindVictim then
            return;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

        if game.Workspace:Raycast(Victim.Torso.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret) then
            task.wait(0.3);

            if not (Bind and Bind.Parent) then
                return Clean();
            end;

            local u73 = PortalSpawner.Spawnportal({
                TimeScale = 0.3,
                Scale = 0.8,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, -5.5)
            });
            task.delay(0.35, function() -- Line: 564
                -- upvalues: PortalSpawner (ref), u73 (copy)
                PortalSpawner.ClosePortal(u73, 0.5);
            end);
            local u74 = QuickFX({
                FX = script_vfx.Spin,
                Maid = u46._maid,
                Anchor = HumanoidRootPart.CFrame
            });
            local u75 = tick();
            local u76, u77, u78 = HumanoidRootPart.CFrame:ToOrientation();
            task.spawn(function() -- Line: 571
                -- upvalues: u75 (copy), Bind (ref), Clean (ref), u74 (copy), Victim (ref), u76 (copy), u77 (copy), u78 (copy), dtwait (ref)
                while tick() - u75 < 4 do
                    if not (Bind and Bind.Parent) then
                        return Clean();
                    end;

                    u74:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(u76, u77, u78));
                    dtwait(0.01);
                end;
            end);

            for _, descendant in pairs(u74:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    local RotSpeed = descendant.RotSpeed;
                    descendant.RotSpeed = NumberRange.new(RotSpeed.Min * 1, RotSpeed.Max * 1);
                end;
            end;

            task.wait(0.5);

            while HoldBind.Parent do
                wait();
            end;

            Able({
                On = false,
                FX = u74
            });
        end;
    end);
    wait(10);

    if not u47 then
        u47 = true;
        u46._maid:doCleaning();
    end;
end;

function u1.HitEvent(p79) -- Line: 603
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), script_vfx (copy), VFXCoreEmitter (copy), QuickFX (copy), PlayAttachment (copy), TweenService (copy), Able (copy)
    local Data = p79.Data;
    local Char = Data.Char;
    local u80 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u81 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u82 = setmetatable({}, u2);
    u82._maid = Maid.new();
    local u83 = false;

    local function u84() -- Line: 632
        -- upvalues: u83 (ref), u82 (copy)
        if not u83 then
            u83 = true;
            u82._maid:doCleaning();
        end;
    end;

    task.delay(35, function() -- Line: 639
        -- upvalues: u83 (ref), u82 (copy)
        if not u83 then
            u83 = true;
            u82._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 645, Name: HitEvent
        -- upvalues: u82 (copy), script_vfx (ref), u80 (copy), u81 (copy), VFXCoreEmitter (ref), HumanoidRootPart (copy), Bind (copy), u84 (copy), u83 (ref), QuickFX (ref), PlayAttachment (ref), TweenService (ref), Able (ref)
        local v85 = u82._maid:give(script_vfx["MakeitNew MeshEmitter"]:Clone());
        v85.Parent = u80;

        if not u81 then
            v85.VignetteUI:Destroy();
        end;

        game.Debris:AddItem(v85, 30);
        local u86 = VFXCoreEmitter.new(v85);
        u86:SetAnchor(HumanoidRootPart.CFrame * v85:GetAttribute("Offset"):Inverse());
        u86:Play();
        u86:SetTime(1.8333333333333333);

        if not u81 then
            task.delay(9.5, function() -- Line: 663
                -- upvalues: u86 (copy)
                u86:Stop();
                u86:Destroy();
            end);
        end;

        if u81 then
            local v87 = u82._maid:give(Instance.new("SunRaysEffect"));
            v87.Parent = game.Lighting;
            u86:AssignExternal("SunRays", v87);
            game.Debris:AddItem(v87, 25);
            local v88 = u82._maid:give(Instance.new("ScreenGui"));
            v88.Parent = game.Players.LocalPlayer.PlayerGui;
            v88.IgnoreGuiInset = true;
            local v89 = u82._maid:give(Instance.new("Frame"));
            v89.Parent = v88;
            v89.Size = UDim2.new(1, 0, 1, 0);
            u86:AssignExternal("Screen Cover", v89);
            game.Debris:AddItem(v88, 25);
            local v90 = u82._maid:give(Instance.new("BloomEffect"));
            v90.Parent = game.Lighting;
            game.Debris:AddItem(v90, 35);
            local u91 = u82._maid:give(Instance.new("DepthOfFieldEffect"));
            u91.Parent = game.Lighting;
            u86:AssignExternal("DepthOfField", u91);
            game.Debris:AddItem(u91, 25);
            u82._maid:giveTask(v85:GetAttributeChangedSignal("Space"):Connect(function() -- Line: 697
                -- upvalues: u86 (copy)
                u86:AssignExternal("Lighting", game.Lighting);
            end));
            local ClockTime = game.Lighting.ClockTime;
            u82._maid:giveTask(v85:GetAttributeChangedSignal("Back"):Connect(function() -- Line: 704
                -- upvalues: u86 (copy), ClockTime (copy)
                u86:StopTime();
                game.Lighting.ClockTime = ClockTime;
            end));
            u82._maid:giveTask(function() -- Line: 710
                -- upvalues: u86 (copy)
                u86:Destroy();
            end);
            task.delay(13, function() -- Line: 716
                -- upvalues: Bind (ref), u84 (ref), u86 (copy), u91 (copy)
                if not (Bind and Bind.Parent) then
                    return u84();
                end;

                u86:AssignExternal("Lighting", u91);
                task.wait(1.5);

                if not (Bind and Bind.Parent) then
                    return u84();
                end;
            end);
            u82._maid:giveTask(Bind.Destroying:Connect(function() -- Line: 726
                -- upvalues: u86 (copy), u83 (ref), u82 (ref)
                u86:AssignExternal("Lighting", game.Workspace);

                if not u83 then
                    u83 = true;
                    u82._maid:doCleaning();
                end;
            end));
        end;

        local v92 = QuickFX({
            FX = script_vfx.hitfloor,
            Maid = u82._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 5, -3) * CFrame.Angles(1.5707963267948966, 0, 0)
        });
        v92:ScaleTo(1);
        PlayAttachment(v92);
        local u93 = u82._maid:give(script_vfx.Activated:Clone());
        u93:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 5, -5));
        TweenService:Create(u93.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            CFrame = u93:GetPivot() * CFrame.new(0, 80, 0)
        }):Play();

        for _, descendant in pairs(u93:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Rate = descendant.Rate * 5;
                local Lifetime = descendant.Lifetime;
                descendant.Lifetime = NumberRange.new(Lifetime.Min / 5, Lifetime.Max / 5);
            end;
        end;

        u93.Parent = u80;
        task.delay(0.5, function() -- Line: 750
            -- upvalues: Able (ref), u93 (copy)
            Able({
                On = false,
                FX = u93
            });
        end);
    end);
    wait(35);

    if not u83 then
        u83 = true;
        u82._maid:doCleaning();
    end;
end;

function u1.PreEvent(p94) -- Line: 764
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), Able (copy), RaiseZIndex (copy), LifeScale (copy), PlayAttachment (copy), QuickFX (copy), Random_new_ret (copy), dtwait (copy), TweenService (copy), PlayTween (copy), mesh_emit (copy), u24 (copy), u12 (copy)
    local Data = p94.Data;
    local Char = Data.Char;
    local u95 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u96 = setmetatable({}, u2);
    u96._maid = Maid.new();
    local u97 = false;

    local function u98() -- Line: 791
        -- upvalues: u97 (ref), u96 (copy)
        if not u97 then
            u97 = true;
            u96._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 798
        -- upvalues: u97 (ref), u96 (copy)
        if not u97 then
            u97 = true;
            u96._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 804, Name: PreEvent
        -- upvalues: Char (copy), QuickWeld (ref), script_vfx (ref), u96 (copy), Able (ref), RaiseZIndex (ref), LifeScale (ref), PlayAttachment (ref), QuickFX (ref), HumanoidRootPart (copy), Bind (copy), u98 (copy), u95 (copy), Random_new_ret (ref), dtwait (ref), TweenService (ref), PlayTween (ref), mesh_emit (ref), u24 (ref), u12 (ref), u97 (ref)
        local u99 = {
            { "rbxassetid://126345619062862", "rbxassetid://99303886332474", "rbxassetid://121637092604416", "rbxassetid://113029456950748", "rbxassetid://138572874693768", "rbxassetid://92607920533530", "rbxassetid://138142224621278", "rbxassetid://120065192728444", "rbxassetid://70411827948913", "rbxassetid://71491448109970", "rbxassetid://85524876848679", "rbxassetid://84060367679631", "rbxassetid://98004646393019", "rbxassetid://139881862115187", "rbxassetid://75646293133592", "rbxassetid://82260360973815", "rbxassetid://80749449158947", "rbxassetid://75562819739007", "rbxassetid://78560402198235", "rbxassetid://134122785594190", "rbxassetid://122238912891286", "rbxassetid://83757815885857" },
            { "rbxassetid://79659437605905", "rbxassetid://118290359008121", "rbxassetid://93612183410156", "rbxassetid://79503345167950", "rbxassetid://75259404133000", "rbxassetid://123404852590285", "rbxassetid://89121436722950", "rbxassetid://122757847245395", "rbxassetid://110337433498526", "rbxassetid://82000074938026", "rbxassetid://96669627548575", "rbxassetid://113917452449518", "rbxassetid://133381373610534", "rbxassetid://138651759212140", "rbxassetid://120620024709807", "rbxassetid://95006064285568", "rbxassetid://135806306899349", "rbxassetid://134049946195990", "rbxassetid://77590421805120", "rbxassetid://71393365951006", "rbxassetid://94079431186519" }
        };
        local u100 = Char["Right Arm"];
        local u101 = u100.CFrame * CFrame.new(0, -1, 0);
        task.delay(0.1, function() -- Line: 861
            -- upvalues: QuickWeld (ref), script_vfx (ref), u96 (ref), u100 (copy), Able (ref), RaiseZIndex (ref), LifeScale (ref), PlayAttachment (ref)
            local v102 = QuickWeld({
                FX = script_vfx.CoolSuckStar,
                Maid = u96._maid,
                P = u100,
                C0 = CFrame.new(0, 1, 0)
            });
            Able({
                On = false,
                FX = v102
            });
            RaiseZIndex({
                Count = 1,
                FX = v102
            });
            LifeScale({
                Scale = 1.5,
                FX = v102
            });
            v102:ScaleTo(0.25);
            PlayAttachment(v102);
        end);
        task.spawn(function() -- Line: 871
            -- upvalues: u96 (ref), script_vfx (ref), u100 (copy), Able (ref), QuickFX (ref), HumanoidRootPart (ref), QuickWeld (ref), Bind (ref), u98 (ref), u101 (ref), u95 (ref), Random_new_ret (ref), u99 (copy), dtwait (ref), TweenService (ref), LifeScale (ref), PlayTween (ref), PlayAttachment (ref), mesh_emit (ref), u24 (ref), u12 (ref), u97 (ref)
            local u103 = u96._maid:give(script_vfx.ArmThing.Attachment:Clone());
            u103.Parent = u100;
            Able({
                On = true,
                FX = u103
            });
            local u104 = u96._maid:give(script_vfx.Spinog.Spin:Clone());
            u104.Parent = u100;
            local u105 = QuickFX({
                FX = script_vfx.GoundSMoke,
                Maid = u96._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            local u106 = QuickWeld({
                FX = script_vfx.StuffGoinIn,
                Maid = u96._maid,
                P = u100
            });
            task.spawn(function() -- Line: 884
                -- upvalues: Bind (ref), u98 (ref), u101 (ref), u100 (ref), script_vfx (ref), u95 (ref), Random_new_ret (ref), u99 (ref), dtwait (ref), TweenService (ref), Able (ref), u96 (ref), u104 (copy), HumanoidRootPart (ref), u106 (copy), LifeScale (ref), PlayTween (ref), PlayAttachment (ref), mesh_emit (ref), u24 (ref), u12 (ref), u103 (copy), u105 (copy), u97 (ref)
                task.spawn(function() -- Line: 885
                    -- upvalues: Bind (ref), u98 (ref), u101 (ref), u100 (ref), script_vfx (ref), u95 (ref), Random_new_ret (ref), u99 (ref), dtwait (ref), TweenService (ref)
                    local v107 = tick();

                    while tick() - v107 < 0.5 do
                        if not (Bind and Bind.Parent) then
                            return u98();
                        end;

                        task.spawn(function() -- Line: 892
                            -- upvalues: u101 (ref), u100 (ref), script_vfx (ref), u95 (ref), Random_new_ret (ref), u99 (ref), dtwait (ref), TweenService (ref)
                            for i = 1, 3 do
                                u101 = u100.CFrame * CFrame.new(0, -1, 0);
                                local u108 = script_vfx.Swirlnormalfaceorigin:Clone();
                                local v109 = u101 * CFrame.new(0, 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-180, 180);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-180, 180);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-180, 180);
                                u108:PivotTo(v109 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                local Mesh = u108.Mesh;
                                Mesh.Scale = Mesh.Scale * 1;
                                u108.Parent = u95;
                                game.Debris:AddItem(u108, 10);
                                Random_new_ret:NextNumber(3, 6);
                                Random_new_ret:NextNumber(0.0075, 0.015);
                                local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                local u110 = u99[math.random(1, 2)];
                                task.spawn(function() -- Line: 910
                                    -- upvalues: u110 (copy), u108 (copy), dtwait (ref)
                                    for i2 = 1, #u110, 2 do
                                        local v111 = u110[i2];

                                        if v111 then
                                            u108.Decal.Texture = v111;
                                        end;

                                        dtwait(0.03);
                                        local _ = i2;
                                    end;

                                    u108:Destroy();
                                end);
                                task.delay(0.1, function() -- Line: 923
                                    -- upvalues: TweenService (ref), u108 (copy)
                                    TweenService:Create(u108.Decal, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                        Color3 = Color3.fromRGB(129, 55, 213)
                                    }):Play();
                                end);
                                local _ = i;
                            end;
                        end);
                        task.wait(0.1);
                    end;
                end);
                TimeSCale = 1;
                start = tick();
                local v112 = 0;
                local u113 = script_vfx.Specs:Clone();
                u113.Parent = u95;
                u113:PivotTo(u101 * CFrame.Angles(0, 1.5707963267948966, 0));
                Able({
                    On = false,
                    FX = u113
                });
                local u114 = {};
                local u115 = u96._maid:give(Instance.new("NumberValue"));
                u115.Value = 1.5;
                task.spawn(function() -- Line: 954
                    -- upvalues: u104 (ref), u115 (copy), u113 (copy), Bind (ref), u98 (ref), u96 (ref), script_vfx (ref), HumanoidRootPart (ref), u95 (ref), Able (ref), Random_new_ret (ref), u106 (ref), u114 (copy), LifeScale (ref), TweenService (ref)
                    local u116 = {};

                    for _, descendant in pairs(u104:GetDescendants()) do
                        local Attribute = descendant:GetAttribute("MaxSize");

                        if Attribute then
                            u116[descendant] = {
                                Size = Attribute,
                                Rate = descendant:GetAttribute("Rate"),
                                Lifetime = descendant:GetAttribute("Lifetime")
                            };
                        end;
                    end;

                    u115.Changed:Connect(function() -- Line: 965
                        -- upvalues: u116 (copy), u115 (ref), u113 (ref)
                        for i, v in pairs(u116) do
                            i:SetAttribute("MaxSize", NumberRange.new(v.Size.Min * u115.Value, v.Size.Max * u115.Value));
                        end;

                        u113:ScaleTo(u115.Value);
                    end);
                    task.wait(1);

                    if not (Bind and Bind.Parent) then
                        return u98();
                    end;

                    task.delay(0.5, function() -- Line: 976
                        -- upvalues: Bind (ref), u98 (ref), u96 (ref), script_vfx (ref), HumanoidRootPart (ref), u95 (ref), Able (ref), Random_new_ret (ref)
                        if not (Bind and Bind.Parent) then
                            return u98();
                        end;

                        local u117 = u96._maid:give(script_vfx.Glow:Clone());
                        u117:PivotTo(HumanoidRootPart.CFrame * script_vfx.Glow:GetAttribute("Offset"):Inverse());
                        u117.Parent = u95;
                        Able({
                            On = false,
                            FX = u117
                        });
                        task.spawn(function() -- Line: 984
                            -- upvalues: script_vfx (ref), u117 (copy), HumanoidRootPart (ref), Random_new_ret (ref)
                            local v118 = script_vfx.Glow:GetAttribute("Offset"):Inverse();
                            local v119 = tick();

                            while tick() - v119 < 1 do
                                u117:PivotTo(HumanoidRootPart.CFrame * v118 * CFrame.new(Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-0.5, 0.5)));
                                task.wait(0.01);
                            end;
                        end);
                        task.wait(0.5);
                        Able({
                            On = false,
                            FX = u117
                        });
                    end);
                    Able({
                        On = false,
                        FX = u106
                    });

                    for _, v in pairs(u114) do
                        v:Destroy();
                    end;

                    LifeScale({
                        Scale = 0.5,
                        FX = u104
                    });

                    for _, descendant in pairs(u104:GetDescendants()) do
                        if descendant:IsA("ObjectValue") then
                            descendant:SetAttribute("Rate", descendant:GetAttribute("Rate") * 2);
                        end;
                    end;

                    u115.Value = 0.1;
                    TweenService:Create(u115, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Value = 3
                    }):Play();
                    task.wait(0.3);
                    TweenService:Create(u115, TweenInfo.new(0.5, Enum.EasingStyle.Bounce), {
                        Value = 7
                    }):Play();
                end);
                local u120 = nil;

                local function WindLines(p121) -- Line: 1032
                    -- upvalues: u120 (ref), script_vfx (ref), u113 (copy), Random_new_ret (ref), u114 (copy), u95 (ref), PlayTween (ref), TweenService (ref)
                    local u122;

                    if u120 then
                        u122 = script_vfx.WindSpinning:Clone();
                        u120 = false;
                    else
                        u122 = script_vfx.WindSpinning2:Clone();
                        p121 = p121 * 0.5;
                    end;

                    u122:ScaleTo(Random.new():NextNumber(0.7, 0.9) * 0.5);
                    local Part = u122.Part;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u113.PrimaryPart;
                    Weld.Part1 = Part;
                    local CFrame_new_ret = CFrame.new(0, -0.5, 0, 1, -9.30575428e-25, 0, -9.30575428e-25, 1, -8.27180613e-25, 0, -8.27180613e-25, 1);
                    local CFrame_Angles = CFrame.Angles;
                    local v123 = Random_new_ret:NextNumber(0, 360);
                    Weld.C0 = CFrame_new_ret * CFrame_Angles(0, math.rad(v123), 0);
                    Weld.Parent = Part;
                    table.insert(u114, Part);
                    task.delay(5, function() -- Line: 1054
                        -- upvalues: u122 (ref), Part (copy)
                        u122:Destroy();
                        Part:Destroy();
                    end);
                    task.wait();
                    local math_clamp_ret = math.clamp(0.7 - p121 / 20, 0.3, 3);
                    Random.new():NextNumber(1, 2.5);
                    Part.Parent = u95;

                    for _, descendant in pairs(Part:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            if u120 then
                                descendant.Width1 = descendant.Width1 * 2;
                            else
                                descendant.Width1 = descendant.Width1 * 3;
                            end;

                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            local v124 = Random_new_ret:NextNumber(0.3, 0.4) * math_clamp_ret;
                            PlayTween(descendant, {
                                EasingStyle = "Sine",
                                Time = v124,
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            task.delay(v124, function() -- Line: 1086
                                -- upvalues: math_clamp_ret (ref), TweenService (ref), descendant (copy), PlayTween (ref)
                                local v125 = math_clamp_ret * Random.new():NextNumber(1, 0.88);
                                TweenService:Create(descendant, TweenInfo.new(v125, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                    TextureSpeed = 1,
                                    Width1 = descendant.Width1 / 4
                                }):Play();
                                PlayTween(descendant, {
                                    EasingStyle = "Sine",
                                    Time = v125,
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, v125);
                            end);
                        end;
                    end;

                    for _, descendant in pairs(Part:GetDescendants()) do
                        if descendant:IsA("Attachment") and descendant.Name == "Top" then
                            if not u120 then
                                local Position = descendant.Position;
                                local v126 = Random.new():NextNumber(1, 3);
                                descendant.Position = Position + Vector3.new(0, v126, 0);
                            end;

                            local TweenInfo_new_ret = TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                            local v127 = {};
                            local Position = descendant.Position;
                            local v128 = Random.new():NextNumber(-8.5, -11);
                            v127.Position = Position + Vector3.new(0, v128, 0);
                            TweenService:Create(descendant, TweenInfo_new_ret, v127):Play();
                        end;
                    end;
                end;

                local v129 = false;

                while tick() - start < 2.5 do
                    if not (Bind and Bind.Parent) then
                        return u98();
                    end;

                    v112 = v112 + 1;
                    u113:PivotTo(u101 * CFrame.Angles(0, 1.5707963267948966, 0) * CFrame.Angles(0, math.rad(v112 * -6 * (u115.Value * 0.5)), 0));

                    if tick() - start < 2 then
                        u101 = u100.CFrame * CFrame.new(0, -1, 0);

                        if v112 % 30 == 0 or v112 == 10 then
                            task.spawn(function() -- Line: 1126
                                -- upvalues: HumanoidRootPart (ref), Random_new_ret (ref), script_vfx (ref), u95 (ref), PlayAttachment (ref), TweenService (ref), mesh_emit (ref), u24 (ref), u12 (ref)
                                local v130 = tick() - start > 1 and 5 or 1;
                                local CFrame2 = HumanoidRootPart.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local v131 = Random_new_ret:NextNumber(0, 360);
                                local v132 = CFrame2 * CFrame_Angles(0, math.rad(v131), 0);
                                local v133 = script_vfx.SpinOH.PartFx.f50.SpinFX:Clone();
                                v133.Parent = u95;
                                v133.CFrame = v132 * CFrame.new(0, -2.5, 0);
                                game.Debris:AddItem(v133, 3);
                                PlayAttachment(v133);
                                TweenService:Create(v133, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0), {
                                    CFrame = v133.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                local v134 = script_vfx.Meshes.Swing.Mesh.WindDecal1:Clone();
                                v134:ScaleTo(v134:GetScale() * v130);
                                mesh_emit.new(v134):Emit(v132 * CFrame.new(v134:GetAttribute("Offset")));
                                local v135 = script_vfx.Meshes.Swing.Mesh.WindThroweey:Clone();
                                v135:ScaleTo(v135:GetScale() * v130);
                                mesh_emit.new(v135):Emit(v132 * CFrame.new(v135:GetAttribute("Offset")));
                                local v136 = script_vfx.Meshes.Swing.Mesh.WindSwirl1:Clone();
                                v136:ScaleTo(v136:GetScale() * v130);
                                mesh_emit.new(v136):Emit(v132 * CFrame.new(v136:GetAttribute("Offset")));
                                local Root = script_vfx.Meshes.Swing.Mesh.GroundBeams.Root;
                                Root.CFrame = v132 * CFrame.new(2, -1, 0) * CFrame.Angles(0, -2.0943951023931953, 0);
                                u12(u24(Root, {
                                    RotationSpeed = 0,
                                    Rotation = true,
                                    Duration = 1.5,
                                    Easing = "Sine",
                                    EasingDirection = "Out",
                                    Properties = {
                                        Brightness = 0,
                                        LightEmission = 1,
                                        TextureSpeed = -0.45,
                                        Width0 = 2,
                                        Width1 = 13
                                    },
                                    Offset = CFrame.new(0, 0, 0)
                                }), TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v130 * 1.5);
                                local Root2 = script_vfx.Meshes.Swing.Mesh.FullGBeams.Root;
                                Root2.CFrame = v132 * CFrame.new(0, 0, -1) * CFrame.Angles(0, 0.7853981633974483, 0);
                                u12(u24(Root2, {
                                    RotationSpeed = 0,
                                    Rotation = true,
                                    Duration = 0.8,
                                    Easing = "Sine",
                                    EasingDirection = "Out",
                                    Properties = {
                                        Brightness = 0,
                                        LightEmission = 1,
                                        TextureSpeed = -0.5,
                                        Width0 = 3,
                                        Width1 = 23
                                    },
                                    Offset = CFrame.new(0, 2, 0)
                                }), TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v130 * 4);
                            end);
                        end;

                        if v112 % 5 == 0 then
                            if v112 % 10 == 0 and (tick() - start > 0.35 and tick() - start < 0.9) then
                                WindLines(4);
                            end;

                            task.spawn(function() -- Line: 1223
                                -- upvalues: script_vfx (ref), u101 (ref), u115 (copy), u95 (ref), Random_new_ret (ref), u99 (ref), dtwait (ref), TweenService (ref)
                                for i = 1, 1 do
                                    local u137 = script_vfx.Swirlnormalfaceorigin:Clone();
                                    local v138 = u101 * CFrame.new(0, 0, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-180, 180);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(-180, 180);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-180, 180);
                                    u137:PivotTo(v138 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    local Mesh = u137.Mesh;
                                    Mesh.Scale = Mesh.Scale * (1 * u115.Value);
                                    u137.Parent = u95;
                                    game.Debris:AddItem(u137, 10);
                                    Random_new_ret:NextNumber(3, 6);
                                    Random_new_ret:NextNumber(0.0075, 0.015);
                                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                    local u139 = u99[math.random(1, 2)];
                                    task.spawn(function() -- Line: 1241
                                        -- upvalues: u139 (copy), u137 (copy), dtwait (ref)
                                        for i2 = 1, #u139, 2 do
                                            local v140 = u139[i2];

                                            if v140 then
                                                u137.Decal.Texture = v140;
                                            end;

                                            dtwait(0.03 * TimeSCale);
                                            local _ = i2;
                                        end;

                                        u137:Destroy();
                                    end);
                                    task.delay(0.1 * TimeSCale, function() -- Line: 1254
                                        -- upvalues: TweenService (ref), u137 (copy)
                                        TweenService:Create(u137.Decal, TweenInfo.new(0.1 * TimeSCale, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Color3 = Color3.fromRGB(255, 66, 138)
                                        }):Play();
                                    end);
                                    local _ = i;
                                end;
                            end);
                        end;
                    elseif not v129 then
                        Able({
                            On = false,
                            FX = u104
                        });
                        Able({
                            On = false,
                            FX = u113
                        });
                        Able({
                            On = false,
                            FX = u103
                        });
                        Able({
                            On = false,
                            FX = u106
                        });
                        Able({
                            On = false,
                            FX = u105
                        });
                        v129 = true;
                    end;

                    task.wait(0.01);
                end;

                u113:Destroy();
                task.wait(5);

                if not u97 then
                    u97 = true;
                    u96._maid:doCleaning();
                end;
            end);
        end);
    end);
    wait(10);

    if not u97 then
        u97 = true;
        u96._maid:doCleaning();
    end;
end;

function u1.PortalEvent(p141) -- Line: 1299
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), dtwait (copy), Able (copy), PortalSpawner (copy)
    local Data = p141.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u142 = setmetatable({}, u2);
    u142._maid = Maid.new();
    local u143 = false;

    local function u144() -- Line: 1326
        -- upvalues: u143 (ref), u142 (copy)
        if not u143 then
            u143 = true;
            u142._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1333
        -- upvalues: u143 (ref), u142 (copy)
        if not u143 then
            u143 = true;
            u142._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1339, Name: PortalEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u142 (copy), HumanoidRootPart (copy), PlayAttachment (ref), Bind (copy), u144 (copy), Char (copy), dtwait (ref), Able (ref), PortalSpawner (ref)
        local v145 = QuickFX({
            FX = script_vfx.NextHit,
            Maid = u142._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 5, -1.5)
        });
        v145:ScaleTo(3);
        PlayAttachment(v145);
        local u146 = QuickFX({
            FX = script_vfx.Spin2,
            Maid = u142._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local u147 = tick();
        local u148, u149, u150 = HumanoidRootPart.CFrame:ToOrientation();
        task.spawn(function() -- Line: 1350
            -- upvalues: u147 (copy), Bind (ref), u144 (ref), u146 (copy), Char (ref), u148 (copy), u149 (copy), u150 (copy), dtwait (ref)
            while tick() - u147 < 2 do
                if not (Bind and Bind.Parent) then
                    return u144();
                end;

                u146:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(u148, u149, u150));
                dtwait(0.01);
            end;
        end);
        task.delay(0.55, function() -- Line: 1358
            -- upvalues: Able (ref), u146 (copy)
            Able({
                On = false,
                FX = u146
            });
        end);

        for _, descendant in pairs(u146:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local RotSpeed = descendant.RotSpeed;
                descendant.RotSpeed = NumberRange.new(RotSpeed.Min * 3, RotSpeed.Max * 3);
            end;
        end;

        local u151 = PortalSpawner.Spawnportal({
            Scale = 0.7,
            TimeScale = 0.3,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 5, -1.5)
        });
        task.delay(0.9, function() -- Line: 1373
            -- upvalues: PortalSpawner (ref), u151 (copy)
            PortalSpawner.ClosePortal(u151);
        end);
        task.delay(0.9, function() -- Line: 1377
            -- upvalues: PortalSpawner (ref), HumanoidRootPart (ref), Bind (ref), u144 (ref), QuickFX (ref), script_vfx (ref), u142 (ref), PlayAttachment (ref)
            local v152 = PortalSpawner.Spawnportal({
                Scale = 0.7,
                TimeScale = 0.3,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 62, -1.5)
            });
            task.wait(0.1);
            PortalSpawner.ClosePortal(v152);
            task.wait(0.15);

            if not (Bind and Bind.Parent) then
                return u144();
            end;

            local v153 = QuickFX({
                FX = script_vfx.Connect,
                Maid = u142._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 67, -1.5)
            });
            v153:ScaleTo(0.5);
            PlayAttachment(v153);
        end);
        task.wait(1);

        if not (Bind and Bind.Parent) then
            return u144();
        end;

        local u154 = PortalSpawner.Spawnportal({
            Scale = 0.7,
            TimeScale = 0.3,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, -4.5)
        });
        task.delay(0.5, function() -- Line: 1395
            -- upvalues: PortalSpawner (ref), u154 (copy)
            PortalSpawner.ClosePortal(u154);
        end);
        task.wait(0.3);

        if not (Bind and Bind.Parent) then
            return u144();
        end;

        local u155 = PortalSpawner.Spawnportal({
            Scale = 0.7,
            TimeScale = 0.3,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -120) * CFrame.Angles(1.5707963267948966, 0, 0)
        });
        task.delay(0.5, function() -- Line: 1403
            -- upvalues: PortalSpawner (ref), u155 (copy)
            PortalSpawner.ClosePortal(u155);
        end);
    end);
    wait(10);

    if not u143 then
        u143 = true;
        u142._maid:doCleaning();
    end;
end;

function u1.BarrageEvent(p156) -- Line: 1421
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), TweenService (copy), RaiseZIndex (copy), Random_new_ret (copy), PlayAttachment (copy), LifeScale (copy), PlayMesh (copy), dtwait (copy), Able (copy)
    local Data = p156.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u157 = setmetatable({}, u2);
    u157._maid = Maid.new();
    local u158 = false;

    local function u159() -- Line: 1447
        -- upvalues: u158 (ref), u157 (copy)
        if not u158 then
            u158 = true;
            u157._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1454
        -- upvalues: u158 (ref), u157 (copy)
        if not u158 then
            u158 = true;
            u157._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1460, Name: BarrageEvent
        -- upvalues: Bind (copy), u159 (copy), QuickFX (ref), script_vfx (ref), u157 (copy), HumanoidRootPart (copy), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), dtwait (ref), Able (ref)
        local function NewBarrage() -- Line: 1461
            -- upvalues: Bind (ref), u159 (ref), QuickFX (ref), script_vfx (ref), u157 (ref), HumanoidRootPart (ref), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), dtwait (ref), Able (ref)
            task.spawn(function() -- Line: 1462
                -- upvalues: Bind (ref), u159 (ref), QuickFX (ref), script_vfx (ref), u157 (ref), HumanoidRootPart (ref), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), dtwait (ref), Able (ref)
                task.wait(0.4);

                if not (Bind and Bind.Parent) then
                    return u159();
                end;

                local v160 = tick();
                local v161 = QuickFX({
                    FX = script_vfx.Bem,
                    Maid = u157._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 1) * CFrame.Angles(0, 0, 0)
                });
                v161:ScaleTo(0.8);

                for _, descendant in pairs(v161:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        descendant.Brightness = 0;
                        task.delay(0.1, function() -- Line: 1475
                            -- upvalues: TweenService (ref), descendant (copy)
                            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Brightness = 1
                            }):Play();
                        end);
                    elseif descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                local v162 = QuickFX({
                    FX = script_vfx.Back,
                    Maid = u157._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                });
                RaiseZIndex({
                    Count = 2,
                    FX = v162
                });
                v162:ScaleTo(2.3);
                local v163;

                if game.Players.LocalPlayer:GetAttribute("S_FastMode") == true then
                    v163 = true;
                elseif game.Players.LocalPlayer:GetAttribute("S_PotatoMode") == true then
                    v163 = true;
                else
                    v163 = false;
                end;

                while tick() - v160 < 1.1 do
                    if not (Bind and Bind.Parent) then
                        return u159();
                    end;

                    for i = 1, 2 do
                        local v164 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-3.5, 3.5) * 1.5, Random_new_ret:NextNumber(-3.5, 3.5) * 1.5, Random_new_ret:NextNumber(-7, -3.5)) * CFrame.new(0, 0, 10);
                        local u165 = QuickFX({
                            FX = script_vfx["33"],
                            Maid = u157._maid,
                            Anchor = v164
                        });
                        local PointLight = Instance.new("PointLight");
                        PointLight.Brightness = 3;
                        PointLight.Color = Color3.new(0.486275, 0.227451, 1);
                        PointLight.Range = 4;
                        PointLight.Parent = u165.PrimaryPart;
                        local _ = i;
                        local v166 = v163 and 1 or 12;

                        for _, descendant in pairs(u165:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * v166;
                                local Lifetime = descendant.Lifetime;
                                descendant.Lifetime = NumberRange.new(Lifetime.Min / v166, Lifetime.Max / v166);
                                descendant:Emit(2);
                            end;
                        end;

                        task.delay(0.085, function() -- Line: 1514
                            -- upvalues: QuickFX (ref), script_vfx (ref), u157 (ref), u165 (copy), PlayAttachment (ref), LifeScale (ref)
                            task.wait(0.1);
                            local v167 = QuickFX({
                                FX = script_vfx.ArmEnd,
                                Maid = u157._maid,
                                Anchor = u165:GetPivot()
                            });
                            PlayAttachment(v167);
                            LifeScale({
                                Scale = 0.1,
                                FX = v167
                            });
                            game.Debris:AddItem(v167, 0.1);
                        end);
                        TweenService:Create(u165.PrimaryPart, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            CFrame = u165:GetPivot() * CFrame.new(0, 0, -20)
                        }):Play();
                        local v168 = script_vfx.Ring:Clone();
                        v168:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) * 2);
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Model = v168,
                            Anchor = u165:GetPivot() * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(0.085, Enum.EasingStyle.Sine)
                        });
                        game.Debris:AddItem(u165, 0.17);
                    end;

                    dtwait(0.034);
                end;

                if v161 then
                    for _, descendant in pairs(v161:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    game.Debris:AddItem(v161, 0.5);
                end;

                Able({
                    On = false,
                    FX = v162
                });
            end);
        end;

        task.spawn(function() -- Line: 1549
            -- upvalues: Bind (ref), u159 (ref), QuickFX (ref), script_vfx (ref), u157 (ref), HumanoidRootPart (ref), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), dtwait (ref), Able (ref)
            task.spawn(function() -- Line: 1462
                -- upvalues: Bind (ref), u159 (ref), QuickFX (ref), script_vfx (ref), u157 (ref), HumanoidRootPart (ref), TweenService (ref), RaiseZIndex (ref), Random_new_ret (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), dtwait (ref), Able (ref)
                task.wait(0.4);

                if not (Bind and Bind.Parent) then
                    return u159();
                end;

                local v169 = tick();
                local v170 = QuickFX({
                    FX = script_vfx.Bem,
                    Maid = u157._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 1) * CFrame.Angles(0, 0, 0)
                });
                v170:ScaleTo(0.8);

                for _, descendant in pairs(v170:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        descendant.Brightness = 0;
                        task.delay(0.1, function() -- Line: 1475
                            -- upvalues: TweenService (ref), descendant (copy)
                            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Brightness = 1
                            }):Play();
                        end);
                    elseif descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                local v171 = QuickFX({
                    FX = script_vfx.Back,
                    Maid = u157._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                });
                RaiseZIndex({
                    Count = 2,
                    FX = v171
                });
                v171:ScaleTo(2.3);
                local v172;

                if game.Players.LocalPlayer:GetAttribute("S_FastMode") == true then
                    v172 = true;
                elseif game.Players.LocalPlayer:GetAttribute("S_PotatoMode") == true then
                    v172 = true;
                else
                    v172 = false;
                end;

                while tick() - v169 < 1.1 do
                    if not (Bind and Bind.Parent) then
                        return u159();
                    end;

                    for i = 1, 2 do
                        local v173 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-3.5, 3.5) * 1.5, Random_new_ret:NextNumber(-3.5, 3.5) * 1.5, Random_new_ret:NextNumber(-7, -3.5)) * CFrame.new(0, 0, 10);
                        local u174 = QuickFX({
                            FX = script_vfx["33"],
                            Maid = u157._maid,
                            Anchor = v173
                        });
                        local PointLight = Instance.new("PointLight");
                        PointLight.Brightness = 3;
                        PointLight.Color = Color3.new(0.486275, 0.227451, 1);
                        PointLight.Range = 4;
                        PointLight.Parent = u174.PrimaryPart;
                        local _ = i;
                        local v175 = v172 and 1 or 12;

                        for _, descendant in pairs(u174:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * v175;
                                local Lifetime = descendant.Lifetime;
                                descendant.Lifetime = NumberRange.new(Lifetime.Min / v175, Lifetime.Max / v175);
                                descendant:Emit(2);
                            end;
                        end;

                        task.delay(0.085, function() -- Line: 1514
                            -- upvalues: QuickFX (ref), script_vfx (ref), u157 (ref), u174 (copy), PlayAttachment (ref), LifeScale (ref)
                            task.wait(0.1);
                            local v176 = QuickFX({
                                FX = script_vfx.ArmEnd,
                                Maid = u157._maid,
                                Anchor = u174:GetPivot()
                            });
                            PlayAttachment(v176);
                            LifeScale({
                                Scale = 0.1,
                                FX = v176
                            });
                            game.Debris:AddItem(v176, 0.1);
                        end);
                        TweenService:Create(u174.PrimaryPart, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            CFrame = u174:GetPivot() * CFrame.new(0, 0, -20)
                        }):Play();
                        local v177 = script_vfx.Ring:Clone();
                        v177:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) * 2);
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Model = v177,
                            Anchor = u174:GetPivot() * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(0.085, Enum.EasingStyle.Sine)
                        });
                        game.Debris:AddItem(u174, 0.17);
                    end;

                    dtwait(0.034);
                end;

                if v170 then
                    for _, descendant in pairs(v170:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    game.Debris:AddItem(v170, 0.5);
                end;

                Able({
                    On = false,
                    FX = v171
                });
            end);
        end);
    end);
    wait(10);

    if not u158 then
        u158 = true;
        u157._maid:doCleaning();
    end;
end;

function u1.FallEvent(p178) -- Line: 1565
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), script_vfx (copy), TweenService (copy), Able (copy), Random_new_ret (copy), PlayMesh (copy)
    local Data = p178.Data;
    local Char = Data.Char;
    local u179 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u180 = setmetatable({}, u2);
    u180._maid = Maid.new();
    local u181 = false;

    local function u182() -- Line: 1590
        -- upvalues: u181 (ref), u180 (copy)
        if not u181 then
            u181 = true;
            u180._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1597
        -- upvalues: u181 (ref), u180 (copy)
        if not u181 then
            u181 = true;
            u180._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1602, Name: FallEvent
        -- upvalues: u180 (copy), script_vfx (ref), HumanoidRootPart (copy), TweenService (ref), u179 (copy), Able (ref), Bind (copy), u182 (copy), Random_new_ret (ref), PlayMesh (ref), Char (copy)
        local u183 = u180._maid:give(script_vfx.Activated:Clone());
        u183:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 40, -2));
        TweenService:Create(u183.PrimaryPart, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
            CFrame = u183:GetPivot() * CFrame.new(0, -80, 0)
        }):Play();

        for _, descendant in pairs(u183:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Rate = descendant.Rate * 12;
                local Lifetime = descendant.Lifetime;
                descendant.Lifetime = NumberRange.new(Lifetime.Min / 12, Lifetime.Max / 12);

                if descendant.Name == "color" then
                    descendant.Enabled = false;
                end;
            end;
        end;

        u183:ScaleTo(0.5);
        u183.Parent = u179;
        task.delay(0.6, function() -- Line: 1624
            -- upvalues: Able (ref), u183 (copy)
            Able({
                On = false,
                FX = u183
            });
        end);
        task.wait(0.05);

        if not (Bind and Bind.Parent) then
            return u182();
        end;

        local u184 = tick();
        local u185 = 0;
        task.spawn(function() -- Line: 1633
            -- upvalues: u184 (copy), Bind (ref), u182 (ref), u185 (ref), script_vfx (ref), Random_new_ret (ref), PlayMesh (ref), Char (ref)
            while tick() - u184 < 0.4 do
                if not (Bind and Bind.Parent) then
                    return u182();
                end;

                u185 = u185 + 1;
                local v186 = script_vfx.FallWind:Clone();
                v186:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) * 2);
                PlayMesh({
                    T = 0.5,
                    EndT = 1,
                    Model = v186,
                    Anchor = CFrame.new(Char.Torso.Position - Vector3.new(0, 20, 0)) * CFrame.Angles(3.141592653589793, Random_new_ret:NextNumber(-4, 4), 0),
                    Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                });
                task.wait(0.1);
            end;
        end);
        local v187 = u180._maid:give(script_vfx.Impact:Clone());
        v187.Parent = u179;
        game.Debris:AddItem(v187, 3);
        local v188 = tick();

        while tick() - v188 < 0.4 do
            if not (Bind and Bind.Parent) then
                return u182();
            end;

            v187:ScaleTo(Random_new_ret:NextNumber(1.5, 2.5));
            v187:PivotTo(CFrame.new(Char.Torso.Position - Vector3.new(0, -5, 0)) * CFrame.Angles(0, Random_new_ret:NextNumber(-4, 4), 0));
            task.wait(0.01);
        end;

        v187:Destroy();
    end);
    wait(10);

    if not u181 then
        u181 = true;
        u180._maid:doCleaning();
    end;
end;

function u1.LandEvent(p189) -- Line: 1673
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy)
    local Data = p189.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local _ = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u190 = setmetatable({}, u2);
    u190._maid = Maid.new();
    local u191 = false;

    local function _() -- Line: 1699
        -- upvalues: u191 (ref), u190 (copy)
        if not u191 then
            u191 = true;
            u190._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1706
        -- upvalues: u191 (ref), u190 (copy)
        if not u191 then
            u191 = true;
            u190._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1711, Name: LandEvent
        -- upvalues: HumanoidRootPart (copy), QuickFX (ref), script_vfx (ref), u190 (copy), PlayAttachment (ref)
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        local v192 = game.Workspace:Raycast(HumanoidRootPart.CFrame * CFrame.new(0, 0, -2).Position, Vector3.new(0, -30, 0), RaycastParams_new_ret);

        if v192 then
            local v193 = QuickFX({
                FX = script_vfx.Okkk,
                Maid = u190._maid,
                Anchor = CFrame.new(v192.Position + Vector3.new(0, 0.2, 0))
            });
            v193:ScaleTo(3);
            PlayAttachment(v193);
        end;
    end);
    wait(10);

    if not u191 then
        u191 = true;
        u190._maid:doCleaning();
    end;
end;

function u1.RollEvent(p194) -- Line: 1738
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), dtwait (copy), PlayAttachment (copy), Able (copy)
    local Data = p194.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u195 = setmetatable({}, u2);
    u195._maid = Maid.new();
    local u196 = false;

    local function u197() -- Line: 1764
        -- upvalues: u196 (ref), u195 (copy)
        if not u196 then
            u196 = true;
            u195._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1771
        -- upvalues: u196 (ref), u195 (copy)
        if not u196 then
            u196 = true;
            u195._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1776, Name: RollEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u195 (copy), HumanoidRootPart (copy), Bind (copy), u197 (copy), Victim (copy), dtwait (ref), PlayAttachment (ref), Able (ref)
        task.wait(0.1);
        local u198 = QuickFX({
            FX = script_vfx.Spin,
            Maid = u195._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local u199 = tick();
        local u200, u201, u202 = HumanoidRootPart.CFrame:ToOrientation();
        task.spawn(function() -- Line: 1783
            -- upvalues: u199 (copy), Bind (ref), u197 (ref), u198 (copy), Victim (ref), u200 (copy), u201 (copy), u202 (copy), dtwait (ref)
            while tick() - u199 < 2 do
                if not (Bind and Bind.Parent) then
                    return u197();
                end;

                u198:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(u200, u201, u202));
                dtwait(0.01);
            end;
        end);

        for _, descendant in pairs(u198:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local RotSpeed = descendant.RotSpeed;
                descendant.RotSpeed = NumberRange.new(RotSpeed.Min * 1.5, RotSpeed.Max * 1.5);
            elseif descendant:HasTag("MeshEmitter") then
                descendant:SetAttribute("LockedToPart", true);
                descendant:SetAttribute("Rate", descendant:GetAttribute("Rate") * 3);
            end;
        end;

        task.delay(0.1, function() -- Line: 1803
            -- upvalues: QuickFX (ref), script_vfx (ref), u195 (ref), HumanoidRootPart (ref), PlayAttachment (ref), Bind (ref), u197 (ref)
            local v203 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u195._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -100)
            });
            v203:ScaleTo(1.2);
            PlayAttachment(v203);
            task.wait(0.5);

            if not (Bind and Bind.Parent) then
                return u197();
            end;

            local v204 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u195._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -60)
            });
            v204:ScaleTo(1);
            PlayAttachment(v204);
            task.wait(0.4);

            if not (Bind and Bind.Parent) then
                return u197();
            end;

            local v205 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u195._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -34)
            });
            v205:ScaleTo(0.85);
            PlayAttachment(v205);
        end);
        task.wait(0.8);
        Able({
            On = false,
            FX = u198
        });
    end);
    wait(10);

    if not u196 then
        u196 = true;
        u195._maid:doCleaning();
    end;
end;

function u1.GoneEvent(p206) -- Line: 1835
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), Able (copy), Crater (copy), PlayAttachment (copy), dtwait (copy), Random_new_ret (copy), PlayMesh (copy), PortalSpawner (copy)
    local Data = p206.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u207 = setmetatable({}, u2);
    u207._maid = Maid.new();
    local u208 = false;

    local function u209() -- Line: 1861
        -- upvalues: u208 (ref), u207 (copy)
        if not u208 then
            u208 = true;
            u207._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1868
        -- upvalues: u208 (ref), u207 (copy)
        if not u208 then
            u208 = true;
            u207._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1873, Name: GoneEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u207 (copy), HumanoidRootPart (copy), Able (ref), Crater (ref), PlayAttachment (ref), Bind (copy), u209 (copy), Victim (copy), dtwait (ref), Random_new_ret (ref), PlayMesh (ref), PortalSpawner (ref)
        local u210 = QuickFX({
            FX = script_vfx.Smoke,
            Maid = u207._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        Able({
            On = false,
            FX = u210
        });
        Crater.FlyingRocks({
            Direction = "Forward",
            Amount = 15,
            MinSize = Vector3.new(1.05, 1.05, 1.05),
            MaxSize = Vector3.new(2.4, 2.4, 2.4),
            SpeedMin = 132,
            SpeedMax = 267,
            SpreadAngle = 43,
            Lifetime = 0,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 4,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = HumanoidRootPart.CFrame * CFrame.new(0, 0, -10),
            Gravity = workspace.Gravity,
            Parent = workspace:FindFirstChild("Thrown"),

            done = function(p211) -- Line: 1899, Name: done
                -- upvalues: QuickFX (ref), script_vfx (ref), u207 (ref), PlayAttachment (ref)
                PlayAttachment((QuickFX({
                    FX = script_vfx.SmokeBoom,
                    Maid = u207._maid,
                    Anchor = p211
                })));
            end
        });
        task.delay(0.3, function() -- Line: 1907
            -- upvalues: Bind (ref), u209 (ref), Crater (ref), HumanoidRootPart (ref), QuickFX (ref), script_vfx (ref), u207 (ref), PlayAttachment (ref)
            if not (Bind and Bind.Parent) then
                return u209();
            end;

            task.wait(0.1);
            Crater.FlyingRocks({
                Direction = "Forward",
                Amount = 15,
                MinSize = Vector3.new(1.05, 1.05, 1.05),
                MaxSize = Vector3.new(2.4, 2.4, 2.4),
                SpeedMin = 132,
                SpeedMax = 267,
                SpreadAngle = 43,
                Lifetime = 0,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 4,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = HumanoidRootPart.CFrame * CFrame.new(0, 0, -30),
                Gravity = workspace.Gravity,
                Parent = workspace:FindFirstChild("Thrown"),

                done = function(p212) -- Line: 1932, Name: done
                    -- upvalues: QuickFX (ref), script_vfx (ref), u207 (ref), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = script_vfx.SmokeBoom,
                        Maid = u207._maid,
                        Anchor = p212
                    })));
                end
            });
        end);
        local u213 = QuickFX({
            FX = script_vfx.Spin2,
            Maid = u207._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local u214 = tick();
        local u215, u216, u217 = HumanoidRootPart.CFrame:ToOrientation();
        task.spawn(function() -- Line: 1944
            -- upvalues: u214 (copy), Bind (ref), u209 (ref), u213 (copy), Victim (ref), u215 (copy), u216 (copy), u217 (copy), u210 (copy), dtwait (ref)
            while tick() - u214 < 2 do
                if not (Bind and Bind.Parent) then
                    return u209();
                end;

                u213:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(u215, u216, u217));
                u210:PivotTo(u213:GetPivot() * CFrame.new(0, 0, -5) * CFrame.Angles(0, 0, 0));
                dtwait(0.01);
            end;
        end);
        task.delay(0.55, function() -- Line: 1953
            -- upvalues: Able (ref), u213 (copy), u210 (copy)
            Able({
                On = false,
                FX = u213
            });
            task.wait(0.2);
            Able({
                On = false,
                FX = u210
            });
        end);

        for _, descendant in pairs(u213:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local RotSpeed = descendant.RotSpeed;
                descendant.RotSpeed = NumberRange.new(RotSpeed.Min * 3, RotSpeed.Max * 3);
            elseif descendant:HasTag("MeshEmitter") then
                descendant:SetAttribute("Rate", descendant:GetAttribute("Rate") * 2);
                descendant:SetAttribute("LockedToPart", true);
            end;
        end;

        task.delay(0.1, function() -- Line: 1971
            -- upvalues: QuickFX (ref), script_vfx (ref), u207 (ref), HumanoidRootPart (ref), PlayAttachment (ref), Bind (ref), u209 (ref)
            local v218 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u207._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -18)
            });
            v218:ScaleTo(0.85);
            PlayAttachment(v218);
            task.wait(0.6);

            if not (Bind and Bind.Parent) then
                return u209();
            end;

            local v219 = QuickFX({
                FX = script_vfx.Bounce,
                Maid = u207._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -70)
            });
            v219:ScaleTo(1);
            PlayAttachment(v219);
            task.wait(0.4);
        end);
        task.spawn(function() -- Line: 1987
            -- upvalues: HumanoidRootPart (ref), u214 (copy), Bind (ref), u209 (ref), script_vfx (ref), Random_new_ret (ref), PlayMesh (ref), Victim (ref)
            local v220, v221, v222 = HumanoidRootPart.CFrame:ToOrientation();
            local v223 = 0;

            while tick() - u214 < 0.6 do
                if not (Bind and Bind.Parent) then
                    return u209();
                end;

                v223 = v223 + 1;
                local v224 = script_vfx.FallWind:Clone();
                v224:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) * 2);
                PlayMesh({
                    T = 0.5,
                    EndT = 1,
                    Model = v224,
                    Anchor = CFrame.new(Victim.Torso.Position) * CFrame.Angles(v220, v221, v222) * CFrame.new(0, 0, -10) * CFrame.Angles(-1.5707963267948966, Random_new_ret:NextNumber(-4, 4), 0),
                    Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                });
                task.wait(0.1);
            end;
        end);
        task.delay(0.5, function() -- Line: 2001
            -- upvalues: Bind (ref), u209 (ref), PortalSpawner (ref), HumanoidRootPart (ref)
            if not (Bind and Bind.Parent) then
                return u209();
            end;

            local u225 = PortalSpawner.Spawnportal({
                Scale = 0.7,
                TimeScale = 0.3,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -123) * CFrame.Angles(1.5707963267948966, 0, 0)
            });
            task.delay(0.9, function() -- Line: 2004
                -- upvalues: PortalSpawner (ref), u225 (copy)
                PortalSpawner.ClosePortal(u225);
            end);
        end);
        local u226 = {};

        for _, v in pairs({ "Right Arm", "Left Arm", "Right Leg", "Left Leg" }) do
            local v227 = Victim:FindFirstChild(v);

            if v227 then
                local v228 = u207._maid:give(script_vfx.Trails.TrailWind:Clone());

                for _, descendant in pairs(v228:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        descendant.Enabled = true;
                    end;
                end;

                v228.Parent = v227;
                table.insert(u226, v228);
            end;
        end;

        task.delay(6, function() -- Line: 2028
            -- upvalues: u226 (copy)
            for _, v in pairs(u226) do
                v:Destroy();
            end;
        end);
    end);
    wait(10);

    if not u208 then
        u208 = true;
        u207._maid:doCleaning();
    end;
end;

function u1.DashEvent(p229) -- Line: 2045
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), LifeScale (copy), PlayAttachment (copy)
    local Data = p229.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local _ = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u230 = setmetatable({}, u2);
    u230._maid = Maid.new();
    local u231 = false;

    local function _() -- Line: 2071
        -- upvalues: u231 (ref), u230 (copy)
        if not u231 then
            u231 = true;
            u230._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2078
        -- upvalues: u231 (ref), u230 (copy)
        if not u231 then
            u231 = true;
            u230._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2083, Name: DashEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u230 (copy), HumanoidRootPart (copy), LifeScale (ref), PlayAttachment (ref)
        local v232 = QuickFX({
            FX = script_vfx.DashDust,
            Maid = u230._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -65)
        });
        LifeScale({
            Scale = 0.5,
            FX = v232
        });
        task.wait(0.1);
        PlayAttachment(v232);
    end);
    wait(10);

    if not u231 then
        u231 = true;
        u230._maid:doCleaning();
    end;
end;

function u1.SpaceEvent(p233) -- Line: 2100
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), u4 (copy), script_vfx (copy), VFXCoreEmitter (copy), PlayAttachment (copy), Camera (copy), RunService (copy), QuickFX (copy)
    local Data = p233.Data;
    local Char = Data.Char;
    local u234 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local CamVal = Char:FindFirstChild("CamVal");
    local u235;

    if CamVal then
        u235 = CamVal.Value;
    else
        u235 = nil;
    end;

    local guide = Data.guide;
    guide.Parent = workspace.Thrown;
    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local v236 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local v237 = v236 and game.Workspace.Terrain:FindFirstChild("Clouds");

    if v237 then
        v237.Enabled = false;
    end;

    local u238 = setmetatable({}, u2);
    u238._maid = Maid.new();
    local u239 = false;

    local function u240() -- Line: 2145
        -- upvalues: u239 (ref), u238 (copy)
        if not u239 then
            u239 = true;
            u238._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2152
        -- upvalues: u239 (ref), u238 (copy)
        if not u239 then
            u239 = true;
            u238._maid:doCleaning();
        end;
    end);

    local function SpaceEvent() -- Line: 2157
        -- upvalues: Bind (copy), u240 (copy), Char (copy), u238 (copy), u4 (ref), script_vfx (ref), u234 (copy), VFXCoreEmitter (ref), HumanoidRootPart (copy), u239 (ref), guide (copy), u235 (ref), PlayAttachment (ref), Camera (ref), RunService (ref), QuickFX (ref)
        if not (Bind and Bind.Parent) then
            local Clouds = game.Workspace.Terrain:FindFirstChild("Clouds");

            if Clouds then
                Clouds.Enabled = true;
            end;

            return u240();
        end;

        local v241 = game.Workspace.Thrown:FindFirstChild("EFPNUCLEAR_" .. Char.Name);
        local v242 = v241 and v241:FindFirstChild("MakeitNew MeshEmitter");

        if v242 then
            v242:SetAttribute("Space", true);
        end;

        local v243 = u238._maid:give(script["Clear Blue Sky"]:Clone());
        v243.Name = "SpaceSky";
        v243.Parent = game.Lighting;
        u4(1);
        local u244 = nil;
        u244 = Char:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2180
            -- upvalues: Char (ref), u244 (ref)
            if not Char.Parent and u244 then
                u244:Disconnect();
                u244 = nil;
                workspace:SetAttribute("MapInvis", nil);

                for _, descendant in pairs(workspace.Map:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.LocalTransparencyModifier = 0;
                    end;
                end;
            end;
        end);
        task.delay(15, function() -- Line: 2190
            -- upvalues: u244 (ref)
            if u244 then
                u244:Disconnect();
                u244 = nil;
            end;
        end);
        workspace:SetAttribute("MapInvis", true);
        Bind.Destroying:Once(function() -- Line: 2199
            workspace:SetAttribute("MapInvis", nil);

            for _, descendant in pairs(workspace.Map:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 0;
                end;
            end;

            workspace:SetAttribute("MapInvis", nil);
        end);
        local u245 = u238._maid:give(script_vfx.TrailMoveEmitter:Clone());
        u245.Parent = u234;
        game.Debris:AddItem(u245, 30);
        local u246 = VFXCoreEmitter.new(u245);
        u246:SetAnchor(HumanoidRootPart.CFrame);
        u246:Play();
        u246:SetTime(8.3);
        task.spawn(function() -- Line: 2216
            -- upvalues: u245 (copy), u246 (copy), HumanoidRootPart (ref)
            local v247 = tick();

            while tick() - v247 < 3 do
                if u245.Parent then
                    u246:SetAnchor(HumanoidRootPart.CFrame);
                end;

                task.wait(0.1);
            end;
        end);
        local v248 = u238._maid:give(Instance.new("ColorCorrectionEffect"));
        v248.Parent = game.Lighting;
        u246:AssignExternal("ColorCorrection", v248);
        u238._maid:giveTask(Bind.Destroying:Connect(function() -- Line: 2232
            -- upvalues: Bind (ref), u239 (ref), u238 (ref)
            local Clouds = game.Workspace.Terrain:FindFirstChild("Clouds");

            if Clouds then
                Clouds.Enabled = true;
            end;

            workspace:SetAttribute("MapInvis", nil);

            for _, descendant in pairs(workspace.Map:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 0;
                end;
            end;

            shared.originallighting();
            require(game.ReplicatedStorage.Resources.CosmicUtils.L).A(false, Bind);

            if not u239 then
                u239 = true;
                u238._maid:doCleaning();
            end;
        end));

        for _, descendant in pairs(u245:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = true;
            end;
        end;

        local v249 = u238._maid:give(script_vfx.Trails.Trail:Clone());
        v249.Parent = Char.Torso;
        game.Debris:AddItem(v249, 6);

        for _, descendant in pairs(v249:GetDescendants()) do
            if descendant:IsA("Trail") then
                descendant.Enabled = true;
            end;
        end;

        local v250 = u238._maid:give(script_vfx.MeteroWave:Clone());
        v250:PivotTo(guide:GetPivot() * script_vfx.MeteroWave:GetAttribute("Offset"):Inverse());
        v250.Parent = u234;
        game.Debris:AddItem(v250, 6);

        for _, descendant in pairs(u235.CamPart.Beams.M1:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
            end;
        end;

        for _, descendant in pairs(u235.CamPart.Beams.M4:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
            end;
        end;

        for _, descendant in pairs(u235.CamPart.Fx.Enable:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;
            end;
        end;

        require(game.ReplicatedStorage.Resources.CosmicUtils.L).A(true, Bind);
        task.delay(6, function() -- Line: 2290
            -- upvalues: Bind (ref)
            require(game.ReplicatedStorage.Resources.CosmicUtils.L).A(false, Bind);
        end);
        local u251 = u238._maid:give(script_vfx.ScreenEffect:Clone());
        u251.Parent = u234;
        PlayAttachment(u251);
        task.spawn(function() -- Line: 2299
            -- upvalues: u251 (copy), Camera (ref), RunService (ref)
            local CFrame_new_ret = CFrame.new(0, 0, -2);
            local v252 = tick();

            while tick() - v252 < 4 do
                u251:PivotTo(Camera.CFrame * CFrame_new_ret);
                RunService.RenderStepped:Wait();
            end;
        end);
        local v253 = QuickFX({
            FX = script_vfx.BeamSpace,
            Maid = u238._maid,
            Anchor = Char:GetPivot() * script_vfx.BeamSpace:GetAttribute("Offset"):Inverse()
        });

        for _, descendant in pairs(v253:GetDescendants()) do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
            end;
        end;

        game.Debris:AddItem(v253, 6);
        task.wait(2);

        if not (Bind and Bind.Parent) then
            return u240();
        end;

        shared.vfx.emit(guide["Torus.007"].S, guide["Torus.008"].S, guide["Torus.009"].S, guide["Torus.010"].S, guide["Torus.011"].S, guide["Torus.012"].S, guide["Torus.013"].S, guide["Torus.014"].S, guide["Torus.015"].S, guide["Torus.016"].S, guide["Torus.017"].S, guide["Torus.019"].S, guide["Torus.020"].S, guide["Torus.021"].S);
        task.wait(2);

        if not (Bind and Bind.Parent) then
            return u240();
        end;

        local Part_Icles = require(game.ReplicatedStorage.Resources.CosmicUtils.Part_Icles);
        local v254 = u238._maid:give(script_vfx.HoleF3:Clone());
        v254.Parent = u234;

        for _, child in pairs(v254:GetChildren()) do
            child:PivotTo(guide:GetPivot() * child:GetAttribute("Offset"):Inverse());
        end;

        Part_Icles:AbsoluteEmit(v254);
        shared.vfx.emit(guide["Torus.022"].H1);
        task.wait(0.77);
        task.wait(0.5);

        if not (Bind and Bind.Parent) then
            return u240();
        end;

        shared.vfx.emit(u235.CamPart.Fx.Emit2);
    end;

    if v236 then
        task.spawn(SpaceEvent);
    end;

    wait(10);

    if not u239 then
        u239 = true;
        u238._maid:doCleaning();
    end;
end;

function u1.BackEvent(p255) -- Line: 2363
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), dtwait (copy), Crater (copy), TweenService (copy), u25 (copy), PortalSpawner (copy), Able (copy)
    local Data = p255.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local PreAnchor = Data.PreAnchor;
    local CamVal = Char:FindFirstChild("CamVal");
    local u256;

    if CamVal then
        u256 = CamVal.Value;
    else
        u256 = nil;
    end;

    local Clouds = game.Workspace.Terrain:FindFirstChild("Clouds");

    if Clouds then
        Clouds.Enabled = true;
    end;

    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u257 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u258 = setmetatable({}, u2);
    u258._maid = Maid.new();
    local u259 = false;

    local function _() -- Line: 2401
        -- upvalues: u259 (ref), u258 (copy)
        if not u259 then
            u259 = true;
            u258._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2408
        -- upvalues: u259 (ref), u258 (copy)
        if not u259 then
            u259 = true;
            u258._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2413, Name: BackEvent
        -- upvalues: Char (copy), u257 (copy), Bind (copy), u259 (ref), u258 (copy), QuickFX (ref), script_vfx (ref), HumanoidRootPart (copy), PlayAttachment (ref), dtwait (ref), Crater (ref), TweenService (ref), u25 (ref), PortalSpawner (ref), PreAnchor (copy), u256 (ref), Victim (copy), Able (ref)
        local v260 = game.Workspace.Thrown:FindFirstChild("EFPNUCLEAR_" .. Char.Name);
        local v261 = v260 and v260:FindFirstChild("MakeitNew MeshEmitter");

        if v261 then
            v261:SetAttribute("Back", true);
        end;

        if u257 then
            for _, child in pairs(game.Lighting:GetChildren()) do
                if child.Name == "SpaceSky" then
                    child:Destroy();
                end;
            end;

            workspace:SetAttribute("MapInvis", nil);

            for _, descendant in pairs(workspace.Map:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 0;
                end;
            end;

            workspace:SetAttribute("MapInvis", nil);
        end;

        task.delay(0.3, function() -- Line: 2434
            -- upvalues: Bind (ref), u259 (ref), u258 (ref), u257 (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), PlayAttachment (ref), dtwait (ref), Crater (ref), TweenService (ref), Char (ref), u25 (ref)
            if not (Bind and Bind.Parent) then
                if not u259 then
                    u259 = true;
                    u258._maid:doCleaning();
                end;

                return;
            end;

            local u262;

            if u257 then
                u262 = QuickFX({
                    FX = script_vfx.explosioo,
                    Maid = u258._maid,
                    Anchor = HumanoidRootPart.CFrame * script_vfx.explosioo:GetAttribute("Offset"):Inverse()
                });
            else
                u262 = QuickFX({
                    FX = script_vfx.explosioooutside,
                    Maid = u258._maid,
                    Anchor = HumanoidRootPart.CFrame * script_vfx.explosioo:GetAttribute("Offset"):Inverse()
                });
            end;

            for _, descendant in pairs(u262:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:SetAttribute("EmitDelay", descendant:GetAttribute("EmitDelay") * 0.45);
                end;
            end;

            PlayAttachment(u262);
            task.delay(0.3, function() -- Line: 2451
                -- upvalues: Bind (ref), u259 (ref), u258 (ref), u262 (ref)
                if Bind and Bind.Parent then
                    u262:PivotTo(u262:GetPivot() * CFrame.new(0, 0, -40));

                    return;
                end;

                if not u259 then
                    u259 = true;
                    u258._maid:doCleaning();
                end;
            end);
            dtwait(0.8);

            if not (Bind and Bind.Parent) then
                if not u259 then
                    u259 = true;
                    u258._maid:doCleaning();
                end;

                return;
            end;

            Crater.FlyingRocks({
                Direction = "Forward",
                Amount = 35,
                MinSize = Vector3.new(3.5, 3.5, 3.5),
                MaxSize = Vector3.new(8, 8, 8),
                SpeedMin = 220,
                SpeedMax = 445,
                SpreadAngle = 93,
                Lifetime = 0,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 8,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = HumanoidRootPart.CFrame * CFrame.new(0, 0, 150),
                Gravity = workspace.Gravity,
                Parent = workspace:FindFirstChild("Thrown"),

                done = function(p263) -- Line: 2478, Name: done
                    -- upvalues: QuickFX (ref), script_vfx (ref), u258 (ref), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = script_vfx.SmokeBoom,
                        Maid = u258._maid,
                        Anchor = p263
                    })));
                end
            });
            local v264 = QuickFX({
                FX = script_vfx.NoiseCirclePart,
                Maid = u258._maid,
                Anchor = HumanoidRootPart.CFrame
            });
            v264:ScaleTo(1.2);
            local Scale = v264.PrimaryPart.Mesh.Scale;
            local u265 = u258._maid:give(Instance.new("NumberValue"));
            u265.Value = 0;
            TweenService:Create(u265, TweenInfo.new(0.5, Enum.EasingStyle.Elastic), {
                Value = 1
            }):Play();
            task.delay(3, function() -- Line: 2493
                -- upvalues: TweenService (ref), u265 (copy)
                TweenService:Create(u265, TweenInfo.new(4, Enum.EasingStyle.Elastic), {
                    Value = 1
                }):Play();
            end);
            local v266 = tick();
            local v267 = 0;

            while tick() - v266 < 1 do
                if not (Bind and Bind.Parent) then
                    if not u259 then
                        u259 = true;
                        u258._maid:doCleaning();
                    end;

                    return;
                end;

                local v268, v269, v270 = HumanoidRootPart.CFrame:ToOrientation();
                v264:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(v268, v269, v270) * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, -0));
                v267 = v267 + 1;
                v264.PrimaryPart.Mesh.Scale = Vector3.new(Scale.X, 0, Scale.Z * u265.Value);
                v264.PrimaryPart.Mesh.VertexColor = Vector3.new(0, 0, 0);

                if u25[v267] then
                    v264.NoiseCirclePart.Mesh.TextureId = u25[v267];
                else
                    v264.NoiseCirclePart.Mesh.TextureId = u25[1];
                    v267 = 1;
                end;

                dtwait(0.01);
            end;

            v264:Destroy();
        end);
        local u271 = PortalSpawner.Spawnportal({
            Scale = 0.7,
            TimeScale = 0.3,
            Anchor = PreAnchor * CFrame.new(0, 1, 119) * CFrame.Angles(3.141592653589793, 0, 0)
        });
        task.delay(0.35, function() -- Line: 2524
            -- upvalues: PortalSpawner (ref), u271 (copy)
            PortalSpawner.ClosePortal(u271);
        end);

        if not u257 then
            local u272 = PortalSpawner.Spawnportal({
                Scale = 0.7,
                TimeScale = 0.3,
                Anchor = PreAnchor * CFrame.new(0, 1, -139) * CFrame.Angles(1.5707963267948966, 0, 0)
            });
            task.delay(0.35, function() -- Line: 2530
                -- upvalues: PortalSpawner (ref), u272 (copy)
                PortalSpawner.ClosePortal(u272);
            end);
        end;

        if u257 then
            for _, descendant in pairs(u256.CamPart.Beams.M1:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = false;
                end;
            end;

            for _, descendant in pairs(u256.CamPart.Beams.M4:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = false;
                end;
            end;
        end;

        local u273 = {};

        for _, v in pairs({ "Right Arm", "Left Arm", "Right Leg", "Left Leg" }) do
            local v274 = Victim:FindFirstChild(v);

            if v274 then
                local v275 = u258._maid:give(script_vfx.Trails.TrailWind:Clone());

                for _, descendant in pairs(v275:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        descendant.Enabled = true;
                    end;
                end;

                v275.Parent = v274;
                table.insert(u273, v275);
            end;
        end;

        task.delay(2, function() -- Line: 2573
            -- upvalues: u273 (copy)
            for _, v in pairs(u273) do
                v:Destroy();
            end;
        end);
        task.wait(0.4);

        if not (Bind and Bind.Parent) then
            if not u259 then
                u259 = true;
                u258._maid:doCleaning();
            end;

            return;
        end;

        local u276 = QuickFX({
            FX = script_vfx.Spin3,
            Maid = u258._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local u277 = tick();
        local u278, u279, u280 = HumanoidRootPart.CFrame:ToOrientation();
        local u281 = QuickFX({
            FX = script_vfx.Smoke,
            Maid = u258._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        Able({
            On = true,
            FX = u281
        });
        task.delay(0.3, function() -- Line: 2589
            -- upvalues: Able (ref), u281 (copy)
            Able({
                On = false,
                FX = u281
            });
        end);
        task.spawn(function() -- Line: 2593
            -- upvalues: u277 (copy), Bind (ref), u259 (ref), u258 (ref), u276 (copy), Victim (ref), u278 (copy), u279 (copy), u280 (copy), u281 (copy), dtwait (ref)
            while tick() - u277 < 2 do
                if not (Bind and Bind.Parent) then
                    if not u259 then
                        u259 = true;
                        u258._maid:doCleaning();
                    end;

                    return;
                end;

                u276:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(u278, u279, u280));
                u281:PivotTo(u276:GetPivot() * CFrame.new(0, -1, 0));
                dtwait(0.01);
            end;
        end);

        for _, descendant in pairs(u276:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local RotSpeed = descendant.RotSpeed;
                descendant.RotSpeed = NumberRange.new(RotSpeed.Min * 1.5, RotSpeed.Max * 1.5);
            elseif descendant:HasTag("MeshEmitter") then
                descendant:SetAttribute("LockedToPart", true);
                descendant:SetAttribute("Rate", descendant:GetAttribute("Rate") * 3);
            end;
        end;

        task.delay(0.5, function() -- Line: 2613
            -- upvalues: Able (ref), u276 (copy)
            Able({
                On = false,
                FX = u276
            });
        end);
        task.wait(0.1);

        if not (Bind and Bind.Parent) then
            if not u259 then
                u259 = true;
                u258._maid:doCleaning();
            end;

            return;
        end;

        local v282 = QuickFX({
            FX = script_vfx.Bounce,
            Maid = u258._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -103)
        });
        v282:ScaleTo(1.1);
        PlayAttachment(v282);
        Crater.FlyingRocks({
            Direction = "Back",
            Amount = 15,
            MinSize = Vector3.new(0.7, 0.7, 0.7),
            MaxSize = Vector3.new(1.6, 1.6, 1.6),
            SpeedMin = 88,
            SpeedMax = 178,
            SpreadAngle = 43,
            Lifetime = 0,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 8,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = HumanoidRootPart.CFrame * CFrame.new(0, 0, -103),
            Gravity = workspace.Gravity,
            Parent = workspace:FindFirstChild("Thrown"),

            done = function(p283) -- Line: 2645, Name: done
                -- upvalues: QuickFX (ref), script_vfx (ref), u258 (ref), PlayAttachment (ref)
                PlayAttachment((QuickFX({
                    FX = script_vfx.SmokeBoom,
                    Maid = u258._maid,
                    Anchor = p283
                })));
            end
        });
        task.wait(1.3);

        if Bind and Bind.Parent then
            Crater.FlyingRocks({
                Direction = "Back",
                Amount = 15,
                MinSize = Vector3.new(1.05, 1.05, 1.05),
                MaxSize = Vector3.new(2.4, 2.4, 2.4),
                SpeedMin = 132,
                SpeedMax = 267,
                SpreadAngle = 43,
                Lifetime = 0,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 8,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = HumanoidRootPart.CFrame * CFrame.new(0, 0, -30),
                Gravity = workspace.Gravity,
                Parent = workspace:FindFirstChild("Thrown"),

                done = function(p284) -- Line: 2674, Name: done
                    -- upvalues: QuickFX (ref), script_vfx (ref), u258 (ref), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = script_vfx.SmokeBoom,
                        Maid = u258._maid,
                        Anchor = p284
                    })));
                end
            });

            return;
        end;

        if not u259 then
            u259 = true;
            u258._maid:doCleaning();
        end;
    end);
    wait(10);

    if not u259 then
        u259 = true;
        u258._maid:doCleaning();
    end;
end;

function u1.SlowEvent(p285) -- Line: 2690
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), TweenService (copy), VFXCoreEmitter (copy), RaiseZIndex (copy), Random_new_ret (copy), dtwait (copy), PlayAttachment (copy)
    local Data = p285.Data;
    local Char = Data.Char;
    local u286 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local CamVal = Char:FindFirstChild("CamVal");

    if CamVal then
        local _ = CamVal.Value;
    end;

    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u287 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u288 = setmetatable({}, u2);
    u288._maid = Maid.new();
    local u289 = false;

    local function _() -- Line: 2725
        -- upvalues: u289 (ref), u288 (copy)
        if not u289 then
            u289 = true;
            u288._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2732
        -- upvalues: u289 (ref), u288 (copy)
        if not u289 then
            u289 = true;
            u288._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2737, Name: SlowEvent
        -- upvalues: u287 (copy), QuickFX (ref), script_vfx (ref), u288 (copy), HumanoidRootPart (copy), TweenService (ref), u286 (copy), VFXCoreEmitter (ref), Char (copy), RaiseZIndex (ref), Bind (copy), u289 (ref), Random_new_ret (ref), dtwait (ref), Victim (copy), PlayAttachment (ref)
        if u287 then
            local u290 = QuickFX({
                FX = script_vfx.Wall,
                Maid = u288._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.Wall:GetAttribute("Offset"):Inverse()
            });
            task.delay(0.3, function() -- Line: 2741
                -- upvalues: u290 (copy), TweenService (ref)
                for _, descendant in pairs(u290:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            TimeScale = 0.05
                        }):Play();
                    end;
                end;
            end);
            game.Debris:AddItem(u290, 5);
        end;

        local v291 = script.SlowEmitter:Clone();
        v291.Parent = u286;
        game.Debris:AddItem(v291, 10);

        if not u287 then
            v291.VignetteUI:Destroy();
        end;

        local u292 = VFXCoreEmitter.new(v291);
        u292:SetAnchor(HumanoidRootPart.CFrame * script.SlowEmitter:GetAttribute("Offset"):Inverse());
        u292:Play();
        u292:SetTime(16.283333333333335);
        local ClockTime = game.Lighting.ClockTime;
        u288._maid:giveTask(v291:GetAttributeChangedSignal("explo"):Connect(function() -- Line: 2765
            -- upvalues: u292 (copy), ClockTime (copy)
            u292:StopTime();
            game.Lighting.ClockTime = ClockTime;
        end));

        if u287 then
            local u293 = u288._maid:give(Instance.new("BlurEffect"));
            u293.Parent = game.Lighting;
            local u294 = u288._maid:give(Instance.new("ColorCorrectionEffect"));
            u294.Parent = game.Lighting;
            local Atmosphere = game.Lighting:FindFirstChild("Atmosphere");

            if Atmosphere then
                Atmosphere.Parent = game.ReplicatedFirst;
            end;

            u292:AssignExternal("Lighting", game.Lighting);
            u292:AssignExternal("Blur", u293);
            u292:AssignExternal("ColorCorrection", u294);
            local u295 = u288._maid:give(script.HandAttach:Clone());
            u295.Parent = Char["Right Arm"];
            task.delay(3, function() -- Line: 2790
                -- upvalues: u292 (copy), u293 (copy), u294 (copy), u295 (copy), Atmosphere (copy)
                u292:Destroy();
                u293:Destroy();
                u294:Destroy();
                u295:Destroy();

                if Atmosphere then
                    Atmosphere.Parent = game.Lighting;
                end;
            end);
        end;

        local u296 = u288._maid:give(script_vfx["3"]:Clone());
        game.Debris:AddItem(u296, 2);

        for _, descendant in pairs(u296:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Rate = descendant.Rate * 12;
                local Lifetime = descendant.Lifetime;
                descendant.Lifetime = NumberRange.new(Lifetime.Min / 12, Lifetime.Max / 12);
            end;
        end;

        local u297 = u288._maid:give(Instance.new("NumberValue"));
        u296:ScaleTo(0.001);
        u297.Value = u296:GetScale();
        TweenService:Create(u297, TweenInfo.new(1.5, Enum.EasingStyle.Bounce), {
            Value = 1
        }):Play();
        u288._maid:giveTask(u297.Changed:Connect(function() -- Line: 2821
            -- upvalues: u296 (copy), u297 (copy)
            u296:ScaleTo(u297.Value);
        end));
        u296.Parent = u286;
        local u298 = u288._maid:give(Instance.new("NumberValue"));
        u298.Value = 0.3;
        TweenService:Create(u298, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 0.1
        }):Play();
        task.spawn(function() -- Line: 2829
            -- upvalues: RaiseZIndex (ref), u296 (copy), Bind (ref), u289 (ref), u288 (ref), Char (ref), Random_new_ret (ref), u298 (copy), dtwait (ref)
            RaiseZIndex({
                Count = -0.3,
                FX = u296
            });
            local v299 = tick();

            while tick() - v299 < 2 do
                if not (Bind and Bind.Parent) then
                    if not u289 then
                        u289 = true;
                        u288._maid:doCleaning();
                    end;

                    return;
                end;

                u296:PivotTo(Char["Right Arm"].CFrame * CFrame.new(0, -1 * u296:GetScale(), 0) * CFrame.new(Random_new_ret:NextNumber(-u298.Value, u298.Value), Random_new_ret:NextNumber(-u298.Value, u298.Value), Random_new_ret:NextNumber(-u298.Value, u298.Value)));
                dtwait(0.01);
            end;
        end);
        local v300 = script_vfx.GlassEmitter:Clone();
        v300.Parent = u286;
        game.Debris:AddItem(v300, 6);
        local v301 = u288._maid:give(script_vfx.TempHead:Clone());
        v301.Parent = u286;
        local Weld = Instance.new("Weld");
        Weld.Part0 = v301;
        Weld.Part1 = Victim.Head;
        Weld.Parent = v301;

        for _, descendant in pairs(v301:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant:SetAttribute("EmitDuration", descendant:GetAttribute("EmitDuration") * 2);
            end;
        end;

        PlayAttachment(v301);
        task.wait(0.4);

        if not (Bind and Bind.Parent) then
            if not u289 then
                u289 = true;
                u288._maid:doCleaning();
            end;

            return;
        end;

        local v302 = u288._maid:give(script_vfx.PrePunchN1:Clone());
        v302.Parent = u286;

        for _, child in pairs(v302:GetChildren()) do
            child:PivotTo(HumanoidRootPart.CFrame * child:GetAttribute("Offset"):Inverse());
        end;

        shared.vfx.emit(v302);
    end);
    wait(10);

    if not u289 then
        u289 = true;
        u288._maid:doCleaning();
    end;
end;

function u1.ExploEvent(p303) -- Line: 2891
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), TweenService (copy), script_vfx (copy), VFXCoreEmitter (copy), QuickFX (copy), PlayAttachment (copy), RunService (copy), ApplyCachedScale (copy), BuildScaleCache (copy), Random_new_ret (copy), RaiseZIndex (copy), u1 (copy)
    local Data = p303.Data;
    local Char = Data.Char;
    local v304 = game.Workspace.Thrown:FindFirstChild("EFPNUCLEAR_" .. Char.Name);

    if v304 then
        v304:FindFirstChild("SlowEmitter"):SetAttribute("explo", true);
        v304:Destroy();
    end;

    local u305 = getCharEFP(Char);
    local Bind = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local CamVal = Char:FindFirstChild("CamVal");

    if CamVal then
        local _ = CamVal.Value;
    end;

    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u306 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u307 = setmetatable({}, u2);
    u307._maid = Maid.new();
    local u308 = false;

    local function _() -- Line: 2932
        -- upvalues: u308 (ref), u307 (copy)
        if not u308 then
            u308 = true;
            u307._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2939
        -- upvalues: u308 (ref), u307 (copy)
        if not u308 then
            u308 = true;
            u307._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2944, Name: ExploEvent
        -- upvalues: u307 (copy), TweenService (ref), HumanoidRootPart (copy), script_vfx (ref), u305 (ref), VFXCoreEmitter (ref), u306 (copy), QuickFX (ref), PlayAttachment (ref), Bind (copy), u308 (ref), Char (copy), getCharEFP (ref), RunService (ref), ApplyCachedScale (ref), BuildScaleCache (ref), Random_new_ret (ref), Victim (copy), RaiseZIndex (ref), u1 (ref), Data (ref)
        task.wait(0.1);
        local u309 = u307._maid:give(Instance.new("NumberValue"));
        u309.Value = 1;
        task.delay(0.5, function() -- Line: 2952
            -- upvalues: TweenService (ref), u309 (copy)
            TweenService:Create(u309, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Value = 4
            }):Play();
        end);
        task.delay(0.5, function() -- Line: 2956
            -- upvalues: TweenService (ref), u309 (copy)
            TweenService:Create(u309, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 7
            }):Play();
        end);
        local Spheres = require(script.Effectv2b):Attack(HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0), 7, nil, u309):FindFirstChild("Spheres");

        if Spheres then
            u307._maid:giveTask(u309.Changed:Connect(function() -- Line: 2966
                -- upvalues: Spheres (copy), u309 (copy)
                for _, child in pairs(Spheres:GetChildren()) do
                    if child:IsA("Model") then
                        local Attribute = child:GetAttribute("MyScale");

                        if not Attribute then
                            Attribute = child:GetScale();
                            child:SetAttribute("MyScale", Attribute);
                        end;

                        child:ScaleTo(Attribute * u309.Value * 0.5);
                    end;
                end;
            end));

            for _, child in pairs(Spheres:GetChildren()) do
                if child.Name ~= "outer" then
                    local _ = child.Name == "lower";
                end;
            end;
        end;

        local v310 = script_vfx.GlassEmitter:Clone();
        v310.Parent = u305;
        game.Debris:AddItem(v310, 6);
        local v311 = VFXCoreEmitter.new(v310);
        v311:SetAnchor(HumanoidRootPart.CFrame * CFrame.new(0.6, -0.9, -5));
        v311:Play();
        v311:SetTime(18.083333333333332);

        if u306 then
            local v312 = u307._maid:give(Instance.new("ColorCorrectionEffect"));
            v312.Parent = game.Lighting;
            v311:AssignExternal("ColorCorrection", v312);
        end;

        task.wait(0.95);
        local v313 = u307._maid:give(script_vfx.BigPunch:Clone());

        for _, child in pairs(v313:GetChildren()) do
            child:PivotTo(HumanoidRootPart.CFrame * child:GetAttribute("Offset"):Inverse());
        end;

        shared.vfx.emit(v313);
        require(game.ReplicatedStorage.Resources.CosmicUtils.Part_Icles);
        local v314 = u307._maid:give(script_vfx.BigPunchF:Clone());

        for _, child in pairs(v314:GetChildren()) do
            child:PivotTo(HumanoidRootPart.CFrame * child:GetAttribute("Offset"):Inverse());
        end;

        PlayAttachment((QuickFX({
            FX = script_vfx.RingEmit,
            Maid = u307._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
        })));
        local LocalPlayer = game.Players.LocalPlayer;
        local _ = LocalPlayer:GetAttribute("S_FastMode") == true;
        local _ = LocalPlayer:GetAttribute("S_PotatoMode") == true;
        (function() -- Line: 3041, Name: NewSpheres
            -- upvalues: Bind (ref), u308 (ref), u307 (ref), Char (ref), u305 (ref), getCharEFP (ref), script_vfx (ref), HumanoidRootPart (ref), RunService (ref), TweenService (ref), ApplyCachedScale (ref), BuildScaleCache (ref), Random_new_ret (ref), Victim (ref), QuickFX (ref), RaiseZIndex (ref)
            task.wait(0.1);

            if not (Bind and Bind.Parent) then
                if not u308 then
                    u308 = true;
                    u307._maid:doCleaning();
                end;

                return;
            end;

            local v315 = game.Workspace.Thrown:FindFirstChild("EFPNUCLEAR_" .. Char.Name);

            if v315 then
                v315:Destroy();
            end;

            u305 = getCharEFP(Char);
            local v316 = u307._maid:give(script_vfx.Presets:Clone());
            v316:PivotTo(HumanoidRootPart.CFrame * v316:GetAttribute("Offset"):Inverse() * CFrame.new(0, -30, 0));
            v316:ScaleTo(0.5);
            local u317 = {};
            local u318 = {};

            for _, descendant in pairs(v316:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Name ~= "Balls" then
                    descendant.Rate = descendant.Rate * 0.1;

                    if descendant.Name == "31" and descendant.Parent.Name == "Emit" then
                        descendant.Lifetime = NumberRange.new(0.3, 0.3);
                        descendant.Rate = 10;
                    end;
                end;
            end;

            v316.Parent = u305;
            game.Debris:AddItem(v316, 4);
            local v319 = u307._maid:give(script_vfx.Presets2:Clone());
            v319:ScaleTo(0.5);
            v319:PivotTo(HumanoidRootPart.CFrame * v316:GetAttribute("Offset"):Inverse() * CFrame.new(0, -30, 0) * CFrame.Angles(0, 0, 0));

            for _, descendant in pairs(v319:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Name ~= "Balls" then
                    descendant.Rate = descendant.Rate * 0.1;

                    if descendant.Name == "31" and descendant.Parent.Name == "Emit" then
                        descendant.Lifetime = NumberRange.new(0.3, 0.3);
                        descendant.Rate = 10;
                    end;
                end;
            end;

            v319.Parent = u305;
            game.Debris:AddItem(v319, 4);
            local u320 = {};
            u307._maid:giveTask(RunService.Heartbeat:Connect(function() -- Line: 3125
                -- upvalues: u320 (copy), TweenService (ref), ApplyCachedScale (ref)
                local v321 = tick();

                for i, v in pairs(u320) do
                    if i.Parent then
                        local math_clamp_ret = math.clamp((v321 - v.startTime) / v.duration, 0, 1);
                        local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
                        ApplyCachedScale(v.cache, v.startScale + (v.targetScale - v.startScale) * Value, i:GetPivot());

                        if math_clamp_ret >= 1 then
                            u320[i] = nil;
                        end;
                    else
                        u320[i] = nil;
                    end;
                end;
            end));

            local function Sort(p322) -- Line: 3144
                -- upvalues: BuildScaleCache (ref), ApplyCachedScale (ref), Random_new_ret (ref), u320 (copy), Char (ref), Victim (ref), u317 (copy), TweenService (ref), u318 (copy)
                local u323 = 0;

                for _, child in pairs(p322:GetChildren()) do
                    local u324 = BuildScaleCache(child);
                    ApplyCachedScale(u324, 0.01, child:GetPivot());
                    local u325 = tonumber(child.Name);
                    task.delay(u325 * 0.12, function() -- Line: 3158
                        -- upvalues: child (copy), u323 (ref), Random_new_ret (ref), u320 (ref), u324 (copy), Char (ref), Victim (ref), u325 (copy), u317 (ref), TweenService (ref), u318 (ref)
                        if not child.Parent then
                            return;
                        end;

                        u323 = u323 + 1;
                        local v326 = Random_new_ret:NextNumber(0.5, 1);
                        u320[child] = {
                            startScale = 0.01,
                            targetScale = 1,
                            cache = u324,
                            startTime = tick(),
                            duration = v326
                        };

                        if Char ~= game.Players.LocalPlayer.Character and (Victim ~= game.Players.LocalPlayer.Character and (shared.OnScreen(Char.PrimaryPart.Position) and ((game.Players.LocalPlayer.Character.PrimaryPart.Position - Char.PrimaryPart.Position).Magnitude <= 200 and u325 < 7))) then
                            shared.repfire({
                                Effect = "Camshake",
                                Intensity = 10,
                                Last = u325 == 6 and 1 or false
                            });
                        end;

                        for _, child2 in pairs(child.Main:GetChildren()) do
                            if child2.Name == "Main" then
                                table.insert(u317, child2);
                                local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(0.4, 1), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 5);
                                local v327 = {};
                                local CFrame2 = child2.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local v328 = Random_new_ret:NextNumber(30, 40);
                                v327.CFrame = CFrame2 * CFrame_Angles(0, 3.141592653589793, (math.rad(v328)));
                                TweenService:Create(child2, TweenInfo_new_ret, v327):Play();
                            end;
                        end;

                        u318[child] = {};
                    end);
                end;
            end;

            Sort(v316);
            Sort(v319);
            task.delay(1.5, function() -- Line: 3198
                -- upvalues: u318 (copy), u320 (copy)
                for i, _ in pairs(u318) do
                    u320[i] = nil;
                    i:Destroy();
                end;
            end);
            local v329 = QuickFX({
                FX = script_vfx.ExploFx,
                Maid = u307._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0)
            });
            v329.ok:ScaleTo(1);
            v329.ok:PivotTo(v329.ok:GetPivot() * CFrame.new(0, 10, 0));
            RaiseZIndex({
                Count = -150,
                FX = v329.ExploFx
            });

            for _, descendant in pairs(v329.ok:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Rate = descendant.Rate * 4;
                    local Lifetime = descendant.Lifetime;
                    descendant.Lifetime = NumberRange.new(Lifetime.Min / 4, Lifetime.Max / 4);
                end;
            end;

            task.spawn(function() -- Line: 3224
                -- upvalues: RunService (ref), u317 (copy), u307 (ref)
                local u330 = 0;
                local u331 = nil;
                u331 = RunService.Heartbeat:Connect(function(p332) -- Line: 3230
                    -- upvalues: u330 (ref), u331 (ref), u317 (ref)
                    u330 = u330 + p332;

                    if u330 >= 4 then
                        u331:Disconnect();

                        return;
                    end;

                    local CFrame_Angles_ret = CFrame.Angles(0, 10.471975511965978 * p332, 5.235987755982989 * p332);

                    for i = 1, #u317 do
                        local v333 = u317[i];
                        local v334;

                        if v333.Parent then
                            v333.CFrame = v333.CFrame * CFrame_Angles_ret;
                            v334 = i;
                        else
                            v334 = i;
                        end;
                    end;
                end);
                u307._maid:giveTask(function() -- Line: 3246
                    -- upvalues: u331 (ref)
                    if u331.Connected then
                        u331:Disconnect();
                    end;
                end);
            end);
        end)();
        task.wait(0.7);
        u1.CamEvent({
            Data = Data
        });
    end);
    wait(10);

    if not u308 then
        u308 = true;
        u307._maid:doCleaning();
    end;
end;

function u1.CamEvent(p335) -- Line: 3271
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), TweenService (copy), PlayTween (copy), Crater (copy), PlayAttachment (copy), Random_new_ret (copy), ZLib (copy), Camera (copy), RunService (copy)
    local Data = p335.Data;
    local Char = Data.Char;
    local u336 = getCharEFP(Char);
    local _ = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local CamVal = Char:FindFirstChild("CamVal");

    if CamVal then
        local _ = CamVal.Value;
    end;

    local Victim = Data.Victim;

    if Victim then
        local _ = Victim.HumanoidRootPart;
    end;

    local u337 = setmetatable({}, u2);
    u337._maid = Maid.new();
    local u338 = false;

    local function _() -- Line: 3302
        -- upvalues: u338 (ref), u337 (copy)
        if not u338 then
            u338 = true;
            u337._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 3309
        -- upvalues: u338 (ref), u337 (copy)
        if not u338 then
            u338 = true;
            u337._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 3314, Name: CamEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u337 (copy), HumanoidRootPart (copy), TweenService (ref), PlayTween (ref), Crater (ref), PlayAttachment (ref), Random_new_ret (ref), u336 (copy), ZLib (ref), Camera (ref), RunService (ref)
        local function Beams() -- Line: 3316
            -- upvalues: QuickFX (ref), script_vfx (ref), u337 (ref), HumanoidRootPart (ref), TweenService (ref), PlayTween (ref)
            local u339 = QuickFX({
                FX = script_vfx.Nice,
                Maid = u337._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.Nice:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(u339:GetDescendants()) do
                if descendant:IsA("Beam") then
                    local TextureSpeed = descendant.TextureSpeed;
                    descendant.TextureSpeed = descendant.TextureSpeed * 14;
                    TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        TextureSpeed = TextureSpeed
                    }):Play();
                end;
            end;

            if u339 then
                task.delay(0.2, function() -- Line: 3329
                    -- upvalues: u339 (copy), PlayTween (ref)
                    for _, descendant in pairs(u339:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 2.5,
                                Goal = {
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                            game.Debris:AddItem(descendant, 2.5);
                        end;
                    end;
                end);
            end;
        end;

        local function RockUp() -- Line: 3342
            -- upvalues: Crater (ref), HumanoidRootPart (ref), QuickFX (ref), script_vfx (ref), u337 (ref), PlayAttachment (ref), Random_new_ret (ref), TweenService (ref)
            local v341 = Crater.FlyingRocks({
                Direction = "Up",
                Amount = 25,
                MinSize = Vector3.new(6.2999997, 6.2999997, 6.2999997),
                MaxSize = Vector3.new(14.400001, 14.400001, 14.400001),
                SpeedMin = 396,
                SpeedMax = 801,
                SpreadAngle = 43,
                Lifetime = 0,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 4,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = HumanoidRootPart.CFrame,
                Gravity = workspace.Gravity,
                Parent = workspace:FindFirstChild("Thrown"),

                done = function(p340) -- Line: 3364, Name: done
                    -- upvalues: QuickFX (ref), script_vfx (ref), u337 (ref), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = script_vfx.SmokeBoom,
                        Maid = u337._maid,
                        Anchor = p340
                    })));
                end
            });

            for _, v in pairs(v341) do
                v.Material = Enum.Material.Neon;
                v.Color = Color3.new(1, 0.701961, 0.0117647);
                local v342 = Random_new_ret:NextNumber(1, 2) * 8;
                TweenService:Create(v, TweenInfo.new(v342, Enum.EasingStyle.Sine), {
                    Color = Color3.new(0, 0, 0)
                }):Play();
                task.delay(v342, function() -- Line: 3375
                    -- upvalues: v (copy)
                    v.Material = Enum.Material.Slate;
                end);
            end;
        end;

        local function SmokeUp() -- Line: 3381
            -- upvalues: u337 (ref), HumanoidRootPart (ref), TweenService (ref), u336 (ref), ZLib (ref), script_vfx (ref)
            local v343 = u337._maid:give(Instance.new("Part"));
            v343.Transparency = 1;
            v343.Anchored = true;
            v343.CanCollide = false;
            v343.CFrame = HumanoidRootPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0);
            TweenService:Create(v343, TweenInfo.new(3, Enum.EasingStyle.Back), {
                CFrame = v343.CFrame * CFrame.new(0, -333, 0) * CFrame.Angles(0, 0, 0)
            }):Play();
            v343.Parent = u336;
            ZLib.MeshEmit:GroupEmit(script_vfx.FlyMeshes.FlyMeshes:GetChildren(), v343);
        end;

        local u344 = QuickFX({
            FX = script_vfx.FlareReal,
            Maid = u337._maid,
            Anchor = Camera.CFrame
        });
        local CFrame_new_ret = CFrame.new(0, 0, 0);
        task.spawn(function() -- Line: 3399
            -- upvalues: CFrame_new_ret (copy), Camera (ref), u344 (copy), RunService (ref)
            local Position = CFrame_new_ret.Position;
            local v345 = tick();

            while tick() - v345 < 3 do
                local Position2 = Camera.CFrame.Position;
                local Magnitude = (Position2 - Position).Magnitude;
                u344:PivotTo(CFrame.new(Position, Position2) * CFrame.new(0, 0, -Magnitude + 10));
                RunService.RenderStepped:Wait();
            end;
        end);
        PlayAttachment(u344);
        SmokeUp();
        Beams();
    end);
    wait(10);

    if not u338 then
        u338 = true;
        u337._maid:doCleaning();
    end;
end;

function u1.FlyEvent(p346) -- Line: 3427
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), TweenService (copy), PlayMesh (copy), QuickFX (copy), PlayAttachment (copy), Random_new_ret (copy)
    local Data = p346.Data;
    local Char = Data.Char;
    local u347 = getCharEFP(Char);
    local _ = Data.Bind;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u348 = setmetatable({}, u2);
    u348._maid = Maid.new();
    local u349 = false;

    local function _() -- Line: 3441
        -- upvalues: u349 (ref), u348 (copy)
        if not u349 then
            u349 = true;
            u348._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 3448
        -- upvalues: u349 (ref), u348 (copy)
        if not u349 then
            u349 = true;
            u348._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 3453, Name: FlyEvent
        -- upvalues: QuickWeld (ref), script_vfx (ref), u348 (copy), Char (copy), TweenService (ref), u347 (copy), PlayMesh (ref), QuickFX (ref), PlayAttachment (ref), Random_new_ret (ref)
        local v350 = QuickWeld({
            FX = script_vfx.FlyTrail,
            Maid = u348._maid,
            P = Char.Torso
        });
        v350:ScaleTo(2);

        for _, child in pairs(v350.Part3["1"]:GetChildren()) do
            child.Rate = child.Rate * 0.5;
        end;

        game.Debris:AddItem(v350, 1.5);
        local BillboardGui = v350.Part3.MainProjectile.BillboardGui;
        local Size = BillboardGui.Size;
        BillboardGui.Size = UDim2.new(0, 0, 0, 0);
        TweenService:Create(BillboardGui, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
            Size = Size
        }):Play();
        task.delay(0.6, function() -- Line: 3467
            -- upvalues: TweenService (ref), BillboardGui (copy)
            TweenService:Create(BillboardGui, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Size = UDim2.new(0, 0, 0, 0)
            }):Play();
        end);
        task.spawn(function() -- Line: 3473
            -- upvalues: u348 (ref), script_vfx (ref), Char (ref), u347 (ref), PlayMesh (ref), QuickFX (ref), PlayAttachment (ref), Random_new_ret (ref)
            local v351 = tick();
            local v352 = u348._maid:give(script_vfx.Track2:Clone());
            v352:PivotTo(Char.Torso.CFrame);
            v352.Parent = u347;
            local v353 = 0;
            local v354 = nil;
            local v355 = {};

            while tick() - v351 < 1.2 do
                v353 = v353 + 1;

                if v354 and v354 ~= Char.Torso.Position then
                    local CFrame_new_ret = CFrame.new(v354, Char.Torso.Position);

                    if v353 % 10 == 0 then
                        local v356 = script_vfx.Last3:Clone();
                        v356:ScaleTo(6);
                        PlayMesh({
                            T = 0.5,
                            EndT = 1,
                            Model = v356,
                            Anchor = CFrame_new_ret * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(0.45, Enum.EasingStyle.Sine)
                        });
                        local v357 = QuickFX({
                            FX = script_vfx.RingEmit2,
                            Maid = u348._maid,
                            Anchor = v356:GetPivot()
                        });
                        v357:ScaleTo(2);
                        PlayAttachment(v357);
                        table.insert(v355, v357);
                    end;

                    local _ = (v352:GetPivot().Position - CFrame_new_ret.Position).Magnitude;
                    local _, _, _ = CFrame_new_ret:ToOrientation();
                    v352:PivotTo(CFrame_new_ret * CFrame.Angles(0, -1.5707963267948966, 0) * CFrame.Angles(Random_new_ret:NextNumber(0, 4), 0, 0));
                    v352:ScaleTo(Random_new_ret:NextNumber(0.9, 1.1));
                end;

                if Char:GetPivot().Position ~= v354 then
                    v354 = Char.Torso.Position;
                end;

                task.wait(0.01);
            end;

            for _, v in pairs(v355) do
                v:Destroy();
            end;

            v352:Destroy();
        end);
    end);
    wait(10);

    if not u349 then
        u349 = true;
        u348._maid:doCleaning();
    end;
end;

function u1.DoneEvent(p358) -- Line: 3537
    -- upvalues: getCharEFP (copy), u2 (copy), Maid (copy), TweenService (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), LifeScale (copy), Able (copy), Random_new_ret (copy), PlayMesh (copy)
    local Data = p358.Data;
    local Char = Data.Char;
    getCharEFP(Char);
    local _ = Data.Bind;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u359 = setmetatable({}, u2);
    u359._maid = Maid.new();
    local u360 = false;

    local function _() -- Line: 3551
        -- upvalues: u360 (ref), u359 (copy)
        if not u360 then
            u360 = true;
            u359._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 3558
        -- upvalues: u360 (ref), u359 (copy)
        if not u360 then
            u360 = true;
            u359._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 3563, Name: DoneEvent
        -- upvalues: HumanoidRootPart (copy), u359 (copy), Char (copy), TweenService (ref), QuickFX (ref), script_vfx (ref), PlayAttachment (ref), LifeScale (ref), Able (ref), Random_new_ret (ref), PlayMesh (ref)
        local _ = HumanoidRootPart.CFrame;
        local u361 = u359._maid:give(Instance.new("Highlight"));
        u361.FillColor = Color3.new(0, 0, 0);
        u361.DepthMode = Enum.HighlightDepthMode.Occluded;
        u361.FillTransparency = 0.3;
        u361.OutlineTransparency = 1;
        u361.Parent = Char;
        task.delay(0.3, function() -- Line: 3573
            -- upvalues: TweenService (ref), u361 (copy), QuickFX (ref), script_vfx (ref), u359 (ref), HumanoidRootPart (ref), PlayAttachment (ref)
            TweenService:Create(u361, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                FillTransparency = 1
            }):Play();
            PlayAttachment((QuickFX({
                FX = script_vfx.General,
                Maid = u359._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            })));
            PlayAttachment((QuickFX({
                FX = script_vfx.justSmoke2,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                Maid = u359._maid
            })));
        end);

        for i = 1, 3 do
            local v362 = QuickFX({
                FX = script_vfx.Up,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, (i - 1) * 30 - 2, 0),
                Maid = u359._maid
            });
            v362:ScaleTo(i * 0.5 + 0.5);
            LifeScale({
                FX = v362,
                Scale = i * 0.5
            });
            PlayAttachment(v362);
            local _ = i;
        end;

        local v363 = QuickFX({
            FX = script_vfx.YesPls,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0),
            Maid = u359._maid
        });
        v363:ScaleTo(4);
        LifeScale({
            Scale = 1,
            FX = v363
        });
        local u364 = QuickFX({
            FX = script_vfx.BigAura,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0),
            Maid = u359._maid
        });
        Able({
            On = true,
            FX = u364
        });
        task.delay(0.2, function() -- Line: 3599
            -- upvalues: Able (ref), u364 (copy), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), u359 (ref)
            Able({
                On = false,
                FX = u364
            });
            QuickFX({
                FX = script_vfx.justSmoke,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0),
                Maid = u359._maid
            });
        end);
        task.spawn(function() -- Line: 3610
            -- upvalues: HumanoidRootPart (ref), QuickFX (ref), script_vfx (ref), u359 (ref), Able (ref), TweenService (ref), Random_new_ret (ref), PlayMesh (ref)
            local CFrame_new_ret = CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0);
            local u365 = QuickFX({
                FX = script_vfx.Lines,
                Maid = u359._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame_new_ret
            });
            Able({
                On = true,
                FX = u365
            });
            task.delay(0.4, function() -- Line: 3615
                -- upvalues: Able (ref), u365 (copy)
                Able({
                    On = false,
                    FX = u365
                });
            end);
            local u366 = QuickFX({
                FX = script_vfx.GroundSmoke,
                Maid = u359._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame_new_ret
            });
            Able({
                On = true,
                FX = u366
            });
            local u367 = u359._maid:give(Instance.new("NumberValue"));
            u359._maid:giveTask(u367.Changed:Connect(function() -- Line: 3623
                -- upvalues: u365 (copy), u367 (copy), u366 (copy)
                u365:ScaleTo(u367.Value);
                u366:ScaleTo(u367.Value);
            end));
            u367.Value = 3.5;
            TweenService:Create(u367, TweenInfo.new(2.3, Enum.EasingStyle.Sine), {
                Value = 1
            }):Play();
            local v368 = tick();
            local v369 = 0;

            while tick() - v368 < 0.5 do
                v369 = v369 + 1;
                u365:SetPrimaryPartCFrame(HumanoidRootPart.CFrame * CFrame_new_ret);

                if v369 % 8 == 0 then
                    local v370 = script_vfx.SlowGrad:Clone();
                    v370:ScaleTo(Random_new_ret:NextNumber(0.5, 0.6) * u367.Value);
                    local v371 = {
                        Model = v370
                    };
                    local v372 = HumanoidRootPart.CFrame * CFrame.new(0, -5, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v371.Anchor = v372 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                    v371.Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine);
                    PlayMesh(v371);

                    if tick() - v368 > 0.7 then
                        local v373 = script_vfx.Black:Clone();
                        v373:ScaleTo(Random_new_ret:NextNumber(0.2, 0.3) * u367.Value);
                        local v374 = {
                            Model = v373
                        };
                        local v375 = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        v374.Anchor = v375 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
                        v374.Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine);
                        PlayMesh(v374);
                    end;

                    local _ = tick() - v368 > 0.5;
                    local v376 = math.random(1, 2) == 1 and script_vfx.ERM:Clone() or script_vfx.ERM2:Clone();
                    v376:ScaleTo(Random_new_ret:NextNumber(0.8, 1) * u367.Value * 1.3);
                    PlayMesh({
                        EndT = 1,
                        Model = v376,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                end;

                if v369 % 16 == 0 then
                    local v377 = script_vfx.ReverseWind:Clone();
                    v377:ScaleTo(Random_new_ret:NextNumber(0.5, 0.6) * u367.Value);
                    local v378 = {
                        Model = v377
                    };
                    local v379 = HumanoidRootPart.CFrame * CFrame.new(0, 5, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v378.Anchor = v379 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                    v378.Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine);
                    PlayMesh(v378);
                end;

                task.wait();
            end;

            Able({
                On = false,
                FX = u366
            });
        end);
    end);
    wait(10);

    if not u360 then
        u360 = true;
        u359._maid:doCleaning();
    end;
end;

return u1;