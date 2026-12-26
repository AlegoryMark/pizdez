-- ModuleScript: E42_E45
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E42_E45

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local Debris = Shared.Debris;
        local legacy = Shared.legacy;

        local function u17(p2, p3, p4, p5) -- Line: 12
            -- upvalues: plr (copy)
            local Character = plr.Character;

            for _, v in ipairs(p3 or {}) do
                if v == Character then
                    return 0;
                end;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not workspace_CurrentCamera then
                return 0;
            end;

            local Position = workspace_CurrentCamera.CFrame.Position;
            local v6 = nil;
            local v7 = (1 / 0);

            for _, v in ipairs(type(p2) == "table" and p2 and p2 or { p2 }) do
                local v8;

                if type(v) == "table" then
                    v8 = v.cf;
                else
                    v8 = v;
                end;

                if typeof(v8) == "CFrame" then
                    v8 = v8.Position;
                elseif typeof(v8) == "Instance" then
                    v8 = v8:IsA("Model") and v8:GetPivot().Position or (v8:IsA("BasePart") and v8.Position or nil);
                end;

                if typeof(v8) == "Vector3" then
                    local v9;

                    if v6 then
                        local v10 = v8 - v6;
                        local v11 = v10:Dot(v10);

                        if v11 > 0 then
                            local v12 = (Position - v6):Dot(v10) / v11;
                            v9 = v6 + v10 * math.clamp(v12, 0, 1);
                        else
                            v9 = v8;
                        end;
                    else
                        v9 = v8;
                    end;

                    v7 = math.min(v7, (Position - v9).Magnitude);
                    v6 = v8;
                end;
            end;

            if v7 == (1 / 0) then
                return 0;
            end;

            local v13 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
            local v14 = math.tan(v13) / 0.7002075382097097;
            local v15 = v7 * math.min(1, v14);
            local v16 = v15 > 1500 and 2 or (v15 > 350 and 1 or 0);

            if p4 and v16 > 0 then
                for _, v in ipairs(p5 or { "FlyingRocks", "Crater", "Split Rocks", "RockTrail", "Object" }) do
                    p4:Cancel(v);
                end;
            end;

            return v16;
        end;

        local v139 = {
            ArsenalWheel = function(p18, p19, p20, p21) -- Line: 62, Name: ArsenalWheel
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Resources.Zombie.ArsenalWheel).Handle(p18);

                return CONTINUE;
            end,

            DoomShoot = function(p22, p23, p24, p25) -- Line: 69, Name: DoomShoot
                -- upvalues: u17 (copy), CONTINUE (copy)
                local Char = p22.Char;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                local v26 = { p22.Anchor, p22.Anchor * CFrame.new(0, 0, -500) };

                if u17(v26, { Char }) <= 1 then
                    local v27 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills["Deagle Longer Range"], {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        origin = p22.Anchor,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                    v27:Scale(p22.VfxScale or p22.Scale * 0.8);
                    v27:SetTime(0.62);
                    u17(v26, { Char }, v27);

                    return CONTINUE;
                end;
            end,

            DoomShootBig = function(p28, p29, p30, p31) -- Line: 101, Name: DoomShootBig
                -- upvalues: u17 (copy), CONTINUE (copy)
                local Char = p28.Char;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                local v32 = { p28.Anchor, p28.Anchor * CFrame.new(0, 0, -500) };

                if u17(v32, { Char }) <= 1 then
                    local Assets = game.ReplicatedStorage.VFXCore.Assets;
                    local v33 = false;

                    for _, child in ipairs(Assets:GetChildren()) do
                        if child.Name:sub(1, 23) == "DeagleCharge_CoolShoot_" then
                            if not child:GetAttribute("MeshEmittersOnly") then
                                local v34 = child:Clone();

                                for _, descendant in ipairs(v34:GetDescendants()) do
                                    if descendant:GetAttribute("VFXCoreMeshSpec") == true and descendant.Name:sub(1, 12) ~= "MeshEmitter_" then
                                        descendant:Destroy();
                                    end;
                                end;

                                v34:SetAttribute("MeshEmittersOnly", true);
                                child.Parent = nil;
                                v34.Parent = Assets;
                            end;

                            v33 = true;
                        end;
                    end;

                    local v35 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills["Deagle Charge"], {
                        branch = "Branch 1",
                        speed = 1,
                        emitScale = 0.65,
                        whitelistOverride = true,
                        origin = p28.Anchor,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });

                    for _, v in ipairs({ "Shoot2NoParticle", "Away", "Split Rocks" }) do
                        v35:Cancel(v);
                    end;

                    if not v33 then
                        v35:Cancel("CoolShoot");
                    end;

                    v35:Scale(p28.VfxScale or p28.Scale * 0.5);
                    v35:SetTime(0.65);
                    u17(v32, { Char }, v35);

                    return CONTINUE;
                end;
            end,

            DoomShootCC = function(p36, p37, p38, p39) -- Line: 157, Name: DoomShootCC
                -- upvalues: CONTINUE (copy)
                local Character = game.Players.LocalPlayer.Character;
                local v40 = Character and Character.PrimaryPart or workspace.CurrentCamera.CFrame;
                local lightingmanager = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.BulletsOfDoom.lightingmanager);
                local v41 = p36.Sustain or 0.2 * p36.Scale;
                local v42 = p36.Fade or 0.4;
                local DoomCC = lightingmanager.DoomCC;

                if DoomCC and os.clock() - DoomCC.StartTime < DoomCC.Lighting.Sustain + DoomCC.Lighting.FadeOut then
                    local Lighting = DoomCC.Lighting;
                    local Sustain = DoomCC.Lighting.Sustain;
                    local v43 = os.clock() - DoomCC.StartTime + v41;
                    Lighting.Sustain = math.max(Sustain, v43);
                    DoomCC.Lighting.FadeOut = math.max(DoomCC.Lighting.FadeOut, v42);
                else
                    lightingmanager.DoomCC = lightingmanager.Trigger({
                        FadeInTime = 0,
                        MaxDistance = 150,
                        RequiresLineOfSight = true,
                        LookSensitivity = 0.6,
                        Source = v40,
                        SustainTime = v41,
                        FadeOutTime = v42,
                        Instances = {
                            {
                                Class = "BloomEffect",
                                Properties = {
                                    Threshold = 0.8,
                                    Intensity = 0.6 * p36.Scale,
                                    Size = 10.5 * p36.Scale
                                }
                            },
                            {
                                Class = "ColorCorrectionEffect",
                                Properties = {
                                    Contrast = 0.45,
                                    Saturation = -0.15
                                }
                            }
                        }
                    });
                    lightingmanager.Trigger({
                        FadeInTime = 0,
                        SustainTime = 0,
                        FadeOutTime = 0.01,
                        MaxDistance = 150,
                        RequiresLineOfSight = true,
                        LookSensitivity = 0.6,
                        Source = v40,
                        Instances = {
                            {
                                Class = "BloomEffect",
                                Properties = {
                                    Intensity = 0.6,
                                    Size = 10.5,
                                    Threshold = 0.8
                                }
                            },
                            {
                                Class = "ColorCorrectionEffect",
                                Properties = {
                                    TintColor = Color3.new(1, 0.77, 0.7)
                                }
                            }
                        }
                    });
                end;

                if p36.Rumble then
                    lightingmanager.Trigger({
                        MaxDistance = 1000,
                        Source = v40,
                        ShakeSettings = {
                            FadeInTime = 0,
                            SustainTime = 0.6,
                            FadeOutTime = 1.6,
                            Intensity = p36.Rumble
                        }
                    });
                end;

                return CONTINUE;
            end,

            Sniper3rd = function(u44, p45, p46, p47) -- Line: 238, Name: Sniper3rd
                -- upvalues: Debris (copy), CONTINUE (copy), plr (copy), Shared (copy), legacy (copy), ts (copy)
                if u44.Slip then
                    task.delay(u44.Wait, function() -- Line: 240
                        -- upvalues: u44 (copy), Debris (ref)
                        local From = u44.From;
                        local To = u44.To;
                        local Rotation = CFrame.lookAt(From, To).Rotation;
                        local u48 = game.ReplicatedStorage.Resources.Zombie.SniperShell.real:Clone();
                        u48.Name = "SniperSlowBullet";
                        u48.Size = u48.Size * 5;
                        u48.Anchored = true;
                        u48.CanCollide = false;
                        u48.CanQuery = false;
                        u48.CanTouch = false;
                        u48.CastShadow = false;
                        u48.CFrame = Rotation + From;
                        local Attachment = Instance.new("Attachment");
                        local Attachment2 = Instance.new("Attachment");
                        Attachment.Position = Vector3.new(u48.Size.X / 2, 0, 0);
                        Attachment2.Position = Vector3.new(-u48.Size.X / 2, 0, 0);
                        Attachment.Parent = u48;
                        Attachment2.Parent = u48;
                        local Trail = Instance.new("Trail");
                        Trail.Attachment0 = Attachment;
                        Trail.Attachment1 = Attachment2;
                        Trail.Color = ColorSequence.new(Color3.fromRGB(255, 165, 85));
                        Trail.LightEmission = 1;
                        Trail.FaceCamera = true;
                        Trail.Lifetime = 0.35;
                        Trail.MinLength = 0;
                        Trail.Transparency = NumberSequence.new(0.2, 1);
                        Trail.WidthScale = NumberSequence.new(1, 0.25);
                        Trail.Parent = u48;
                        u48.Parent = workspace.Thrown;
                        Debris:AddItem(u48, u44.Time + 1);
                        local os_clock_ret = os.clock();
                        local u49 = nil;
                        u49 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 273
                            -- upvalues: os_clock_ret (copy), u44 (ref), u48 (copy), u49 (ref), Rotation (copy), From (copy), To (copy)
                            local v50 = (os.clock() - os_clock_ret) / u44.Time;

                            if v50 < 1 and u48.Parent then
                                u48.CFrame = Rotation + From:Lerp(To, v50);

                                return;
                            end;

                            u49:Disconnect();
                            u48:Destroy();
                        end);
                    end);

                    return CONTINUE;
                end;

                local Char = u44.Char;

                if Char and not u44.From then
                    require(game.ReplicatedStorage.Resources.Zombie.SniperScope).playShotSfx(Char, u44.Killed == true);
                end;

                local v51 = not u44.Slid and game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("Sniper 3rd");
                local u52 = nil;
                local v53 = false;
                local v54;

                if Char then
                    if typeof(u44.From) == "Vector3" and typeof(u44.To) == "Vector3" then
                        v54 = CFrame.lookAt(u44.To, u44.From).Rotation + u44.From;
                    else
                        v54 = false;
                    end;
                else
                    v54 = Char;
                end;

                local v55;

                if (u44.Reflected or v54) and (Char and Char:FindFirstChild("HumanoidRootPart")) then
                    v55 = Instance.new("Model");
                    v55.Name = "SniperShotPose";

                    local function _(p56, p57) -- Line: 298
                        local Part = Instance.new("Part");
                        Part.Name = p56.Name;
                        Part.Size = p56.Size;
                        Part.CFrame = p56.CFrame;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = false;
                        Part.Transparency = 1;
                        Part.Parent = p57;

                        return Part;
                    end;

                    local HumanoidRootPart = Char.HumanoidRootPart;
                    local Part = Instance.new("Part");
                    Part.Name = HumanoidRootPart.Name;
                    Part.Size = HumanoidRootPart.Size;
                    Part.CFrame = HumanoidRootPart.CFrame;
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.Transparency = 1;
                    Part.Parent = v55;
                    v55.PrimaryPart = Part;

                    for _, v in ipairs({ "Torso", "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                        local v58 = Char:FindFirstChild(v);

                        if v58 and v58:IsA("BasePart") then
                            local Part2 = Instance.new("Part");
                            Part2.Name = v58.Name;
                            Part2.Size = v58.Size;
                            Part2.CFrame = v58.CFrame;
                            Part2.Anchored = true;
                            Part2.CanCollide = false;
                            Part2.CanQuery = false;
                            Part2.CanTouch = false;
                            Part2.CastShadow = false;
                            Part2.Transparency = 1;
                            Part2.Parent = v55;
                        end;
                    end;

                    local Sniper = Char:FindFirstChild("Sniper");

                    if Sniper then
                        Sniper = Sniper:FindFirstChild("Body");
                    end;

                    if v54 then
                        local Unit = (v54.ZVector * Vector3.new(1, 0, 1)).Unit;
                        v55.PrimaryPart.CFrame = CFrame.lookAlong(u44.From * Vector3.new(1, 0, 1) + Vector3.new(0, Char.HumanoidRootPart.Position.Y, 0) - Unit, Unit);
                        local Model = Instance.new("Model");
                        Model.Name = "Sniper";
                        Model.Parent = v55;
                        local v59 = {
                            Name = "Body",
                            Size = Vector3.new(1, 1, 1),
                            CFrame = v54 * CFrame.new(0, -0.32, -3.3)
                        };
                        local Part2 = Instance.new("Part");
                        Part2.Name = v59.Name;
                        Part2.Size = v59.Size;
                        Part2.CFrame = v59.CFrame;
                        Part2.Anchored = true;
                        Part2.CanCollide = false;
                        Part2.CanQuery = false;
                        Part2.CanTouch = false;
                        Part2.CastShadow = false;
                        Part2.Transparency = 1;
                        Part2.Parent = Model;
                        local v60 = {
                            Name = "Muzzle",
                            Size = Vector3.new(0.5638, 0.5638, 0.5638),
                            CFrame = v54 * CFrame.new(0, 0, -0.28)
                        };
                        local Part3 = Instance.new("Part");
                        Part3.Name = v60.Name;
                        Part3.Size = v60.Size;
                        Part3.CFrame = v60.CFrame;
                        Part3.Anchored = true;
                        Part3.CanCollide = false;
                        Part3.CanQuery = false;
                        Part3.CanTouch = false;
                        Part3.CastShadow = false;
                        Part3.Transparency = 1;
                        Part3.Parent = Part2;
                        Part3:SetAttribute("HotTransparency", 1);
                    elseif Sniper and Sniper:IsA("BasePart") then
                        local Model = Instance.new("Model");
                        Model.Name = "Sniper";
                        Model.Parent = v55;
                        local Part2 = Instance.new("Part");
                        Part2.Name = Sniper.Name;
                        Part2.Size = Sniper.Size;
                        Part2.CFrame = Sniper.CFrame;
                        Part2.Anchored = true;
                        Part2.CanCollide = false;
                        Part2.CanQuery = false;
                        Part2.CanTouch = false;
                        Part2.CastShadow = false;
                        Part2.Transparency = 1;
                        Part2.Parent = Model;
                        local Muzzle = Sniper:FindFirstChild("Muzzle");

                        if Muzzle and Muzzle:IsA("BasePart") then
                            local Part3 = Instance.new("Part");
                            Part3.Name = Muzzle.Name;
                            Part3.Size = Muzzle.Size;
                            Part3.CFrame = Muzzle.CFrame;
                            Part3.Anchored = true;
                            Part3.CanCollide = false;
                            Part3.CanQuery = false;
                            Part3.CanTouch = false;
                            Part3.CastShadow = false;
                            Part3.Transparency = 1;
                            Part3.Parent = Part2;
                        end;
                    end;

                    v55.Parent = workspace.Thrown;
                    Debris:AddItem(v55, 8);
                else
                    v55 = Char;
                end;

                if Char and (Char.Parent and v51) then
                    u52 = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer).play(v51, {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        liveBullet = true,
                        character = v55,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                end;

                local function _(u61) -- Line: 355
                    -- upvalues: u52 (ref)
                    if u52 then
                        pcall(function() -- Line: 357
                            -- upvalues: u52 (ref), u61 (copy)
                            u52:SetBullet(u61);
                        end);
                    end;
                end;

                local function v63() -- Line: 362
                    -- upvalues: Char (copy)
                    local v62 = Char and Char:FindFirstChild("RecentDropSniper");

                    if v62 then
                        v62 = v62.Value;
                    end;

                    if v62 then
                        v62 = v62:FindFirstChild("Body");
                    end;

                    if v62 then
                        v62 = v62:FindFirstChild("Muzzle");
                    end;

                    return v62;
                end;

                local function v80(u64, u65, u66) -- Line: 368
                    if not (u64 and u64:IsA("BasePart")) then
                        return;
                    end;

                    local u67 = u64:GetAttribute("HotTransparency") or 0;
                    local Attribute = u64:GetAttribute("HotColor");
                    local v68 = u64:FindFirstChildOfClass("SurfaceAppearance");
                    local u69 = u64:GetAttribute("HotEmissive") or (v68 and v68.EmissiveStrength or 0);
                    local Color3_fromRGB_ret = Color3.fromRGB(90, 12, 4);
                    local u70 = (u64:GetAttribute("GlowToken") or 0) + 1;
                    u64:SetAttribute("GlowToken", u70);
                    local u71 = u64:Clone();

                    if not u71 then
                        return;
                    end;

                    for _, child in ipairs(u71:GetChildren()) do
                        if not child:IsA("SurfaceAppearance") then
                            child:Destroy();
                        end;
                    end;

                    u71.Name = "SniperMuzzleGlow";
                    u71.Anchored = true;
                    u71.CanCollide = false;
                    u71.CanQuery = false;
                    u71.CanTouch = false;
                    u71.CastShadow = false;
                    u71.Transparency = u67;
                    u71.CFrame = u64.CFrame;
                    u71.Parent = u65 and workspace.CurrentCamera or workspace.Thrown;
                    local u72 = u71:FindFirstChildOfClass("SurfaceAppearance");
                    local os_clock_ret = os.clock();
                    local u73 = nil;

                    local function _() -- Line: 400
                        -- upvalues: u73 (ref), u71 (copy)
                        u73:Disconnect();
                        u71:Destroy();
                    end;

                    u73 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 404
                        -- upvalues: u64 (ref), u66 (copy), u73 (ref), u71 (copy), u70 (copy), os_clock_ret (copy), u67 (copy), u72 (copy), u69 (copy), Attribute (copy), Color3_fromRGB_ret (copy), u65 (copy)
                        if not u64.Parent then
                            local v74 = u66 and u66();

                            if not (v74 and (v74:IsA("BasePart") and v74.Parent)) then
                                u73:Disconnect();
                                u71:Destroy();

                                return;
                            end;

                            u64 = v74;
                            u64:SetAttribute("GlowToken", u70);
                        end;

                        if u64:GetAttribute("GlowToken") ~= u70 then
                            u73:Disconnect();
                            u71:Destroy();

                            return;
                        end;

                        local v75 = os.clock() - os_clock_ret;
                        local v76 = 1 - math.clamp(v75 / 0.25, 0, 1);
                        local u77 = v76 * v76;
                        local math_clamp_ret = math.clamp((v75 - 0.2) / 2, 0, 1);
                        local u78 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
                        local math_clamp_ret2 = math.clamp((v75 - 1) / 1.4, 0, 1);
                        u71.CFrame = u64.CFrame;
                        u71.Transparency = u67 + (1 - u67) * math_clamp_ret2 * math_clamp_ret2;

                        if u72 then
                            pcall(function() -- Line: 427
                                -- upvalues: u72 (ref), u69 (ref), u78 (ref), u77 (ref), Attribute (ref), Color3_fromRGB_ret (ref)
                                u72.EmissiveStrength = u69 * (1 - u78 * 0.9) * (u77 * 1.2 + 1);

                                if Attribute then
                                    u72.Color = Attribute:Lerp(Color3_fromRGB_ret, u78):Lerp(Color3.fromRGB(255, 205, 130), u77 * 0.6);
                                end;
                            end);
                        end;

                        local v79 = u65 or u64;
                        u71.LocalTransparencyModifier = v79.Parent and v79.LocalTransparencyModifier or 1;

                        if v75 >= 2.4 then
                            u73:Disconnect();
                            u71:Destroy();
                        end;
                    end);
                end;

                local v81 = v54 and v55:FindFirstChild("Sniper");

                if not v81 then
                    if Char then
                        v81 = Char:FindFirstChild("Sniper");
                    else
                        v81 = Char;
                    end;
                end;

                local v82 = v81 and v81:FindFirstChild("Body") and v81.Body:FindFirstChild("Muzzle");
                v80(v82, nil, v63);
                local v83 = not u44.Slid;

                if v83 then
                    if Char == plr.Character then
                        v83 = workspace.CurrentCamera:FindFirstChild("SniperViewmodel");
                    else
                        v83 = false;
                    end;
                end;

                local u84 = v83 and v83:FindFirstChild("Sniper") and v83.Sniper:FindFirstChild("Body");
                local v85;

                if u84 then
                    v85 = u84:FindFirstChild("Muzzle");
                else
                    v85 = u84;
                end;

                v80(v85, u84);
                local GunSmoke = require(game.ReplicatedStorage.Resources.Zombie.GunSmoke);
                local v86;

                if v55 == Char then
                    v86 = false;
                else
                    v86 = v55:FindFirstChild("Sniper");
                end;

                local v87 = v86 and v86:FindFirstChild("Body") and v86.Body:FindFirstChild("Muzzle");

                if not u44.Slid then
                    local puff = GunSmoke.puff;

                    if not v87 then
                        v87 = v81 and v81:FindFirstChild("Body") and v81.Body:FindFirstChild("Muzzle");
                    end;

                    puff(v87, {
                        hidden = function() -- Line: 451, Name: hidden
                            -- upvalues: Char (copy), plr (ref)
                            local v88;

                            if Char == plr.Character then
                                v88 = workspace.CurrentCamera:FindFirstChild("SniperViewmodel") ~= nil;
                            else
                                v88 = false;
                            end;

                            return v88;
                        end,

                        retarget = v63
                    });
                end;

                if u84 then
                    GunSmoke.puff(u84:FindFirstChild("Muzzle"), {
                        frame = function() -- Line: 459, Name: frame
                            return workspace.CurrentCamera.CFrame;
                        end,

                        hidden = function() -- Line: 462, Name: hidden
                            -- upvalues: u84 (copy)
                            return u84.LocalTransparencyModifier >= 1;
                        end
                    });
                end;

                local To = u44.To;
                local v89 = u84 and u84:FindFirstChild("Muzzle") or v81 and v81:FindFirstChild("Body") and v81.Body:FindFirstChild("Muzzle");

                if typeof(To) == "Vector3" and (v89 and v89:IsA("BasePart")) then
                    local u90 = v89.Position + v89.CFrame.ZVector * v89.Size.Z / 2;
                    local math_min_ret = math.min((To - u90).Magnitude, 2048);

                    if math_min_ret > 1 then
                        local Unit = (To - u90).Unit;
                        local u91 = 0.3 * v89.Size.Z / 0.5638;
                        local Part = Instance.new("Part");
                        Part.Name = "SniperTracer";
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = false;
                        Part.Material = Enum.Material.Neon;
                        Part.Color = Color3.fromRGB(255, 165, 85);
                        Part.Size = Vector3.new(u91 * 2.5, u91 * 2.5, math_min_ret);
                        Part.CFrame = CFrame.lookAt(u90 + Unit * math_min_ret / 2, u90 + Unit * math_min_ret);
                        Part.Parent = workspace.Thrown;
                        local math_clamp_ret = math.clamp(math_min_ret / 600 + 0.12, 0.15, 0.4);
                        local v92 = Unit:Cross(Vector3.new(0, 1, 0));
                        local u93 = v92.Magnitude > 0.001 and v92.Unit or Vector3.new(1, 0, 0);
                        local Attachment = Instance.new("Attachment");
                        local Attachment2 = Instance.new("Attachment");
                        Attachment.Parent = workspace.Terrain;
                        Attachment2.Parent = workspace.Terrain;
                        Attachment.WorldPosition = u90 + u93 * u91;
                        Attachment2.WorldPosition = u90 - u93 * u91;
                        local Trail = Instance.new("Trail");
                        Trail.Attachment0 = Attachment;
                        Trail.Attachment1 = Attachment2;
                        Trail.Color = ColorSequence.new(Part.Color);
                        Trail.LightEmission = 1;
                        Trail.FaceCamera = true;
                        Trail.Lifetime = 0.25;
                        Trail.MinLength = 0;
                        Trail.Transparency = NumberSequence.new(0, 1);
                        Trail.WidthScale = NumberSequence.new(1, 0.25);
                        Trail.Parent = Attachment;
                        Debris:AddItem(Attachment, math_clamp_ret + 0.6);
                        Debris:AddItem(Attachment2, math_clamp_ret + 0.6);
                        v53 = true;
                        local CFrame_lookAt_ret = CFrame.lookAt(u90, u90 + Unit);

                        if u52 then
                            pcall(function() -- Line: 357
                                -- upvalues: u52 (ref), CFrame_lookAt_ret (copy)
                                u52:SetBullet(CFrame_lookAt_ret);
                            end);
                        end;

                        local os_clock_ret = os.clock();
                        local u94 = nil;
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local u95 = Destruction.RideKeep(u90);
                        local u96 = Destruction.RideKeep(To);
                        u94 = game:GetService("RunService").RenderStepped:Connect(function(p97) -- Line: 515
                            -- upvalues: Destruction (copy), u95 (copy), u96 (copy), Unit (copy), math_min_ret (copy), os_clock_ret (copy), math_clamp_ret (copy), Part (copy), u94 (ref), u52 (ref), u91 (copy), Attachment (copy), u93 (ref), Attachment2 (copy)
                            local v98 = Destruction.RideGet(u95);
                            local v99 = Destruction.RideGet(u96);
                            local v100 = v99 - v98;
                            local v101 = v100.Magnitude > 1 and v100.Unit or Unit;
                            local v102 = v100.Magnitude > 1 and math.min(v100.Magnitude, 2048) or math_min_ret;
                            local v103 = os.clock() - os_clock_ret;
                            local v104 = v103 / math_clamp_ret;

                            if v104 >= 1 or not Part.Parent then
                                u94:Disconnect();
                                Part:Destroy();
                                local CFrame_lookAt_ret2 = CFrame.lookAt(v99, v99 + v101);

                                if u52 then
                                    pcall(function() -- Line: 357
                                        -- upvalues: u52 (ref), CFrame_lookAt_ret2 (copy)
                                        u52:SetBullet(CFrame_lookAt_ret2);
                                    end);
                                end;

                                return;
                            end;

                            local v105 = v103 < 0.035 and u91 * 2.5 or u91 * (1 - 0.6 * v104);
                            local v106 = v102 * v104;
                            local v107 = v102 - v106;
                            Part.Size = Vector3.new(v105, v105, v107);
                            Part.CFrame = CFrame.lookAt(v98 + v101 * (v106 + v107 / 2), v98 + v101 * v102);
                            local v108 = v98 + v101 * v106;
                            Attachment.WorldPosition = v108 + u93 * v105;
                            Attachment2.WorldPosition = v108 - u93 * v105;
                            local v109 = v98 + v101 * math.min(v102, v102 * (v103 + (p97 or 0)) / math_clamp_ret);
                            local CFrame_lookAt_ret2 = CFrame.lookAt(v109, v109 + v101);

                            if u52 then
                                pcall(function() -- Line: 357
                                    -- upvalues: u52 (ref), CFrame_lookAt_ret2 (copy)
                                    u52:SetBullet(CFrame_lookAt_ret2);
                                end);
                            end;
                        end);
                        Debris:AddItem(Part, math_clamp_ret + 0.2);
                        local v110 = v81 and v81:FindFirstChild("Body") and v81.Body:FindFirstChild("Muzzle");

                        if v110 and v110:IsA("BasePart") then
                            u90 = v110.Position + v110.CFrame.ZVector * v110.Size.Z / 2 or u90;
                        end;

                        local math_min_ret2 = math.min((To - u90).Magnitude, 1600);

                        if math_min_ret2 > 6 then
                            local Unit2 = (To - u90).Unit;
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                            RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                            local u111 = 0;
                            local v112 = Unit2 * Vector3.new(1, 0, 1);
                            local u113 = (v112.Magnitude > 0.001 and v112.Unit or Unit2) * 70;
                            local u114 = 6;
                            local u115 = 0;
                            local os_clock_ret2 = os.clock();
                            local u116 = nil;
                            u116 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 554
                                -- upvalues: math_min_ret2 (copy), os_clock_ret2 (copy), u114 (ref), u90 (copy), Unit2 (copy), RaycastParams_new_ret (copy), u111 (ref), Shared (ref), u113 (copy), u115 (ref), legacy (ref), Debris (ref), ts (ref), u116 (ref)
                                local v117 = (os.clock() - os_clock_ret2) * 1200;
                                local math_min_ret3 = math.min(math_min_ret2, v117);

                                while u114 <= math_min_ret3 do
                                    local v118 = u90 + Unit2 * u114;
                                    u114 = u114 + 5;
                                    local u119 = workspace:Raycast(v118, Vector3.new(0, -9, 0), RaycastParams_new_ret);

                                    if u119 and (u119.Instance.Name == "Stadium" and not (u119.Instance:GetAttribute("FakeStadium") or (u119.Instance:GetAttribute("Broken") or u111 >= 100))) then
                                        u111 = u111 + 1;
                                        Shared.repfire({
                                            Effect = "Break Model",
                                            Silent = true,
                                            Stadium = u119.Instance,
                                            Push = u113
                                        });

                                        if u111 == 1 or u111 == 3 then
                                            local u120 = u111 == 1 and ({ "rbxassetid://12396291040", "rbxassetid://12396291342", "rbxassetid://12396291693" } or { "rbxassetid://12396291437", "rbxassetid://12396291124", "rbxassetid://12396291220", "rbxassetid://12396291503", "rbxassetid://12396291580" }) or { "rbxassetid://12396291437", "rbxassetid://12396291124", "rbxassetid://12396291220", "rbxassetid://12396291503", "rbxassetid://12396291580" };
                                            local CFrame2 = u119.Instance.CFrame;
                                            local u121 = u111 == 1 and 6 or 4;
                                            task.delay(u111 == 1 and 0 or 0.06 + math.random() * 0.08, function() -- Line: 566
                                                -- upvalues: u120 (copy), u121 (copy), CFrame2 (copy)
                                                shared.sfx({
                                                    SoundId = u120[math.random(1, #u120)],
                                                    Volume = u121,
                                                    CFrame = CFrame2,
                                                    PlaybackSpeed = 0.8 + math.random() * 0.4
                                                }):Play();
                                            end);
                                        end;
                                    end;

                                    if u119 and (u115 < 60 and math.random() < 0.7) then
                                        local Color = u119.Instance.Color;

                                        if u119.Instance:IsA("Terrain") then
                                            local success, result = pcall(function() -- Line: 579
                                                -- upvalues: u119 (copy)
                                                return workspace.Terrain:GetMaterialColor(u119.Material);
                                            end);

                                            if success then
                                                Color = result or Color;
                                            end;
                                        end;

                                        local Attachment3 = Instance.new("Attachment");
                                        Attachment3.Parent = workspace.Terrain;
                                        Attachment3.WorldPosition = u119.Position;
                                        local v122 = legacy.Smoke:Clone();
                                        v122.Enabled = false;
                                        v122.LockedToPart = false;
                                        v122.Color = ColorSequence.new(Color);
                                        v122.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 2.2) });
                                        v122.Lifetime = NumberRange.new(0.6, 1.1);
                                        v122.Speed = NumberRange.new(2, 5);
                                        v122.Parent = Attachment3;
                                        v122:Emit(1);
                                        Debris:AddItem(Attachment3, 1.5);

                                        for i = 1, math.random(1, 2) do
                                            u115 = u115 + 1;
                                            local Part2 = Instance.new("Part");
                                            Part2.Name = "SniperDebris";
                                            Part2.Size = Vector3.new(1, 1, 1) * (0.3 + math.random() * 0.5);
                                            Part2.Color = Color;
                                            Part2.Material = u119.Material;
                                            Part2.CanQuery = false;
                                            Part2.CanTouch = false;
                                            Part2.CastShadow = false;
                                            pcall(function() -- Line: 607
                                                -- upvalues: Part2 (copy)
                                                Part2.CollisionGroup = "nocol";
                                            end);
                                            Part2.CFrame = CFrame.new(u119.Position + Vector3.new(0, 0.4, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
                                            Part2.Parent = workspace.Thrown;
                                            local v123 = (math.random() - 0.5) * 16;
                                            local v124 = 25 + math.random() * 15;
                                            local v125 = (math.random() - 0.5) * 16;
                                            Part2.AssemblyLinearVelocity = Vector3.new(v123, v124, v125) + Unit2 * 8;
                                            local v126 = math.random() - 0.5;
                                            local v127 = math.random() - 0.5;
                                            local v128 = math.random() - 0.5;
                                            Part2.AssemblyAngularVelocity = Vector3.new(v126, v127, v128) * 30;
                                            task.delay(1.2 + math.random() * 0.6, function() -- Line: 614
                                                -- upvalues: Part2 (copy), ts (ref)
                                                if Part2.Parent then
                                                    ts:Create(Part2, TweenInfo.new(0.5), {
                                                        Size = Vector3.new(0, 0, 0),
                                                        Transparency = 1
                                                    }):Play();
                                                end;
                                            end);
                                            Debris:AddItem(Part2, 2.5);
                                            local _ = i;
                                        end;
                                    end;
                                end;

                                if math_min_ret2 <= math_min_ret3 and math_min_ret2 < u114 then
                                    u116:Disconnect();
                                end;
                            end);
                        end;
                    end;
                end;

                if u52 and not v53 then
                    pcall(function() -- Line: 631
                        -- upvalues: u52 (ref), Char (copy)
                        u52:BulletEnd(Char:GetPivot());
                    end);
                end;

                if Char == plr.Character and typeof(u44.Victim) == "Instance" then
                    require(game.ReplicatedStorage.Resources.Zombie.SniperImpact).play(u44.Victim);
                end;

                if Char == plr.Character and not u44.Slid then
                    local RunService = game:GetService("RunService");
                    local CFrame_identity = CFrame.identity;
                    local os_clock_ret = os.clock();
                    local v129 = u44.Killed == true;
                    local u130 = v129 and 6 + math.random() * 3 or 0;
                    local u131 = v129 and ((math.random() < 0.5 and -1 or 1) * (3 + math.random() * 3) or 0) or 0;
                    local u132 = v129 and 0.76 or 0.45;

                    local function _() -- Line: 648
                        -- upvalues: RunService (copy)
                        RunService:UnbindFromRenderStep("SniperKickUndo");
                        RunService:UnbindFromRenderStep("SniperKickApply");
                    end;

                    RunService:UnbindFromRenderStep("SniperKickUndo");
                    RunService:UnbindFromRenderStep("SniperKickApply");
                    RunService:BindToRenderStep("SniperKickUndo", Enum.RenderPriority.Camera.Value - 2, function() -- Line: 653
                        -- upvalues: CFrame_identity (ref), os_clock_ret (copy), u132 (copy), RunService (copy)
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity:Inverse();
                        CFrame_identity = CFrame.identity;

                        if u132 < os.clock() - os_clock_ret then
                            RunService:UnbindFromRenderStep("SniperKickUndo");
                            RunService:UnbindFromRenderStep("SniperKickApply");
                        end;
                    end);
                    RunService:BindToRenderStep("SniperKickApply", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 661
                        -- upvalues: os_clock_ret (copy), u132 (copy), CFrame_identity (ref), u130 (copy), u131 (copy)
                        local v133 = os.clock() - os_clock_ret;

                        if u132 < v133 then
                            return;
                        end;

                        local v134;

                        if v133 < 0.06 then
                            v134 = 1 - (1 - v133 / 0.06) ^ 2;
                        elseif v133 < 0.31 then
                            v134 = 1;
                        else
                            local math_min_ret = math.min(1, (v133 - 0.06 - 0.25) / 0.45);
                            v134 = 1 - math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                        end;

                        local v135 = v133 < 0.45 and ((1 - v133 / 0.45) ^ 2 or 0) or 0;
                        local CFrame_Angles_ret = CFrame.Angles(math.rad(u130 * v134), math.rad(u131 * v134), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v136 = v135 * (math.exp(-8 * v133) * 3 + math.sin(v133 * 55) * 1.2);
                        local math_rad_ret = math.rad(v136);
                        local v137 = v135 * math.sin(v133 * 47 + 1.3);
                        local math_rad_ret2 = math.rad(v137);
                        local v138 = v135 * 1.5 * math.sin(v133 * 39 + 0.7);
                        CFrame_identity = CFrame_Angles_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v138)));
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity;
                    end);
                end;

                return CONTINUE;
            end
        };
        local u140 = { "rbxassetid://5689401424", "rbxassetid://81667307312712", "rbxassetid://259586543", "rbxassetid://133144250278961", "rbxassetid://120041631311897" };

        function v139.SniperWhiz(u141, p142, p143, p144) -- Line: 690
            -- upvalues: Shared (copy), u140 (copy), Debris (copy), CONTINUE (copy)
            local At = u141.At;

            if typeof(At) == "Vector3" then
                local v145 = 0;

                if typeof(u141.From) == "Vector3" and typeof(u141.To) == "Vector3" then
                    local math_min_ret = math.min((u141.To - u141.From).Magnitude, 2048);

                    if math_min_ret > 1 then
                        v145 = math.clamp(math_min_ret / 600 + 0.12, 0.15, 0.4) * math.clamp((At - u141.From).Magnitude / math_min_ret, 0, 1);
                    end;
                end;

                task.delay(v145, function() -- Line: 703
                    -- upvalues: Shared (ref), u141 (copy), At (copy), u140 (ref), Debris (ref)
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = u141.Shake or 18
                    });
                    local Attachment = Instance.new("Attachment");
                    Attachment.Name = "SniperWhiz";
                    Attachment.Parent = workspace.Terrain;
                    Attachment.WorldPosition = At;
                    local Sound = Instance.new("Sound");
                    Sound.SoundId = u140[math.random(1, #u140)];
                    Sound.Volume = 1.5;
                    Sound.PlaybackSpeed = 0.95 + math.random() * 0.12;
                    Sound.RollOffMinDistance = 25;
                    Sound.RollOffMaxDistance = 420;
                    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                    Sound.Parent = Attachment;
                    Sound:Play();
                    Debris:AddItem(Attachment, 5);
                end);

                return CONTINUE;
            end;
        end;

        function v139.RankedIntro(p146, p147, p148, p149) -- Line: 725
            -- upvalues: CONTINUE (copy)
            require(game:GetService("ReplicatedStorage").Resources.RankedIntro).run(p146);

            return CONTINUE;
        end;

        function v139.ZombieArmFling(u150, p151, p152, p153) -- Line: 730
            -- upvalues: CONTINUE (copy)
            local Char = u150.Char;
            local Arms = u150.Arms;
            local u154 = u150.Delay or 0.3;
            local _ = u150.Duration or 1.45;
            local Dir = u150.Dir;

            if not Char:FindFirstChild("OngoingDecay" .. Arms) then
                local Accessory = Instance.new("Accessory");
                Accessory.Name = "OngoingDecay" .. Arms;
                Accessory.Parent = Char;
                game.Debris:AddItem(Accessory, u154 + 2.7);
                local u155 = Char:FindFirstChild(Arms);
                local u156 = {
                    done = false
                };
                local u157 = Arms == "Right Arm" and "Deagle" or "Deagle2";
                local u158 = tostring(os.clock()) .. "_" .. tostring(math.random());
                Char:SetAttribute("GunGrowToken" .. u157, u158);

                local function u161(p159) -- Line: 755
                    local v160 = 0;

                    for _, descendant in ipairs(p159:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            v160 = v160 + descendant.Size.Magnitude;
                        end;
                    end;

                    return v160;
                end;

                local function u170(u162, u163, u164) -- Line: 764
                    -- upvalues: u161 (copy)
                    if not (u162 and (u162.Parent and u163)) then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    local u165 = nil;
                    u165 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 770
                        -- upvalues: os_clock_ret (copy), u162 (copy), u165 (ref), u163 (copy), u161 (ref), u164 (copy)
                        local v166 = (os.clock() - os_clock_ret) / 0.3;
                        local math_clamp_ret = math.clamp(v166, 0, 1);

                        if not u162.Parent then
                            u165:Disconnect();

                            return;
                        end;

                        local v167 = 0.05 + 0.95 * game:GetService("TweenService"):GetValue(math_clamp_ret, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
                        pcall(u162.ScaleTo, u162, u163 * v167);

                        if math_clamp_ret >= 1 then
                            u165:Disconnect();
                            pcall(u162.ScaleTo, u162, u163);
                            local v168 = u161(u162);

                            if u164 and (v168 > 0 and math.abs(v168 / u164 - 1) > 0.05) then
                                local ScaleTo = u162.ScaleTo;
                                local v169 = u162:GetScale() * u164 / v168;
                                pcall(ScaleTo, u162, v169);
                            end;
                        end;
                    end);
                end;

                local u177 = Char.ChildAdded:Connect(function(u171) -- Line: 788
                    -- upvalues: u157 (copy), Char (copy), u158 (copy), u161 (copy), u156 (copy), u170 (copy)
                    if u171.Name ~= u157 or not u171:IsA("Model") then
                        return;
                    end;

                    if Char:GetAttribute("GunGrowToken" .. u157) ~= u158 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    local u172 = u171.DescendantAdded:Connect(function() -- Line: 796
                        -- upvalues: os_clock_ret (ref)
                        os_clock_ret = os.clock();
                    end);
                    local u173 = "GunGrowHide" .. u157 .. tostring(os.clock());

                    local function setHidden(p174) -- Line: 800
                        -- upvalues: u171 (copy)
                        for _, descendant in ipairs(u171:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.LocalTransparencyModifier = p174;
                            end;
                        end;
                    end;

                    game:GetService("RunService"):BindToRenderStep(u173, Enum.RenderPriority.Camera.Value + 2, function() -- Line: 807
                        -- upvalues: setHidden (copy)
                        setHidden(1);
                    end);
                    task.spawn(function() -- Line: 810
                        -- upvalues: u171 (copy), os_clock_ret (ref), u172 (copy), u173 (copy), u161 (ref), setHidden (copy), u156 (ref), u170 (ref)
                        local os_clock_ret2 = os.clock();

                        repeat
                            task.wait();
                        until not (u171.Parent and (not u171:FindFirstChildWhichIsA("BasePart", true) or os.clock() - os_clock_ret <= 0.08)) or os.clock() - os_clock_ret2 > 1;

                        u172:Disconnect();
                        game:GetService("RunService"):UnbindFromRenderStep(u173);

                        if not u171.Parent then
                            return;
                        end;

                        local success, result = pcall(u171.GetScale, u171);
                        local v175 = u161(u171);

                        if not success or v175 <= 0 then
                            setHidden(0);

                            return;
                        end;

                        pcall(u171.ScaleTo, u171, result * 0.05);
                        local v176 = u161(u171);
                        setHidden(0);

                        if v175 * 0.5 < v176 then
                            pcall(u171.ScaleTo, u171, result);

                            return;
                        end;

                        if u156.done then
                            u170(u171, result, v175);

                            return;
                        end;

                        u156.pending = u171;
                        u156.base = result;
                        u156.box = v175;
                    end);
                end);
                task.delay(u154 + 4, function() -- Line: 840
                    -- upvalues: u177 (copy)
                    u177:Disconnect();
                end);
                (function() -- Line: 844
                    -- upvalues: u155 (ref), Char (copy), u154 (copy), Accessory (copy), u156 (copy), u170 (copy), Dir (copy), u150 (copy)
                    if u155 then
                        local Model = Instance.new("Model");
                        game.Debris:AddItem(Model, 3.6);
                        Model.Parent = workspace.Thrown;
                        Instance.new("Humanoid").Parent = Model;
                        local v178 = Char:FindFirstChildOfClass("Shirt");

                        if v178 then
                            v178:Clone().Parent = Model;
                        end;

                        u155.Transparency = 1;
                        task.delay(u154, function() -- Line: 859
                            -- upvalues: u155 (ref), Accessory (ref), u156 (ref), u170 (ref), Char (ref)
                            local ArmRegen = game.ReplicatedStorage.Emotes.VFX.RealAssets.Bossraid:FindFirstChild("ArmRegen");

                            local function u179() -- Line: 861
                                -- upvalues: u155 (ref), Accessory (ref), u156 (ref), u170 (ref)
                                game:GetService("TweenService"):Create(u155, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
                                    Transparency = 0
                                }):Play();
                                game.Debris:AddItem(Accessory, 0.11);
                                u156.done = true;

                                if u156.pending then
                                    u170(u156.pending, u156.base, u156.box);
                                    u156.pending = nil;
                                end;
                            end;

                            if not (ArmRegen and u155.Parent) then
                                u179();

                                return;
                            end;

                            local function u181(p180) -- Line: 876
                                for _, descendant in ipairs(p180:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        descendant.CastShadow = false;
                                        descendant.CanCollide = false;
                                        descendant.CanQuery = false;
                                        descendant.CanTouch = false;
                                        descendant.Massless = true;
                                    end;
                                end;

                                local AnimationController = Instance.new("AnimationController");
                                Instance.new("Animator").Parent = AnimationController;
                                AnimationController.Parent = p180;
                            end;

                            local ArmRegenSpare = ArmRegen.Parent:FindFirstChild("ArmRegenSpare");

                            if not ArmRegenSpare then
                                ArmRegenSpare = ArmRegen:Clone();
                                u181(ArmRegenSpare);
                            end;

                            ArmRegenSpare.Name = "ArmRegen";
                            local PrimaryPart = ArmRegenSpare.PrimaryPart;
                            local v182 = nil;

                            for _, child in ipairs(ArmRegenSpare:GetChildren()) do
                                if child:IsA("Motor6D") and child.Part1 == PrimaryPart then
                                    v182 = child;
                                end;
                            end;

                            local u183 = v182 and v182.C0 * v182.C1:Inverse() or CFrame.new();

                            if v182 then
                                v182:Destroy();
                            end;

                            PrimaryPart.Anchored = true;
                            PrimaryPart.CFrame = u155.CFrame * u183;
                            ArmRegenSpare.Parent = workspace.Thrown;
                            local u184 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 910
                                -- upvalues: u155 (ref), PrimaryPart (copy), u183 (copy)
                                if u155.Parent and PrimaryPart.Parent then
                                    PrimaryPart.CFrame = u155.CFrame * u183;
                                end;
                            end);
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = "rbxassetid://105898910925478";
                            local v185 = ArmRegenSpare.AnimationController.Animator:LoadAnimation(Animation);
                            v185:Play();
                            v185:AdjustSpeed(Random.new():NextNumber(0.9, 1.2));
                            local u186 = nil;
                            local u187 = false;

                            local function v188() -- Line: 922
                                -- upvalues: u187 (ref), u186 (ref), ArmRegenSpare (ref), u184 (copy), u179 (copy)
                                if u187 then
                                    return;
                                end;

                                u187 = true;

                                if u186 then
                                    u186:Disconnect();
                                end;

                                for _, descendant in ipairs(ArmRegenSpare:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end;
                                end;

                                task.delay(0.55, function() -- Line: 935
                                    -- upvalues: u184 (ref), ArmRegenSpare (ref)
                                    u184:Disconnect();

                                    if ArmRegenSpare.Parent then
                                        ArmRegenSpare:Destroy();
                                    end;
                                end);
                                u179();
                            end;

                            u186 = v185:GetMarkerReachedSignal("done"):Connect(v188);
                            v185.Stopped:Once(v188);
                            task.delay(2.5, v188);

                            if tick() - (Char:GetAttribute("ArmRegenSfx") or 0) > 0.5 then
                                Char:SetAttribute("ArmRegenSfx", tick());
                                shared.sfx({
                                    SoundId = "rbxassetid://71793661471749",
                                    Volume = 1.35,
                                    Parent = u155,
                                    PlaybackSpeed = Random.new():NextNumber(1, 1.075)
                                }):Play();
                            end;

                            task.delay(1.5, function() -- Line: 955
                                -- upvalues: ArmRegen (copy), u181 (copy)
                                if not ArmRegen.Parent:FindFirstChild("ArmRegenSpare") then
                                    local v189 = ArmRegen:Clone();
                                    u181(v189);
                                    v189.Name = "ArmRegenSpare";
                                    v189.Parent = ArmRegen.Parent;
                                end;
                            end);
                        end);
                        local u190 = u155:Clone();
                        u190:ClearAllChildren();
                        u190.Transparency = 0;
                        u190.Parent = Model;
                        u190.CanCollide = true;
                        u190.CollisionGroup = "nocol";
                        u190.CastShadow = false;
                        u190.Anchored = false;
                        u190.CFrame = u155.CFrame;
                        local lookVector = Char.Torso.CFrame.lookVector;

                        if Dir then
                            lookVector = Dir;
                        end;

                        local math_random_ret = math.random(-15, -2);
                        local math_random_ret2 = math.random(-3, 4);
                        Vector3.new(math_random_ret, math_random_ret2, math.random(-3, 4));
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                        local v191 = lookVector * math.random(20, 30);
                        local math_random_ret3 = math.random(8, 15);
                        BodyVelocity.Velocity = v191 + Vector3.new(0, math_random_ret3, 0);
                        BodyVelocity.Parent = u190;
                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                        BodyAngularVelocity.MaxTorque = Vector3.new(40000, 40000, 40000);
                        local math_random_ret4 = math.random(-8, 8);
                        local math_random_ret5 = math.random(-8, 8);
                        BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret4, math_random_ret5, math.random(-8, 8));
                        BodyAngularVelocity.Parent = u190;
                        game.Debris:AddItem(BodyAngularVelocity, 0.15);
                        game.Debris:AddItem(BodyVelocity, 0.15);
                        local u192;

                        if u150.Model then
                            u192 = u150.Model:Clone();

                            for _, descendant in ipairs(u192:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                    descendant.CastShadow = false;
                                end;
                            end;

                            for _, descendant in ipairs(u150.Model:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    descendant.Transparency = 1;
                                end;
                            end;

                            local v193 = u192:FindFirstChild("Weapon") or u192:FindFirstChild("Weapon2");
                            local v194 = v193:GetPivot():ToObjectSpace(u155:GetPivot());
                            u192.Parent = Model;
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v193;
                            Weld.Part1 = u190;
                            Weld.C0 = v194;
                            Weld.Parent = v193;
                        else
                            u192 = nil;
                        end;

                        task.delay(3, function() -- Line: 1030
                            -- upvalues: u190 (copy), u192 (ref)
                            game:GetService("TweenService"):Create(u190, TweenInfo.new(0.5), {
                                Transparency = 1
                            }):Play();

                            if u192 then
                                u192:Destroy();
                            end;
                        end);
                    end;
                end)();

                return CONTINUE;
            end;
        end;

        function v139.Sniper3rdOld(p195, p196, p197, p198) -- Line: 1048
            -- upvalues: plr (copy), Debris (copy), Shared (copy), legacy (copy), ts (copy), CONTINUE (copy)
            local Char = p195.Char;

            if Char then
                require(game.ReplicatedStorage.Resources.Zombie.SniperScopeOld).playShotSfx(Char, p195.Killed == true);
            end;

            local v199 = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("Sniper 3rd");
            local v200 = false;
            local u201;

            if Char and (Char.Parent and v199) then
                u201 = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer).play(v199, {
                    branch = "Branch 1",
                    speed = 1,
                    whitelistOverride = true,
                    liveBullet = true,
                    character = Char,
                    parent = workspace.Thrown,
                    whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                });
            else
                u201 = nil;
            end;

            local function _(u202) -- Line: 1069
                -- upvalues: u201 (ref)
                if u201 then
                    pcall(function() -- Line: 1071
                        -- upvalues: u201 (ref), u202 (copy)
                        u201:SetBullet(u202);
                    end);
                end;
            end;

            local function v204() -- Line: 1076
                -- upvalues: Char (copy)
                local v203 = Char and Char:FindFirstChild("RecentDropSniper");

                if v203 then
                    v203 = v203.Value;
                end;

                if v203 then
                    v203 = v203:FindFirstChild("Body");
                end;

                if v203 then
                    v203 = v203:FindFirstChild("Muzzle");
                end;

                return v203;
            end;

            local function v221(u205, u206, u207) -- Line: 1082
                if not (u205 and u205:IsA("BasePart")) then
                    return;
                end;

                local u208 = u205:GetAttribute("HotTransparency") or 0;
                local Attribute = u205:GetAttribute("HotColor");
                local v209 = u205:FindFirstChildOfClass("SurfaceAppearance");
                local u210 = u205:GetAttribute("HotEmissive") or (v209 and v209.EmissiveStrength or 0);
                local Color3_fromRGB_ret = Color3.fromRGB(90, 12, 4);
                local u211 = (u205:GetAttribute("GlowToken") or 0) + 1;
                u205:SetAttribute("GlowToken", u211);
                local u212 = u205:Clone();

                if not u212 then
                    return;
                end;

                for _, child in ipairs(u212:GetChildren()) do
                    if not child:IsA("SurfaceAppearance") then
                        child:Destroy();
                    end;
                end;

                u212.Name = "SniperMuzzleGlow";
                u212.Anchored = true;
                u212.CanCollide = false;
                u212.CanQuery = false;
                u212.CanTouch = false;
                u212.CastShadow = false;
                u212.Transparency = u208;
                u212.CFrame = u205.CFrame;
                u212.Parent = u206 and workspace.CurrentCamera or workspace.Thrown;
                local u213 = u212:FindFirstChildOfClass("SurfaceAppearance");
                local os_clock_ret = os.clock();
                local u214 = nil;

                local function _() -- Line: 1114
                    -- upvalues: u214 (ref), u212 (copy)
                    u214:Disconnect();
                    u212:Destroy();
                end;

                u214 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1118
                    -- upvalues: u205 (ref), u207 (copy), u214 (ref), u212 (copy), u211 (copy), os_clock_ret (copy), u208 (copy), u213 (copy), u210 (copy), Attribute (copy), Color3_fromRGB_ret (copy), u206 (copy)
                    if not u205.Parent then
                        local v215 = u207 and u207();

                        if not (v215 and (v215:IsA("BasePart") and v215.Parent)) then
                            u214:Disconnect();
                            u212:Destroy();

                            return;
                        end;

                        u205 = v215;
                        u205:SetAttribute("GlowToken", u211);
                    end;

                    if u205:GetAttribute("GlowToken") ~= u211 then
                        u214:Disconnect();
                        u212:Destroy();

                        return;
                    end;

                    local v216 = os.clock() - os_clock_ret;
                    local v217 = 1 - math.clamp(v216 / 0.25, 0, 1);
                    local u218 = v217 * v217;
                    local math_clamp_ret = math.clamp((v216 - 0.2) / 2, 0, 1);
                    local u219 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
                    local math_clamp_ret2 = math.clamp((v216 - 1) / 1.4, 0, 1);
                    u212.CFrame = u205.CFrame;
                    u212.Transparency = u208 + (1 - u208) * math_clamp_ret2 * math_clamp_ret2;

                    if u213 then
                        pcall(function() -- Line: 1141
                            -- upvalues: u213 (ref), u210 (ref), u219 (ref), u218 (ref), Attribute (ref), Color3_fromRGB_ret (ref)
                            u213.EmissiveStrength = u210 * (1 - u219 * 0.9) * (u218 * 1.2 + 1);

                            if Attribute then
                                u213.Color = Attribute:Lerp(Color3_fromRGB_ret, u219):Lerp(Color3.fromRGB(255, 205, 130), u218 * 0.6);
                            end;
                        end);
                    end;

                    local v220 = u206 or u205;
                    u212.LocalTransparencyModifier = v220.Parent and v220.LocalTransparencyModifier or 1;

                    if v216 >= 2.4 then
                        u214:Disconnect();
                        u212:Destroy();
                    end;
                end);
            end;

            local v222;

            if Char then
                v222 = Char:FindFirstChild("Sniper");
            else
                v222 = Char;
            end;

            local v223 = v222 and v222:FindFirstChild("Body") and v222.Body:FindFirstChild("Muzzle");
            v221(v223, nil, v204);
            local v224;

            if Char == plr.Character then
                v224 = workspace.CurrentCamera:FindFirstChild("SniperViewmodel");
            else
                v224 = false;
            end;

            local u225 = v224 and v224:FindFirstChild("Sniper") and v224.Sniper:FindFirstChild("Body");
            local v226;

            if u225 then
                v226 = u225:FindFirstChild("Muzzle");
            else
                v226 = u225;
            end;

            v221(v226, u225);
            local GunSmoke = require(game.ReplicatedStorage.Resources.Zombie.GunSmoke);
            local puff = GunSmoke.puff;
            local v227 = v222 and v222:FindFirstChild("Body") and v222.Body:FindFirstChild("Muzzle");
            puff(v227, {
                hidden = function() -- Line: 1162, Name: hidden
                    -- upvalues: Char (copy), plr (ref)
                    local v228;

                    if Char == plr.Character then
                        v228 = workspace.CurrentCamera:FindFirstChild("SniperViewmodel") ~= nil;
                    else
                        v228 = false;
                    end;

                    return v228;
                end,

                retarget = v204
            });

            if u225 then
                GunSmoke.puff(u225:FindFirstChild("Muzzle"), {
                    frame = function() -- Line: 1169, Name: frame
                        return workspace.CurrentCamera.CFrame;
                    end,

                    hidden = function() -- Line: 1172, Name: hidden
                        -- upvalues: u225 (copy)
                        return u225.LocalTransparencyModifier >= 1;
                    end
                });
            end;

            local To = p195.To;
            local v229 = u225 and u225:FindFirstChild("Muzzle") or v222 and v222:FindFirstChild("Body") and v222.Body:FindFirstChild("Muzzle");

            if typeof(To) == "Vector3" and (v229 and v229:IsA("BasePart")) then
                local u230 = v229.Position + v229.CFrame.ZVector * v229.Size.Z / 2;
                local math_min_ret = math.min((To - u230).Magnitude, 2048);

                if math_min_ret > 1 then
                    local Unit = (To - u230).Unit;
                    local u231 = 0.3 * v229.Size.Z / 0.5638;
                    local Part = Instance.new("Part");
                    Part.Name = "SniperTracer";
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3.fromRGB(255, 165, 85);
                    Part.Size = Vector3.new(u231 * 2.5, u231 * 2.5, math_min_ret);
                    Part.CFrame = CFrame.lookAt(u230 + Unit * math_min_ret / 2, u230 + Unit * math_min_ret);
                    Part.Parent = workspace.Thrown;
                    local math_clamp_ret = math.clamp(math_min_ret / 600 + 0.12, 0.15, 0.4);
                    local v232 = Unit:Cross(Vector3.new(0, 1, 0));
                    local u233 = v232.Magnitude > 0.001 and v232.Unit or Vector3.new(1, 0, 0);
                    local Attachment = Instance.new("Attachment");
                    local Attachment2 = Instance.new("Attachment");
                    Attachment.Parent = workspace.Terrain;
                    Attachment2.Parent = workspace.Terrain;
                    Attachment.WorldPosition = u230 + u233 * u231;
                    Attachment2.WorldPosition = u230 - u233 * u231;
                    local Trail = Instance.new("Trail");
                    Trail.Attachment0 = Attachment;
                    Trail.Attachment1 = Attachment2;
                    Trail.Color = ColorSequence.new(Part.Color);
                    Trail.LightEmission = 1;
                    Trail.FaceCamera = true;
                    Trail.Lifetime = 0.25;
                    Trail.MinLength = 0;
                    Trail.Transparency = NumberSequence.new(0, 1);
                    Trail.WidthScale = NumberSequence.new(1, 0.25);
                    Trail.Parent = Attachment;
                    Debris:AddItem(Attachment, math_clamp_ret + 0.6);
                    Debris:AddItem(Attachment2, math_clamp_ret + 0.6);
                    v200 = true;
                    local CFrame_lookAt_ret = CFrame.lookAt(u230, u230 + Unit);

                    if u201 then
                        pcall(function() -- Line: 1071
                            -- upvalues: u201 (ref), CFrame_lookAt_ret (copy)
                            u201:SetBullet(CFrame_lookAt_ret);
                        end);
                    end;

                    local os_clock_ret = os.clock();
                    local u234 = nil;
                    u234 = game:GetService("RunService").RenderStepped:Connect(function(p235) -- Line: 1223
                        -- upvalues: os_clock_ret (copy), math_clamp_ret (copy), Part (copy), u234 (ref), To (copy), Unit (copy), u201 (ref), u231 (copy), math_min_ret (copy), u230 (copy), Attachment (copy), u233 (ref), Attachment2 (copy)
                        local v236 = os.clock() - os_clock_ret;
                        local v237 = v236 / math_clamp_ret;

                        if v237 >= 1 or not Part.Parent then
                            u234:Disconnect();
                            Part:Destroy();
                            local CFrame_lookAt_ret2 = CFrame.lookAt(To, To + Unit);

                            if u201 then
                                pcall(function() -- Line: 1071
                                    -- upvalues: u201 (ref), CFrame_lookAt_ret2 (copy)
                                    u201:SetBullet(CFrame_lookAt_ret2);
                                end);
                            end;

                            return;
                        end;

                        local v238 = v236 < 0.035 and u231 * 2.5 or u231 * (1 - 0.6 * v237);
                        local v239 = math_min_ret * v237;
                        local v240 = math_min_ret - v239;
                        Part.Size = Vector3.new(v238, v238, v240);
                        Part.CFrame = CFrame.lookAt(u230 + Unit * (v239 + v240 / 2), u230 + Unit * math_min_ret);
                        local v241 = u230 + Unit * v239;
                        Attachment.WorldPosition = v241 + u233 * v238;
                        Attachment2.WorldPosition = v241 - u233 * v238;
                        local v242 = u230 + Unit * math.min(math_min_ret, math_min_ret * (v236 + (p235 or 0)) / math_clamp_ret);
                        local CFrame_lookAt_ret2 = CFrame.lookAt(v242, v242 + Unit);

                        if u201 then
                            pcall(function() -- Line: 1071
                                -- upvalues: u201 (ref), CFrame_lookAt_ret2 (copy)
                                u201:SetBullet(CFrame_lookAt_ret2);
                            end);
                        end;
                    end);
                    Debris:AddItem(Part, math_clamp_ret + 0.2);
                    local v243 = v222 and v222:FindFirstChild("Body") and v222.Body:FindFirstChild("Muzzle");

                    if v243 and v243:IsA("BasePart") then
                        u230 = v243.Position + v243.CFrame.ZVector * v243.Size.Z / 2 or u230;
                    end;

                    local math_min_ret2 = math.min((To - u230).Magnitude, 1600);

                    if math_min_ret2 > 6 then
                        local Unit2 = (To - u230).Unit;
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                        local u244 = 0;
                        local v245 = Unit2 * Vector3.new(1, 0, 1);
                        local u246 = (v245.Magnitude > 0.001 and v245.Unit or Unit2) * 70;
                        local u247 = 6;
                        local u248 = 0;
                        local os_clock_ret2 = os.clock();
                        local u249 = nil;
                        u249 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1258
                            -- upvalues: math_min_ret2 (copy), os_clock_ret2 (copy), u247 (ref), u230 (copy), Unit2 (copy), RaycastParams_new_ret (copy), u244 (ref), Shared (ref), u246 (copy), u248 (ref), legacy (ref), Debris (ref), ts (ref), u249 (ref)
                            local v250 = (os.clock() - os_clock_ret2) * 1200;
                            local math_min_ret3 = math.min(math_min_ret2, v250);

                            while u247 <= math_min_ret3 do
                                local v251 = u230 + Unit2 * u247;
                                u247 = u247 + 5;
                                local u252 = workspace:Raycast(v251, Vector3.new(0, -9, 0), RaycastParams_new_ret);

                                if u252 and (u252.Instance.Name == "Stadium" and not (u252.Instance:GetAttribute("FakeStadium") or (u252.Instance:GetAttribute("Broken") or u244 >= 100))) then
                                    u244 = u244 + 1;
                                    Shared.repfire({
                                        Effect = "Break Model",
                                        Silent = true,
                                        Stadium = u252.Instance,
                                        Push = u246
                                    });

                                    if u244 == 1 or u244 == 3 then
                                        local u253 = u244 == 1 and ({ "rbxassetid://12396291040", "rbxassetid://12396291342", "rbxassetid://12396291693" } or { "rbxassetid://12396291437", "rbxassetid://12396291124", "rbxassetid://12396291220", "rbxassetid://12396291503", "rbxassetid://12396291580" }) or { "rbxassetid://12396291437", "rbxassetid://12396291124", "rbxassetid://12396291220", "rbxassetid://12396291503", "rbxassetid://12396291580" };
                                        local CFrame2 = u252.Instance.CFrame;
                                        local u254 = u244 == 1 and 6 or 4;
                                        task.delay(u244 == 1 and 0 or 0.06 + math.random() * 0.08, function() -- Line: 1270
                                            -- upvalues: u253 (copy), u254 (copy), CFrame2 (copy)
                                            shared.sfx({
                                                SoundId = u253[math.random(1, #u253)],
                                                Volume = u254,
                                                CFrame = CFrame2,
                                                PlaybackSpeed = 0.8 + math.random() * 0.4
                                            }):Play();
                                        end);
                                    end;
                                end;

                                if u252 and (u248 < 60 and math.random() < 0.7) then
                                    local Color = u252.Instance.Color;

                                    if u252.Instance:IsA("Terrain") then
                                        local success, result = pcall(function() -- Line: 1283
                                            -- upvalues: u252 (copy)
                                            return workspace.Terrain:GetMaterialColor(u252.Material);
                                        end);

                                        if success then
                                            Color = result or Color;
                                        end;
                                    end;

                                    local Attachment3 = Instance.new("Attachment");
                                    Attachment3.Parent = workspace.Terrain;
                                    Attachment3.WorldPosition = u252.Position;
                                    local v255 = legacy.Smoke:Clone();
                                    v255.Enabled = false;
                                    v255.LockedToPart = false;
                                    v255.Color = ColorSequence.new(Color);
                                    v255.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 2.2) });
                                    v255.Lifetime = NumberRange.new(0.6, 1.1);
                                    v255.Speed = NumberRange.new(2, 5);
                                    v255.Parent = Attachment3;
                                    v255:Emit(1);
                                    Debris:AddItem(Attachment3, 1.5);

                                    for i = 1, math.random(1, 2) do
                                        u248 = u248 + 1;
                                        local Part2 = Instance.new("Part");
                                        Part2.Name = "SniperDebris";
                                        Part2.Size = Vector3.new(1, 1, 1) * (0.3 + math.random() * 0.5);
                                        Part2.Color = Color;
                                        Part2.Material = u252.Material;
                                        Part2.CanQuery = false;
                                        Part2.CanTouch = false;
                                        Part2.CastShadow = false;
                                        pcall(function() -- Line: 1311
                                            -- upvalues: Part2 (copy)
                                            Part2.CollisionGroup = "nocol";
                                        end);
                                        Part2.CFrame = CFrame.new(u252.Position + Vector3.new(0, 0.4, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
                                        Part2.Parent = workspace.Thrown;
                                        local v256 = (math.random() - 0.5) * 16;
                                        local v257 = 25 + math.random() * 15;
                                        local v258 = (math.random() - 0.5) * 16;
                                        Part2.AssemblyLinearVelocity = Vector3.new(v256, v257, v258) + Unit2 * 8;
                                        local v259 = math.random() - 0.5;
                                        local v260 = math.random() - 0.5;
                                        local v261 = math.random() - 0.5;
                                        Part2.AssemblyAngularVelocity = Vector3.new(v259, v260, v261) * 30;
                                        task.delay(1.2 + math.random() * 0.6, function() -- Line: 1318
                                            -- upvalues: Part2 (copy), ts (ref)
                                            if Part2.Parent then
                                                ts:Create(Part2, TweenInfo.new(0.5), {
                                                    Size = Vector3.new(0, 0, 0),
                                                    Transparency = 1
                                                }):Play();
                                            end;
                                        end);
                                        Debris:AddItem(Part2, 2.5);
                                        local _ = i;
                                    end;
                                end;
                            end;

                            if math_min_ret2 <= math_min_ret3 and math_min_ret2 < u247 then
                                u249:Disconnect();
                            end;
                        end);
                    end;
                end;
            end;

            if u201 and not v200 then
                pcall(function() -- Line: 1335
                    -- upvalues: u201 (ref), Char (copy)
                    u201:BulletEnd(Char:GetPivot());
                end);
            end;

            if Char == plr.Character and typeof(p195.Victim) == "Instance" then
                require(game.ReplicatedStorage.Resources.Zombie.SniperImpact).play(p195.Victim);
            end;

            if Char == plr.Character then
                local RunService = game:GetService("RunService");
                local CFrame_identity = CFrame.identity;
                local os_clock_ret = os.clock();
                local v262 = p195.Killed == true;
                local u263 = v262 and 6 + math.random() * 3 or 0;
                local u264 = v262 and ((math.random() < 0.5 and -1 or 1) * (3 + math.random() * 3) or 0) or 0;
                local u265 = v262 and 0.76 or 0.45;

                local function _() -- Line: 1352
                    -- upvalues: RunService (copy)
                    RunService:UnbindFromRenderStep("SniperKickUndo");
                    RunService:UnbindFromRenderStep("SniperKickApply");
                end;

                RunService:UnbindFromRenderStep("SniperKickUndo");
                RunService:UnbindFromRenderStep("SniperKickApply");
                RunService:BindToRenderStep("SniperKickUndo", Enum.RenderPriority.Camera.Value - 2, function() -- Line: 1357
                    -- upvalues: CFrame_identity (ref), os_clock_ret (copy), u265 (copy), RunService (copy)
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity:Inverse();
                    CFrame_identity = CFrame.identity;

                    if u265 < os.clock() - os_clock_ret then
                        RunService:UnbindFromRenderStep("SniperKickUndo");
                        RunService:UnbindFromRenderStep("SniperKickApply");
                    end;
                end);
                RunService:BindToRenderStep("SniperKickApply", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 1365
                    -- upvalues: os_clock_ret (copy), u265 (copy), CFrame_identity (ref), u263 (copy), u264 (copy)
                    local v266 = os.clock() - os_clock_ret;

                    if u265 < v266 then
                        return;
                    end;

                    local v267;

                    if v266 < 0.06 then
                        v267 = 1 - (1 - v266 / 0.06) ^ 2;
                    elseif v266 < 0.31 then
                        v267 = 1;
                    else
                        local math_min_ret = math.min(1, (v266 - 0.06 - 0.25) / 0.45);
                        v267 = 1 - math_min_ret * math_min_ret * (3 - math_min_ret * 2);
                    end;

                    local v268 = v266 < 0.45 and ((1 - v266 / 0.45) ^ 2 or 0) or 0;
                    local CFrame_Angles_ret = CFrame.Angles(math.rad(u263 * v267), math.rad(u264 * v267), 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v269 = v268 * (math.exp(-8 * v266) * 3 + math.sin(v266 * 55) * 1.2);
                    local math_rad_ret = math.rad(v269);
                    local v270 = v268 * math.sin(v266 * 47 + 1.3);
                    local math_rad_ret2 = math.rad(v270);
                    local v271 = v268 * 1.5 * math.sin(v266 * 39 + 0.7);
                    CFrame_identity = CFrame_Angles_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v271)));
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame_identity;
                end);
            end;

            return CONTINUE;
        end;

        return v139;
    end)(),
    (function(...) -- Line: 1396
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local cutscenes = Shared.cutscenes;
        local Debris = Shared.Debris;
        local rnum = Shared.rnum;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.Zombie.VFXCoreEmitter);
        local u272 = nil;
        local u273 = nil;
        local u274 = nil;
        local u275 = nil;
        local u276 = nil;
        local u277 = nil;
        local u278 = nil;
        local u279 = nil;
        local u280 = nil;
        local u281 = nil;
        local u282 = nil;
        local u283 = nil;

        local function u300(p284, p285, p286, p287) -- Line: 1414
            local v288 = p286:PointToObjectSpace(p284);
            local v289 = p286:VectorToObjectSpace(p285);
            local v290 = p287 / 2;
            local v291 = 0;
            local v292 = 1;
            local v293 = nil;

            for _, v in ipairs({ Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) }) do
                local v294 = v288:Dot(v);
                local v295 = v289:Dot(v);
                local v296 = v290:Dot(v);

                if math.abs(v295) < 1e-9 then
                    if v296 < math.abs(v294) then
                        return;
                    end;
                else
                    local v297 = (-v296 - v294) / v295;
                    local v298 = (v296 - v294) / v295;

                    if v298 >= v297 then
                        local v299 = v297;
                        v297 = v298;
                        v298 = v299;
                    end;

                    if v291 < v298 then
                        v293 = v;
                    else
                        v298 = v291;
                    end;

                    v292 = math.min(v292, v297);

                    if v292 < v298 then
                        return;
                    end;

                    v291 = v298;
                end;
            end;

            if v293 then
                return v291;
            end;
        end;

        local function u311(p301, p302, p303, p304) -- Line: 1444
            -- upvalues: u283 (ref), u300 (copy)
            local Split = p301:FindFirstChild("Split");

            if not Split then
                return;
            end;

            local u305 = u283;

            if not u305 or u305.folder ~= Split then
                u305 = {
                    dirty = true,
                    folder = Split
                };
                u283 = u305;

                local function v306() -- Line: 1453
                    -- upvalues: u305 (ref)
                    u305.dirty = true;
                end;

                Split.ChildAdded:Connect(v306);
                Split.ChildRemoved:Connect(v306);
            end;

            if u305.dirty then
                u305.dirty = false;
                u305.byName = {};

                for _, child in ipairs(Split:GetChildren()) do
                    if child:IsA("BasePart") then
                        local v307 = u305.byName[child.Name];

                        if not v307 then
                            v307 = {};
                            u305.byName[child.Name] = v307;
                        end;

                        table.insert(v307, child);
                    end;
                end;
            end;

            local v308 = nil;
            local v309 = nil;

            for _, v in ipairs(u305.byName[p302.Name] or {}) do
                if v.Parent and v.Transparency < 0.5 then
                    local v310 = u300(p303, p304, v.ExtentsCFrame, v.ExtentsSize);

                    if v310 and (not v308 or v310 < v308) then
                        v309 = v;
                        v308 = v310;
                    end;
                end;
            end;

            if v309 then
                return v309, p303 + p304 * v308, v308;
            end;
        end;

        local function u332(p312, p313) -- Line: 1487
            -- upvalues: ray (copy), u311 (copy), u282 (ref), u300 (copy)
            local v314, v315 = ray({
                orig = p312,
                dir = p313
            });
            local Map = workspace:FindFirstChild("Map");

            if not Map then
                return v314, v315;
            end;

            local v316, v317;

            if v314 and (v314 ~= workspace.Terrain and v314.Transparency >= 0.5) then
                v316, v317 = u311(Map, v314, p312, p313);

                if not v316 then
                    v316 = v314;
                    v317 = v315;
                end;
            else
                v316 = v314;
                v317 = v315;
            end;

            if not u282 or u282.map ~= Map then
                local v318 = {};
                local v319 = false;
                local v320 = {};

                for _, descendant in ipairs(Map:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        if descendant.Name == "InvisibleBorder" then
                            v319 = true;
                        elseif not (descendant.CanQuery or (descendant.Transparency >= 0.5 or (not descendant:IsA("Part") or descendant.Shape ~= Enum.PartType.Block))) then
                            table.insert(v318, descendant);
                        end;
                    end;
                end;

                for _, v in ipairs(v319 and v318 and v318 or {}) do
                    local CFrame2 = v.CFrame;
                    local Size = v.Size;
                    local v321 = math.abs(CFrame2.XVector.X) * Size.X / 2 + math.abs(CFrame2.YVector.X) * Size.Y / 2 + math.abs(CFrame2.ZVector.X) * Size.Z / 2;
                    local v322 = math.abs(CFrame2.XVector.Z) * Size.X / 2 + math.abs(CFrame2.YVector.Z) * Size.Y / 2 + math.abs(CFrame2.ZVector.Z) * Size.Z / 2;
                    local v323 = v;

                    for i = math.floor((CFrame2.X - v321) / 64), math.floor((CFrame2.X + v321) / 64) do
                        local v324 = i;

                        for i2 = math.floor((CFrame2.Z - v322) / 64), math.floor((CFrame2.Z + v322) / 64) do
                            local v325 = v324 * 100000 + i2;
                            v320[v325] = v320[v325] or {};
                            table.insert(v320[v325], v323);
                            local _ = i2;
                        end;
                    end;
                end;

                u282 = {
                    map = Map,
                    cells = v320
                };
            end;

            local v326 = u282.cells[math.floor(p312.X / 64) * 100000 + math.floor(p312.Z / 64)];

            if not v326 then
                return v316, v317;
            end;

            local v327 = v317 and ((v317 - p312):Dot(p313) / p313:Dot(p313) or 1) or 1;
            local v328 = nil;

            for _, v in ipairs(v326) do
                if v.Parent and not v.CanQuery then
                    if v.Transparency < 0.5 then
                        local v329 = u300(p312, p313, v.CFrame, v.Size);

                        if v329 and v329 < v327 then
                            v328 = v;
                            v327 = v329;
                        end;
                    else
                        local v330, _, v331 = u311(Map, v, p312, p313);

                        if v330 and v331 < v327 then
                            v328 = v330;
                            v327 = v331;
                        end;
                    end;
                end;
            end;

            if v328 then
                return v328, p312 + p313 * v327;
            end;

            return v316, v317;
        end;

        local function u348(p333, p334, p335, p336) -- Line: 1554
            -- upvalues: plr (copy)
            local Character = plr.Character;

            for _, v in ipairs(p334 or {}) do
                if v == Character then
                    return 0;
                end;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not workspace_CurrentCamera then
                return 0;
            end;

            local Position = workspace_CurrentCamera.CFrame.Position;
            local v337 = nil;
            local v338 = (1 / 0);

            for _, v in ipairs(type(p333) == "table" and p333 and p333 or { p333 }) do
                local v339;

                if type(v) == "table" then
                    v339 = v.cf;
                else
                    v339 = v;
                end;

                if typeof(v339) == "CFrame" then
                    v339 = v339.Position;
                elseif typeof(v339) == "Instance" then
                    v339 = v339:IsA("Model") and v339:GetPivot().Position or (v339:IsA("BasePart") and v339.Position or nil);
                end;

                if typeof(v339) == "Vector3" then
                    local v340;

                    if v337 then
                        local v341 = v339 - v337;
                        local v342 = v341:Dot(v341);

                        if v342 > 0 then
                            local v343 = (Position - v337):Dot(v341) / v342;
                            v340 = v337 + v341 * math.clamp(v343, 0, 1);
                        else
                            v340 = v339;
                        end;
                    else
                        v340 = v339;
                    end;

                    v338 = math.min(v338, (Position - v340).Magnitude);
                    v337 = v339;
                end;
            end;

            if v338 == (1 / 0) then
                return 0;
            end;

            local v344 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
            local v345 = math.tan(v344) / 0.7002075382097097;
            local v346 = v338 * math.min(1, v345);
            local v347 = v346 > 1500 and 2 or (v346 > 350 and 1 or 0);

            if p335 and v347 > 0 then
                for _, v in ipairs(p336 or { "FlyingRocks", "Crater", "Split Rocks", "RockTrail", "Object" }) do
                    p335:Cancel(v);
                end;
            end;

            return v347;
        end;

        local u597 = {
            GrindTrigger = function(p349, p350, p351, p352) -- Line: 1604, Name: GrindTrigger
                -- upvalues: u348 (copy), CONTINUE (copy)
                local Char = p349.Char;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                if u348(Char, { Char }) <= 1 then
                    local u353 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills["Zombie Axe Ult 1"], {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        character = Char,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                    u353:bind("AxeRef", "Axe>HandleR");
                    u353:bind("DraggingSparks", "Axe>HandleR");
                    u348(Char, { Char }, u353);
                    local Bind = p349.Bind;

                    if u353 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 1632
                            -- upvalues: Bind (copy), u353 (copy)
                            if not (Bind.Parent or Bind:GetAttribute("Done")) then
                                u353:Release();
                            end;
                        end);
                    end;

                    local u354 = nil;
                    u354 = Char.ChildAdded:Connect(function(p355) -- Line: 1639
                        -- upvalues: u353 (copy), u354 (ref)
                        if p355.Name == "connected" then
                            u353:bind("victim", p355.Value);
                            u354:Disconnect();
                            u354 = nil;
                        end;
                    end);
                    task.delay(3, function() -- Line: 1654
                        -- upvalues: u354 (ref)
                        if u354 then
                            u354:Disconnect();
                            u354 = nil;
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            GrindContact = function(p356, p357, p358, p359) -- Line: 1666, Name: GrindContact
                -- upvalues: u348 (copy), u272 (ref), CONTINUE (copy)
                local Char = p356.Char;
                local vic = p356.vic;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                if u348(Char, { Char, vic }) <= 1 then
                    local u360 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills["ult skill connected  cframe"], {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        character = Char,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                    u360:SetTime(1);
                    u348(Char, { Char, vic }, u360);
                    u272 = u272 or {};

                    for i in pairs(u272) do
                        if not i.Parent then
                            u272[i] = nil;
                        end;
                    end;

                    u272[Char] = u360;
                    u360:bind("AxeRef", "Axe>HandleR");
                    u360:bind("DraggingSparks", "Axe>HandleR");
                    u360:bind("AxeTrail", "Axe>Circle.003");
                    u360:bind("victim", vic);
                    local Bind = p356.Bind;

                    if u360 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 1700
                            -- upvalues: Bind (copy), u360 (copy)
                            if not (Bind.Parent or Bind:GetAttribute("Done")) then
                                u360:Release();
                            end;
                        end);
                    end;

                    return CONTINUE;
                end;
            end,

            GrindMovement = function(p361, p362, p363, p364) -- Line: 1710, Name: GrindMovement
                -- upvalues: u272 (ref), VFXCoreEmitter (copy), CONTINUE (copy)
                local Char = p361.Char;
                local vic = p361.vic;
                local temp = p361.temp;
                local RootCF = p361.RootCF;
                local PathPivot = p361.PathPivot;
                local u365 = Char == game.Players.LocalPlayer.Character;

                if u365 and (RootCF and (PathPivot and Char.PrimaryPart)) then
                    local v366 = RootCF:ToObjectSpace(PathPivot);
                    RootCF = Char.PrimaryPart.CFrame;
                    PathPivot = RootCF * v366;

                    if vic and vic.PrimaryPart then
                        vic:PivotTo(RootCF * p361.RootCF:ToObjectSpace(vic:GetPivot()));
                    end;

                    local Communicate = Char:FindFirstChild("Communicate");

                    if Communicate then
                        local v367, v368 = require(game.ReplicatedStorage.Destruction).RidePart(RootCF.Position);
                        local v369 = {
                            Goal = "GrindPivot",
                            RootCF = RootCF,
                            RideBase = v367
                        };
                        local v370;

                        if v367 and v368 then
                            v370 = v368:ToObjectSpace(RootCF) or nil;
                        else
                            v370 = nil;
                        end;

                        v369.RideLocal = v370;
                        Communicate:FireServer(v369);
                    end;
                end;

                local u371 = u272 and u272[Char];

                if u371 and RootCF then
                    u371:Resync(RootCF, { "AwayRef", "White Wind" });
                end;

                local u372 = game.ReplicatedStorage.Resources.Zombie["ult skill connected + cframe MeshEmitter"]:Clone();
                game.Debris:AddItem(u372, 10);

                local function ScaleTransform(p373) -- Line: 1744
                    local Position = p373.Position;
                    local v374, v375, v376 = p373:ToEulerAnglesXYZ();

                    return CFrame.new(Position.X * 1, Position.Y * 1, Position.Z * 1) * CFrame.fromEulerAnglesXYZ(v374 * 1, v375 * 1, v376 * 1);
                end;

                if PathPivot then
                    u372:PivotTo(PathPivot);
                else
                    local CFrame2 = Char.PrimaryPart.CFrame;
                    local v377 = u372:GetAttribute("Offset"):Inverse();
                    local Position = v377.Position;
                    local v378, v379, v380 = v377:ToEulerAnglesXYZ();
                    u372:PivotTo(CFrame2 * (CFrame.new(Position.X * 1, Position.Y * 1, Position.Z * 1) * CFrame.fromEulerAnglesXYZ(v378 * 1, v379 * 1, v380 * 1)));
                end;

                local u381 = VFXCoreEmitter.new(u372);
                task.delay(0.05, function() -- Line: 1757
                    -- upvalues: u372 (copy)
                    u372.Parent = game.Workspace.Thrown;
                end);
                u381:SetScale(p361.PathScale or 2);
                u381:SetTime(p361.passed);
                u381:AssignExternal("victim", vic, { "CFrame" }, {
                    Alpha = 0.15,
                    BlendIn = true,
                    BlendTime = 0.5,
                    Properties = { "CFrame" }
                });
                u381:Play();
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u382 = Char and Char.PrimaryPart and Destruction.RidePart(Char.PrimaryPart.Position) or vic and vic.PrimaryPart and Destruction.RidePart(vic.PrimaryPart.Position);
                local u383 = nil;

                if u382 then
                    if vic then
                        u383 = Instance.new("Accessory");
                        u383.Name = "BeingGrabbed";
                        u383.Parent = vic;
                    end;

                    local u384 = Destruction.RideFrame(u382);
                    local u385 = nil;
                    u385 = game:GetService("RunService").Stepped:Connect(function() -- Line: 1784
                        -- upvalues: temp (copy), u385 (ref), u383 (ref), Destruction (copy), u382 (copy), u384 (ref), u381 (copy), u372 (copy)
                        if not (temp and temp.Parent) then
                            u385:Disconnect();

                            if u383 then
                                u383:Destroy();
                                u383 = nil;
                            end;

                            return;
                        end;

                        local v386 = Destruction.RideFrame(u382);

                        if v386 and (u384 and v386 ~= u384) then
                            local v387 = v386 * u384:Inverse() * u381:GetAnchor();
                            u381:SetAnchor(v387);
                            u372:PivotTo(v387);
                        end;

                        u384 = v386;
                    end);
                end;

                local u388 = Vector3.new(0, 0, 0);

                if u365 and temp then
                    local u389 = Char:FindFirstChildOfClass("Humanoid");
                    local Communicate = Char:FindFirstChild("Communicate");
                    local UserGameSettings = UserSettings():GetService("UserGameSettings");
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                    local u390 = 0;
                    local u391 = 0;
                    local u392 = nil;
                    u392 = game:GetService("RunService").Stepped:Connect(function(p393, p394) -- Line: 1813
                        -- upvalues: temp (copy), u392 (ref), u391 (ref), u381 (copy), UserGameSettings (copy), u389 (copy), RaycastParams_new_ret (copy), u388 (ref), u372 (copy), u390 (ref), Communicate (copy)
                        if not temp.Parent then
                            u392:Disconnect();

                            return;
                        end;

                        if not temp:GetAttribute("up") then
                            return;
                        end;

                        local Attribute = temp:GetAttribute("vicdone");
                        local Attribute2 = temp:GetAttribute("spin");
                        u391 = u391 + ((Attribute and 0 or (Attribute2 and 35 or 7)) - u391) * (1 - math.exp(-6 * p394));

                        if Attribute and u391 < 0.2 then
                            return;
                        end;

                        local v395 = u381:SampleExternal("UserAwak2", "CFrame", u381:GetTime());

                        if typeof(v395) ~= "CFrame" then
                            return;
                        end;

                        local v396 = v395.LookVector * Vector3.new(1, 0, 1);

                        if v396.Magnitude < 0.01 then
                            return;
                        end;

                        local Unit = v396.Unit;
                        local v397 = nil;

                        if UserGameSettings.RotationType == Enum.RotationType.CameraRelative then
                            v397 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
                        elseif u389 and u389.MoveDirection.Magnitude > 0.1 then
                            v397 = u389.MoveDirection * Vector3.new(1, 0, 1);
                        end;

                        local v398;

                        if Attribute2 or (Attribute or (not v397 or v397.Magnitude <= 0.01)) then
                            v398 = 0;
                        else
                            local Unit2 = v397.Unit;
                            local Y = Unit:Cross(Unit2).Y;
                            local v399 = Unit:Dot(Unit2);
                            v398 = math.atan2(Y, v399) * (1 - math.exp(-10 * p394));
                        end;

                        local CFrame_Angles_ret = CFrame.Angles(0, v398, 0);
                        local v400 = CFrame_Angles_ret * Unit * u391 * p394;
                        local v401 = workspace:Raycast(v395.Position, v400 + v400.Unit * 3, RaycastParams_new_ret) and Vector3.new(0, 0, 0) or v400;
                        local v402 = CFrame.new(v395.Position + v401) * CFrame_Angles_ret * CFrame.new(-v395.Position) * u381:GetAnchor();
                        u388 = v401 / p394;
                        u381:SetAnchor(v402);
                        u372:PivotTo(v402);
                        u390 = u390 + p394;

                        if Communicate and u390 >= 0.05 then
                            u390 = 0;
                            local v403, v404 = require(game.ReplicatedStorage.Destruction).RidePart(v395.Position);
                            Communicate:FireServer({
                                Goal = "GrindSteer",
                                Pivot = v402,
                                Drift = u388,
                                RideBase = v403,
                                RideLocal = v403 and (v404 and v404:ToObjectSpace(v402)) or nil
                            });
                        end;
                    end);
                end;

                if not u365 and temp then
                    local function repivot() -- Line: 1866
                        -- upvalues: temp (copy), Destruction (copy), u372 (copy), u381 (copy), u371 (copy)
                        local Attribute = temp:GetAttribute("PathPivot");
                        local Attribute2 = temp:GetAttribute("RootCF");

                        if typeof(Attribute) ~= "CFrame" then
                            return;
                        end;

                        local V = Destruction.RideMap({
                            V = Attribute
                        }).V;
                        local V2 = Destruction.RideMap({
                            V = Attribute2
                        }).V;
                        u372:PivotTo(V);
                        u381:SetAnchor(V);

                        if u371 and typeof(V2) == "CFrame" then
                            u371:Resync(V2, { "AwayRef", "White Wind" });
                        end;
                    end;

                    temp:GetAttributeChangedSignal("PathPivot"):Connect(repivot);
                    repivot();
                    local u405 = nil;
                    temp:GetAttributeChangedSignal("SteerPivot"):Connect(function() -- Line: 1880
                        -- upvalues: temp (copy), u405 (ref), Destruction (copy)
                        local Attribute = temp:GetAttribute("SteerPivot");

                        if typeof(Attribute) == "CFrame" then
                            u405 = Destruction.RideKeep(Destruction.RideMap({
                                V = Attribute
                            }).V);
                        end;
                    end);
                    local u406 = nil;
                    u406 = game:GetService("RunService").Stepped:Connect(function(p407, p408) -- Line: 1886
                        -- upvalues: temp (copy), u406 (ref), u405 (ref), u381 (copy), Destruction (copy), u388 (ref), u372 (copy)
                        if temp.Parent then
                            if u405 then
                                local Anchor = u381:GetAnchor();
                                local v409 = Anchor:Lerp(Destruction.RideGet(u405), 1 - math.exp(-15 * p408));
                                u388 = (v409.Position - Anchor.Position) / p408;
                                u381:SetAnchor(v409);
                                u372:PivotTo(v409);
                            end;

                            return;
                        end;

                        u406:Disconnect();
                    end);
                end;

                local u410 = nil;
                u410 = temp.Destroying:Connect(function() -- Line: 1901
                    -- upvalues: u381 (copy), u372 (copy), u410 (ref), u365 (copy), Char (copy)
                    u381:Stop();
                    u381:Destroy();
                    u372:Destroy();
                    u410:Disconnect();

                    if not u365 then
                        return;
                    end;

                    task.spawn(function() -- Line: 1909
                        -- upvalues: Char (ref)
                        local v411 = tick();
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Live, game.Workspace.Thrown };
                        local v412 = nil;
                        local v413 = nil;
                        local v414 = {};
                        local v415;

                        while true do
                            if tick() - v411 >= 10 or not Char.PrimaryPart then
                                v415 = v413;
                                break;
                            end;

                            local v416;

                            if tick() - v411 > 0.05 then
                                v416 = Char.PrimaryPart.Position;

                                if not (v412 and (v412.Y > v416.Y and v412)) then
                                    v412 = v416;
                                end;

                                v415 = game.Workspace:Raycast(v412, v416 - v412 + Vector3.new(0, -5, 0), RaycastParams_new_ret);

                                if v415 then
                                    local Parent = v415.Instance.Parent;
                                    local v417 = nil;

                                    while Parent and Parent ~= workspace.Map do
                                        if Parent.Name == "Tree" then
                                            if Parent:IsA("Model") then
                                                v417 = Parent;
                                            end;
                                        end;

                                        Parent = Parent.Parent;
                                    end;

                                    if not v417 or Parent ~= workspace.Map then
                                        local PrimaryPart = Char.PrimaryPart;

                                        if PrimaryPart and PrimaryPart.Position.Y < v415.Position.Y + 2 then
                                            Char:PivotTo(Char:GetPivot() + Vector3.new(0, v415.Position.Y + 3 - PrimaryPart.Position.Y, 0));
                                        end;

                                        if PrimaryPart then
                                            for _, child in ipairs(PrimaryPart:GetChildren()) do
                                                if child:IsA("BodyVelocity") and child.Velocity.Y < 0 then
                                                    child.MaxForce = Vector3.new(0, 0, 0);
                                                end;
                                            end;

                                            PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                        end;

                                        break;
                                    end;

                                    table.insert(v414, v417);
                                    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Live, game.Workspace.Thrown, table.unpack(v414) };
                                end;
                            else
                                v416 = v412;
                            end;

                            game:GetService("RunService").Heartbeat:Wait();
                            v412 = v416;
                        end;

                        local v418;

                        if v415 then
                            v418 = Char:FindFirstChild("Communicate");
                        else
                            v418 = v415;
                        end;

                        if v418 then
                            v418:FireServer({
                                Goal = "GrindLanded",
                                Results = {
                                    Position = v415.Position
                                }
                            });
                        end;
                    end);
                end);
                local u419 = nil;
                u419 = temp:GetAttributeChangedSignal("vicdone"):Connect(function() -- Line: 1963
                    -- upvalues: u381 (copy), u383 (ref), u419 (ref), vic (copy), u365 (copy), temp (copy), u388 (ref)
                    local Time = u381:GetTime();
                    local v420 = u381:SampleExternal("victim", "CFrame", Time);
                    local v421 = u381:SampleExternal("victim", "CFrame", Time - 0.03333333333333333);
                    u381:AssignExternal("victim", nil);

                    if u383 then
                        u383:Destroy();
                        u383 = nil;
                    end;

                    u419:Disconnect();
                    u419 = nil;

                    if vic and (vic.PrimaryPart and (vic ~= game.Players.LocalPlayer.Character and (typeof(v420) == "CFrame" and typeof(v421) == "CFrame"))) then
                        local u422 = (v420.Position - v421.Position) * 30;
                        local v423 = not u365 and temp:GetAttribute("SteerDrift");
                        local v424 = typeof(v423) == "Vector3" and v423 and v423 or u388;
                        local Vector3_new_ret = Vector3.new(v424.X, 0, v424.Z);

                        local function fallVel(p425) -- Line: 1979
                            -- upvalues: u422 (copy), Vector3_new_ret (copy)
                            local v426 = -75 + (u422.Y + 75) * math.exp(-p425 / 0.15);

                            return Vector3.new(u422.X, 0, u422.Z) * math.exp(-p425 / 0.25) + Vector3.new(0, v426, 0) + Vector3_new_ret * math.exp(-6 * p425);
                        end;

                        local Pivot = vic:GetPivot();
                        local os_clock_ret = os.clock();
                        local u427 = os_clock_ret;
                        local u428 = nil;
                        local u429 = nil;
                        local u430 = nil;
                        u430 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1987
                            -- upvalues: os_clock_ret (copy), vic (ref), u430 (ref), Pivot (ref), u422 (copy), Vector3_new_ret (copy), u427 (ref), u428 (ref), u429 (ref)
                            local os_clock_ret2 = os.clock();
                            local v431 = os_clock_ret2 - os_clock_ret;

                            if not (vic.Parent and (vic.PrimaryPart and (v431 <= 3 and (v431 <= 0.1 or not vic:FindFirstChild("RootAnchor"))))) then
                                u430:Disconnect();

                                return;
                            end;

                            local v432 = -75 + (u422.Y + 75) * math.exp(-v431 / 0.15);
                            Pivot = Pivot + (Vector3.new(u422.X, 0, u422.Z) * math.exp(-v431 / 0.25) + Vector3.new(0, v432, 0) + Vector3_new_ret * math.exp(-6 * v431)) * (os_clock_ret2 - u427);
                            u427 = os_clock_ret2;
                            local GrindVicFall = vic.PrimaryPart:FindFirstChild("GrindVicFall");

                            if GrindVicFall then
                                u428 = true;
                            end;

                            if not (u429 or (not u428 or GrindVicFall) and v431 <= 2.2) then
                                u429 = os_clock_ret2;
                            end;

                            local v433 = u429 and math.clamp((os_clock_ret2 - u429) / 0.3, 0, 1) or 0;

                            if v433 >= 1 then
                                u430:Disconnect();

                                return;
                            end;

                            vic:PivotTo(v433 > 0 and Pivot:Lerp(vic:GetPivot(), v433) or Pivot);
                        end);
                    end;
                end);
                local u434 = nil;
                u434 = temp:GetAttributeChangedSignal("up"):Connect(function() -- Line: 2014
                    -- upvalues: u381 (copy), Char (copy), u434 (ref)
                    u381:AssignExternal("UserAwak2", Char, { "CFrame" }, {
                        Alpha = 0.15,
                        AlphaTo = 0.85,
                        AlphaTime = 0.6,
                        BlendIn = true,
                        Properties = { "CFrame" }
                    });
                    u434:Disconnect();
                    u434 = nil;
                end);
                task.delay(5, function() -- Line: 2053
                    -- upvalues: u434 (ref), u410 (ref), u419 (ref)
                    if u434 then
                        u434:Disconnect();
                        u434 = nil;
                    end;

                    if u410 then
                        u410:Disconnect();
                        u410 = nil;
                    end;

                    if u419 then
                        u419:Disconnect();
                        u419 = nil;
                    end;
                end);

                return CONTINUE;
            end,

            GrindFall = function(p435, p436, p437, p438) -- Line: 2075, Name: GrindFall
                -- upvalues: u348 (copy), CONTINUE (copy)
                local Char = p435.Char;
                local vic = p435.vic;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                if u348(Char, { Char, vic }) <= 1 then
                    local u439 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills.Falling, {
                        branch = "Branch 1",
                        speed = 1,
                        character = Char,
                        parent = workspace.Thrown
                    });
                    u439:SetTime(0.3);
                    local Bind = p435.Bind;

                    if u439 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 2094
                            -- upvalues: Bind (copy), u439 (copy)
                            if not (Bind.Parent or Bind:GetAttribute("Done")) then
                                u439:Release();
                            end;
                        end);
                    end;

                    local u440 = nil;
                    u440 = p435.frz:GetAttributeChangedSignal("landed"):Once(function() -- Line: 2100
                        -- upvalues: u440 (ref), u439 (copy)
                        u440 = nil;
                        u439:Release();
                    end);
                    task.delay(10, function() -- Line: 2106
                        -- upvalues: u440 (ref)
                        if u440 then
                            u440:Disconnect();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            GrindFallHit = function(p441, p442, p443, p444) -- Line: 2116, Name: GrindFallHit
                -- upvalues: u348 (copy), CONTINUE (copy)
                local Char = p441.Char;
                local vic = p441.vic;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                if u348(Char, { Char, vic }) <= 1 then
                    local u445 = VFXCorePlayer.play(game.ReplicatedStorage.VFXCore.Skills.FallHitWithout, {
                        branch = "Branch 1",
                        speed = 1,
                        character = Char,
                        parent = workspace.Thrown
                    });
                    u445:bind("victim", vic);
                    local Bind = p441.Bind;

                    if u445 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 2134
                            -- upvalues: Bind (copy), u445 (copy)
                            if not (Bind.Parent or Bind:GetAttribute("Done")) then
                                u445:Release();
                            end;
                        end);
                    end;

                    return CONTINUE;
                end;
            end,

            GrindLand = function(p446, p447, p448, p449) -- Line: 2145, Name: GrindLand
                -- upvalues: u348 (copy), plr (copy), CONTINUE (copy)
                local Char = p446.Char;
                local _ = p446.vic;
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                if u348(p446.Pos or Char, { Char }) <= 1 then
                    local play = VFXCorePlayer.play;
                    local FallExplosion = game.ReplicatedStorage.VFXCore.Skills.FallExplosion;
                    local v450 = {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        parent = workspace.Thrown,
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    };
                    local v451;

                    if typeof(p446.Pos) == "Vector3" then
                        v451 = require(game.ReplicatedStorage.Destruction).RideMap({
                            V = p446.Pos
                        }).V;
                    else
                        v451 = false;
                    end;

                    if not v451 then
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                        v451 = workspace:Raycast(Char:GetPivot().Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

                        if v451 then
                            v451 = v451.Position;
                        end;
                    end;

                    v450.origin = v451 and CFrame.new(v451 + Vector3.new(0, 2.8, 0)) or CFrame.new(Char:GetPivot().Position + Vector3.new(0, 1, 0));
                    v450.whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                    local u452 = play(FallExplosion, v450);
                    local Bind = p446.Bind;

                    if u452 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 2177
                            -- upvalues: Bind (copy), u452 (copy)
                            if not (Bind.Parent or Bind:GetAttribute("Done")) then
                                u452:Release();
                            end;
                        end);
                    end;

                    u452:SetTime(0.1);
                    u348(p446.Pos or Char, { Char }, u452);
                    local v453 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");
                    local v454 = Char and (Char.Parent and Char:GetPivot().Position);

                    if not v454 then
                        if typeof(p446.Pos) == "Vector3" then
                            v454 = p446.Pos;
                        else
                            v454 = false;
                        end;
                    end;

                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if v453 and (v454 and ((v453.Position - v454).Magnitude < 20 and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable)) then
                        local CameraMinZoomDistance = plr.CameraMinZoomDistance;
                        local CameraMaxZoomDistance = plr.CameraMaxZoomDistance;
                        local math_clamp_ret = math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude, CameraMinZoomDistance, CameraMaxZoomDistance);
                        local math_min_ret = math.min(30, CameraMaxZoomDistance);

                        if math_clamp_ret < math_min_ret - 1 then
                            local UserInputService = game:GetService("UserInputService");
                            local u455 = false;
                            local u457 = UserInputService.InputChanged:Connect(function(p456) -- Line: 2196
                                -- upvalues: u455 (ref)
                                if p456.UserInputType == Enum.UserInputType.MouseWheel then
                                    u455 = true;
                                end;
                            end);
                            local u459 = UserInputService.InputBegan:Connect(function(p458) -- Line: 2201
                                -- upvalues: u455 (ref)
                                if p458.KeyCode == Enum.KeyCode.I or (p458.KeyCode == Enum.KeyCode.O or p458.KeyCode == Enum.KeyCode.ButtonR3) then
                                    u455 = true;
                                end;
                            end);
                            local u460 = UserInputService.TouchPinch:Connect(function() -- Line: 2206
                                -- upvalues: u455 (ref)
                                u455 = true;
                            end);
                            local os_clock_ret = os.clock();
                            local u461 = "SkyHighLandZoom" .. tostring(os_clock_ret);
                            local u462 = false;
                            local u463 = nil;
                            game:GetService("RunService"):BindToRenderStep(u461, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 2212
                                -- upvalues: os_clock_ret (copy), u462 (ref), plr (ref), math_clamp_ret (copy), math_min_ret (copy), CameraMinZoomDistance (copy), u463 (ref), u455 (ref), CameraMaxZoomDistance (copy), workspace_CurrentCamera (copy), u461 (copy), u457 (copy), u459 (copy), u460 (copy)
                                local v464 = os.clock() - os_clock_ret;

                                if not u462 then
                                    local math_clamp_ret2 = math.clamp(v464 / 0.3, 0, 1);
                                    local v465 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                                    plr.CameraMinZoomDistance = math_clamp_ret + (math_min_ret - math_clamp_ret) * v465;

                                    if v465 >= 1 then
                                        u462 = true;
                                        plr.CameraMinZoomDistance = CameraMinZoomDistance;
                                    end;
                                end;

                                local math_clamp_ret2 = math.clamp((v464 - 1.3) / 0.8, 0, 1);
                                local v466 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                                local v467 = 1 - (1 - math.clamp(v464 / 0.4, 0, 1)) ^ 3;

                                if v466 > 0 and u463 == nil then
                                    u463 = not u455 and plr.CameraMaxZoomDistance == CameraMaxZoomDistance;
                                end;

                                if u463 then
                                    plr.CameraMaxZoomDistance = math_min_ret + (math_clamp_ret - math_min_ret) * v466;
                                end;

                                if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                    local CFrame2 = workspace_CurrentCamera.CFrame;
                                    local v468 = v467 * 6 * (1 - v466) * math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude / math_min_ret, 0, 1);
                                    workspace_CurrentCamera.CFrame = CFrame2 + Vector3.new(0, v468, 0);
                                end;

                                if v466 >= 1 then
                                    game:GetService("RunService"):UnbindFromRenderStep(u461);
                                    u457:Disconnect();
                                    u459:Disconnect();
                                    u460:Disconnect();

                                    if u463 then
                                        plr.CameraMaxZoomDistance = CameraMaxZoomDistance;
                                    end;
                                end;
                            end);
                        end;
                    end;

                    return CONTINUE;
                end;
            end,

            StayPut = function(p469, p470, p471, p472) -- Line: 2253, Name: StayPut
                -- upvalues: u273 (ref), u274 (ref), u348 (copy), plr (copy), CONTINUE (copy)
                u273 = u273 or {};
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if not u274 then
                    u274 = function(p473) -- Line: 2258
                        -- upvalues: u273 (ref)
                        local v474 = u273[p473];

                        if not v474 then
                            return;
                        end;

                        u273[p473] = nil;
                        v474.broken = true;
                        local RightVector = v474.origin.RightVector;
                        local LookVector = v474.origin.LookVector;

                        for _, v in ipairs(v474.walls) do
                            local u475 = v;

                            for _, child in ipairs(v.model:GetChildren()) do
                                if child:IsA("BasePart") then
                                    child.CollisionGroup = "nocol";
                                    child.CanTouch = false;
                                    child.Massless = false;
                                    child.CanCollide = true;
                                    child.Anchored = false;
                                    local v476 = RightVector * u475.side * math.random(90, 150);
                                    local math_random_ret = math.random(30, 70);
                                    child.AssemblyLinearVelocity = v476 + Vector3.new(0, math_random_ret, 0) + LookVector * math.random(-15, 30);
                                    local math_random_ret2 = math.random(-25, 25);
                                    local math_random_ret3 = math.random(-25, 25);
                                    child.AssemblyAngularVelocity = Vector3.new(math_random_ret2, math_random_ret3, math.random(-25, 25));
                                end;
                            end;

                            task.delay(2.5, function() -- Line: 2279
                                -- upvalues: u475 (copy)
                                for _, child in ipairs(u475.model:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        game:GetService("TweenService"):Create(child, TweenInfo.new(0.6), {
                                            Transparency = 1
                                        }):Play();
                                    end;
                                end;

                                game:GetService("Debris"):AddItem(u475.model, 0.7);
                            end);
                        end;
                    end;
                end;

                if p469.Stage == "slam" and not u273[p469.Key] then
                    local Origin = p469.Origin;
                    local RightVector = Origin.RightVector;
                    local UpVector = Origin.UpVector;
                    local LookVector = Origin.LookVector;
                    local u477 = {
                        origin = Origin,
                        walls = {}
                    };
                    u273[p469.Key] = u477;

                    for _, v in ipairs({ -1, 1 }) do
                        local u478 = game.ReplicatedStorage.Resources.Zombie.StayPutWall:Clone();
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown, workspace.CurrentCamera };
                        local u479 = workspace:Raycast((Origin * CFrame.new(v * (p469.Gap / 2 + 13), p469.Ground + 4, -(p469.Near + 13))).Position, Vector3.new(0, -12, 0), RaycastParams_new_ret) or workspace:Raycast((Origin * CFrame.new(v * p469.Gap / 2, p469.Ground + 4, -(p469.Near + 13))).Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
                        local v480;

                        if u479 then
                            local v481 = nil;
                            local v482;

                            if u479.Instance:IsA("Terrain") then
                                local success, result = pcall(function() -- Line: 2306
                                    -- upvalues: u479 (copy)
                                    return workspace.Terrain:GetMaterialColor(u479.Material);
                                end);
                                v482 = success and result and result or nil;
                            else
                                v482 = u479.Instance.Color;
                                v481 = u479.Instance.MaterialVariant;
                            end;

                            v480 = v;

                            for _, child in ipairs(u478:GetChildren()) do
                                if child:IsA("BasePart") then
                                    child.Material = u479.Material;

                                    if v482 then
                                        child.Color = v482;
                                    end;

                                    if v481 then
                                        child.MaterialVariant = v481;
                                    end;
                                end;
                            end;
                        else
                            v480 = v;
                        end;

                        local Position = (Origin * CFrame.new(v480 * (p469.Gap / 2 + 1.5), p469.Ground + 13, -(p469.Near + 13))).Position;
                        local CFrame_fromMatrix_ret = CFrame.fromMatrix(Position, LookVector, RightVector * v480, LookVector:Cross(RightVector * v480));
                        local v483 = Origin * CFrame.new(v480 * p469.Gap / 2, p469.Ground, 0);
                        local u484 = Destruction.RideKeep(v483);
                        local u485 = v483:ToObjectSpace(CFrame_fromMatrix_ret);
                        local u486 = -v480 * 1.5707963267948966;
                        u478:PivotTo(v483 * CFrame.Angles(0, 0, u486) * u485);
                        local Pivot = u478:GetPivot();
                        local u487 = {};

                        for _, v2 in ipairs({ -1, 1 }) do
                            local v488 = v2;
                            local v489 = {};

                            for _, v3 in ipairs({ -1, 1 }) do
                                local v490 = Pivot * CFrame_fromMatrix_ret:PointToObjectSpace(Position + LookVector * (13 * v488) + UpVector * (13 * v3));
                                local v491 = nil;
                                local v492 = nil;

                                for _, child in ipairs(u478:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        local Magnitude = (child.Position - v490).Magnitude;

                                        if not v491 or Magnitude < v491 then
                                            v492 = child;
                                            v491 = Magnitude;
                                        end;
                                    end;
                                end;

                                if v492 then
                                    local Attachment = Instance.new("Attachment");
                                    Attachment.Parent = v492;
                                    Attachment.WorldPosition = v490;
                                    table.insert(v489, Attachment);
                                end;
                            end;

                            if #v489 == 2 then
                                local Trail = Instance.new("Trail");
                                Trail.Attachment0 = v489[1];
                                Trail.Attachment1 = v489[2];
                                Trail.Texture = "rbxassetid://15939897388";
                                Trail.TextureMode = Enum.TextureMode.Stretch;
                                Trail.Color = ColorSequence.new(v489[1].Parent.Color:Lerp(Color3.new(1, 1, 1), 0.5));
                                Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
                                Trail.Lifetime = 0.2;
                                Trail.MinLength = 0.05;
                                Trail.FaceCamera = false;
                                Trail.LightEmission = 1;
                                Trail.Parent = v489[1].Parent;
                                table.insert(u487, { Trail, v489[1], v489[2] });
                            end;
                        end;

                        u478.Parent = workspace.Thrown;
                        table.insert(u477.walls, {
                            model = u478,
                            side = v480
                        });
                        u478:SetAttribute("StayPutKey", p469.Key);
                        u478:SetAttribute("StayPutSide", v480);
                        task.spawn(function() -- Line: 2375
                            -- upvalues: u478 (copy), u477 (copy), Destruction (copy), u484 (copy), u486 (copy), u485 (copy), u487 (copy)
                            local os_clock_ret = os.clock();

                            while u478.Parent and not u477.broken do
                                local v493 = (os.clock() - os_clock_ret) / 0.22;
                                local math_clamp_ret = math.clamp(v493, 0, 1);
                                local Value = game:GetService("TweenService"):GetValue(math_clamp_ret, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
                                u478:PivotTo(Destruction.RideGet(u484) * CFrame.Angles(0, 0, u486 * (1 - Value)) * u485);

                                if math_clamp_ret >= 1 then
                                    break;
                                end;

                                game:GetService("RunService").RenderStepped:Wait();
                            end;

                            for _, v2 in ipairs(u487) do
                                v2[1].Enabled = false;

                                for _, v3 in ipairs(v2) do
                                    game:GetService("Debris"):AddItem(v3, 0.4);
                                end;
                            end;
                        end);
                    end;

                    local Key = p469.Key;
                    task.delay(6, function() -- Line: 2395
                        -- upvalues: u274 (ref), Key (copy)
                        u274(Key);
                    end);
                elseif p469.Stage == "pulling" then
                    local u494 = u273[p469.Key];

                    if u494 and not u494.broken then
                        local RightVector = u494.origin.RightVector;
                        local v495;

                        if typeof(p469.Char) == "Instance" then
                            v495 = p469.Char:FindFirstChild("HumanoidRootPart");
                        else
                            v495 = false;
                        end;

                        local v496 = v495 and v495.Position + v495.CFrame.LookVector * 2 or u494.origin.Position;
                        local u497 = {};

                        for _, v in ipairs(u494.walls) do
                            local v498 = v;

                            for _, child in ipairs(v.model:GetChildren()) do
                                if child:IsA("BasePart") then
                                    local v499 = {
                                        p = child,
                                        base = Destruction.RideKeep(child.CFrame),
                                        side = v498.side,
                                        d = (child.Position - v496).Magnitude
                                    };
                                    table.insert(u497, v499);
                                end;
                            end;
                        end;

                        local v500 = (1 / 0);

                        for _, v in ipairs(u497) do
                            v500 = math.min(v500, v.d);
                        end;

                        for _, v in ipairs(u497) do
                            v.delay = (v.d - v500) / 60;
                            v.fall = math.clamp(1 - (v.d - v500) / 28, 0.2, 1);
                        end;

                        local os_clock_ret = os.clock();
                        local u501 = nil;
                        u501 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2422
                            -- upvalues: os_clock_ret (copy), u494 (copy), u501 (ref), u497 (copy), Destruction (copy), RightVector (copy)
                            local v502 = os.clock() - os_clock_ret;

                            if u494.broken or (u494.sunk or v502 > 6) then
                                u501:Disconnect();

                                if not u494.broken then
                                    for _, v in ipairs(u497) do
                                        if v.p.Parent then
                                            v.p.CFrame = Destruction.RideGet(v.base);
                                        end;
                                    end;
                                end;

                                return;
                            end;

                            local v503 = math.clamp(v502 / 1.5, 0, 1) * 0.8;

                            for _, v in ipairs(u497) do
                                if v.p.Parent then
                                    local v504 = v502 - v.delay;
                                    local v505 = Destruction.RideGet(v.base) + RightVector * v.side * v503;

                                    if v504 > 0 then
                                        local math_clamp_ret = math.clamp(v504 / 0.7, 0, 1);
                                        local v506 = math_clamp_ret * math_clamp_ret;
                                        local v507 = (v506 * 0.37 + 0.03) * v.fall;
                                        local v508 = math.rad(v506 * 5 + 0.5) * v.fall;
                                        local v509 = math.random() - 0.5;
                                        local v510 = math.random() - 0.5;
                                        local v511 = math.random() - 0.5;
                                        local v512 = Vector3.new(v509, v510, v511) * (2 * v507);
                                        v.p.CFrame = (v505 + v512) * CFrame.Angles((math.random() - 0.5) * 2 * v508, (math.random() - 0.5) * 2 * v508, (math.random() - 0.5) * 2 * v508);
                                    else
                                        v.p.CFrame = v505;
                                    end;
                                end;
                            end;
                        end);
                    end;
                elseif p469.Stage == "break" then
                    u274(p469.Key);
                elseif p469.Stage == "sink" then
                    local u513 = u273[p469.Key];
                    local u514 = {};

                    for _, v in ipairs(type(p469.Walls) == "table" and (p469.Walls or {}) or {}) do
                        if typeof(v) == "Instance" and v:IsA("Model") then
                            table.insert(u514, v);
                        end;
                    end;

                    if u513 and not u513.broken then
                        u273[p469.Key] = nil;
                        u513.sunk = true;

                        if #u514 > 0 then
                            for _, v in ipairs(u513.walls) do
                                v.model:Destroy();
                            end;
                        end;
                    end;

                    if #u514 > 0 or u513 and u513.sunk then
                        task.delay(p469.Delay or 20, function() -- Line: 2474
                            -- upvalues: u514 (copy), u513 (copy), Destruction (copy)
                            local v515 = {};
                            local v516 = {};

                            if #u514 > 0 then
                                v516 = u514;
                            else
                                for _, v in ipairs(u513.walls) do
                                    table.insert(v516, v.model);
                                end;
                            end;

                            for _, v in ipairs(v516) do
                                if v.Parent then
                                    local v517 = {
                                        m = v,
                                        base = #u514 > 0 and v:GetPivot() or Destruction.RideKeep(v:GetPivot())
                                    };
                                    table.insert(v515, v517);
                                end;
                            end;

                            local os_clock_ret = os.clock();

                            while #v515 > 0 do
                                local v518 = os.clock() - os_clock_ret;
                                local v519 = math.clamp(v518 / 0.8, 0, 1) * 0.18;
                                local math_clamp_ret = math.clamp((v518 - 0.8) / 3, 0, 1);
                                local v520 = math_clamp_ret * 30 * math_clamp_ret * (3 - math_clamp_ret * 2);

                                for _, v in ipairs(v515) do
                                    if v.m.Parent then
                                        local v521 = math.random() - 0.5;
                                        local v522 = (math.random() - 0.5) * 0.4;
                                        local v523 = math.random() - 0.5;
                                        local v524 = Vector3.new(v521, v522, v523) * (v519 * 2);
                                        v.m:PivotTo(Destruction.RideGet(v.base) - Vector3.new(0, v520, 0) + v524);
                                    end;
                                end;

                                if math_clamp_ret >= 1 then
                                    break;
                                end;

                                game:GetService("RunService").RenderStepped:Wait();
                            end;

                            for _, v in ipairs(v515) do
                                v.m:Destroy();
                            end;
                        end);
                    end;
                elseif p469.Stage == "dizzy" then
                    local Char = p469.Char;
                    local u525;

                    if typeof(Char) == "Instance" then
                        u525 = Char:FindFirstChild("Head");
                    else
                        u525 = false;
                    end;

                    if not u525 or u348(Char, { Char }) > 1 then
                        return;
                    end;

                    local Token = p469.Token;
                    local u526 = p469.Duration or 7;
                    local u527;

                    if Char == plr.Character then
                        u527 = Instance.new("BlurEffect");
                        u527.Name = "StayPutDazeBlur";
                        u527.Size = 0;
                        u527.Parent = workspace.CurrentCamera;
                    else
                        u527 = nil;
                    end;

                    local Folder = Instance.new("Folder");
                    Folder.Name = "StayPutDizzy";
                    local u528 = {};

                    for i = 1, 4 do
                        local Part = Instance.new("Part");
                        Part.Name = "Star";
                        Part.Size = Vector3.new(0.2, 0.2, 0.2);
                        Part.Transparency = 1;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = false;
                        local Attachment = Instance.new("Attachment");
                        Attachment.Position = Vector3.new(0, 0.09, 0);
                        Attachment.Parent = Part;
                        local Attachment2 = Instance.new("Attachment");
                        Attachment2.Position = Vector3.new(0, -0.09, 0);
                        Attachment2.Parent = Part;
                        local Trail = Instance.new("Trail");
                        Trail.Attachment0 = Attachment;
                        Trail.Attachment1 = Attachment2;
                        Trail.Color = ColorSequence.new(Color3.fromRGB(255, 240, 120), Color3.fromRGB(255, 190, 40));
                        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) });
                        Trail.WidthScale = NumberSequence.new(1, 0.2);
                        Trail.Lifetime = 0.22;
                        Trail.LightEmission = 1;
                        Trail.Brightness = 2.5;
                        Trail.LightInfluence = 0;
                        Trail.FaceCamera = true;
                        Trail.MinLength = 0;
                        Trail.Parent = Part;
                        local BillboardGui = Instance.new("BillboardGui");
                        BillboardGui.Size = UDim2.fromScale(0.75, 0.75);
                        BillboardGui.LightInfluence = 0;
                        BillboardGui.Brightness = 3;
                        BillboardGui.Adornee = Part;
                        BillboardGui.Parent = Part;
                        local TextLabel = Instance.new("TextLabel");
                        TextLabel.BackgroundTransparency = 1;
                        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        TextLabel.Position = UDim2.fromScale(0.5, 0.5);
                        TextLabel.Size = UDim2.fromScale(0, 0);
                        TextLabel.Font = Enum.Font.GothamBlack;
                        TextLabel.Text = "★";
                        TextLabel.TextScaled = true;
                        TextLabel.TextColor3 = Color3.fromRGB(255, 236, 90);
                        local UIStroke = Instance.new("UIStroke");
                        UIStroke.Color = Color3.fromRGB(150, 85, 0);
                        UIStroke.Parent = TextLabel;
                        TextLabel.Parent = BillboardGui;
                        Part.Parent = Folder;
                        u528[i] = {
                            part = Part,
                            label = TextLabel,
                            trail = Trail,
                            stroke = UIStroke
                        };
                        local _ = i;
                    end;

                    local v529 = 0;

                    for _, child in ipairs(Char:GetChildren()) do
                        local v530 = child:IsA("Accessory") and child:FindFirstChild("Handle");

                        if v530 and v530:IsA("BasePart") then
                            local CFrame2 = v530.CFrame;
                            local Size = v530.Size;
                            local v531 = v530.Position.Y + 0.5 * (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) - (u525.Position.Y + u525.Size.Y * 0.5);

                            if v529 < v531 and v531 < 4 then
                                v529 = v531;
                            end;
                        end;
                    end;

                    local math_min_ret = math.min(v529, 2.5);
                    local os_clock_ret = os.clock();
                    local u532 = Char:GetAttribute("StayPutDaze") == Token;
                    local u533 = nil;

                    local function u544(p534) -- Line: 2596
                        -- upvalues: os_clock_ret (copy), u533 (ref), u525 (copy), math_min_ret (ref), u527 (ref), u528 (copy)
                        local v535 = p534 - os_clock_ret;
                        local v536 = u533 and 1 - math.clamp((p534 - u533) / 0.5, 0, 1) or math.clamp(v535 / 0.2, 0, 1);
                        local v537 = u525.Position + Vector3.new(0, u525.Size.Y * 0.5 + math_min_ret + 0.6, 0);

                        if u527 then
                            u527.Size = v536 * (math.sin(v535 * 2.2) * 3 + 8);
                        end;

                        local CFrame_Angles_ret = CFrame.Angles(math.sin(v535 * 1.7) * 0.25, 0, math.cos(v535 * 1.3) * 0.25);

                        for i, v in ipairs(u528) do
                            local v538 = v535 * 5.654866776461628 + (i - 1) * 3.141592653589793 * 2 / 4;
                            local v539 = math.cos(v538) * 1.35;
                            local v540 = math.sin(v535 * 6 + i) * 0.08;
                            local v541 = math.sin(v538) * 1.35;
                            local v542 = CFrame_Angles_ret * Vector3.new(v539, v540, v541);
                            v.part.CFrame = CFrame.new(v537 + v542);
                            local v543 = v536 * (math.sin(v535 * 10 + i * 1.7) * 0.15 + 0.85);
                            v.label.Size = UDim2.fromScale(v543, v543);
                            v.label.Rotation = (v535 * 180 + i * 40) % 360;
                            v.stroke.Thickness = math.clamp(v.label.AbsoluteSize.Y / 16, 0.5, 3);
                        end;
                    end;

                    u544(os_clock_ret);
                    Folder.Parent = workspace.Thrown;
                    local u545 = nil;
                    u545 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2617
                        -- upvalues: Char (copy), Token (copy), u532 (ref), u533 (ref), u525 (copy), os_clock_ret (copy), u526 (copy), u528 (copy), u545 (ref), u527 (ref), Folder (copy), u544 (copy)
                        local os_clock_ret2 = os.clock();
                        local Attribute = Char:GetAttribute("StayPutDaze");

                        if Attribute == Token then
                            u532 = true;
                        end;

                        if not u533 then
                            local v546 = Char:FindFirstChildOfClass("Humanoid");

                            if not (u525.Parent and (Char.Parent and (v546 and (v546.Health > 0 and (not u532 or Attribute == Token)))) and ((u532 or os_clock_ret2 - os_clock_ret <= 1) and os_clock_ret2 - os_clock_ret <= u526 + 0.5)) then
                                u533 = os_clock_ret2;

                                for _, v in ipairs(u528) do
                                    v.trail.Enabled = false;
                                end;
                            end;
                        end;

                        if not u533 or os_clock_ret2 - u533 <= 0.5 then
                            if u525.Parent then
                                u544(os_clock_ret2);
                            end;

                            return;
                        end;

                        u545:Disconnect();

                        if u527 then
                            u527:Destroy();
                        end;

                        for _, v in ipairs(u528) do
                            v.label.Visible = false;
                        end;

                        game:GetService("Debris"):AddItem(Folder, 0.3);
                    end);
                end;

                return CONTINUE;
            end,

            StayPutVFX = function(p547, p548, p549, p550) -- Line: 2652, Name: StayPutVFX
                -- upvalues: u348 (copy), CONTINUE (copy)
                local Char = p547.Char;

                if Char and Char.Parent then
                    local VFXCorePlayer = require(game.ReplicatedStorage.Resources.Zombie.StayPutVFX.VFXCorePlayer);

                    if u348(Char, { Char }) > 1 then
                        return;
                    end;

                    local WithoutTheSMMM = game.ReplicatedStorage.Resources.Zombie.StayPutVFX.Skills.WithoutTheSMMM;

                    local function branchFolder() -- Line: 2661
                        -- upvalues: WithoutTheSMMM (copy)
                        local v551 = workspace.Thrown:FindFirstChild(WithoutTheSMMM.Name);

                        if v551 then
                            v551 = v551:FindFirstChild("Branch 1");
                        end;

                        return v551;
                    end;

                    local v552 = {};
                    local v553 = workspace.Thrown:FindFirstChild(WithoutTheSMMM.Name);

                    if v553 then
                        v553 = v553:FindFirstChild("Branch 1");
                    end;

                    if v553 then
                        local l_ipairs = ipairs;
                        local v554 = workspace.Thrown:FindFirstChild(WithoutTheSMMM.Name);

                        if v554 then
                            v554 = v554:FindFirstChild("Branch 1");
                        end;

                        for _, child in l_ipairs(v554:GetChildren()) do
                            v552[child] = true;
                        end;
                    end;

                    local u555 = VFXCorePlayer.play(WithoutTheSMMM, {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        character = Char,
                        parent = workspace.Thrown,
                        refs = {
                            Shine = "Axe>HandleR"
                        },
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                    local v556 = nil;
                    local v557 = workspace.Thrown:FindFirstChild(WithoutTheSMMM.Name);

                    if v557 then
                        v557 = v557:FindFirstChild("Branch 1");
                    end;

                    if v557 then
                        local l_ipairs = ipairs;
                        local v558 = workspace.Thrown:FindFirstChild(WithoutTheSMMM.Name);

                        if v558 then
                            v558 = v558:FindFirstChild("Branch 1");
                        end;

                        for _, child in l_ipairs(v558:GetChildren()) do
                            if not v552[child] then
                                v556 = child;
                            end;
                        end;
                    end;

                    u348(Char, { Char }, u555);
                    local Key = p547.Key;

                    if v556 and Key then
                        local u559 = {
                            xdleft = -1,
                            xdright = 1
                        };
                        v556.ChildAdded:Connect(function(p560) -- Line: 2692
                            -- upvalues: u559 (copy), Key (copy)
                            local v561 = u559[p560.Name];

                            if v561 then
                                for _, child in ipairs(workspace.Thrown:GetChildren()) do
                                    if child:GetAttribute("StayPutKey") == Key and child:GetAttribute("StayPutSide") == v561 then
                                        local v562 = child:FindFirstChildWhichIsA("BasePart");

                                        if v562 then
                                            local ColorSequence_new_ret = ColorSequence.new(v562.Color);

                                            for _, descendant in ipairs(p560:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant.Color = ColorSequence_new_ret;
                                                end;
                                            end;

                                            return;
                                        end;

                                        break;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    local Bind = p547.Bind;
                    local os_clock_ret = os.clock();

                    if u555 and Bind then
                        Bind.AncestryChanged:Connect(function() -- Line: 2715
                            -- upvalues: Bind (copy), os_clock_ret (copy), u555 (copy)
                            if not Bind.Parent and os.clock() - os_clock_ret < 3.7 then
                                u555:Release();
                            end;
                        end);
                    end;
                end;

                return CONTINUE;
            end,

            DevastationCharge = function(p563, p564, p565, p566) -- Line: 2726, Name: DevastationCharge
                -- upvalues: u280 (ref), ts (copy), plr (copy), Debris (copy), u281 (ref), CONTINUE (copy)
                local Char = p563.Char;
                task.spawn(function() -- Line: 2729
                    -- upvalues: u280 (ref)
                    local u567 = {};

                    for _, v in ipairs({ 73117500083291, 70810908349660, 140482199722937 }) do
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. v;
                        table.insert(u567, Animation);
                    end;

                    u280 = u280 or {};

                    for _, v in ipairs({ 123102122719197, 140464137294773, 133630774046252, 121712159647507, 125702631013921, 112222134800329, 98241825515844 }) do
                        local v568 = u280[v];

                        if not (v568 and v568.Parent) then
                            v568 = Instance.new("Sound");
                            v568.SoundId = "rbxassetid://" .. v;
                            v568.Parent = workspace.Terrain;
                            u280[v] = v568;
                        end;

                        table.insert(u567, v568);
                    end;

                    pcall(function() -- Line: 2747
                        -- upvalues: u567 (copy)
                        game:GetService("ContentProvider"):PreloadAsync(u567);
                    end);
                end);
                local Bind = p563.Bind;

                if typeof(Bind) == "Instance" then
                    local os_clock_ret = os.clock();
                    local u569 = nil;
                    local u570 = nil;
                    local u571 = nil;
                    local u572 = false;
                    local u573 = false;
                    local u574 = false;

                    local function u580(p575, p576, p577) -- Line: 2757
                        -- upvalues: u570 (ref), ts (ref), u569 (ref)
                        if u570 then
                            u570:Cancel();
                        end;

                        u570 = ts:Create(u569, TweenInfo.new(p576, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Volume = p575
                        });

                        if p577 then
                            local u578 = u569;
                            u570.Completed:Connect(function(p579) -- Line: 2764
                                -- upvalues: u578 (copy)
                                if p579 == Enum.PlaybackState.Completed then
                                    u578:Stop();
                                end;
                            end);
                        end;

                        u570:Play();
                    end;

                    local function v586() -- Line: 2772
                        -- upvalues: u573 (ref), Bind (copy), plr (ref), Char (copy), u574 (ref), u571 (ref), u569 (ref), u572 (ref), u570 (ref), ts (ref), Debris (ref), os_clock_ret (copy), u580 (copy)
                        if u573 or not Bind.Parent then
                            return;
                        end;

                        local Attribute = Bind:GetAttribute("Music");
                        local Character = plr.Character;
                        local v581;

                        if Attribute == nil or Character == nil then
                            v581 = false;
                        else
                            v581 = Character == Char and true or string.find("|" .. Attribute .. "|", "|" .. Character.Name .. "|", 1, true) ~= nil;
                        end;

                        local v582 = v581 and workspace or Char and Char:FindFirstChild("HumanoidRootPart");
                        local v583;

                        if Attribute == nil then
                            v583 = false;
                        else
                            v583 = v582 ~= nil;
                        end;

                        if u574 and not v583 then
                            return;
                        end;

                        u571 = v581 and 1.5 or 0.5;
                        local v584 = u571 * (plr:GetAttribute("S_SFXVolume") or 1);

                        if v583 and (u569 and u569.Parent ~= v582) then
                            u569.Parent = v582;

                            if u572 then
                                if u570 then
                                    u570:Cancel();
                                end;

                                u570 = ts:Create(u569, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Volume = v584
                                });
                                u570:Play();
                            end;
                        end;

                        if v583 == u572 then
                            return;
                        end;

                        u572 = v583;

                        if not u572 then
                            if u569 then
                                u580(0, 0.5, true);
                            end;

                            return;
                        end;

                        if not u569 then
                            u569 = Instance.new("Sound");
                            u569.Name = "DevastationMusic";
                            u569.SoundId = "rbxassetid://125702631013921";
                            u569.RollOffMinDistance = 40;
                            u569.RollOffMaxDistance = 600;
                            u569.Volume = 0;
                            u569.Parent = v582;
                            Debris:AddItem(u569, 20);
                        end;

                        if not u569.IsPlaying then
                            u569.TimePosition = os.clock() - os_clock_ret;
                            u569:Play();

                            if not u569.IsLoaded then
                                local u585 = u569;
                                u585.Loaded:Once(function() -- Line: 2812
                                    -- upvalues: u585 (copy), os_clock_ret (ref)
                                    if u585.IsPlaying then
                                        u585.TimePosition = os.clock() - os_clock_ret;
                                    end;
                                end);
                            end;
                        end;

                        if u570 then
                            u570:Cancel();
                        end;

                        u570 = ts:Create(u569, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Volume = v584
                        });
                        u570:Play();
                    end;

                    local function v587() -- Line: 2824
                        -- upvalues: Bind (copy), u574 (ref)
                        if Bind:GetAttribute("Cinematic") then
                            u574 = true;
                        end;
                    end;

                    Bind:GetAttributeChangedSignal("Music"):Connect(v586);
                    Bind:GetAttributeChangedSignal("Cinematic"):Connect(v587);
                    local u589 = plr:GetAttributeChangedSignal("S_SFXVolume"):Connect(function() -- Line: 2831
                        -- upvalues: u572 (ref), u569 (ref), u571 (ref), plr (ref), u570 (ref), ts (ref)
                        if u572 and (u569 and u571) then
                            local v588 = u571 * (plr:GetAttribute("S_SFXVolume") or 1);

                            if u570 then
                                u570:Cancel();
                            end;

                            u570 = ts:Create(u569, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Volume = v588
                            });
                            u570:Play();
                        end;
                    end);

                    local function u591(p590) -- Line: 2836
                        -- upvalues: u574 (ref), u572 (ref), u569 (ref), u580 (copy), plr (ref), Debris (ref)
                        if u574 or not u572 then
                            return;
                        end;

                        u572 = false;

                        if u569 then
                            u580(0, 0.4, true);
                        end;

                        if p590 then
                            local Sound = Instance.new("Sound");
                            Sound.Name = "DevastationRiff";
                            Sound.SoundId = "rbxassetid://112222134800329";
                            Sound.RollOffMinDistance = 40;
                            Sound.RollOffMaxDistance = 600;
                            Sound.Volume = (u569 and u569.Parent ~= workspace and 0.5 or 1.5) * (plr:GetAttribute("S_SFXVolume") or 1);
                            Sound.Parent = u569 and u569.Parent or workspace;
                            Sound:Play();
                            Debris:AddItem(Sound, 4);
                        end;
                    end;

                    Bind:GetAttributeChangedSignal("Early"):Connect(function() -- Line: 2856
                        -- upvalues: Bind (copy), u591 (copy), u573 (ref)
                        if Bind:GetAttribute("Early") then
                            u591(true);
                            u573 = true;
                        end;
                    end);
                    Bind:GetAttributeChangedSignal("Riff"):Connect(function() -- Line: 2862
                        -- upvalues: Bind (copy), u591 (copy), u573 (ref)
                        if Bind:GetAttribute("Riff") then
                            u591(true);
                            u573 = true;
                        end;
                    end);

                    if Bind:GetAttribute("Cinematic") then
                        u574 = true;
                    end;

                    v586();
                    Bind.AncestryChanged:Connect(function() -- Line: 2870
                        -- upvalues: Bind (copy), u589 (copy), u591 (copy), u573 (ref)
                        if not Bind.Parent then
                            u589:Disconnect();
                            u591(u573 or Bind:GetAttribute("Early") == true);
                        end;
                    end);
                end;

                local JustCharge = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("JustCharge");

                if Char and (Char.Parent and JustCharge) then
                    local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);

                    if not u281 or u281.skill ~= JustCharge then
                        local success, result = pcall(require, JustCharge);
                        local success2, result2 = pcall(function() -- Line: 2884
                            -- upvalues: result (copy)
                            return game:GetService("HttpService"):JSONDecode(result.data);
                        end);
                        u281 = {
                            skill = JustCharge,
                            decoded = success and (success2 and result2) or nil,
                            modules = success and result.modules or nil
                        };
                    end;

                    local decoded = u281.decoded;

                    if decoded and decoded.branches then
                        JustCharge = table.clone(decoded);
                        JustCharge.modules = u281.modules;
                        JustCharge.branches = {};

                        for i, v in pairs(decoded.branches) do
                            local table_clone_ret = table.clone(v);
                            table_clone_ret.layers = {};

                            for i2, v2 in ipairs(v.layers or {}) do
                                local table_clone_ret2 = table.clone(v2);
                                table_clone_ret2.blocks = {};

                                for i3, v3 in ipairs(v2.blocks or {}) do
                                    local v592;

                                    if v3.name == "Spinning" and (not v3.customName and (v3.time or 0) >= 4.5) then
                                        v592 = table.clone(v3);
                                        v592.customName = "SpinningSlash";
                                    else
                                        v592 = v3;
                                    end;

                                    table_clone_ret2.blocks[i3] = v592;
                                end;

                                table_clone_ret.layers[i2] = table_clone_ret2;
                            end;

                            JustCharge.branches[i] = table_clone_ret;
                        end;
                    end;

                    local u593 = VFXCorePlayer.play(JustCharge, {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        character = Char,
                        parent = workspace.Thrown,
                        refs = {
                            BurstEmit = "Axe>HandleR",
                            HitVfx = "Axe>HandleR",
                            windsmooth = "Axe>HandleR",
                            SmokeTemplateReal = "Axe>HandleR",
                            ParticleSequence = "Axe>HandleR"
                        },
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                    local Bind2 = p563.Bind;
                    local os_clock_ret = os.clock();

                    if u593 and Bind2 then
                        local function v594() -- Line: 2932
                            -- upvalues: Bind2 (copy), u593 (copy)
                            if Bind2:GetAttribute("Cinematic") then
                                for _, v in ipairs({ "Shoot", "CameraShake", "ExplosionShockwave", "SpinningSlash" }) do
                                    u593:Cancel(v);
                                end;
                            end;
                        end;

                        v594();
                        Bind2:GetAttributeChangedSignal("Cinematic"):Connect(v594);
                        local u595 = false;

                        local function v596() -- Line: 2942
                            -- upvalues: u595 (ref), os_clock_ret (copy), u593 (copy)
                            if u595 then
                                return;
                            end;

                            u595 = true;

                            if os.clock() - os_clock_ret < 7.2 then
                                u593:Release();
                            end;
                        end;

                        Bind2:GetAttributeChangedSignal("Early"):Connect(v596);

                        if Bind2.Parent and not Bind2:GetAttribute("Early") then
                            Bind2.AncestryChanged:Connect(function() -- Line: 2955
                                -- upvalues: Bind2 (copy), u595 (ref), os_clock_ret (copy), u593 (copy)
                                if not Bind2.Parent then
                                    if u595 then
                                        return;
                                    end;

                                    u595 = true;

                                    if os.clock() - os_clock_ret < 7.2 then
                                        u593:Release();
                                    end;
                                end;
                            end);
                        elseif not u595 then
                            u595 = true;

                            if os.clock() - os_clock_ret < 7.2 then
                                u593:Release();
                            end;
                        end;
                    end;
                end;

                return CONTINUE;
            end
        };

        function u597.DevastationCamera(u598, u599, p600, p601) -- Line: 2967
            -- upvalues: u275 (ref), cutscenes (copy), plr (copy), ts (copy), Debris (copy), u276 (ref), u597 (copy), lerp (copy), CONTINUE (copy)
            local u602 = 0;
            local u603 = nil;
            local u604 = nil;
            local u605 = false;
            local u606 = u275 or require(cutscenes.Devastation);

            if not u275 then
                u275 = u606;
            end;

            local Bind = u598.Bind;
            u598.StartKey = u598.StartKey or require(game.ReplicatedStorage.Destruction).RideKeep(u598.Start);
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local Char = u598.Char;
            local v607 = plr.Character and table.find(u598.Whitelist, plr.Character);
            local u608;

            if plr.Character == nil or v607 == nil then
                u608 = false;
            else
                u608 = plr.Character ~= u598.Char;
            end;

            local u609;

            if u608 then
                u609 = plr.Character ~= u598.Whitelist[1];
            else
                u609 = u608;
            end;

            local v610 = v607 and workspace;

            if not v610 then
                if Char then
                    v610 = Char.PrimaryPart;
                else
                    v610 = Char;
                end;
            end;

            if v610 and (Bind and Bind.Parent) then
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://123102122719197",
                    Volume = 1,
                    Parent = v610
                });
                shared_sfx_ret:Play();
                local u611 = tick();
                Bind.AncestryChanged:Connect(function() -- Line: 2995
                    -- upvalues: Bind (copy), u611 (copy), shared_sfx_ret (copy), ts (ref), Debris (ref)
                    if not (Bind.Parent or (tick() - u611 >= 6.5 or not shared_sfx_ret.Parent)) then
                        ts:Create(shared_sfx_ret, TweenInfo.new(0.5), {
                            Volume = 0
                        }):Play();
                        Debris:AddItem(shared_sfx_ret, 0.5);
                    end;
                end);
            end;

            local success, result = pcall(require, game.ReplicatedStorage.Resources.Zombie.DevastationCutscene);

            if v607 then
                u276 = {
                    bind = Bind,
                    char = Char
                };
                shared.SetCore(false, nil, true);
                local u612 = nil;

                if success then
                    local success2, result2 = pcall(result.view, Char);

                    if success2 then
                        u612 = result2;
                    else
                        warn(result2);
                    end;
                end;

                local u613 = tick();
                local Character = plr.Character;
                local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
                local FieldOfView = workspace_CurrentCamera.FieldOfView;

                local function _(p614) -- Line: 3029
                    local v615 = p614.Parent and p614.Parent:FindFirstChildOfClass("Humanoid");

                    return p614.Position + p614.CFrame:VectorToWorldSpace(Vector3.new(0, 1.5, 0) + (v615 and v615.CameraOffset or Vector3.new(0, 0, 0)));
                end;

                local u616;

                if Character == Char then
                    u616 = HumanoidRootPart ~= nil;
                else
                    u616 = false;
                end;

                local u617 = 12.5;
                local u618 = 0.24434609527920614;

                if HumanoidRootPart then
                    local Position = workspace_CurrentCamera.CFrame.Position;
                    local v619 = HumanoidRootPart.Parent and HumanoidRootPart.Parent:FindFirstChildOfClass("Humanoid");
                    local v620 = Position - (HumanoidRootPart.Position + HumanoidRootPart.CFrame:VectorToWorldSpace(Vector3.new(0, 1.5, 0) + (v619 and v619.CameraOffset or Vector3.new(0, 0, 0))));

                    if v620.Magnitude > 0.05 then
                        u617 = v620.Magnitude;
                        local math_asin_ret = math.asin(v620.Unit.Y);
                        local math_deg_ret = math.deg(math_asin_ret);
                        local math_clamp_ret = math.clamp(math_deg_ret, 8, 20);
                        u618 = math.rad(math_clamp_ret);
                    end;
                end;

                u604 = game:GetService("RunService").RenderStepped:Connect(function(p621) -- Line: 3042
                    -- upvalues: u602 (ref), Bind (copy), u603 (ref), u606 (copy), u608 (copy), u609 (copy), u598 (copy), Character (copy), Char (copy), u612 (ref), u605 (ref), u597 (ref), u599 (copy), u613 (copy), workspace_CurrentCamera (copy), u616 (copy), u618 (ref), u617 (ref), FieldOfView (copy), lerp (ref), u604 (ref), plr (ref), ts (ref)
                    u602 = u602 + p621 * 60;

                    if Bind:GetAttribute("CutFreeze") then
                        u603 = u603 or u602;
                    else
                        u603 = nil;
                    end;

                    local math_ceil_ret = math.ceil(u603 or u602);
                    local v622 = tonumber(math_ceil_ret);
                    local v623 = u606[v622];

                    if u608 and (v622 >= 270 and not Bind:GetAttribute("VictimDone")) then
                        Bind:SetAttribute("VictimDone", true);
                    end;

                    if u609 and (u598.CutAt and (u602 >= u598.CutAt * 60 and not Bind:GetAttribute("VictimDone"))) then
                        Bind:SetAttribute("VictimDone", true);
                    end;

                    if v623 and (v622 <= 406 and (Bind.Parent and (Character.Parent and (Char.PrimaryPart and not (u608 and Bind:GetAttribute("VictimDone")))))) then
                        if u612 then
                            u612.step((v622 - 1) / 60);
                        end;

                        if u598.CutAt and (not u605 and u602 >= u598.CutAt * 60) then
                            u605 = true;
                            task.spawn(u597.DevastationCut, u598, u599, Char, u613);
                        end;

                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        end;

                        local v624 = Char.PrimaryPart.CFrame * v623.cframe;
                        local fov = v623.fov;
                        local HumanoidRootPart2 = Character:FindFirstChild("HumanoidRootPart");

                        if u616 and (HumanoidRootPart2 and u602 > 367) then
                            local math_clamp_ret = math.clamp((u602 - 367) / 39, 0, 1);
                            local v625 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                            local v626 = HumanoidRootPart2.Parent and HumanoidRootPart2.Parent:FindFirstChildOfClass("Humanoid");
                            local v627 = HumanoidRootPart2.Position + HumanoidRootPart2.CFrame:VectorToWorldSpace(Vector3.new(0, 1.5, 0) + (v626 and v626.CameraOffset or Vector3.new(0, 0, 0)));
                            local v628 = HumanoidRootPart2.CFrame.LookVector * Vector3.new(1, 0, 1);
                            local v629 = v628.Magnitude > 0.001 and v628.Unit or Vector3.new(0, 0, -1);
                            local v630 = v624.Position - v627;
                            local v631 = (Vector3.new(0, 1, 0) * math.sin(u618) - v629 * math.cos(u618)) * u617;
                            local Unit = v630.Unit;
                            local v632;

                            if v631.Magnitude > 0.05 then
                                v632 = v631.Unit or Unit;
                            else
                                v632 = Unit;
                            end;

                            local v633 = Unit:Dot(v632);
                            local math_clamp_ret2 = math.clamp(v633, -1, 1);
                            local math_acos_ret = math.acos(math_clamp_ret2);
                            local v634 = Unit:Cross(v632);
                            local v635 = v634.Magnitude < 1e-6 and Vector3.new(0, 1, 0) or v634;

                            if math_acos_ret > 0.0001 then
                                Unit = CFrame.fromAxisAngle(v635.Unit, math_acos_ret * v625):VectorToWorldSpace(Unit) or Unit;
                            end;

                            local v636 = v627 + Unit * (v630.Magnitude + (v631.Magnitude - v630.Magnitude) * v625);
                            v624 = v624.Rotation:Lerp(CFrame.lookAt(v636, v627).Rotation, v625) + v636;
                            fov = fov + (FieldOfView - fov) * v625;
                        end;

                        if tick() - u613 > 0.3 then
                            workspace_CurrentCamera.FieldOfView = fov;
                        else
                            workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, fov, 0.25);
                        end;

                        if Char:FindFirstChild("NoRotate") then
                            if tick() - u613 > 0.3 then
                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v624, 0.9);

                                return;
                            end;

                            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v624, 0.25);
                        end;
                    else
                        u604:Disconnect();

                        if u612 then
                            u612.stop();
                        end;

                        shared.SetCore(true, nil, true);
                        local v637 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");

                        if v637 then
                            local v638 = v637.Parent and v637.Parent:FindFirstChildOfClass("Humanoid");
                            local v639 = v637.Position + v637.CFrame:VectorToWorldSpace(Vector3.new(0, 1.5, 0) + (v638 and v638.CameraOffset or Vector3.new(0, 0, 0)));
                            local CameraMinZoomDistance = plr.CameraMinZoomDistance;
                            local CameraMaxZoomDistance = plr.CameraMaxZoomDistance;
                            local Position = workspace_CurrentCamera.CFrame.Position;
                            local math_clamp_ret = math.clamp((Position - v639).Magnitude, CameraMinZoomDistance, CameraMaxZoomDistance - 0.01);
                            plr.CameraMinZoomDistance = math_clamp_ret;
                            plr.CameraMaxZoomDistance = math_clamp_ret + 0.01;
                            local CFrame_new_ret = CFrame.new(Position, v639);
                            workspace_CurrentCamera.CFrame = CFrame_new_ret;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            local u640 = tick();
                            local u641 = nil;
                            u641 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 3129
                                -- upvalues: u640 (copy), plr (ref), CameraMinZoomDistance (copy), CameraMaxZoomDistance (copy), u641 (ref), workspace_CurrentCamera (ref), CFrame_new_ret (copy)
                                if tick() - u640 > 0.15 then
                                    plr.CameraMinZoomDistance = CameraMinZoomDistance;
                                    plr.CameraMaxZoomDistance = CameraMaxZoomDistance;

                                    return u641:Disconnect();
                                end;

                                workspace_CurrentCamera.CFrame = CFrame_new_ret;
                            end);
                        else
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        end;

                        ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            FieldOfView = FieldOfView
                        }):Play();
                    end;
                end);

                return CONTINUE;
            end;

            if success and Char then
                result.outsider(Char, Bind);
            end;
        end;

        function u597.DevastationCut(p642, p643, p644, p645) -- Line: 3151
            -- upvalues: plr (copy), ts (copy), CONTINUE (copy)
            local Char = p642.Char;
            local Bind = p642.Bind;
            local Start = p642.Start;
            local Dir = p642.Dir;
            local Destruction = require(game.ReplicatedStorage.Destruction);
            local u646 = p642.StartKey or Start;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (Char and (Bind and (Start and (Dir and (plr.Character and table.find(p642.Whitelist, plr.Character)))))) then
                return;
            end;

            if plr.Character == p642.Char or plr.Character == p642.Whitelist[1] then
                local u647 = plr.Character ~= p642.Char;
                local X = workspace_CurrentCamera.ViewportSize.X;
                local Y = workspace_CurrentCamera.ViewportSize.Y;
                local Vector2_new_ret = Vector2.new(X / 2, Y / 2);
                local math_sqrt_ret = math.sqrt(X * X + Y * Y);
                local math_floor_ret = math.floor(Y * 0.08);
                local math_ceil_ret = math.ceil(math_floor_ret + Y * 0.06 + 8);
                local math_max_ret = math.max(1.5, Y / 400);
                local math_max_ret2 = math.max(4, Y * 0.014);
                local u648 = p642.Fade or 6;
                local u649 = X + math_ceil_ret * 2;
                local u650 = Y + math_ceil_ret * 2;
                local Random_new_ret = Random.new();
                local Color3_new_ret = Color3.new(1, 1, 1);
                local Color3_new_ret2 = Color3.new(0, 0, 0);
                local u651 = {};
                local ScreenGui = Instance.new("ScreenGui");
                ScreenGui.Name = "DevastationCut";
                ScreenGui.IgnoreGuiInset = true;
                ScreenGui.ResetOnSpawn = false;
                ScreenGui.DisplayOrder = 1000;
                local Frame = Instance.new("Frame");
                Frame.BackgroundColor3 = Color3_new_ret2;
                Frame.BorderSizePixel = 0;
                Frame.Size = UDim2.fromScale(1, 1);
                Frame.Parent = ScreenGui;
                local v652 = { NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.4999, 0),
                        NumberSequenceKeypoint.new(0.5001, 1),
                        NumberSequenceKeypoint.new(1, 1)
                    }), NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.4999, 1),
                        NumberSequenceKeypoint.new(0.5001, 0),
                        NumberSequenceKeypoint.new(1, 0)
                    }) };

                local function v658() -- Line: 3182
                    -- upvalues: Char (copy), u651 (copy)
                    local Model = Instance.new("Model");

                    for _, descendant in ipairs(Char:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 1) then
                            local Archivable = descendant.Archivable;
                            descendant.Archivable = true;
                            local u653 = descendant:Clone();
                            descendant.Archivable = Archivable;

                            if u653 then
                                local v654 = descendant;

                                for _, child in ipairs(u653:GetChildren()) do
                                    if not (child:IsA("DataModelMesh") or (child:IsA("Decal") or child:IsA("SurfaceAppearance"))) then
                                        child:Destroy();
                                    end;
                                end;

                                local u655 = u653:IsA("MeshPart");

                                if u655 then
                                    if u653.TextureID == "" then
                                        u655 = v654:FindFirstChildOfClass("SurfaceAppearance");
                                    else
                                        u655 = false;
                                    end;
                                end;

                                if u655 then
                                    pcall(function() -- Line: 3198
                                        -- upvalues: u653 (copy), u655 (copy)
                                        u653.TextureID = u655.ColorMap;
                                    end);
                                end;

                                if v654.Parent ~= Char then
                                    u653.Name = "Piece";
                                end;

                                u653.Anchored = true;
                                u653.CFrame = v654.CFrame;
                                u653.Parent = Model;
                                table.insert(u651, { v654, u653 });
                            end;
                        end;
                    end;

                    for _, child in ipairs(Char:GetChildren()) do
                        if child:IsA("Clothing") or child:IsA("ShirtGraphic") then
                            local Archivable = child.Archivable;
                            child.Archivable = true;
                            local v656 = child:Clone();
                            child.Archivable = Archivable;

                            if v656 then
                                v656.Parent = Model;
                            end;
                        end;
                    end;

                    local Humanoid = Instance.new("Humanoid");
                    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    local v657 = Char:FindFirstChildOfClass("Humanoid");

                    if v657 then
                        Humanoid.RigType = v657.RigType;
                    end;

                    Humanoid.Parent = Model;

                    return Model;
                end;

                local u659 = {};

                for i = 1, 2 do
                    local Frame2 = Instance.new("Frame");
                    Frame2.BackgroundTransparency = 1;
                    Frame2.BorderSizePixel = 0;
                    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame2.Size = UDim2.fromOffset(u649, u650);
                    Frame2.ZIndex = 2;
                    Frame2.Parent = ScreenGui;
                    local Frame3 = Instance.new("Frame");
                    Frame3.BackgroundColor3 = Color3_new_ret2;
                    Frame3.BorderSizePixel = 0;
                    Frame3.Size = UDim2.fromScale(1, 1);
                    Frame3.Parent = Frame2;
                    local ViewportFrame = Instance.new("ViewportFrame");
                    ViewportFrame.BackgroundTransparency = 1;
                    ViewportFrame.BorderSizePixel = 0;
                    ViewportFrame.Size = UDim2.fromScale(1, 1);
                    ViewportFrame.ZIndex = 3;
                    ViewportFrame.Ambient = Color3.fromRGB(120, 120, 120);
                    ViewportFrame.LightColor = Color3_new_ret;
                    ViewportFrame.Parent = Frame2;
                    local Camera = Instance.new("Camera");
                    Camera.Parent = ViewportFrame;
                    ViewportFrame.CurrentCamera = Camera;
                    v658().Parent = ViewportFrame;
                    local v660 = i;
                    local v661 = {};

                    for _, v in ipairs({ Frame3, ViewportFrame }) do
                        local UIGradient = Instance.new("UIGradient");
                        UIGradient.Transparency = v652[v660];
                        UIGradient.Parent = v;
                        table.insert(v661, UIGradient);
                    end;

                    local v662 = {};

                    for _, v in ipairs({ Color3.new(1, 0.15, 0.15), Color3.new(0.15, 0.55, 1) }) do
                        local ViewportFrame2 = Instance.new("ViewportFrame");
                        ViewportFrame2.BackgroundTransparency = 1;
                        ViewportFrame2.BorderSizePixel = 0;
                        ViewportFrame2.Size = UDim2.fromScale(1, 1);
                        ViewportFrame2.ZIndex = 2;
                        ViewportFrame2.Ambient = Color3.fromRGB(120, 120, 120);
                        ViewportFrame2.LightColor = Color3_new_ret;
                        ViewportFrame2.ImageColor3 = v;
                        ViewportFrame2.Visible = false;
                        ViewportFrame2.Parent = Frame2;
                        local Camera2 = Instance.new("Camera");
                        Camera2.Parent = ViewportFrame2;
                        ViewportFrame2.CurrentCamera = Camera2;
                        v658().Parent = ViewportFrame2;
                        local UIGradient = Instance.new("UIGradient");
                        UIGradient.Transparency = v652[v660];
                        UIGradient.Parent = ViewportFrame2;
                        table.insert(v662, {
                            vf = ViewportFrame2,
                            cam = Camera2,
                            grad = UIGradient
                        });
                    end;

                    u659[v660] = {
                        holder = Frame2,
                        black = Frame3,
                        vf = ViewportFrame,
                        cam = Camera,
                        grads = v661,
                        rgb = v662
                    };
                end;

                local Frame2 = Instance.new("Frame");
                Frame2.BackgroundColor3 = Color3_new_ret;
                Frame2.BorderSizePixel = 0;
                Frame2.Size = UDim2.fromScale(1, 1);
                Frame2.BackgroundTransparency = 1;
                Frame2.ZIndex = 3;
                Frame2.Parent = ScreenGui;

                local function _(p663) -- Line: 3331
                    -- upvalues: Color3_new_ret (copy), ScreenGui (copy)
                    local Frame3 = Instance.new("Frame");
                    Frame3.BackgroundColor3 = Color3_new_ret;
                    Frame3.BorderSizePixel = 0;
                    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame3.Visible = false;
                    Frame3.ZIndex = p663;
                    Frame3.Parent = ScreenGui;

                    return Frame3;
                end;

                local Frame3 = Instance.new("Frame");
                Frame3.BackgroundColor3 = Color3_new_ret;
                Frame3.BorderSizePixel = 0;
                Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame3.Visible = false;
                Frame3.ZIndex = 4;
                Frame3.Parent = ScreenGui;
                local UIGradient = Instance.new("UIGradient");
                UIGradient.Rotation = 90;
                UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) });
                UIGradient.Parent = Frame3;
                local Frame4 = Instance.new("Frame");
                Frame4.BackgroundColor3 = Color3_new_ret;
                Frame4.BorderSizePixel = 0;
                Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame4.Visible = false;
                Frame4.ZIndex = 5;
                Frame4.Parent = ScreenGui;
                local UIGradient2 = Instance.new("UIGradient");
                UIGradient2.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.2, 0),
                    NumberSequenceKeypoint.new(0.8, 0),
                    NumberSequenceKeypoint.new(1, 1)
                });
                UIGradient2.Parent = Frame4;
                local u664 = {};

                for i = 1, 22 do
                    local v665 = {};
                    local Frame5 = Instance.new("Frame");
                    Frame5.BackgroundColor3 = Color3_new_ret;
                    Frame5.BorderSizePixel = 0;
                    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame5.Visible = false;
                    Frame5.ZIndex = 6;
                    Frame5.Parent = ScreenGui;
                    v665.f = Frame5;
                    v665.s = Random_new_ret:NextNumber(-0.3, 0.3) * math_sqrt_ret;
                    v665.side = i % 2 == 0 and 1 or -1;
                    v665.dist = Random_new_ret:NextNumber(0.08, 0.3) * Y;
                    v665.slant = Random_new_ret:NextNumber(-0.7, 0.7);
                    v665.len = Random_new_ret:NextNumber(0.025, 0.07) * Y;
                    v665.life = Random_new_ret:NextNumber(0.1, 0.18);
                    table.insert(u664, v665);
                    local _ = i;
                end;

                local function _(p666, p667, p668, p669) -- Line: 3375
                    local v670 = (p667 + p668) / 2;
                    local v671 = p668 - p667;
                    p666.Position = UDim2.fromOffset(v670.X, v670.Y);
                    p666.Size = UDim2.fromOffset(v671.Magnitude, p669);
                    local math_atan2_ret = math.atan2(v671.Y, v671.X);
                    p666.Rotation = math.deg(math_atan2_ret);
                end;

                local Vector2_new_ret2 = Vector2.new(1, 0);
                local u672 = Vector2_new_ret;
                local u673 = true;
                local os_clock_ret = os.clock();
                local u674 = nil;
                local u675 = Y * 0.14;
                local u676 = false;
                local u677 = nil;
                local u678 = nil;
                local u679 = {};
                local u680 = false;
                local u681 = 0;
                local u682 = -1;

                local function u719() -- Line: 3394
                    -- upvalues: u680 (ref), os_clock_ret (copy), u647 (copy), Bind (copy), u682 (ref), u681 (ref), u651 (copy), workspace_CurrentCamera (copy), Start (ref), Destruction (copy), u646 (copy), Dir (copy), u672 (ref), Vector2_new_ret (copy), Y (copy), u673 (ref), Vector2_new_ret2 (ref), u674 (ref), u648 (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), math_max_ret2 (copy), math_floor_ret (copy), math_max_ret (copy), Random_new_ret (copy), u677 (ref), u676 (ref), ts (ref), u675 (copy), Frame (copy), Frame2 (copy), u649 (copy), u650 (copy), u659 (copy), math_sqrt_ret (copy), Frame4 (copy), UIGradient2 (copy), Frame3 (copy), u664 (copy), u678 (ref), u679 (copy), ScreenGui (copy)
                    if u680 then
                        return;
                    end;

                    local v683 = os.clock() - os_clock_ret;

                    if u647 and (v683 >= 0.13 and not Bind:GetAttribute("VictimDone")) then
                        Bind:SetAttribute("VictimDone", true);
                    end;

                    if u682 ~= u681 then
                        u682 = u681;

                        for _, v in ipairs(u651) do
                            if v[1].Parent then
                                v[2].CFrame = v[1].CFrame;
                            elseif v[2].Parent then
                                v[2]:Destroy();
                            end;
                        end;
                    end;

                    local CFrame2 = workspace_CurrentCamera.CFrame;
                    local v684 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
                    local math_tan_ret = math.tan(v684);
                    Start = Destruction.RideGet(u646);
                    local v685 = CFrame2:VectorToObjectSpace((Start - CFrame2.Position):Cross(Dir));
                    local Vector2_new_ret3 = Vector2.new(v685.X, -v685.Y);

                    if Vector2_new_ret3.Magnitude > 1e-6 then
                        local Unit = Vector2_new_ret3.Unit;
                        u672 = Vector2_new_ret + Unit * (v685.Z * Y / (math_tan_ret * 2 * Vector2_new_ret3.Magnitude));

                        if u673 then
                            u673 = false;

                            if Unit.X < 0 then
                                Unit = -Unit;
                            end;
                        elseif Unit:Dot(Vector2_new_ret2) < 0 then
                            Unit = -Unit;
                        end;

                        Vector2_new_ret2 = Unit;
                    end;

                    if not (u674 or (u647 or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable) and (Bind.Parent and u648 >= v683)) then
                        u674 = os.clock();
                    end;

                    local Vector2_new_ret4 = Vector2.new(-Vector2_new_ret2.Y, Vector2_new_ret2.X);
                    local v686;

                    if u674 then
                        local v687 = (os.clock() - u674) / 0.5;
                        local math_clamp_ret = math.clamp(v687, 0, 1);
                        v686 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                    else
                        v686 = 0;
                    end;

                    local v688 = v683 - 0.08;
                    local v689;

                    if v688 >= 0 then
                        v689 = v688 < 0.05;
                    else
                        v689 = false;
                    end;

                    local v690 = v689 and Color3_new_ret or Color3_new_ret2;
                    local v691 = v689 and Color3_new_ret2 or Color3_new_ret;
                    local v692 = math_max_ret2;
                    local Vector2_zero = Vector2.zero;
                    local v693;

                    if v688 >= 0 then
                        local math_clamp_ret = math.clamp(v688 / 0.18, 0, 1);
                        v693 = math_floor_ret * (1 - 2 ^ (math_clamp_ret * -10));
                        local math_clamp_ret2 = math.clamp(v688 / 0.25, 0, 1);
                        v692 = math_max_ret + (math_max_ret2 - math_max_ret) * (1 - math_clamp_ret2) ^ 3;
                        Vector2_zero = Vector2.new(Random_new_ret:NextNumber(-1, 1), Random_new_ret:NextNumber(-1, 1)) * (Y * 0.03 * (1 - math_clamp_ret) ^ 2);
                    else
                        v693 = 0;
                    end;

                    if not u677 then
                        if Bind:GetAttribute("CutFreeze") then
                            u676 = true;
                        elseif u676 or v683 >= 0.14 then
                            u677 = os.clock();
                        end;
                    end;

                    local v694 = 0;

                    if u677 then
                        local v695 = os.clock() - u677;

                        if v695 < 0.04 then
                            v694 = 1 - (1 - v695 / 0.04) ^ 3;
                        elseif v695 < 0.1 then
                            v694 = 1;
                        elseif v695 < 0.26 then
                            v694 = 1 - ts:GetValue((v695 - 0.04 - 0.06) / 0.16, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
                        end;

                        if v694 > 0 then
                            v692 = math.max(v692, math_max_ret + (u675 - math_max_ret) * v694);
                        end;
                    end;

                    local v696 = v688 >= 0 and (math.max(0, v692 - 2) or 0) or 0;
                    local v697 = (u674 or (v688 < -0.02 or v688 >= 0.12)) and 0 or 1 - math.clamp(v688 / 0.12, 0, 1);
                    Frame.BackgroundColor3 = v690;
                    Frame.BackgroundTransparency = v686;
                    Frame2.BackgroundTransparency = v688 >= 0.05 and v688 < 0.17 and (0.45 + 0.55 * (v688 - 0.05) / 0.12 or 1) or 1;
                    local math_atan2_ret = math.atan2(Vector2_new_ret2.Y, Vector2_new_ret2.X);
                    local math_deg_ret = math.deg(math_atan2_ret);
                    local Vector2_new_ret5 = Vector2.new((u672.X - Vector2_new_ret.X) / u649, (u672.Y - Vector2_new_ret.Y) / u650);
                    local v698 = math.atan(math_tan_ret * u650 / Y) * 2;
                    local math_deg_ret2 = math.deg(v698);
                    local Unit = (CFrame2.LookVector - CFrame2.UpVector * 0.8).Unit;

                    for i, v in ipairs(u659) do
                        local v699 = (Vector2_new_ret4 * v693 + Vector2_new_ret2 * (v696 / 2)) * (i == 1 and -1 or 1) + Vector2_zero;
                        v.holder.Position = UDim2.fromOffset(Vector2_new_ret.X + v699.X, Vector2_new_ret.Y + v699.Y);
                        local v700 = v;

                        for _, v2 in ipairs(v.grads) do
                            v2.Rotation = math_deg_ret;
                            v2.Offset = Vector2_new_ret5;
                        end;

                        v700.cam.CFrame = CFrame2;
                        v700.cam.FieldOfView = math_deg_ret2;
                        v700.vf.LightDirection = Unit;
                        v700.vf.ImageColor3 = v691;
                        v700.vf.ImageTransparency = v686;
                        v700.black.BackgroundColor3 = v690;
                        v700.black.BackgroundTransparency = v686;

                        for i2, v2 in ipairs(v700.rgb) do
                            if v697 > 0 then
                                local v701 = (Vector2_new_ret4 * (Y * 0.016) + Vector2_new_ret2 * (Y * 0.004)) * (v697 * (i2 == 1 and 1 or -1));
                                v2.vf.Visible = true;
                                v2.vf.Position = UDim2.fromOffset(v701.X, v701.Y);
                                v2.grad.Rotation = math_deg_ret;
                                v2.grad.Offset = Vector2_new_ret5 - Vector2.new(v701.X / u649, v701.Y / u650);
                                v2.cam.CFrame = CFrame2;
                                v2.cam.FieldOfView = math_deg_ret2;
                                v2.vf.LightDirection = Unit;
                                v2.vf.ImageTransparency = (1 - v697) * 0.85 + 0.15;
                            elseif v2.vf.Visible then
                                v2.vf.Visible = false;
                            end;
                        end;
                    end;

                    local v702 = u672 + Vector2_zero;
                    local math_clamp_ret = math.clamp((v683 - 0.02) / 0.06, 0, 1);

                    if math_clamp_ret > 0 then
                        local math_max_ret3 = math.max(Y * 0.02, math_sqrt_ret * math_clamp_ret ^ 2.2);
                        local v703 = v702 - Vector2_new_ret4 * math_max_ret3;
                        local v704 = v702 + Vector2_new_ret4 * math_max_ret3;

                        if v688 < 0 then
                            v692 = math_max_ret + (math_max_ret2 - math_max_ret) * math_clamp_ret;
                        end;

                        Frame4.Visible = true;
                        Frame4.BackgroundColor3 = v691;
                        Frame4.BackgroundTransparency = v686;
                        UIGradient2.Enabled = math_clamp_ret < 1;
                        local v705 = Frame4;
                        local v706 = (v703 + v704) / 2;
                        local v707 = v704 - v703;
                        v705.Position = UDim2.fromOffset(v706.X, v706.Y);
                        v705.Size = UDim2.fromOffset(v707.Magnitude, v692);
                        local math_atan2_ret2 = math.atan2(v707.Y, v707.X);
                        v705.Rotation = math.deg(math_atan2_ret2);
                        local v708, v709;

                        if v689 then
                            v708 = 0;
                            v709 = 1;
                        elseif v688 < 0 then
                            v708 = Y * (math_clamp_ret * 0.03 + 0.02);
                            v709 = 0.35;
                        else
                            local math_clamp_ret2 = math.clamp(v688 / 0.2, 0, 1);
                            v708 = Y * (0.09 - math_clamp_ret2 * 0.07);
                            v709 = math_clamp_ret2 * 0.8 + 0.2;
                        end;

                        if v694 > 0 then
                            v708 = math.max(v708, v692 * 1.6);
                            v709 = math.min(v709, (1 - v694) * 0.7 + 0.3);
                        end;

                        local v710;

                        if v708 > 0 then
                            v710 = v709 < 1;
                        else
                            v710 = false;
                        end;

                        Frame3.Visible = v710;

                        if Frame3.Visible then
                            local v711 = Frame3;
                            local v712 = (v703 + v704) / 2;
                            local v713 = v704 - v703;
                            v711.Position = UDim2.fromOffset(v712.X, v712.Y);
                            v711.Size = UDim2.fromOffset(v713.Magnitude, v708);
                            local math_atan2_ret3 = math.atan2(v713.Y, v713.X);
                            v711.Rotation = math.deg(math_atan2_ret3);
                            Frame3.BackgroundTransparency = math.max(v709, v686);
                        end;
                    else
                        Frame4.Visible = false;
                        Frame3.Visible = false;
                    end;

                    for _, v in ipairs(u664) do
                        local v714 = v688 >= 0 and (v688 / v.life or -1) or -1;

                        if v714 >= 0 and v714 < 1 then
                            local Unit2 = (Vector2_new_ret2 * v.side + Vector2_new_ret4 * v.slant).Unit;
                            local v715 = v702 + Vector2_new_ret4 * v.s + Unit2 * (v.dist * (1 - (1 - v714) ^ 2));
                            v.f.Visible = true;
                            v.f.BackgroundColor3 = v691;
                            v.f.BackgroundTransparency = v714 ^ 1.5;
                            local f = v.f;
                            local v716 = v715 + Unit2 * (v.len * (1 - v714 * 0.6));
                            local math_max_ret3 = math.max(1.5, math_max_ret * 1.5);
                            local v717 = (v715 + v716) / 2;
                            local v718 = v716 - v715;
                            f.Position = UDim2.fromOffset(v717.X, v717.Y);
                            f.Size = UDim2.fromOffset(v718.Magnitude, math_max_ret3);
                            local math_atan2_ret2 = math.atan2(v718.Y, v718.X);
                            f.Rotation = math.deg(math_atan2_ret2);
                        else
                            v.f.Visible = false;
                        end;
                    end;

                    if u674 and os.clock() - u674 > 0.5 then
                        u680 = true;
                        u678:Disconnect();

                        for _, v in ipairs(u679) do
                            v:Disconnect();
                        end;

                        ScreenGui:Destroy();
                    end;
                end;

                u719();
                ScreenGui.Parent = plr.PlayerGui;
                task.delay(u648 + 4, function() -- Line: 3587
                    -- upvalues: u680 (ref), u678 (ref), u679 (copy), ScreenGui (copy)
                    if not u680 then
                        u680 = true;

                        if u678 then
                            u678:Disconnect();
                        end;

                        for _, v in ipairs(u679) do
                            v:Disconnect();
                        end;

                        ScreenGui:Destroy();
                    end;
                end);
                u678 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 3599
                    -- upvalues: u681 (ref), u719 (copy)
                    u681 = u681 + 1;
                    u719();
                end);
                local PropertyChangedSignal = workspace_CurrentCamera:GetPropertyChangedSignal("CFrame");
                table.insert(u679, PropertyChangedSignal:Connect(u719));
                local PropertyChangedSignal2 = workspace_CurrentCamera:GetPropertyChangedSignal("FieldOfView");
                table.insert(u679, PropertyChangedSignal2:Connect(u719));

                return CONTINUE;
            end;
        end;

        function u597.DevastationHitFlash(p720, p721, p722, p723) -- Line: 3609
            -- upvalues: CONTINUE (copy)
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local DevastationHitFlash = workspace_CurrentCamera:FindFirstChild("DevastationHitFlash");

            if DevastationHitFlash then
                DevastationHitFlash:Destroy();
            end;

            local v724 = p720.Duration or 3;
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Name = "DevastationHitFlash";
            ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 60, 60);
            ColorCorrectionEffect.Saturation = -0.2;
            ColorCorrectionEffect.Contrast = 0.1;
            ColorCorrectionEffect.Parent = workspace_CurrentCamera;
            game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(v724, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();
            game:GetService("Debris"):AddItem(ColorCorrectionEffect, v724 + 0.1);

            return CONTINUE;
        end;

        function u597.FirstRaw(u725, p726, p727, p728) -- Line: 3629
            -- upvalues: u277 (ref), plr (copy), Debris (copy), ts (copy), CONTINUE (copy)
            local ThirdRaw = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("ThirdRaw");

            if ThirdRaw and (u725.Id and u725.CF) then
                local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                local u729 = {
                    {
                        t = u725.T or workspace:GetServerTimeNow(),
                        cf = u725.CF
                    }
                };
                local u730 = nil;
                local u731 = nil;
                local u732 = nil;
                local v733 = tonumber(u725.Scale) or 1;
                local math_clamp_ret = math.clamp(v733, 0.5, 3);
                local u734 = VFXCorePlayer.play(ThirdRaw, {
                    whitelistOverride = true,
                    liveBullet = true,
                    character = u725.Char,
                    parent = workspace.Thrown,
                    whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain },
                    scale = math_clamp_ret
                });
                u734:Cancel("CameraShake");
                u734:SetBullet(u725.CF);

                if not u277 or u277.skill ~= ThirdRaw then
                    local u735 = {
                        skill = ThirdRaw
                    };
                    pcall(function() -- Line: 3653
                        -- upvalues: ThirdRaw (copy), u735 (copy)
                        local v736 = game:GetService("HttpService"):JSONDecode(require(ThirdRaw).data);

                        local function read(p737) -- Line: 3655
                            return {
                                int = tonumber(p737.csIntensity) or 0.5,
                                dur = tonumber(p737.duration) or 1,
                                decay = p737.csDecay ~= false
                            };
                        end;

                        local function firstShake(p738) -- Line: 3658
                            for _, v in ipairs(p738 or {}) do
                                for _, v2 in ipairs(v.blocks or {}) do
                                    if v2.name == "CameraShake" then
                                        return {
                                            int = tonumber(v2.csIntensity) or 0.5,
                                            dur = tonumber(v2.duration) or 1,
                                            decay = v2.csDecay ~= false
                                        };
                                    end;
                                end;
                            end;
                        end;

                        local v739 = v736.branches[v736.defaultBranch] or select(2, next(v736.branches));
                        u735.slam = firstShake(v739.layers) or {
                            int = 0.5,
                            dur = 0.4167,
                            decay = true
                        };

                        for _, v in ipairs(v739.layers or {}) do
                            for _, v2 in ipairs(v.blocks or {}) do
                                if v2.name == "Bullet" and type(v2.events) == "table" then
                                    local v740 = v2.events.active and firstShake(v2.events.active.layers);
                                    u735.travel = v740;
                                    local v741 = v2.events.contact and firstShake(v2.events.contact.layers);
                                    u735.impact = v741;
                                end;
                            end;
                        end;
                    end);
                    u277 = u735;
                end;

                local u742 = u277;
                local CameraShake = require(ThirdRaw).modules.CameraShake;
                local u743;

                if plr.Character == nil then
                    u743 = false;
                else
                    u743 = plr.Character == u725.Char;
                end;

                (function(p744, p745, p746, p747, p748, p749) -- Line: 3683
                    -- upvalues: CameraShake (copy), u743 (copy)
                    if not (p744 and CameraShake) then
                        return;
                    end;

                    local Play = CameraShake.Play;
                    local v750 = {
                        Duration = p747 or p744.dur,
                        Intensity = p744.int * (p749 or 1)
                    };

                    if p748 == nil then
                        p748 = p744.decay or p748;
                    end;

                    v750.Decay = p748;

                    if u743 or not p745 then
                        p745 = nil;
                    end;

                    v750.Origin = p745;

                    if u743 or not p746 then
                        p746 = nil;
                    end;

                    v750.MaxDistance = p746;
                    Play(v750);
                end)(u742.slam, u725.CF.Position, 60, nil, nil, math_clamp_ret * 1.5);
                local u752 = game.ReplicatedStorage.Replication.OnClientEvent:Connect(function(p751) -- Line: 3697
                    -- upvalues: u725 (copy), u729 (copy), u730 (ref), u731 (ref), u732 (ref)
                    if type(p751) ~= "table" or (p751.Id ~= u725.Id or not p751.CF) then
                        return;
                    end;

                    if p751.Effect == "First Raw Step" then
                        table.insert(u729, {
                            t = p751.T,
                            cf = p751.CF
                        });

                        return;
                    end;

                    if p751.Effect == "First Raw Hit" then
                        table.insert(u729, {
                            t = p751.T,
                            cf = p751.CF
                        });
                        u730 = p751.T;
                        u731 = p751.CF;
                        u732 = p751.Hit and "contact" or "end";
                    end;
                end);
                local os_clock_ret = os.clock();
                local u753 = 0;
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = workspace.Terrain;
                Attachment.WorldPosition = u725.CF.Position;
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://98241825515844",
                    Looped = true,
                    Volume = 1.5,
                    RollOffMinDistance = 30,
                    RollOffMaxDistance = 400,
                    Parent = Attachment
                });
                shared_sfx_ret:Play();
                Debris:AddItem(Attachment, 10);

                local function u754() -- Line: 3723
                    -- upvalues: ts (ref), shared_sfx_ret (copy), Debris (ref), Attachment (copy)
                    ts:Create(shared_sfx_ret, TweenInfo.new(0.25), {
                        Volume = 0
                    }):Play();
                    Debris:AddItem(Attachment, 0.3);
                end;

                local u755 = nil;
                u755 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 3728
                    -- upvalues: u729 (copy), u734 (copy), Attachment (copy), u730 (ref), u755 (ref), u752 (copy), u754 (copy), u732 (ref), u731 (ref), u743 (copy), plr (ref), os_clock_ret (copy), u753 (ref), u742 (copy), math_clamp_ret (copy), CameraShake (copy)
                    local v756 = workspace:GetServerTimeNow() - 0.06;
                    local cf = u729[1].cf;

                    for i = #u729, 1, -1 do
                        local v757 = u729[i];

                        if v757.t <= v756 then
                            local v758 = u729[i + 1];

                            if v758 and v758.t > v757.t then
                                cf = v757.cf:Lerp(v758.cf, (math.clamp((v756 - v757.t) / (v758.t - v757.t), 0, 1)));
                            else
                                cf = v757.cf;
                            end;

                            break;
                        end;

                        local _ = i;
                    end;

                    u734:SetBullet(cf);
                    Attachment.WorldPosition = cf.Position;

                    if u730 and u730 <= v756 then
                        u755:Disconnect();
                        u752:Disconnect();
                        u754();

                        if u732 ~= "contact" then
                            u734:BulletEnd(u731);

                            return;
                        end;

                        u734:BulletContact(u731);
                        local shared_repfire = shared.repfire;

                        if shared_repfire then
                            if u743 then
                                pcall(shared_repfire, {
                                    Effect = "Camshake",
                                    Intensity = 9.6,
                                    Last = 0.7
                                });

                                return;
                            end;

                            local v759 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");

                            if v759 then
                                v759 = (v759.Position - u731.Position).Magnitude;
                            end;

                            if v759 and v759 < 80 then
                                pcall(shared_repfire, {
                                    Effect = "Camshake",
                                    Last = 0.7,
                                    Intensity = 9.6 * (1 - v759 / 80)
                                });
                            end;
                        end;
                    else
                        if os.clock() - os_clock_ret > 8 then
                            u755:Disconnect();
                            u752:Disconnect();
                            u754();
                            u734:BulletEnd();

                            return;
                        end;

                        if u729[1].t <= v756 and u753 <= os.clock() then
                            u753 = os.clock() + 0.1;
                            local travel = u742.travel;
                            local Position = cf.Position;
                            local v760 = math_clamp_ret;

                            if travel then
                                if not CameraShake then
                                    return;
                                end;

                                local Play = CameraShake.Play;
                                local v761 = {
                                    Duration = 0.1,
                                    Decay = false,
                                    Intensity = travel.int * (v760 or 1)
                                };

                                if u743 or not Position then
                                    Position = nil;
                                end;

                                v761.Origin = Position;
                                v761.MaxDistance = not u743 and 40 or nil;
                                Play(v761);
                            end;
                        end;
                    end;
                end);

                return CONTINUE;
            end;
        end;

        function u597.MapSplitDebris(u762, p763, p764, p765) -- Line: 3780
            -- upvalues: rnum (copy), Debris (copy), u278 (ref), u276 (ref), u279 (ref), Shared (copy), ts (copy), plr (copy), u332 (copy), CONTINUE (copy)
            local Points = u762.Points;
            local Destruction = require(game.ReplicatedStorage.Destruction);
            local v766;

            if Points then
                v766 = Points[1];
            else
                v766 = Points;
            end;

            local u767;

            if typeof(v766) == "Vector3" then
                u767 = Destruction.RideKeep(CFrame.new(Points[1])) or nil;
            else
                u767 = nil;
            end;

            local u768;

            if type(u767) == "table" then
                u768 = Destruction.RideGet(u767) or nil;
            else
                u768 = nil;
            end;

            local u769 = u762.Speed or 260;
            local v770 = u762.Life or 30;
            local Random_new_ret = Random.new(u762.Seed or math.random(1, 2000000000));
            local u771 = rnum;
            local u772 = 0;
            local u773 = {};

            local function u777(p774, p775, p776) -- Line: 3790
                -- upvalues: u771 (copy), Random_new_ret (copy)
                return u771(p774, p775, p776, Random_new_ret);
            end;

            for i = 1, #Points - 1 do
                local v778 = Points[i];
                local v779 = Points[i + 1];
                local Magnitude = (v779 - v778).Magnitude;
                local v780;

                if Magnitude > 0.05 then
                    table.insert(u773, {
                        a = v778,
                        dir = (v779 - v778).Unit,
                        len = Magnitude,
                        s0 = u772
                    });
                    u772 = u772 + Magnitude;
                    v780 = i;
                else
                    v780 = i;
                end;
            end;

            if #u773 ~= 0 then
                local LineVFX3 = game.ReplicatedStorage.Resources:FindFirstChild("LineVFX3");
                local u781;

                if LineVFX3 then
                    local u782 = LineVFX3:Clone();
                    u782.Anchored = true;
                    u782.CanCollide = false;
                    u782.CanQuery = false;
                    u782.CanTouch = false;
                    u782.Transparency = 1;
                    local u783 = 0;
                    local u784 = {};

                    for _, descendant in ipairs(u782:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Speed = NumberRange.new(descendant.Speed.Min * 6.5, descendant.Speed.Max * 6.5);
                            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min / 6.5, descendant.Lifetime.Max / 6.5);
                            descendant.Acceleration = descendant.Acceleration * 42.25;
                            descendant.Drag = descendant.Drag * 6.5;
                            descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 6.5, descendant.RotSpeed.Max * 6.5);
                            descendant.ZOffset = descendant.ZOffset + 7;
                            descendant.LightEmission = 1;
                            pcall(function() -- Line: 3834
                                -- upvalues: descendant (copy)
                                local v785 = descendant;
                                v785.Brightness = v785.Brightness * 2;
                            end);
                            descendant.LockedToPart = false;
                            u783 = math.max(u783, descendant.Lifetime.Max);
                            local v786 = {
                                acc = 0,
                                em = descendant,
                                per = (descendant:GetAttribute("EmitCount") or 20) * 4 / u772
                            };
                            table.insert(u784, v786);
                        end;
                    end;

                    local function u793(p787, p788, p789) -- Line: 3843
                        -- upvalues: u768 (copy), Destruction (copy), u767 (copy), u782 (copy), u784 (copy)
                        local v790 = p787.a + p787.dir * (p788 - p787.s0);
                        local v791 = p787.a + p787.dir * (p789 - p787.s0);

                        if u768 then
                            local v792 = Destruction.RideGet(u767) * u768:Inverse();
                            v790 = v792 * v790;
                            v791 = v792 * v791;
                        end;

                        u782.Size = Vector3.new(u782.Size.X, u782.Size.Y, p789 - p788);
                        u782.CFrame = CFrame.lookAt((v790 + v791) / 2, v791);

                        for _, v in ipairs(u784) do
                            v.acc = v.acc + v.per * (p789 - p788);
                            local math_floor_ret = math.floor(v.acc + 1e-6);

                            if math_floor_ret > 0 then
                                v.acc = v.acc - math_floor_ret;
                                v.em:Emit(math_floor_ret);
                            end;
                        end;
                    end;

                    u781 = function(p794, p795, p796, p797, p798, p799) -- Line: 3861
                        -- upvalues: LineVFX3 (copy), Debris (ref)
                        local v800 = LineVFX3:Clone();
                        v800.Anchored = true;
                        v800.CanCollide = false;
                        v800.CanQuery = false;
                        v800.CanTouch = false;
                        v800.Transparency = 1;
                        v800.Size = Vector3.new(v800.Size.X, v800.Size.Y, p796);
                        v800.CFrame = CFrame.lookAt(p794, p794 + p795);
                        local v801 = 0;
                        local v802 = {};

                        for _, descendant in ipairs(v800:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Speed = NumberRange.new(descendant.Speed.Min * 32.5 * p797, descendant.Speed.Max * 32.5 * p797);
                                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min / 32.5, descendant.Lifetime.Max / 32.5);
                                descendant.Acceleration = descendant.Acceleration * (1056.25 * p797);
                                descendant.Drag = descendant.Drag * 32.5;
                                descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 32.5, descendant.RotSpeed.Max * 32.5);
                                local u803 = descendant;
                                local v804 = {};

                                for _, v in ipairs(descendant.Size.Keypoints) do
                                    table.insert(v804, NumberSequenceKeypoint.new(v.Time, v.Value * p798, v.Envelope * p798));
                                end;

                                u803.Size = NumberSequence.new(v804);
                                local v805 = {};

                                for _, v in ipairs(u803.Squash.Keypoints) do
                                    table.insert(v805, NumberSequenceKeypoint.new(v.Time, v.Value + p799, v.Envelope));
                                end;

                                u803.Squash = NumberSequence.new(v805);
                                u803.ZOffset = u803.ZOffset + 7;
                                u803.LightEmission = 1;
                                pcall(function() -- Line: 3893
                                    -- upvalues: u803 (copy)
                                    local v806 = u803;
                                    v806.Brightness = v806.Brightness * 2;
                                end);
                                u803.LockedToPart = false;
                                v801 = math.max(v801, u803.Lifetime.Max);
                                table.insert(v802, u803);
                            end;
                        end;

                        v800.Parent = workspace.Thrown;

                        for _, v in ipairs(v802) do
                            v:Emit(v:GetAttribute("EmitCount") or 20);
                        end;

                        Debris:AddItem(v800, v801 + 0.5);
                    end;

                    u782.Parent = workspace.Thrown;
                    local u807 = 0;
                    local u808 = 1;
                    local u809 = tick();
                    local u810 = nil;
                    u810 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 3912
                        -- upvalues: u809 (copy), u769 (copy), u772 (ref), u807 (ref), u773 (copy), u808 (ref), u793 (copy), u810 (ref), Debris (ref), u782 (copy), u783 (ref)
                        local v811 = (tick() - u809) * u769;
                        local math_min_ret = math.min(v811, u772);

                        while u807 < math_min_ret - 0.001 and u773[u808] do
                            local v812 = u773[u808];
                            local v813 = v812.s0 + v812.len;
                            local math_min_ret2 = math.min(math_min_ret, v813);

                            if math_min_ret2 - u807 > 0.001 then
                                u793(v812, u807, math_min_ret2);
                            end;

                            u807 = math_min_ret2;

                            if v813 - 0.001 <= math_min_ret2 then
                                u808 = u808 + 1;
                            end;
                        end;

                        if u807 >= u772 - 0.001 or not u773[u808] then
                            u810:Disconnect();
                            Debris:AddItem(u782, u783 + 0.5);
                        end;
                    end);
                else
                    u781 = nil;
                end;

                local Raw = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("Raw");

                if Raw then
                    local VFXCorePlayer = require(game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                    Raw = Raw;
                    local v814, v815;

                    if u762.Straight then
                        local v816 = (Points[#Points] - Points[1]) * Vector3.new(1, 0, 1);
                        local v817 = v816.Magnitude > 0.001 and v816.Unit or Vector3.new(0, 0, -1);
                        local v818 = u762.Char and u762.Char:FindFirstChild("HumanoidRootPart");
                        local v819 = Vector3.new(Points[1].X, v818 and v818.Position.Y or Points[1].Y + 3, Points[1].Z) - v817 * 4;
                        v814 = {
                            RawBeamAnchor = CFrame.lookAt(v819, v819 + v817)
                        };

                        if not u278 or u278.skill ~= Raw then
                            local success, result = pcall(require, Raw);
                            local success2, result2 = pcall(function() -- Line: 3947
                                -- upvalues: result (copy)
                                return game:GetService("HttpService"):JSONDecode(result.data);
                            end);
                            local v820 = {
                                skill = Raw
                            };

                            if not (success and (success2 and result2)) then
                                result2 = nil;
                            end;

                            v820.decoded = result2;
                            v820.modules = success and result.modules or nil;
                            u278 = v820;
                        end;

                        local decoded = u278.decoded;

                        if decoded and decoded.branches then
                            local v821 = u772 / u769;
                            v815 = table.clone(decoded);
                            v815.modules = u278.modules;
                            v815.branches = {};

                            for i, v in pairs(decoded.branches) do
                                local table_clone_ret = table.clone(v);
                                table_clone_ret.layers = {};

                                for i2, v2 in ipairs(v.layers or {}) do
                                    local table_clone_ret2 = table.clone(v2);
                                    table_clone_ret2.blocks = {};

                                    for i3, v3 in ipairs(v2.blocks or {}) do
                                        local v822;

                                        if v3.name == "Beam Line" then
                                            v822 = table.clone(v3);
                                            v822.referenceTarget = {
                                                kind = "part",
                                                name = "RawBeamAnchor"
                                            };
                                            v822.blLengthTrack = {
                                                animated = true,
                                                keyframes = {
                                                    {
                                                        value = 0,
                                                        t = 0,
                                                        easing = "Linear"
                                                    },
                                                    {
                                                        easing = "Linear",
                                                        value = u772,
                                                        t = v821
                                                    }
                                                }
                                            };
                                        else
                                            v822 = v3;
                                        end;

                                        table_clone_ret2.blocks[i3] = v822;
                                    end;

                                    table_clone_ret.layers[i2] = table_clone_ret2;
                                end;

                                v815.branches[i] = table_clone_ret;
                            end;
                        end;
                    else
                        v814 = nil;
                    end;

                    local workspace_Thrown = workspace.Thrown;

                    if u762.Straight then
                        workspace_Thrown = Instance.new("Folder");
                        workspace_Thrown.Name = "RawCinematic";
                        workspace_Thrown.Parent = workspace.Thrown;
                        workspace_Thrown.DescendantAdded:Connect(function(p823) -- Line: 3990
                            if p823:IsA("ParticleEmitter") and not p823:GetAttribute("CineX2") then
                                p823:SetAttribute("CineX2", true);
                                local v824 = {};

                                for _, v in ipairs(p823.Size.Keypoints) do
                                    table.insert(v824, NumberSequenceKeypoint.new(v.Time, v.Value * 2, v.Envelope * 2));
                                end;

                                p823.Size = NumberSequence.new(v824);
                            end;
                        end);
                        Debris:AddItem(workspace_Thrown, 60);
                    end;

                    local v825 = VFXCorePlayer.play(v815, {
                        speed = 1,
                        whitelistOverride = true,
                        groundProbeLift = 3,
                        groundProbeRadius = 1,
                        character = u762.Char,
                        parent = workspace_Thrown,
                        refs = v814,
                        origin = Points[1],
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain },
                        intervalPath = Points,
                        intervalSpeed = u769
                    });
                    local v826 = u276;

                    if v825 and (u762.Straight and (v826 and (v826.char == u762.Char and (v826.bind and v826.bind.Parent)))) then
                        v825:Cancel("Beam Line");
                    end;

                    if v825 and not u762.Straight then
                        if not u279 or u279.skill ~= Raw then
                            local u827 = {};
                            local u828 = {};
                            pcall(function() -- Line: 4022
                                -- upvalues: Raw (copy), u828 (copy), u827 (copy)
                                local v829 = game:GetService("HttpService"):JSONDecode(require(Raw).data);

                                local function walk(p830) -- Line: 4024
                                    -- upvalues: u828 (ref), u827 (ref), walk (copy)
                                    for _, v in ipairs(p830 or {}) do
                                        for _, v2 in ipairs(v.blocks or {}) do
                                            local v831 = v2.customName or v2.name;

                                            if v2.category ~= "Motion" and (v831 and (v831 ~= "GoodSmokeReduce" and not u828[v831])) then
                                                u828[v831] = true;
                                                table.insert(u827, v831);
                                            end;

                                            if type(v2.events) == "table" then
                                                for _, v3 in pairs(v2.events) do
                                                    if type(v3) == "table" then
                                                        walk(v3.layers);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;

                                for _, v in pairs(v829.branches or {}) do
                                    walk(v.layers);
                                end;
                            end);
                            u279 = {
                                skill = Raw,
                                names = u827
                            };
                        end;

                        for _, v in ipairs(u279.names) do
                            v825:Cancel(v);
                        end;
                    end;
                end;

                local function u837(p832) -- Line: 4054
                    -- upvalues: u773 (copy), u768 (copy), Destruction (copy), u767 (copy)
                    local v833 = nil;
                    local v834 = nil;

                    for _, v in ipairs(u773) do
                        if p832 <= v.s0 + v.len then
                            v833 = v.a + v.dir * (p832 - v.s0);
                            v834 = v.dir;
                            break;
                        end;
                    end;

                    if not v833 then
                        local v835 = u773[#u773];
                        v833 = v835.a + v835.dir * v835.len;
                        v834 = v835.dir;
                    end;

                    if not u768 then
                        return v833, v834;
                    end;

                    local v836 = Destruction.RideGet(u767) * u768:Inverse();

                    return v836 * v833, v836:VectorToWorldSpace(v834);
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "MapSplitDebris";
                Folder.Parent = workspace.Thrown;

                local function u839(p838) -- Line: 4077
                    if not p838.Parent then
                        return;
                    end;

                    local Live = workspace:FindFirstChild("Live");

                    if Live then
                        local OverlapParams_new_ret = OverlapParams.new();
                        OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        OverlapParams_new_ret.FilterDescendantsInstances = { Live };

                        if #workspace:GetPartsInPart(p838, OverlapParams_new_ret) > 0 then
                            return;
                        end;
                    end;

                    p838.CollisionGroup = "Default";
                    p838.CanCollide = true;
                end;

                local function u843(p840, p841, p842) -- Line: 4094
                    -- upvalues: Folder (copy), Shared (ref), u839 (copy)
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Material = p840.Material;
                    Part.Color = p840.Color;
                    Part.Size = p841;
                    Part.CFrame = p842 - Vector3.new(0, p841.Magnitude, 0);
                    Part.Parent = Folder;
                    Shared.RideTween(Part, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        CFrame = p842
                    });
                    task.delay(0.22, u839, Part);
                end;

                local function u859(p844, p845, p846, p847, p848) -- Line: 4111
                    -- upvalues: u771 (copy), Random_new_ret (copy), Folder (copy), u777 (copy), u839 (copy), ts (ref), Debris (ref)
                    local v849 = u771(0.6, 1.6, nil, Random_new_ret);
                    local Part = Instance.new("Part");
                    Part.Material = p844.Material;
                    Part.Color = p844.Color;
                    local v850 = v849 * u771(0.7, 1.1, nil, Random_new_ret);
                    local v851 = v849 * u771(0.8, 1.3, nil, Random_new_ret);
                    Part.Size = Vector3.new(v849, v850, v851);
                    local CFrame_new_ret = CFrame.new(p845 + Vector3.new(0, v849, 0));
                    local CFrame_Angles = CFrame.Angles;
                    local v852 = u771(-180, 180, nil, Random_new_ret);
                    local math_rad_ret = math.rad(v852);
                    local v853 = u771(-180, 180, nil, Random_new_ret);
                    local math_rad_ret2 = math.rad(v853);
                    local v854 = u771(-180, 180, nil, Random_new_ret);
                    Part.CFrame = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v854)));
                    Part.CanCollide = true;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CollisionGroup = "nocol";
                    Part.Parent = Folder;
                    local v855 = p847 * p848 * u771(8, 22, nil, Random_new_ret) + p846 * u771(-6, 10, nil, Random_new_ret);
                    local v856 = u771(45, 75, nil, Random_new_ret);
                    Part.AssemblyLinearVelocity = v855 + Vector3.new(0, v856, 0);
                    local v857 = u771(-10, 10, nil, Random_new_ret);
                    local v858 = u771(-10, 10, nil, Random_new_ret);
                    Part.AssemblyAngularVelocity = Vector3.new(v857, v858, u777(-10, 10));
                    task.delay(0.4, u839, Part);
                    task.delay(u771(3, 4.5, nil, Random_new_ret), function() -- Line: 4126
                        -- upvalues: Part (copy), ts (ref), Debris (ref)
                        if Part.Parent then
                            ts:Create(Part, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                            Debris:AddItem(Part, 0.65);
                        end;
                    end);
                end;

                local function u871(p860, p861, p862) -- Line: 4136
                    -- upvalues: u771 (copy), Random_new_ret (copy), u777 (copy), Folder (copy), u839 (copy), ts (ref), Debris (ref)
                    local v863 = u771(3, 6, nil, Random_new_ret);
                    local v864 = u771(3, 6, nil, Random_new_ret);
                    local Vector3_new_ret = Vector3.new(v863, v864, u777(3, 6));
                    local Part = Instance.new("Part");
                    Part.Material = p860.Material;
                    Part.Color = p860.Color;
                    Part.Size = Vector3_new_ret;
                    local CFrame_new_ret = CFrame.new(p861 + Vector3.new(0, Vector3_new_ret.Y * 0.5, 0));
                    local CFrame_Angles = CFrame.Angles;
                    local v865 = u771(-180, 180, nil, Random_new_ret);
                    local math_rad_ret = math.rad(v865);
                    local v866 = u771(-180, 180, nil, Random_new_ret);
                    local math_rad_ret2 = math.rad(v866);
                    local v867 = u771(-180, 180, nil, Random_new_ret);
                    Part.CFrame = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v867)));
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CollisionGroup = "nocol";
                    Part.Parent = Folder;
                    local v868 = u771(160, 230, nil, Random_new_ret);
                    Part.AssemblyLinearVelocity = Vector3.new(0, v868, 0);
                    task.delay(0.3, function() -- Line: 4149
                        -- upvalues: Part (copy), u839 (ref)
                        if Part.Parent then
                            u839(Part);
                        end;
                    end);
                    local v869 = u771(-2, 2, nil, Random_new_ret);
                    local v870 = u771(-2, 2, nil, Random_new_ret);
                    Part.AssemblyAngularVelocity = Vector3.new(v869, v870, u777(-2, 2));
                    task.delay(u771(5, 6.5, nil, Random_new_ret), function() -- Line: 4155
                        -- upvalues: Part (copy), ts (ref), Debris (ref)
                        if Part.Parent then
                            ts:Create(Part, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                            Debris:AddItem(Part, 0.85);
                        end;
                    end);
                end;

                local u872 = false;
                local Part = Instance.new("Part");
                Part.Name = "CrackGlow";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Transparency = 1;
                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                Part.CFrame = CFrame.new(Points[1]);
                Part.Parent = Folder;
                local Attachment = Instance.new("Attachment");
                Attachment.Position = Vector3.new(0, 45, 0);
                Attachment.Parent = Part;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Parent = Part;
                local Trail = Instance.new("Trail");
                Trail.Attachment0 = Attachment;
                Trail.Attachment1 = Attachment2;
                Trail.Color = ColorSequence.new(Color3.new(1, 1, 1));
                Trail.Texture = "rbxassetid://15939897388";
                Trail.LightEmission = 1;
                Trail.LightInfluence = 0;
                Trail.Brightness = 10;
                Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 1) });
                Trail.Lifetime = 0.2;
                Trail.MinLength = 0.05;
                Trail.FaceCamera = false;
                pcall(function() -- Line: 4199
                    -- upvalues: Trail (copy)
                    Trail.Brightness = 8;
                end);
                Trail.Parent = Part;
                local PointLight = Instance.new("PointLight");
                PointLight.Color = Color3.new(1, 1, 1);
                PointLight.Brightness = 4;
                PointLight.Range = 12;
                PointLight.Shadows = false;
                PointLight.Parent = Part;
                shared.sfx({
                    SoundId = "rbxassetid://140464137294773",
                    Volume = 0.9,
                    RollOffMinDistance = 40,
                    RollOffMaxDistance = 1000,
                    CFrame = CFrame.new(Points[1])
                }):Play();
                local v873;

                if plr.Character == nil then
                    v873 = false;
                else
                    v873 = plr.Character == u762.Char;
                end;

                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://133630774046252",
                    Looped = true,
                    Volume = 0.9,
                    RollOffMinDistance = 40,
                    Parent = Part,
                    RollOffMode = v873 and Enum.RollOffMode.Linear or Enum.RollOffMode.Inverse,
                    RollOffMaxDistance = v873 and 2000 or 1000
                });
                shared_sfx_ret:Play();
                Debris:AddItem(shared_sfx_ret, 15);

                local function u880(p874) -- Line: 4230
                    -- upvalues: u837 (copy), u332 (ref), Part (copy)
                    local v875, v876 = u837(p874);
                    local v877, v878 = u332(v875 + Vector3.new(-v876.Z, 0, v876.X) * 3 + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0));
                    local v879 = v877 and (v878 and v878.Y) or v875.Y;
                    Part.CFrame = CFrame.lookAt(Vector3.new(v875.X, v879, v875.Z), Vector3.new(v875.X, v879, v875.Z) + v876);
                end;

                local v881 = u762.WallS and math.min(u762.WallS, u772) or u772;
                local math_max_ret = math.max(v881, 1);
                local u882 = false;

                local function u883() -- Line: 4240
                    -- upvalues: u882 (ref), shared_sfx_ret (copy), ts (ref), Debris (ref)
                    u882 = true;

                    if shared_sfx_ret and shared_sfx_ret.Parent then
                        ts:Create(shared_sfx_ret, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Volume = 0
                        }):Play();
                        Debris:AddItem(shared_sfx_ret, 0.4);
                    end;
                end;

                local function u904() -- Line: 4250
                    -- upvalues: u837 (copy), u762 (copy), u781 (ref), Points (copy), u332 (ref), Debris (ref)
                    local v884, v885 = u837(u762.WallS);
                    local v886 = u762.Wall or v884;
                    local v887 = v885 * Vector3.new(1, 0, 1);
                    local v888 = v887.Magnitude > 0.001 and v887.Unit or Vector3.new(0, 0, -1);
                    local Map = workspace:FindFirstChild("Map");
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { Map and Map:FindFirstChild("Walls") or (Map or workspace.Terrain), workspace:FindFirstChild("Built") or workspace.Terrain };
                    local v889 = workspace:Raycast(v886 - v888 * 6, v888 * 12, RaycastParams_new_ret);

                    if u781 then
                        local v890 = (v884 - Points[1]) * Vector3.new(1, 0, 1);
                        local v891;

                        if v890.Magnitude > 0.001 then
                            v891 = v890.Unit or v888;
                        else
                            v891 = v888;
                        end;

                        u781(v884, v891, 100, 2.5, 1.6, 0.75);
                    end;

                    local WallHit = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("WallHit");

                    if not WallHit then
                        return;
                    end;

                    local function v897(p892, p893) -- Line: 4269
                        -- upvalues: Map (copy)
                        local RaycastParams_new_ret2 = RaycastParams.new();
                        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret2.FilterDescendantsInstances = { Map or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain, workspace.Terrain };
                        local Unit = p893.Unit;
                        local Magnitude = p893.Magnitude;
                        local v894 = nil;

                        for i = 1, 8 do
                            local v895 = workspace:Raycast(p892, Unit * Magnitude, RaycastParams_new_ret2);

                            if not v895 then
                                break;
                            end;

                            local Instance2 = v895.Instance;

                            if Instance2 == workspace.Terrain then
                                return workspace.Terrain:GetMaterialColor(v895.Material);
                            end;

                            local v896 = Instance2.Name == "InvisibleBorder" and true or game:GetService("CollectionService"):HasTag(Instance2, "InvisibleWalls");

                            if not v896 and Instance2.Transparency < 0.5 then
                                return Instance2.Color;
                            end;

                            if not (v896 or v894) then
                                v894 = Instance2.Color;
                            end;

                            Magnitude = Magnitude - ((v895.Position - p892).Magnitude + 0.05);

                            if Magnitude <= 0 then
                                break;
                            end;

                            p892 = v895.Position + Unit * 0.05;
                            local _ = i;
                        end;

                        return nil, v894;
                    end;

                    local u898 = v889 and (v889.Instance.Transparency < 0.95 and v889.Instance.Color) or v897(v886 - v888 * 6, v888 * 40);

                    if not u898 then
                        local Vector3_new_ret = Vector3.new(-v888.Z, 0, v888.X);
                        local v899 = nil;

                        for _, v in ipairs({ Vector3_new_ret * 3, -Vector3_new_ret * 3, Vector3.new(0, 0, 0) }) do
                            local v900, v901 = v897(v886 - v888 * 2 + v + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0));
                            u898 = v900;
                            v899 = v899 or v901;

                            if u898 then
                                break;
                            end;
                        end;

                        if not u898 then
                            local v902 = u332(v886 - v888 * 2 + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0));

                            if v902 and (v902:IsA("BasePart") and (v902 ~= workspace.Terrain and v902.Transparency < 0.5)) then
                                u898 = v902.Color or nil;
                            else
                                u898 = nil;
                            end;
                        end;

                        u898 = u898 or v899;
                    end;

                    local Folder2 = Instance.new("Folder");
                    Folder2.Name = "WallHit";
                    Folder2.Parent = workspace.Thrown;

                    if u898 then
                        Folder2.DescendantAdded:Connect(function(p903) -- Line: 4320
                            -- upvalues: u898 (ref)
                            if p903:IsA("ParticleEmitter") then
                                for _, v in ipairs(p903.Color.Keypoints) do
                                    if math.min(v.Value.R, v.Value.G, v.Value.B) < 0.98 then
                                        p903.Color = ColorSequence.new(u898);

                                        return;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    Debris:AddItem(Folder2, 30);
                    require(game.ReplicatedStorage.VFXCore.VFXCorePlayer).play(WallHit, {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        origin = CFrame.lookAt(v886 - v888 * 6, v886 - v888 * 7),
                        parent = Folder2,
                        whitelist = { Map or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                    });
                end;

                local function u905() -- Line: 4342
                    -- upvalues: u883 (copy), ts (ref), PointLight (copy), Debris (ref), Part (copy), Trail (copy)
                    u883();
                    ts:Create(PointLight, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                    Debris:AddItem(Part, Trail.Lifetime + 0.2);
                end;

                local u906 = 0;
                local u907 = 0;
                local u908 = tick();
                local u909 = false;
                local u910 = nil;
                u910 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 4355
                    -- upvalues: u908 (copy), u769 (copy), u772 (ref), u880 (copy), u882 (ref), shared_sfx_ret (copy), math_max_ret (copy), u762 (copy), u909 (ref), u837 (copy), u883 (copy), u904 (copy), u872 (ref), u905 (copy), u906 (ref), u907 (ref), u771 (copy), Random_new_ret (copy), u332 (ref), u871 (copy), u843 (copy), u777 (copy), u859 (copy), u910 (ref)
                    local v911 = (tick() - u908) * u769;
                    local math_min_ret = math.min(v911, u772);
                    u880(math_min_ret);

                    if not u882 and shared_sfx_ret.Parent then
                        shared_sfx_ret.Volume = math.clamp(math_min_ret / math_max_ret, 0, 1) * 0.6 + 0.9;
                    end;

                    if u762.WallS and (not u909 and math.min(u762.WallS, u772) <= math_min_ret) then
                        u909 = true;
                        shared.sfx({
                            SoundId = "rbxassetid://121712159647507",
                            Volume = 1.8,
                            RollOffMinDistance = 100,
                            RollOffMaxDistance = 2500,
                            CFrame = CFrame.new(u762.Wall or u837(u762.WallS)),
                            RollOffMode = Enum.RollOffMode.Linear
                        }):Play();
                        u883();
                        u904();
                    end;

                    if u772 <= math_min_ret and not u872 then
                        u872 = true;
                        u905();
                    end;

                    while u906 <= math_min_ret do
                        u907 = u907 + 1;
                        local v912, v913 = u837(u906);
                        local Vector3_new_ret = Vector3.new(-v913.Z, 0, v913.X);

                        if u907 % 8 == 0 and u771(0, 1, nil, Random_new_ret) < 0.8 then
                            local v914, v915 = u332(v912 + Vector3_new_ret * 2 + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0));

                            if v914 and (v914:IsA("BasePart") and v914.Transparency < 0.5) then
                                u871(v914, Vector3.new(v912.X, v915.Y, v912.Z), Vector3_new_ret);
                            end;
                        end;

                        for i = -1, 1, 2 do
                            local v916, v917 = u332(v912 + Vector3_new_ret * i * u771(1.4, 2.4, nil, Random_new_ret) + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0));
                            local v918;

                            if v916 and (v916:IsA("BasePart") and v916.Transparency < 0.5) then
                                if u771(0, 1, nil, Random_new_ret) < 0.75 then
                                    local v919 = u771(0.5, 1.3, nil, Random_new_ret);
                                    local v920 = v919 * u771(0.7, 1.1, nil, Random_new_ret);
                                    local v921 = v919 * u771(0.8, 1.3, nil, Random_new_ret);
                                    local Vector3_new_ret2 = Vector3.new(v919, v920, v921);
                                    local CFrame_new_ret = CFrame.new(v917 + Vector3_new_ret * i * u771(0, 1, nil, Random_new_ret));
                                    local CFrame_Angles = CFrame.Angles;
                                    local v922 = u771(-180, 180, nil, Random_new_ret);
                                    local math_rad_ret = math.rad(v922);
                                    local v923 = u771(-180, 180, nil, Random_new_ret);
                                    local math_rad_ret2 = math.rad(v923);
                                    local v924 = u771(-180, 180, nil, Random_new_ret);
                                    u843(v916, Vector3_new_ret2, CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v924))));
                                end;

                                if u907 % 3 == 0 and u771(0, 1, nil, Random_new_ret) < 0.8 then
                                    local v925 = u771(2.5, 5, nil, Random_new_ret);
                                    local v926 = u771(1.2, 2.6, nil, Random_new_ret);
                                    local Vector3_new_ret2 = Vector3.new(v925, v926, u777(3, 6.5));
                                    local v927 = CFrame.lookAt(v917, v917 + v913) * CFrame.new(i * Vector3_new_ret2.X * 0.35, -Vector3_new_ret2.Y * 0.2, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v928 = u771(-12, 12, nil, Random_new_ret);
                                    local math_rad_ret = math.rad(v928);
                                    local v929 = u771(-15, 15, nil, Random_new_ret);
                                    local math_rad_ret2 = math.rad(v929);
                                    local v930 = -i * u771(22, 50, nil, Random_new_ret);
                                    u843(v916, Vector3_new_ret2, v927 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v930))));
                                end;

                                if u907 % 3 == 1 and u771(0, 1, nil, Random_new_ret) < 0.7 then
                                    u859(v916, v917, v913, Vector3_new_ret, i);
                                    v918 = i;
                                else
                                    v918 = i;
                                end;
                            else
                                v918 = i;
                            end;
                        end;

                        u906 = u906 + 4;
                    end;

                    if u772 < u906 then
                        u910:Disconnect();

                        if not u872 then
                            u872 = true;
                            u905();
                        end;
                    end;
                end);
                task.delay(v770, function() -- Line: 4419
                    -- upvalues: u910 (ref), Folder (copy), Shared (ref), Debris (ref)
                    if u910.Connected then
                        u910:Disconnect();
                    end;

                    for _, child in ipairs(Folder:GetChildren()) do
                        if child:IsA("BasePart") and child.Anchored then
                            Shared.RideTween(child, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                CFrame = child.CFrame - Vector3.new(0, child.Size.Magnitude, 0)
                            });
                        end;
                    end;

                    Debris:AddItem(Folder, 1.3);
                end);

                return CONTINUE;
            end;
        end;

        return u597;
    end)(),
    (function(...) -- Line: 4439
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local RNG = Shared.RNG;
        local v931 = {};
        local u932 = game:GetService("GuiService"):IsTenFootInterface();
        local u933 = {
            EmitScale = 0.5,
            Rocks = 0.5
        };

        local function nukeLook() -- Line: 4450
            -- upvalues: u932 (copy)
            local v934 = {
                Class = "ColorCorrectionEffect",
                Properties = {
                    Contrast = 0.5,
                    Saturation = -0.2,
                    Brightness = 0.08
                }
            };

            return u932 and { v934 } or {
                {
                    Class = "BloomEffect",
                    Properties = {
                        Intensity = 1.2,
                        Size = 24,
                        Threshold = 0.8
                    }
                },
                v934
            };
        end;

        local function nukeRocks(p935) -- Line: 4458
            -- upvalues: u932 (copy)
            if u932 then
                p935 = math.ceil(p935 * 0.5) or p935;
            end;

            return p935;
        end;

        function v931.VirusOverlord(p936, p937, p938, p939) -- Line: 4462
            -- upvalues: Shared (copy), CONTINUE (copy)
            require(game:GetService("ReplicatedStorage").Resources.VirusOverlord).run(p936, Shared);

            return CONTINUE;
        end;

        function v931.Shinji(p940, p941, p942, p943) -- Line: 4467
            -- upvalues: Shared (copy), CONTINUE (copy)
            require(game:GetService("ReplicatedStorage").Resources.Shinji).run(p940, Shared);

            return CONTINUE;
        end;

        function v931.ZombieSpawnSfx(p944, p945, p946, p947) -- Line: 4472
            -- upvalues: CONTINUE (copy)
            local Char = p944.Char;

            if Char then
                Char = Char:FindFirstChild("Torso") or Char:FindFirstChild("HumanoidRootPart");
            end;

            if Char then
                local ZombieSpawnSfx = Char:FindFirstChild("ZombieSpawnSfx");

                if p944.Stop then
                    if ZombieSpawnSfx then
                        game:GetService("TweenService"):Create(ZombieSpawnSfx, TweenInfo.new(0.2), {
                            Volume = 0
                        }):Play();
                        game:GetService("Debris"):AddItem(ZombieSpawnSfx, 0.25);
                    end;
                else
                    if ZombieSpawnSfx then
                        ZombieSpawnSfx:Destroy();
                    end;

                    local Sound = Instance.new("Sound");
                    Sound.Name = "ZombieSpawnSfx";
                    Sound.SoundId = "rbxassetid://89484852741246";
                    Sound.Volume = 0.5;
                    Sound.RollOffMinDistance = 40;
                    Sound.RollOffMaxDistance = 300;
                    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                    Sound.Parent = Char;
                    Sound:Play();
                    game:GetService("Debris"):AddItem(Sound, 6);
                end;
            end;

            return CONTINUE;
        end;

        function v931.ZombieRunHitbox(p948, p949, p950, p951) -- Line: 4503
            -- upvalues: CONTINUE (copy)
            local Root = p948.Root;
            local Bind = p948.Bind;
            local u952;

            if typeof(Root) == "Instance" then
                u952 = Root.Parent;
            else
                u952 = false;
            end;

            local u953;

            if u952 then
                u953 = u952:FindFirstChild("Communicate");
            else
                u953 = u952;
            end;

            local function u957() -- Line: 4508
                -- upvalues: Root (copy)
                local Attribute = Root:GetAttribute("GrabSlideAt");

                if Attribute and os.clock() - Attribute < 2 then
                    return;
                end;

                Root:SetAttribute("GrabSlideAt", os.clock());

                for _, child in ipairs(Root:GetChildren()) do
                    if child.Name == "moveme" then
                        child:Destroy();
                    end;
                end;

                local LookVector = Root.CFrame.LookVector;
                local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

                if Vector3_new_ret.Magnitude < 0.001 then
                    return;
                end;

                local Unit = Vector3_new_ret.Unit;
                local v954 = Root.AssemblyLinearVelocity:Dot(Unit);
                local math_clamp_ret = math.clamp(v954, 0, 60);
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "GrabSlide";
                BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
                BodyVelocity.Velocity = Unit * math_clamp_ret;
                BodyVelocity.Parent = Root;
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                RaycastParams_new_ret.RespectCanCollide = true;
                task.spawn(function() -- Line: 4536
                    -- upvalues: BodyVelocity (copy), Root (ref), math_clamp_ret (copy), Unit (ref), RaycastParams_new_ret (copy)
                    local RunService = game:GetService("RunService");
                    local os_clock_ret = os.clock();

                    while BodyVelocity.Parent and (Root.Parent and not Root.Anchored) do
                        local v955 = os.clock() - os_clock_ret;

                        if v955 >= 0.45 then
                            break;
                        end;

                        local v956 = math_clamp_ret * (1 - v955 / 0.45) ^ 2;

                        if workspace:Raycast(Root.Position, Unit * (v956 / 30 + 5), RaycastParams_new_ret) then
                            Root.AssemblyLinearVelocity = Vector3.new(0, Root.AssemblyLinearVelocity.Y, 0);
                            break;
                        end;

                        BodyVelocity.Velocity = Unit * v956;
                        RunService.Heartbeat:Wait();
                    end;

                    BodyVelocity:Destroy();
                end);
            end;

            if p948.Slide then
                if typeof(Root) == "Instance" and Root:IsA("BasePart") then
                    u957();
                end;
            elseif u953 and typeof(Bind) == "Instance" then
                local OverlapParams_new_ret = OverlapParams.new();
                OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
                task.spawn(function() -- Line: 4563
                    -- upvalues: Bind (copy), Root (copy), OverlapParams_new_ret (copy), u952 (copy), u953 (copy), u957 (copy)
                    local RunService = game:GetService("RunService");

                    while true do
                        if not (Bind.Parent and Root.Parent) then
                            return;
                        end;

                        for _, v in ipairs(workspace:GetPartBoundsInBox(Root.CFrame * CFrame.new(0, 0, -3), Vector3.new(6, 7, 6), OverlapParams_new_ret)) do
                            local Parent = v.Parent;
                            local v958;

                            if Parent then
                                v958 = Parent:FindFirstChildOfClass("Humanoid");
                            else
                                v958 = Parent;
                            end;

                            if v958 and (Parent ~= u952 and (Parent.Parent == workspace.Live and (v958.Name ~= "FakeHumanoid" and (v958.Health > 0 and (Parent:FindFirstChild("HumanoidRootPart") and not (Parent:FindFirstChildOfClass("ForceField") or (Parent:FindFirstChild("RootAnchor") or (Parent:FindFirstChild("SoftFrames") or Parent:GetAttribute("InMech"))))))))) then
                                u953:FireServer({
                                    Goal = "ZombieRunHit",
                                    Victim = Parent
                                });
                                u957();
                                local Folder = Instance.new("Folder");
                                Folder.Name = "ZombiePreGrab";
                                Folder.Parent = Root;
                                local v959 = {};

                                for _, descendant in ipairs(Parent:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        v959[descendant] = descendant.CollisionGroup;
                                        descendant.CollisionGroup = "nocol";
                                    end;
                                end;

                                local Pivot = Parent:GetPivot();
                                shared.repfire({
                                    Effect = "Smooth Grab",
                                    Lerpspeed = 0.1,
                                    CanBypass = true,
                                    Hit = Parent,
                                    From = Root,
                                    GetOffset = { Parent.HumanoidRootPart, Root },
                                    GoalOffset = CFrame.new(0, 0, -4) * CFrame.Angles(0, 3.141592653589793, 0),
                                    Anchor = Folder
                                });
                                local os_clock_ret = os.clock();
                                local v960 = false;

                                while os.clock() - os_clock_ret < 1.5 and Parent.Parent do
                                    local v961 = 0;

                                    for _, child in ipairs(Parent:GetChildren()) do
                                        if child.Name == "BeingGrabbed" then
                                            v961 = v961 + 1;
                                        end;
                                    end;

                                    if v961 >= 2 then
                                        v960 = true;
                                        break;
                                    end;

                                    RunService.Heartbeat:Wait();
                                end;

                                Folder:Destroy();

                                if not v960 and Parent.Parent then
                                    Parent:PivotTo(Pivot);

                                    for i, v2 in pairs(v959) do
                                        if i.Parent then
                                            i.CollisionGroup = v2;
                                        end;
                                    end;
                                end;

                                return;
                            end;
                        end;

                        RunService.Heartbeat:Wait();
                    end;
                end);
            end;

            return CONTINUE;
        end;

        function v931.ZombieChokeAnchor(u962, p963, p964, p965) -- Line: 4619
            -- upvalues: CONTINUE (copy)
            local Root = u962.Root;

            if typeof(Root) == "Instance" and Root:IsA("BasePart") then
                local u966 = (Root:GetAttribute("ChokeAnchorTok") or 0) + 1;
                Root:SetAttribute("ChokeAnchorTok", u966);

                if u962.Anchored and u962.Ground then
                    Root:SetAttribute("ChokeAnchorUpright", nil);
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                    RaycastParams_new_ret.RespectCanCollide = true;
                    local v967 = workspace:Raycast(Root.Position + Vector3.new(0, 3, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                    local v968 = Root.Parent and Root.Parent:FindFirstChildOfClass("Humanoid");
                    local u969, u970;

                    if v967 and v968 then
                        u969 = v967.Position.Y + (Root.Size.Y / 2 + v968.HipHeight + (v968.RigType == Enum.HumanoidRigType.R6 and 2 or 0));
                        local u971 = nil;

                        if u962.Upright then
                            local v972 = Root.CFrame.LookVector * Vector3.new(1, 0, 1);
                            local v973 = v972.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v972;
                            local Vector3_new_ret = Vector3.new(Root.Position.X, u969, Root.Position.Z);
                            u971 = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v973.Unit);
                            Root:SetAttribute("ChokeAnchorUpright", u971);
                        else
                            Root:SetAttribute("ChokeAnchorUpright", nil);
                        end;

                        Root.CFrame = u971 or Root.CFrame + Vector3.new(0, u969 - Root.Position.Y, 0);
                        Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                        Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                        if u971 then
                            Root.Anchored = true;
                        end;

                        u970 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 4656
                            -- upvalues: Root (copy), u966 (copy), u971 (ref), u969 (ref)
                            if Root.Anchored or Root:GetAttribute("ChokeAnchorTok") ~= u966 then
                                return;
                            end;

                            Root.CFrame = u971 or Root.CFrame + Vector3.new(0, u969 - Root.Position.Y, 0);
                            Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                            Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                        end);
                    else
                        u970 = nil;
                        u969 = nil;
                    end;

                    task.delay(0.1, function() -- Line: 4665
                        -- upvalues: u970 (ref), Root (copy), u966 (copy), u969 (ref)
                        if u970 then
                            u970:Disconnect();
                        end;

                        if Root.Parent and Root:GetAttribute("ChokeAnchorTok") == u966 then
                            local Attribute = Root:GetAttribute("ChokeAnchorUpright");

                            if typeof(Attribute) == "CFrame" then
                                Root.CFrame = Attribute;
                            elseif u969 then
                                Root.CFrame = Root.CFrame + Vector3.new(0, u969 - Root.Position.Y, 0);
                            end;

                            Root.Anchored = true;
                        end;
                    end);
                else
                    Root.Anchored = u962.Anchored == true;
                end;

                if u962.Anchored and u962.Max then
                    local From = u962.From;
                    task.spawn(function() -- Line: 4684
                        -- upvalues: u962 (copy), Root (copy), u966 (copy), From (copy)
                        local os_clock_ret = os.clock();

                        while os.clock() - os_clock_ret < u962.Max and (Root.Parent and (Root:GetAttribute("ChokeAnchorTok") == u966 and (typeof(From) ~= "Instance" or From:IsDescendantOf(workspace)))) do
                            task.wait(0.1);
                        end;

                        if Root.Parent and Root:GetAttribute("ChokeAnchorTok") == u966 then
                            Root.Anchored = false;
                        end;
                    end);
                end;
            end;

            return CONTINUE;
        end;

        function v931.ZombiePhoneThrow(p974, p975, p976, p977) -- Line: 4699
            -- upvalues: RNG (copy), CONTINUE (copy)
            local Char = p974.Char;
            local Phone = p974.Phone;

            if Char then
                Char = Char:FindFirstChild("HumanoidRootPart");
            end;

            if not (Phone and (Phone.Parent and Char)) then
                return;
            end;

            local v978 = Phone:Clone();

            if v978 then
                for _, descendant in pairs(Phone:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 1;
                        descendant.LocalTransparencyModifier = 1;
                    end;
                end;

                for _, descendant in pairs(v978:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = false;
                        descendant.CanCollide = true;
                        descendant.CanQuery = false;
                        descendant.CanTouch = false;
                        descendant.Massless = false;
                        descendant.CollisionGroup = "nocol";
                    end;
                end;

                v978.Parent = workspace.Thrown;
                local Cube = v978:FindFirstChild("Cube");

                if Cube then
                    Cube.AssemblyLinearVelocity = typeof(p974.Velocity) == "Vector3" and p974.Velocity or -Char.CFrame.LookVector * 28 + Vector3.new(0, 26, 0);
                    local v979 = RNG:NextNumber(-12, 12);
                    local v980 = RNG:NextNumber(-12, 12);
                    Cube.AssemblyAngularVelocity = Vector3.new(v979, v980, RNG:NextNumber(-12, 12));
                end;

                local u981 = tonumber(p974.Clatter);

                if Cube and u981 then
                    local u982 = false;
                    local os_clock_ret = os.clock();
                    local u983 = nil;
                    u983 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 4736
                        -- upvalues: Cube (copy), os_clock_ret (copy), u983 (ref), u982 (ref), u981 (copy)
                        if not Cube.Parent or os.clock() - os_clock_ret > 3 then
                            u983:Disconnect();

                            return;
                        end;

                        local Y = Cube.AssemblyLinearVelocity.Y;

                        if Y < -8 then
                            u982 = true;

                            return;
                        end;

                        if u982 and Y > -2 then
                            u983:Disconnect();
                            local Sound = Instance.new("Sound");
                            Sound.SoundId = "rbxassetid://" .. u981;
                            Sound.Volume = 3.3;
                            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                            Sound.RollOffMinDistance = 30;
                            Sound.RollOffMaxDistance = 600;
                            Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                            Sound.Parent = Cube;
                            Sound:Play();
                        end;
                    end);
                end;

                game:GetService("Debris"):AddItem(v978, 5);

                return CONTINUE;
            end;
        end;

        function v931.ZombieAirstrike(u984, p985, p986, p987) -- Line: 4764
            -- upvalues: u932 (copy), nukeLook (copy), u933 (copy), CONTINUE (copy)
            task.spawn(function() -- Line: 4766
                -- upvalues: u984 (copy), u932 (ref), nukeLook (ref), u933 (ref)
                local Airstrike = game.ReplicatedStorage.Resources.Zombie:FindFirstChild("Airstrike");
                local Root = u984.Root;

                if not (Airstrike and (Root and Root.Parent)) then
                    return;
                end;

                local u988 = Airstrike:FindFirstChild("C17") and Airstrike:FindFirstChild("Nuke") and true or false;
                local u989 = 1.1;
                local u990 = Vector3.new(0, -6, 0);
                local v991, u992, u993, v994, u995;

                if u988 then
                    v991 = 6;
                    u992 = 280;
                    u993 = 6;
                    v994 = 1;
                    u995 = 180;
                else
                    v991 = 5;
                    u992 = 260;
                    u993 = 5;
                    v994 = 6.7;
                    u995 = 320;
                end;

                local RunService = game:GetService("RunService");
                local TweenService = game:GetService("TweenService");
                local Heading = u984.Heading;
                local u996 = typeof(Heading) == "Vector3" and Heading.Magnitude > 0.001 and (Heading.Unit or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                local Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;

                local function ground() -- Line: 4786
                    -- upvalues: Root (copy), Position (ref), RaycastParams_new_ret (copy)
                    if Root.Parent then
                        Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                    end;

                    local v997 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

                    return v997 and v997.Position or Position - Vector3.new(0, 3, 0);
                end;

                local function now() -- Line: 4793
                    return workspace:GetServerTimeNow();
                end;

                local function playNuke(p998, u999, u1000) -- Line: 4796
                    -- upvalues: u932 (ref), Root (copy)
                    local u1001 = nil;
                    local u1002 = nil;
                    local u1003 = {};
                    pcall(function() -- Line: 4799
                        -- upvalues: u999 (copy), u1002 (ref), u1001 (ref), u1003 (copy)
                        local data = require(u999).data;

                        if type(data) == "string" then
                            data = game:GetService("HttpService"):JSONDecode(data) or data;
                        end;

                        u1002 = data.name;

                        for _, v in ipairs(data.branches["Branch 1"].layers) do
                            for _, v2 in ipairs(v.blocks) do
                                local v1004;

                                if v2.name == "Spark" then
                                    v1004 = v2.events and v2.events["end"];
                                else
                                    v1004 = false;
                                end;

                                local v1005 = v2;

                                for _, v3 in ipairs(v1004 and v1004.layers or {}) do
                                    for _, v4 in ipairs(v3.blocks or {}) do
                                        if not u1001 and v4.category == "Effects" then
                                            u1001 = v4.customName or v4.name;
                                        end;
                                    end;
                                end;

                                local v1006;

                                if v1005.name == "Spark" then
                                    v1006 = v1005.events and v1005.events.active;
                                else
                                    v1006 = false;
                                end;

                                for _, v3 in ipairs(v1006 and v1006.layers or {}) do
                                    for _, v4 in ipairs(v3.blocks or {}) do
                                        if v4.category == "Effects" then
                                            u1003[v4.customName or v4.name] = true;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end);

                    local function castFolder() -- Line: 4824
                        -- upvalues: u1002 (ref), u999 (copy)
                        local v1007 = workspace.Thrown:FindFirstChild(u1002 or u999.Name);

                        if v1007 then
                            v1007 = v1007:FindFirstChild("Branch 1");
                        end;

                        return v1007;
                    end;

                    local v1008 = {};
                    local l_ipairs = ipairs;
                    local v1009 = workspace.Thrown:FindFirstChild(u1002 or u999.Name);

                    if v1009 then
                        v1009 = v1009:FindFirstChild("Branch 1");
                    end;

                    local v1010;

                    if v1009 then
                        local v1011 = workspace.Thrown:FindFirstChild(u1002 or u999.Name);

                        if v1011 then
                            v1011 = v1011:FindFirstChild("Branch 1");
                        end;

                        v1010 = v1011:GetChildren() or {};
                    else
                        v1010 = {};
                    end;

                    for _, v in l_ipairs(v1010) do
                        v1008[v] = true;
                    end;

                    local play = p998.play;
                    local v1012 = {
                        branch = "Branch 1",
                        speed = 1,
                        whitelistOverride = true,
                        parent = workspace.Thrown,
                        origin = CFrame.new(u1000),
                        whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain },
                        emitScale = u932 and 0.5 or nil
                    };
                    local success = pcall(play, u999, v1012);
                    local u1013 = nil;
                    local l_ipairs2 = ipairs;
                    local v1014 = workspace.Thrown:FindFirstChild(u1002 or u999.Name);

                    if v1014 then
                        v1014 = v1014:FindFirstChild("Branch 1");
                    end;

                    local v1015;

                    if v1014 then
                        local v1016 = workspace.Thrown:FindFirstChild(u1002 or u999.Name);

                        if v1016 then
                            v1016 = v1016:FindFirstChild("Branch 1");
                        end;

                        v1015 = v1016:GetChildren() or {};
                    else
                        v1015 = {};
                    end;

                    for _, v in l_ipairs2(v1015) do
                        if not v1008[v] then
                            u1013 = v;
                        end;
                    end;

                    if not (success and u1013) then
                        return;
                    end;

                    local Trail = game.ReplicatedStorage.Resources.Zombie.Airstrike.RockSmokeTrail:FindFirstChild("Trail");
                    local u1017 = {};
                    local u1018 = false;
                    u1013.ChildAdded:Connect(function(u1019) -- Line: 4853
                        -- upvalues: Trail (copy), u1018 (ref), u1000 (copy), u1013 (ref), u1003 (copy), u1017 (copy)
                        if u1019.Name ~= "VFXCoreObject" or not (u1019:IsA("BasePart") and Trail) then
                            return;
                        end;

                        local u1020 = Trail:Clone();
                        u1020.Anchored = true;
                        u1020.CanCollide = false;
                        u1020.CanQuery = false;
                        u1020.CanTouch = false;
                        u1020.Transparency = 1;
                        u1020.Size = u1019.Size;
                        local v1021 = math.max(u1019.Size.X, u1019.Size.Y, u1019.Size.Z) * 1.3;
                        local v1022 = u1020:FindFirstChild("1");
                        local v1023 = u1020:FindFirstChild("2");

                        if v1022 and v1023 then
                            v1022.Position = Vector3.new(0, v1021 / 2, 0);
                            v1023.Position = Vector3.new(0, -v1021 / 2, 0);
                        end;

                        u1020.CFrame = u1019.CFrame;
                        u1020.Parent = workspace.Thrown;

                        if not u1018 then
                            u1018 = true;
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = workspace.Terrain;
                            Attachment.WorldPosition = u1000;
                            local Sound = Instance.new("Sound");
                            Sound.SoundId = "rbxassetid://73920222745373";
                            Sound.Volume = 1;
                            Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                            Sound.RollOffMinDistance = 60;
                            Sound.RollOffMaxDistance = 800;
                            Sound.Parent = Attachment;
                            Sound:Play();
                            game:GetService("Debris"):AddItem(Attachment, 4);
                        end;

                        local Sound = Instance.new("Sound");
                        Sound.SoundId = "rbxassetid://119815137784405";
                        Sound.Volume = 0.28 + math.random() * 0.14;
                        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                        Sound.RollOffMinDistance = 30;
                        Sound.RollOffMaxDistance = 400;
                        Sound.Looped = true;
                        Sound.PlaybackSpeed = 0.85 + math.random() * 0.3;
                        Sound.Parent = u1020;
                        Sound:Play();
                        Sound.TimePosition = math.random() * 2.5;
                        local u1024 = u1019:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 4900
                            -- upvalues: u1020 (copy), u1019 (copy)
                            u1020.CFrame = u1019.CFrame;
                        end);
                        local u1025 = nil;
                        u1025 = u1019.AncestryChanged:Connect(function() -- Line: 4904
                            -- upvalues: u1019 (copy), u1024 (copy), u1025 (ref), u1020 (copy), Sound (copy), u1013 (ref), u1003 (ref), u1017 (ref)
                            if u1019:IsDescendantOf(workspace) then
                                return;
                            end;

                            u1024:Disconnect();
                            u1025:Disconnect();

                            for _, descendant in ipairs(u1020:GetDescendants()) do
                                if descendant:IsA("Trail") and descendant.Enabled then
                                    descendant.Lifetime = 1;
                                    descendant.Transparency = NumberSequence.new(0.5, 1);
                                    descendant.Enabled = false;
                                elseif descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            game:GetService("Debris"):AddItem(u1020, 2);
                            Sound:Destroy();
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = workspace.Terrain;
                            Attachment.WorldPosition = u1020.Position;
                            local Sound2 = Instance.new("Sound");
                            Sound2.SoundId = "rbxassetid://127535294276542";
                            Sound2.Volume = 0.9;
                            Sound2.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                            Sound2.RollOffMode = Enum.RollOffMode.InverseTapered;
                            Sound2.RollOffMinDistance = 40;
                            Sound2.RollOffMaxDistance = 500;
                            Sound2.PlaybackSpeed = 0.9 + math.random() * 0.2;
                            Sound2.Parent = Attachment;
                            Sound2:Play();
                            game:GetService("Debris"):AddItem(Attachment, 4);
                            local Position2 = u1020.Position;
                            local v1026 = {};

                            for _, child in ipairs(u1013:GetChildren()) do
                                if u1003[child.Name] and (child:IsA("BasePart") and not u1017[child]) then
                                    local Magnitude = (child.Position - Position2).Magnitude;

                                    if Magnitude < 25 and (not v1026[child.Name] or Magnitude < v1026[child.Name][2]) then
                                        v1026[child.Name] = { child, Magnitude };
                                    end;
                                end;
                            end;

                            for _, v in pairs(v1026) do
                                local v1027 = v[1];
                                u1017[v1027] = true;
                                local Part = Instance.new("Part");
                                Part.Anchored = true;
                                Part.CanCollide = false;
                                Part.CanQuery = false;
                                Part.CanTouch = false;
                                Part.Transparency = 1;
                                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                                Part.CFrame = v1027.CFrame;
                                Part.Parent = workspace.Thrown;
                                local v1028 = 0.5;

                                for _, descendant in ipairs(v1027:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                        local v1029 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.05);
                                        v1028 = math.max(v1028, v1029);
                                    elseif descendant:IsA("Trail") then
                                        descendant.Enabled = false;
                                        v1028 = math.max(v1028, descendant.Lifetime);
                                    end;
                                end;

                                for _, child in ipairs(v1027:GetChildren()) do
                                    if child:IsA("Attachment") or (child:IsA("Trail") or child:IsA("ParticleEmitter")) then
                                        child.Parent = Part;
                                    end;
                                end;

                                game:GetService("Debris"):AddItem(Part, math.min(v1028, 6) + 0.3);
                            end;
                        end);
                    end);
                    local LocalPlayer = game.Players.LocalPlayer;
                    local u1030;

                    if LocalPlayer.Character == nil then
                        u1030 = false;
                    else
                        u1030 = LocalPlayer.Character == Root.Parent;
                    end;

                    u1013.ChildAdded:Connect(function(u1031) -- Line: 4978
                        -- upvalues: u1001 (ref), LocalPlayer (copy), u1030 (copy)
                        if u1031.Name ~= u1001 then
                            return;
                        end;

                        task.defer(function() -- Line: 4982
                            -- upvalues: u1031 (copy), LocalPlayer (ref), u1030 (ref)
                            local v1032 = u1031:IsA("Model") and u1031:GetPivot().Position or (u1031:IsA("BasePart") and u1031.Position or nil);
                            local v1033 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
                            local shared_repfire = shared.repfire;

                            if not (v1032 and (v1033 and shared_repfire)) then
                                return;
                            end;

                            local Magnitude = (v1033.Position - v1032).Magnitude;

                            if u1030 or Magnitude < 50 then
                                local v1034 = {
                                    Effect = "Camshake",
                                    Last = 0.25,
                                    Intensity = math.clamp(1 - Magnitude / 50, 0.4, 1) * 4
                                };
                                pcall(shared_repfire, v1034);
                            end;
                        end);
                    end);
                end;

                local u1035 = Root:GetAttribute("AirstrikeImpactAt") or workspace:GetServerTimeNow() + 6;

                if u988 then
                    local v1036 = workspace.Gravity * 1.15;
                    local v1037 = (math.sqrt(3923.449269796659 + 2 * v1036 * u992) - 62.63744303367323) / v1036;
                    local v1038 = u1035 - workspace:GetServerTimeNow() - 0.4;
                    local math_max_ret = math.max(v1038, 0.55);
                    u989 = math.clamp(v1037, 0.55, math_max_ret);
                end;

                local u1039 = u1035 - u989;

                if Root.Parent then
                    Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                end;

                local v1040 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                local u1041 = v1040 and v1040.Position or Position - Vector3.new(0, 3, 0);

                if u988 and Airstrike:GetAttribute("Mode") == "Missiles" then
                    local LocalPlayer = game:GetService("Players").LocalPlayer;
                    local u1042;

                    if LocalPlayer.Character == nil then
                        u1042 = false;
                    else
                        u1042 = Root:IsDescendantOf(LocalPlayer.Character) or u984.Victim == LocalPlayer.Character;
                    end;

                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Sounds = game:GetService("SoundService"):FindFirstChild("Sounds");

                    local function msfx(p1043, p1044, p1045, p1046, p1047) -- Line: 5010
                        -- upvalues: Sounds (copy)
                        local Sound = Instance.new("Sound");
                        Sound.SoundId = "rbxassetid://" .. p1043;
                        Sound.Volume = p1044;
                        Sound.Looped = p1045;
                        Sound.SoundGroup = Sounds;

                        if p1046 then
                            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                            Sound.RollOffMinDistance = 60;
                            Sound.RollOffMaxDistance = 900;
                        end;

                        Sound.Parent = p1046 or game:GetService("SoundService");

                        if not p1047 then
                            Sound:Play();
                        end;

                        return Sound;
                    end;

                    local LookVector = workspace_CurrentCamera.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local u1048 = Vector3_new_ret.Magnitude > 0.001 and Vector3_new_ret.Unit or -u996;
                    local Unit = u1048:Cross(Vector3.new(0, 1, 0)).Unit;
                    local RaycastParams_new_ret2 = RaycastParams.new();
                    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret2.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                    local u1049 = u1041.Y + 140;
                    local u1050 = 650;

                    for i = 150, 1400, 50 do
                        local v1051 = u1041 + u1048 * i;
                        local v1052 = workspace:Raycast(Vector3.new(v1051.X, u1041.Y + 1500, v1051.Z), Vector3.new(0, -3000, 0), RaycastParams_new_ret2);
                        local v1053;

                        if v1052 and u1049 < v1052.Position.Y then
                            u1049 = v1052.Position.Y;
                            u1050 = i;
                            v1053 = u1050;
                            local v1054 = u1050;
                            u1050 = v1053;
                            v1054 = v1053;
                        else
                            v1053 = i;
                        end;
                    end;

                    local function headTop() -- Line: 5042
                        -- upvalues: Root (copy)
                        local v1055 = Root.Parent and Root.Parent:FindFirstChild("Head");
                        local v1056;

                        if v1055 then
                            v1056 = v1055.Position + Vector3.new(0, v1055.Size.Y / 2, 0);
                        else
                            v1056 = v1055;
                        end;

                        return v1056, v1055;
                    end;

                    local RaycastParams_new_ret3 = RaycastParams.new();
                    RaycastParams_new_ret3.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret3.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };

                    local function impactGround() -- Line: 5049
                        -- upvalues: Root (copy), RaycastParams_new_ret3 (copy), Position (ref), RaycastParams_new_ret (copy)
                        local v1057 = Root.Parent and Root.Parent:FindFirstChild("Head");

                        if v1057 then
                            local _ = v1057.Position + Vector3.new(0, v1057.Size.Y / 2, 0);
                        end;

                        local v1058 = v1057 and workspace:Raycast(v1057.Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret3);

                        if v1058 then
                            return v1058.Position;
                        end;

                        if Root.Parent then
                            Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                        end;

                        local v1059 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

                        return v1059 and v1059.Position or Position - Vector3.new(0, 3, 0);
                    end;

                    local function orient(p1060, p1061) -- Line: 5059
                        -- upvalues: u1048 (ref)
                        local v1062 = Vector3.new(0, 1, 0) - p1061 * p1061:Dot(Vector3.new(0, 1, 0));

                        if v1062.Magnitude < 0.001 then
                            v1062 = u1048 - p1061 * p1061:Dot(u1048);
                        end;

                        local v1063 = -p1061;
                        local v1064 = -v1062.Unit;

                        return CFrame.fromMatrix(p1060, v1063:Cross(v1064), v1063, v1064);
                    end;

                    local v1065 = u1035 - workspace:GetServerTimeNow();
                    local math_clamp_ret = math.clamp(v1065, 2, 5);

                    local function pathPoints(p1066) -- Line: 5079
                        -- upvalues: u1041 (copy), u1048 (ref), u1050 (ref), Unit (copy), u1049 (ref), Root (copy), RaycastParams_new_ret3 (copy), Position (ref), RaycastParams_new_ret (copy)
                        local v1067 = u1041 + u1048 * (u1050 + 220) + Unit * p1066.lat + Vector3.new(0, u1049 - 70 - u1041.Y, 0);
                        local v1068 = u1041 + u1048 * (u1050 - 20) + Unit * p1066.lat * 0.9 + Vector3.new(0, u1049 + 70 - u1041.Y, 0);
                        local v1069 = u1041 + u1048 * (u1050 * 0.3) + Unit * p1066.lat * 0.3 + Vector3.new(0, 150, 0);
                        local v1070 = Root.Parent and Root.Parent:FindFirstChild("Head");

                        if v1070 then
                            local _ = v1070.Position + Vector3.new(0, v1070.Size.Y / 2, 0);
                        end;

                        local v1071 = v1070 and workspace:Raycast(v1070.Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret3);
                        local v1072;

                        if v1071 then
                            v1072 = v1071.Position;
                        else
                            if Root.Parent then
                                Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                            end;

                            local v1073 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                            v1072 = v1073 and v1073.Position or Position - Vector3.new(0, 3, 0);
                        end;

                        if not p1066.lead then
                            v1072 = v1072 + p1066.ring;
                        end;

                        return v1067, v1068, v1069, v1072;
                    end;

                    local u1074 = {};

                    local function bez(p1075, p1076, p1077, p1078, p1079) -- Line: 5069
                        local v1080 = 1 - p1079;

                        return p1075 * (v1080 * v1080 * v1080) + p1076 * (3 * v1080 * v1080 * p1079) + p1077 * (3 * v1080 * p1079 * p1079) + p1078 * (p1079 * p1079 * p1079), (p1076 - p1075) * (3 * v1080 * v1080) + (p1077 - p1076) * (6 * v1080 * p1079) + (p1078 - p1077) * (3 * p1079 * p1079);
                    end;

                    for i = 1, 6 do
                        local v1081 = Airstrike.Nuke:Clone();
                        local v1082 = i;

                        for _, descendant in ipairs(v1081:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = descendant == v1081.PrimaryPart;
                                descendant.CanCollide = false;
                                descendant.CanQuery = false;
                                descendant.CanTouch = false;
                                descendant.Massless = true;
                                descendant.CastShadow = false;
                            end;
                        end;

                        local PrimaryPart = v1081.PrimaryPart;
                        local Attachment = Instance.new("Attachment");
                        Attachment.Position = Vector3.new(0, 20.5, -3);
                        Attachment.Parent = PrimaryPart;
                        local Attachment2 = Instance.new("Attachment");
                        Attachment2.Position = Vector3.new(0, 20.5, 3);
                        Attachment2.Parent = PrimaryPart;
                        local Trail = Instance.new("Trail");
                        Trail.Attachment0 = Attachment;
                        Trail.Attachment1 = Attachment2;
                        Trail.Color = ColorSequence.new(Color3.fromRGB(230, 230, 230), Color3.fromRGB(165, 165, 165));
                        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.55), NumberSequenceKeypoint.new(1, 1) });
                        Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 2.5) });
                        Trail.Lifetime = 2.4;
                        Trail.MinLength = 0.2;
                        Trail.FaceCamera = true;
                        Trail.LightEmission = 0.3;
                        Trail.LightInfluence = 0.5;
                        Trail.Parent = PrimaryPart;
                        local Attachment3 = Instance.new("Attachment");
                        Attachment3.Position = Vector3.new(0, 20.5, -1.2);
                        Attachment3.Parent = PrimaryPart;
                        local Attachment4 = Instance.new("Attachment");
                        Attachment4.Position = Vector3.new(0, 20.5, 1.2);
                        Attachment4.Parent = PrimaryPart;
                        local Trail2 = Instance.new("Trail");
                        Trail2.Attachment0 = Attachment3;
                        Trail2.Attachment1 = Attachment4;
                        Trail2.Color = ColorSequence.new(Color3.fromRGB(255, 230, 140), Color3.fromRGB(255, 110, 30));
                        Trail2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
                        Trail2.Lifetime = 0.3;
                        Trail2.MinLength = 0.1;
                        Trail2.FaceCamera = true;
                        Trail2.LightEmission = 1;
                        Trail2.Parent = PrimaryPart;
                        local Attachment5 = Instance.new("Attachment");
                        Attachment5.Position = Vector3.new(0, 21, 0);
                        Attachment5.Parent = PrimaryPart;
                        local ParticleEmitter = Instance.new("ParticleEmitter");
                        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120), Color3.fromRGB(255, 90, 20));
                        ParticleEmitter.LightEmission = 1;
                        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 0) });
                        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
                        ParticleEmitter.Lifetime = NumberRange.new(0.12, 0.22);
                        ParticleEmitter.Rate = 140;
                        ParticleEmitter.Speed = NumberRange.new(2, 6);
                        ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
                        ParticleEmitter.Parent = Attachment5;
                        local v1083 = v1082 == 3;
                        local v1084 = v1083 and u1035 or u1035 - 0.65 + ((v1082 < 3 and v1082 or v1082 - 1) - 1) * 0.13;
                        local v1085 = {
                            m = v1081,
                            lat = (v1082 - 3.5) * 24,
                            te = v1084,
                            ts = v1084 - (math_clamp_ret + (v1082 - 3) * 0.07),
                            lead = v1083,
                            ring = CFrame.Angles(0, math.rad((v1082 - 1) / 6 * 360 + 20), 0):VectorToWorldSpace((Vector3.new(0, 0, v1082 % 3 * 6 + 18)))
                        };
                        local v1086, v1087, v1088, v1089 = pathPoints(v1085);
                        v1081:PivotTo(orient(v1086 * 1 + v1087 * 0 + v1088 * 0 + v1089 * 0, ((v1087 - v1086) * 3 + (v1088 - v1087) * 0 + (v1089 - v1088) * 0).Unit));
                        v1081.Parent = workspace.Thrown;
                        table.insert(u1074, v1085);
                    end;

                    local v1090 = u1074[3];

                    if v1090 then
                        local PrimaryPart = v1090.m.PrimaryPart;
                        local Sound = Instance.new("Sound");
                        Sound.SoundId = "rbxassetid://" .. 126539663196131;
                        Sound.Volume = 0.5;
                        Sound.Looped = true;
                        Sound.SoundGroup = Sounds;

                        if PrimaryPart then
                            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                            Sound.RollOffMinDistance = 60;
                            Sound.RollOffMaxDistance = 900;
                        end;

                        Sound.Parent = PrimaryPart or game:GetService("SoundService");
                        Sound:Play();
                    end;

                    local function retire(p1091) -- Line: 5170
                        p1091.done = true;

                        for _, descendant in ipairs(p1091.m:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1;
                            elseif descendant:IsA("SurfaceGui") or descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Sound") then
                                descendant:Destroy();
                            end;
                        end;

                        game:GetService("Debris"):AddItem(p1091.m, 2.6);
                    end;

                    local function zoomOut() -- Line: 5183
                        -- upvalues: LocalPlayer (copy), workspace_CurrentCamera (copy), RunService (copy)
                        local CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance;
                        local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance;
                        local math_clamp_ret2 = math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude, CameraMinZoomDistance, CameraMaxZoomDistance);
                        local math_min_ret = math.min(90, CameraMaxZoomDistance);
                        local UserInputService = game:GetService("UserInputService");
                        local u1092 = false;
                        local u1094 = UserInputService.InputChanged:Connect(function(p1093) -- Line: 5189
                            -- upvalues: u1092 (ref)
                            if p1093.UserInputType == Enum.UserInputType.MouseWheel then
                                u1092 = true;
                            end;
                        end);
                        local u1096 = UserInputService.InputBegan:Connect(function(p1095) -- Line: 5194
                            -- upvalues: u1092 (ref)
                            if p1095.KeyCode == Enum.KeyCode.I or (p1095.KeyCode == Enum.KeyCode.O or p1095.KeyCode == Enum.KeyCode.ButtonR3) then
                                u1092 = true;
                            end;
                        end);
                        local u1097 = UserInputService.TouchPinch:Connect(function() -- Line: 5199
                            -- upvalues: u1092 (ref)
                            u1092 = true;
                        end);
                        local math_min_ret2 = math.min(math_clamp_ret2, math_min_ret);
                        LocalPlayer.CameraMinZoomDistance = math_min_ret2;
                        local os_clock_ret = os.clock();
                        local u1098 = "MissileAftermath" .. tostring(os_clock_ret);
                        local u1099 = false;
                        local u1100 = nil;
                        RunService:BindToRenderStep(u1098, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 5207
                            -- upvalues: os_clock_ret (copy), u1099 (ref), LocalPlayer (ref), math_min_ret2 (copy), math_min_ret (copy), CameraMinZoomDistance (copy), u1100 (ref), u1092 (ref), CameraMaxZoomDistance (copy), math_clamp_ret2 (copy), workspace_CurrentCamera (ref), RunService (ref), u1098 (copy), u1094 (copy), u1096 (copy), u1097 (copy)
                            local v1101 = os.clock() - os_clock_ret;

                            if not u1099 then
                                local math_clamp_ret3 = math.clamp(v1101 / 0.7, 0, 1);
                                local v1102 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
                                LocalPlayer.CameraMinZoomDistance = math_min_ret2 + (math_min_ret - math_min_ret2) * v1102;

                                if v1102 >= 1 then
                                    u1099 = true;
                                    LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance;
                                end;
                            end;

                            local math_clamp_ret3 = math.clamp((v1101 - 1.9) / 1.2, 0, 1);
                            local v1103 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
                            local v1104 = 1 - (1 - math.clamp(v1101 / 0.8, 0, 1)) ^ 3;

                            if v1103 > 0 and u1100 == nil then
                                u1100 = not u1092 and LocalPlayer.CameraMaxZoomDistance == CameraMaxZoomDistance;
                            end;

                            if u1100 then
                                LocalPlayer.CameraMaxZoomDistance = math_min_ret + (math_clamp_ret2 - math_min_ret) * v1103;
                            end;

                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                local CFrame2 = workspace_CurrentCamera.CFrame;
                                local v1105 = v1104 * 45 * (1 - v1103) * math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude / math_min_ret, 0, 1);
                                workspace_CurrentCamera.CFrame = CFrame2 + Vector3.new(0, v1105, 0);
                            end;

                            if v1103 >= 1 then
                                RunService:UnbindFromRenderStep(u1098);
                                u1094:Disconnect();
                                u1096:Disconnect();
                                u1097:Disconnect();

                                if u1100 then
                                    LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance;
                                end;
                            end;
                        end);
                    end;

                    local function impactFx() -- Line: 5241
                        -- upvalues: Root (copy), Position (ref), RaycastParams_new_ret (copy), LocalPlayer (copy), u1042 (copy), nukeLook (ref), RunService (copy), u932 (ref), u933 (ref), u984 (ref), playNuke (copy)
                        local v1106 = Root.Parent and Root.Parent:FindFirstChild("Head");

                        if v1106 then
                            local _ = v1106.Position + Vector3.new(0, v1106.Size.Y / 2, 0);
                        end;

                        local u1107 = v1106 and v1106.Position;

                        if not u1107 then
                            if Root.Parent then
                                Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                            end;

                            local v1108 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                            u1107 = v1108 and v1108.Position or Position - Vector3.new(0, 3, 0);
                        end;

                        local shared_repfire = shared.repfire;

                        if shared_repfire then
                            local v1109 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
                            local v1110 = v1109 and ((v1109.Position - u1107).Magnitude or (1 / 0)) or (1 / 0);

                            if u1042 or v1110 < 500 then
                                local v1111 = u1042 and 1 or math.clamp(1 - v1110 / 500, 0.3, 1);
                                pcall(shared_repfire, {
                                    Effect = "Camshake",
                                    Last = 0.6,
                                    Intensity = 9 * v1111
                                });
                                local success, result = pcall(require, game.ReplicatedStorage.Emotes.VFX.VfxMods.BulletsOfDoom.lightingmanager);

                                if success and result then
                                    local v1112 = u1042 and 1000000 or 500;
                                    local v1113 = false;

                                    for _, v in ipairs({ 0, 30, 80 }) do
                                        local _, v1114 = workspace.CurrentCamera:WorldToViewportPoint(u1107 + Vector3.new(0, v, 0));
                                        v1113 = v1113 or v1114;
                                    end;

                                    if v1113 then
                                        local Trigger = result.Trigger;
                                        local v1115 = {
                                            FadeInTime = 0,
                                            SustainTime = 1.8,
                                            FadeOutTime = 1.6,
                                            RequiresLineOfSight = false,
                                            Source = u1107,
                                            MaxDistance = v1112,
                                            Instances = nukeLook()
                                        };
                                        pcall(Trigger, v1115);
                                    end;

                                    if v1113 then
                                        local Trigger = result.Trigger;
                                        local v1116 = {
                                            FadeInTime = 0,
                                            SustainTime = 0.12,
                                            FadeOutTime = 0.7,
                                            RequiresLineOfSight = false,
                                            Source = u1107,
                                            MaxDistance = v1112,
                                            Instances = {
                                                {
                                                    Class = "ColorCorrectionEffect",
                                                    Properties = {
                                                        TintColor = Color3.new(1, 0.72, 0.55)
                                                    }
                                                }
                                            }
                                        };
                                        pcall(Trigger, v1116);
                                    end;

                                    pcall(result.Trigger, {
                                        Source = u1107,
                                        MaxDistance = v1112,
                                        ShakeSettings = {
                                            FadeInTime = 0,
                                            SustainTime = 0.6,
                                            FadeOutTime = 1.6,
                                            Intensity = 1.6 * v1111
                                        }
                                    });
                                end;
                            end;

                            if u1042 or shared.cull.work(u1107, 70) then
                                task.spawn(function() -- Line: 5265
                                    -- upvalues: RunService (ref), shared_repfire (copy), u1107 (copy), u932 (ref), u933 (ref), LocalPlayer (ref)
                                    for i, v in ipairs({ { 16, 9, 3 }, { 12, 5, 2 }, { 8, 2.5, 1.4 } }) do
                                        if i > 1 then
                                            RunService.RenderStepped:Wait();
                                        end;

                                        local v1117 = {
                                            Effect = "Ground Crater",
                                            Seed = math.random(1, 2000000000),
                                            start = u1107 + Vector3.new(0, 2, 0),
                                            ["end"] = Vector3.new(0, -30, 0)
                                        };
                                        local v1118 = v[1];

                                        if u932 then
                                            v1118 = math.ceil(v1118 * u933.Rocks) or v1118;
                                        end;

                                        v1117.amount = v1118;
                                        v1117.size = v[2];
                                        v1117.sizemult = v[3];
                                        v1117.Closerr = true;
                                        v1117.nosound = true;
                                        v1117.dontcollide = LocalPlayer;
                                        pcall(shared_repfire, v1117);
                                    end;
                                end);
                            end;
                        end;

                        local Victim = u984.Victim;

                        if typeof(Victim) == "Instance" then
                            for _, v in ipairs({ 0.35, 2.3 }) do
                                task.delay(v, function() -- Line: 5278
                                    -- upvalues: Victim (copy)
                                    local v1119 = Victim.Parent and Victim:FindFirstChildOfClass("Humanoid");

                                    if v1119 then
                                        v1119 = v1119:FindFirstChildOfClass("Animator");
                                    end;

                                    if v1119 and #v1119:GetPlayingAnimationTracks() == 0 then
                                        for _, descendant in ipairs(Victim:GetDescendants()) do
                                            if descendant:IsA("Motor6D") then
                                                descendant.Transform = CFrame.identity;
                                            end;
                                        end;
                                    end;
                                end);
                            end;
                        end;

                        local success, result = pcall(require, game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                        local JustNuke = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("JustNuke");

                        if success and JustNuke then
                            playNuke(result, JustNuke, u1107);
                        end;
                    end;

                    local function sideImpact(p1120) -- Line: 5297
                        -- upvalues: LocalPlayer (copy)
                        local shared_repfire = shared.repfire;
                        local Position2 = p1120.m:GetPivot().Position;

                        if shared_repfire then
                            local v1121 = {
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = Position2 + Vector3.new(0, 4, 0),
                                ["end"] = Vector3.new(0, -30, 0),
                                amount = 9,
                                size = 3,
                                sizemult = 1.6,
                                Closerr = true,
                                nosound = true,
                                dontcollide = LocalPlayer
                            };
                            pcall(shared_repfire, v1121);
                            local v1122 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

                            if v1122 and (v1122.Position - Position2).Magnitude < 250 then
                                pcall(shared_repfire, {
                                    Effect = "Camshake",
                                    Intensity = 3
                                });
                            end;
                        end;
                    end;

                    local os_clock_ret = os.clock();
                    local u1123 = nil;

                    local function finishAll() -- Line: 5310
                        -- upvalues: u1123 (ref), u1074 (copy)
                        if u1123 then
                            u1123:Disconnect();
                            u1123 = nil;
                        end;

                        for _, v in ipairs(u1074) do
                            if v.m.Parent and not v.done then
                                v.m:Destroy();
                            end;
                        end;
                    end;

                    u1123 = RunService.RenderStepped:Connect(function() -- Line: 5321
                        -- upvalues: Root (copy), u1035 (ref), u1074 (copy), pathPoints (copy), bez (copy), orient (copy), retire (copy), impactFx (copy), u1042 (copy), zoomOut (copy), sideImpact (copy), os_clock_ret (copy), finishAll (copy)
                        local ServerTimeNow = workspace:GetServerTimeNow();
                        local v1124 = Root.Parent and Root:GetAttribute("AirstrikeImpactAt");

                        if v1124 and v1124 < u1035 then
                            local v1125 = u1035 - v1124;
                            u1035 = v1124;

                            for _, v in ipairs(u1074) do
                                v.te = v.te - v1125;
                                v.ts = v.ts - v1125;
                            end;
                        end;

                        local v1126 = 0;

                        for _, v in ipairs(u1074) do
                            if v.m.Parent and not v.done then
                                v1126 = v1126 + 1;
                                local v1127 = (ServerTimeNow - v.ts) / math.max(v.te - v.ts, 0.001);
                                local math_clamp_ret2 = math.clamp(v1127, 0, 1);
                                local v1128, v1129, v1130, v1131 = pathPoints(v);
                                local v1132, v1133 = bez(v1128, v1129, v1130, v1131, math_clamp_ret2 ^ 1.25);
                                v.m:PivotTo(orient(v1132, v1133.Magnitude > 0.0001 and v1133.Unit or Vector3.new(-0, -1, -0)));

                                if math_clamp_ret2 >= 1 then
                                    retire(v);

                                    if v.lead then
                                        impactFx();

                                        if u1042 then
                                            zoomOut();
                                        end;
                                    else
                                        sideImpact(v);
                                    end;
                                end;
                            end;
                        end;

                        if v1126 == 0 or os.clock() - os_clock_ret > 20 then
                            finishAll();
                        end;
                    end);

                    return;
                end;

                local function pushPose(p1134) -- Line: 5360
                    local v1135 = 38.5 * p1134 * p1134 - 6.5;
                    local math_clamp_ret = math.clamp((v1135 - 5) / 10, 0, 1);
                    local v1136 = math_clamp_ret * 0.4188790204786391 * math_clamp_ret * (3 - math_clamp_ret * 2);
                    local v1137 = -math.sin(v1136);
                    local math_cos_ret = math.cos(v1136);
                    local v1138 = Vector3.new(-23.5, 0.22, 0.5) + Vector3.new(v1137, math_cos_ret, 0) * 3.725;
                    local v1139 = -math.cos(v1136);
                    local v1140 = -math.sin(v1136);

                    return v1138 + Vector3.new(v1139, v1140, 0) * v1135, v1136;
                end;

                local u1141;

                if u988 then
                    u1141 = (u995 - 140.68600047696054) * 0.65 * u989;
                    u990 = Vector3.new(-54.24855, -9.392616, 0.5);
                else
                    u1141 = 0;
                end;

                local function planeCF(p1142) -- Line: 5371
                    -- upvalues: u1041 (copy), u992 (ref), u996 (ref), u995 (ref), u1039 (copy), u1141 (ref), u988 (copy), u990 (ref)
                    local v1143 = u1041 + Vector3.new(0, u992, 0) + u996 * (u995 * (p1142 - u1039) - u1141);

                    if not u988 then
                        return CFrame.lookAt(v1143, v1143 - u996);
                    end;

                    local v1144 = CFrame.lookAt(v1143, v1143 + u996) * CFrame.Angles(0, 1.5707963267948966, 0);

                    return v1144 - v1144:VectorToWorldSpace((Vector3.new(u990.X, 0, u990.Z)));
                end;

                local function offscreen(p1145) -- Line: 5379
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v1146 = workspace_CurrentCamera.CFrame:PointToObjectSpace(p1145 * Vector3.new(-7, 22, 0));

                    if v1146.Z > 125 then
                        return true;
                    end;

                    local v1147 = -v1146.Z;

                    if v1147 < 125 then
                        return false;
                    end;

                    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView / 2);
                    local math_tan_ret = math.tan(math_rad_ret);
                    local v1148 = math_tan_ret * workspace_CurrentCamera.ViewportSize.X / math.max(workspace_CurrentCamera.ViewportSize.Y, 1);

                    return math.abs(v1146.X) > v1147 * v1148 + 162.5 and true or math.abs(v1146.Y) > v1147 * math_tan_ret + 162.5;
                end;

                if u988 then
                    local LookVector = workspace.CurrentCamera.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v1149 = Vector3_new_ret.Magnitude > 0.001 and Vector3_new_ret.Unit or u996;
                    local ServerTimeNow = workspace:GetServerTimeNow();
                    local v1150 = nil;

                    for _, v in ipairs({ 0, 35, -35, 70, -70, 110, -110, 145, -145, 180 }) do
                        u996 = CFrame.Angles(0, math.rad(v), 0):VectorToWorldSpace(v1149);

                        if offscreen(planeCF(ServerTimeNow)) then
                            v1150 = u996;
                            break;
                        end;
                    end;

                    u996 = v1150 or v1149;
                end;

                local u1151 = (u988 and Airstrike.C17 or Airstrike.Plane):Clone();

                if v994 ~= 1 then
                    u1151:ScaleTo(v994);
                end;

                for _, descendant in ipairs(u1151:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CanCollide = false;
                        descendant.CanQuery = false;
                        descendant.CanTouch = false;
                        descendant.CastShadow = false;
                    end;
                end;

                u1151.PrimaryPart.Anchored = true;

                if not u988 then
                    local Highlight = Instance.new("Highlight");
                    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                    Highlight.Parent = u1151;
                end;

                local u1152 = u988 and u1151:FindFirstChild("Plane") and u1151.Plane:FindFirstChild("Back gate");
                local u1153;

                if u1152 then
                    u1153 = u1152.C0;
                end;

                local u1154 = {};
                local v1155;

                if u988 then
                    v1155 = u1151:FindFirstChild("Model");
                end;

                for _, v in ipairs(v1155 and v1155:GetChildren() or {}) do
                    if v:IsA("Weld") and v.Name:match("^Propeller") then
                        table.insert(u1154, { v, v.C1 });
                    end;
                end;

                local v1156 = u988 and workspace:GetServerTimeNow();

                if not v1156 then
                    local ServerTimeNow = workspace:GetServerTimeNow();
                    v1156 = math.max(ServerTimeNow, u1039 - v991);
                end;

                u1151:PivotTo(planeCF(v1156));
                u1151.Parent = workspace.Thrown;
                local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 0, -1), Vector3.new(1, 0, 0), Vector3.new(0, -1, 0));
                local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(3.9, 15, 0), Vector3.new(1.2, -40, 0), Vector3.new(0, 0, -1));
                local Sounds = game:GetService("SoundService"):FindFirstChild("Sounds");

                local function sfx(p1157, p1158, p1159, p1160, p1161) -- Line: 5441
                    -- upvalues: Sounds (copy)
                    local Sound = Instance.new("Sound");
                    Sound.SoundId = "rbxassetid://" .. p1157;
                    Sound.Volume = p1158;
                    Sound.Looped = p1159;
                    Sound.SoundGroup = Sounds;

                    if p1160 then
                        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                        Sound.RollOffMinDistance = 250;
                        Sound.RollOffMaxDistance = 2000;
                    end;

                    Sound.Parent = p1160 or game:GetService("SoundService");

                    if not p1161 then
                        Sound:Play();
                    end;

                    return Sound;
                end;

                if u988 then
                    local PrimaryPart = u1151.PrimaryPart;
                    local Sound = Instance.new("Sound");
                    Sound.SoundId = "rbxassetid://" .. 86720699246796;
                    Sound.Volume = 1;
                    Sound.Looped = false;
                    Sound.SoundGroup = Sounds;

                    if PrimaryPart then
                        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                        Sound.RollOffMinDistance = 250;
                        Sound.RollOffMaxDistance = 2000;
                    end;

                    Sound.Parent = PrimaryPart or game:GetService("SoundService");
                    local v1162 = u1039 - workspace:GetServerTimeNow();

                    if v1162 > 4 then
                        task.delay(v1162 - 4, function() -- Line: 5462
                            -- upvalues: Sound (copy)
                            if Sound.Parent then
                                Sound:Play();
                            end;
                        end);
                    else
                        Sound:Play();
                        Sound.TimePosition = 4 - v1162;
                    end;
                end;

                local function makeBomb() -- Line: 5472
                    -- upvalues: u988 (copy), Airstrike (copy)
                    local v1163 = (u988 and Airstrike.Nuke or Airstrike.Bomb):Clone();

                    for _, descendant in ipairs(v1163:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = descendant == v1163.PrimaryPart;
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;
                            descendant.Massless = true;
                        end;
                    end;

                    if not u988 then
                        Instance.new("Highlight").Parent = v1163;
                    end;

                    return v1163;
                end;

                local function stowCF(p1164) -- Line: 5488
                    -- upvalues: u1039 (copy), pushPose (copy), u1151 (copy), CFrame_fromMatrix_ret (copy)
                    local v1165, v1166 = pushPose((math.clamp((p1164 - (u1039 - 0.5)) / 0.5, 0, 1)));

                    return u1151:GetPivot() * CFrame.new(v1165) * CFrame_fromMatrix_ret * CFrame.Angles(-v1166, 0, 0), v1166;
                end;

                local u1167;

                if u988 then
                    u1167 = makeBomb();
                    u1167:PivotTo((stowCF(now())));
                    u1167.Parent = workspace.Thrown;
                else
                    u1167 = nil;
                end;

                local LocalPlayer = game:GetService("Players").LocalPlayer;
                local u1168;

                if u988 then
                    if LocalPlayer.Character == nil or not Root:IsDescendantOf(LocalPlayer.Character) and u984.Victim ~= LocalPlayer.Character then
                        u1168 = false;
                    else
                        u1168 = not LocalPlayer:GetAttribute("NukeCamOff");
                    end;
                else
                    u1168 = u988;
                end;

                local u1169 = nil;
                local u1170 = nil;
                local u1171 = nil;
                local u1172 = nil;
                local u1173 = nil;
                local u1174 = nil;
                local u1175 = {};

                if u1168 then
                    local Sound = Instance.new("Sound");
                    Sound.SoundId = "rbxassetid://" .. 110615048173602;
                    Sound.Volume = 1;
                    Sound.Looped = false;
                    Sound.SoundGroup = Sounds;
                    Sound.Parent = game:GetService("SoundService");
                    table.insert(u1175, Sound);
                    local Sound2 = Instance.new("Sound");
                    Sound2.SoundId = "rbxassetid://" .. 94802146697747;
                    Sound2.Volume = 1;
                    Sound2.Looped = false;
                    Sound2.SoundGroup = Sounds;
                    Sound2.Parent = game:GetService("SoundService");
                    table.insert(u1175, Sound2);
                end;

                local function camStart() -- Line: 5507
                    -- upvalues: u1171 (ref), u1169 (ref), u1172 (ref), u1167 (ref), u1151 (copy)
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v1176 = workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable;
                    u1171 = {
                        cf = workspace_CurrentCamera.CFrame,
                        fov = v1176 and 70 or workspace_CurrentCamera.FieldOfView,
                        type = v1176 and Enum.CameraType.Custom or workspace_CurrentCamera.CameraType,
                        zoom = (workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude
                    };
                    u1169 = true;
                    u1172 = {};
                    local v1177 = u1167 and u1151:FindFirstChild("Model");

                    for _, v in ipairs(v1177 and {
                        {
                            Vector3.new(2, 8.5, 0),
                            Color3.fromRGB(255, 70, 55),
                            3,
                            40
                        },
                        {
                            Vector3.new(-30, 7, 0),
                            Color3.fromRGB(255, 225, 200),
                            1.2,
                            26
                        }
                    } or {}) do
                        local Attachment = Instance.new("Attachment");
                        Attachment.Position = v[1];
                        Attachment.Parent = v1177;
                        local PointLight = Instance.new("PointLight");
                        PointLight.Color = v[2];
                        PointLight.Brightness = v[3];
                        PointLight.Range = v[4];
                        PointLight.Shadows = false;
                        PointLight.Parent = Attachment;
                        table.insert(u1172, Attachment);
                    end;
                end;

                local function camStop() -- Line: 5527
                    -- upvalues: u1169 (ref), u1171 (ref), LocalPlayer (copy), u1172 (ref)
                    if not u1169 then
                        return;
                    end;

                    u1169 = false;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local LookVector = u1171.cf.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local LookVector2 = (CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_new_ret.Magnitude > 0.001 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1)) * CFrame.Angles(-0.6108652381980153, 0, 0)).LookVector;
                    local v1178 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
                    local v1179 = v1178 and v1178.Position + Vector3.new(0, 1.5, 0) or u1171.cf.Position + LookVector * u1171.zoom;
                    workspace_CurrentCamera.CFrame = CFrame.lookAt(v1179 - LookVector2 * u1171.zoom, v1179);
                    workspace_CurrentCamera.FieldOfView = u1171.fov;
                    workspace_CurrentCamera.CameraType = u1171.type;

                    for _, v in ipairs(u1172 or {}) do
                        v:Destroy();
                    end;

                    u1172 = nil;
                end;

                local function u1194() -- Line: 5547
                    -- upvalues: LocalPlayer (copy), u1171 (ref), RunService (copy)
                    local CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance;
                    local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance;
                    local math_clamp_ret = math.clamp(u1171 and u1171.zoom or 12, CameraMinZoomDistance, CameraMaxZoomDistance);
                    local math_min_ret = math.min(90, CameraMaxZoomDistance);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local UserInputService = game:GetService("UserInputService");
                    local u1180 = false;
                    local u1182 = UserInputService.InputChanged:Connect(function(p1181) -- Line: 5554
                        -- upvalues: u1180 (ref)
                        if p1181.UserInputType == Enum.UserInputType.MouseWheel then
                            u1180 = true;
                        end;
                    end);
                    local u1184 = UserInputService.InputBegan:Connect(function(p1183) -- Line: 5559
                        -- upvalues: u1180 (ref)
                        if p1183.KeyCode == Enum.KeyCode.I or (p1183.KeyCode == Enum.KeyCode.O or p1183.KeyCode == Enum.KeyCode.ButtonR3) then
                            u1180 = true;
                        end;
                    end);
                    local u1185 = UserInputService.TouchPinch:Connect(function() -- Line: 5564
                        -- upvalues: u1180 (ref)
                        u1180 = true;
                    end);
                    local math_min_ret2 = math.min(math_clamp_ret, math_min_ret);
                    LocalPlayer.CameraMinZoomDistance = math_min_ret2;
                    local os_clock_ret = os.clock();
                    local u1186 = "NukeAftermath" .. tostring(os_clock_ret);
                    local u1187 = false;
                    local u1188 = nil;
                    RunService:BindToRenderStep(u1186, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 5572
                        -- upvalues: os_clock_ret (copy), u1187 (ref), LocalPlayer (ref), math_min_ret2 (copy), math_min_ret (copy), CameraMinZoomDistance (copy), u1188 (ref), u1180 (ref), CameraMaxZoomDistance (copy), math_clamp_ret (copy), workspace_CurrentCamera (copy), RunService (ref), u1186 (copy), u1182 (copy), u1184 (copy), u1185 (copy)
                        local v1189 = os.clock() - os_clock_ret;

                        if not u1187 then
                            local math_clamp_ret2 = math.clamp(v1189 / 0.7, 0, 1);
                            local v1190 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                            LocalPlayer.CameraMinZoomDistance = math_min_ret2 + (math_min_ret - math_min_ret2) * v1190;

                            if v1190 >= 1 then
                                u1187 = true;
                                LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance;
                            end;
                        end;

                        local math_clamp_ret2 = math.clamp((v1189 - 1.9) / 1.2, 0, 1);
                        local v1191 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                        local v1192 = 1 - (1 - math.clamp(v1189 / 0.8, 0, 1)) ^ 3;

                        if v1191 > 0 and u1188 == nil then
                            u1188 = not u1180 and LocalPlayer.CameraMaxZoomDistance == CameraMaxZoomDistance;
                        end;

                        if u1188 then
                            LocalPlayer.CameraMaxZoomDistance = math_min_ret + (math_clamp_ret - math_min_ret) * v1191;
                        end;

                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            local CFrame2 = workspace_CurrentCamera.CFrame;
                            local v1193 = v1192 * 45 * (1 - v1191) * math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude / math_min_ret, 0, 1);
                            workspace_CurrentCamera.CFrame = CFrame2 + Vector3.new(0, v1193, 0);
                        end;

                        if v1191 >= 1 then
                            RunService:UnbindFromRenderStep(u1186);
                            u1182:Disconnect();
                            u1184:Disconnect();
                            u1185:Disconnect();

                            if u1188 then
                                LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance;
                            end;
                        end;
                    end);
                end;

                local u1195 = nil;
                pcall(function() -- Line: 5607
                    -- upvalues: u1195 (ref), Airstrike (copy)
                    u1195 = require(Airstrike.mesh_emit);
                end);
                local u1196 = nil;
                local u1197 = nil;
                local u1198 = nil;
                local u1199 = nil;
                local u1200 = nil;
                local u1201 = nil;
                local u1202 = nil;
                local u1203 = nil;
                local u1204 = nil;
                local u1205 = nil;
                local u1206 = CFrame.lookAt(Vector3.new(0, 0, 0), u996) * CFrame.Angles(1.5707963267948966, 0, 0);
                local u1207 = nil;

                local function finish() -- Line: 5613
                    -- upvalues: u1207 (ref), u1196 (ref), u1200 (ref), camStop (copy), u1167 (ref), u1173 (ref), u1175 (copy), u1151 (copy)
                    if u1207 then
                        u1207:Disconnect();
                        u1207 = nil;
                    end;

                    if u1196 then
                        u1196:Destroy();
                    end;

                    for _, v in ipairs(u1200 or {}) do
                        pcall(function() -- Line: 5622
                            -- upvalues: v (copy)
                            v:Disconnect();
                        end);
                    end;

                    camStop();

                    if u1167 then
                        u1167:Destroy();
                        u1167 = nil;
                    end;

                    if u1173 then
                        u1173:Destroy();
                        u1173 = nil;
                    end;

                    for _, v in ipairs(u1175) do
                        if v.Parent and not v.IsPlaying then
                            v:Destroy();
                        end;
                    end;

                    if u1151.Parent then
                        u1151:Destroy();
                    end;
                end;

                local u1208 = nil;

                local function flight(p1209) -- Line: 5645
                    -- upvalues: planeCF (copy), u988 (copy), u1039 (copy), offscreen (copy), u1208 (ref)
                    local v1210 = planeCF(p1209);

                    if u988 and u1039 < p1209 then
                        if offscreen(v1210) or (v1210.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 2600 then
                            u1208 = u1208 or p1209;

                            return v1210;
                        end;

                        u1208 = nil;
                    end;

                    return v1210;
                end;

                local os_clock_ret = os.clock();
                u1207 = RunService.RenderStepped:Connect(function(p1211) -- Line: 5657
                    -- upvalues: Root (copy), u1035 (ref), u1151 (copy), planeCF (copy), u988 (copy), u1039 (copy), offscreen (copy), u1208 (ref), u1152 (copy), u1153 (copy), os_clock_ret (copy), u1154 (copy), u1167 (ref), stowCF (copy), u1205 (ref), u1196 (ref), u989 (ref), u1197 (ref), u1199 (ref), u1198 (ref), u1204 (ref), u1206 (ref), u1203 (ref), u996 (ref), u995 (ref), u990 (ref), makeBomb (copy), Airstrike (copy), TweenService (copy), Position (ref), RaycastParams_new_ret (copy), u1168 (copy), Sounds (copy), u1195 (ref), u1200 (ref), u1201 (ref), CFrame_lookAt_ret (copy), u1202 (ref), u984 (ref), LocalPlayer (copy), u932 (ref), nukeLook (ref), RunService (copy), u933 (ref), playNuke (copy), u1169 (ref), camStop (copy), u1170 (ref), u1194 (copy), u1173 (ref), camStart (copy), u1175 (copy), u1174 (ref), u993 (ref), finish (copy)
                    local ServerTimeNow = workspace:GetServerTimeNow();
                    local v1212 = Root.Parent and Root:GetAttribute("AirstrikeImpactAt");

                    if v1212 and v1212 < u1035 then
                        u1035 = v1212;
                    end;

                    local v1213 = planeCF(ServerTimeNow);

                    if u988 and u1039 < ServerTimeNow then
                        if offscreen(v1213) or (v1213.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 2600 then
                            u1208 = u1208 or ServerTimeNow;
                        else
                            u1208 = nil;
                        end;
                    end;

                    u1151:PivotTo(v1213);

                    if u1152 then
                        local v1214 = math.clamp((ServerTimeNow - (u1039 - 1.8)) / 0.8, 0, 1) - math.clamp((ServerTimeNow - (u1039 + 1.6)) / 1.6, 0, 1);
                        u1152.C0 = u1153 * CFrame.Angles(math.rad(v1214 * v1214 * (3 - v1214 * 2) * -40), 0, 0);
                    end;

                    local v1215 = (os.clock() - os_clock_ret) * 22;

                    for _, v in ipairs(u1154) do
                        v[1].C1 = CFrame.Angles(0, 0, -v1215) * v[2];
                    end;

                    if u1167 then
                        local v1216, v1217 = stowCF(ServerTimeNow);
                        u1167:PivotTo(v1216);
                        u1205 = v1217;
                    end;

                    if u1196 == nil and u1035 - u989 <= ServerTimeNow then
                        u1197 = ServerTimeNow;
                        u1199 = math.max(u1035, ServerTimeNow + 0.15);

                        if u1167 then
                            u1196 = u1167;
                            u1167 = nil;
                            u1198 = u1196:GetPivot().Position;
                            u1204 = u1205 or 0;
                            u1206 = u1196:GetPivot().Rotation * CFrame.Angles(u1204, 0, 0);
                            local Pivot = u1151:GetPivot();
                            local v1218 = -math.cos(u1204);
                            local v1219 = -math.sin(u1204);
                            u1203 = u996 * u995 + Pivot:VectorToWorldSpace(Vector3.new(v1218, v1219, 0) * (math.clamp((ServerTimeNow - (u1039 - 0.5)) / 0.5, 0, 1) * 154));
                        else
                            u1198 = (u1151:GetPivot() * CFrame.new(u990)).Position;
                            u1204 = 0;
                            u1203 = Vector3.new(0, 0, 0);
                            u1196 = makeBomb();
                        end;

                        local Circle = u1196:FindFirstChild("Circle");
                        local v1220;

                        if Circle then
                            v1220 = Airstrike.Fall.Mesh.RunBeams:Clone();
                        else
                            v1220 = Circle;
                        end;

                        if v1220 then
                            v1220.Anchored = false;
                            v1220.CanCollide = false;
                            v1220.Massless = true;
                            v1220.Transparency = 1;
                            v1220.CFrame = Circle.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0);
                            local WeldConstraint = Instance.new("WeldConstraint");
                            WeldConstraint.Part0 = Circle;
                            WeldConstraint.Part1 = v1220;
                            WeldConstraint.Parent = v1220;
                            v1220.Parent = u1196;

                            for _, descendant in ipairs(v1220:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = true;
                                    TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        Brightness = 0,
                                        LightEmission = 1,
                                        TextureSpeed = 0.5,
                                        Width0 = 2,
                                        Width1 = 8
                                    }):Play();
                                end;
                            end;
                        end;

                        if u988 then
                            u1196:PivotTo(CFrame.new(u1198) * u1206 * CFrame.Angles(-u1204, 0, 0));
                        else
                            local CFrame_new = CFrame.new;

                            if Root.Parent then
                                Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                            end;

                            local v1221 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                            u1196:PivotTo(CFrame_new(u1198, v1221 and v1221.Position or Position - Vector3.new(0, 3, 0)) * CFrame.Angles(1.5707963267948966, 0, 0));
                        end;

                        u1196.Parent = workspace.Thrown;

                        if u988 and (not u1168 and u1196.PrimaryPart) then
                            local PrimaryPart = u1196.PrimaryPart;
                            local Sound = Instance.new("Sound");
                            Sound.SoundId = "rbxassetid://" .. 109366849147649;
                            Sound.Volume = 1;
                            Sound.Looped = false;
                            Sound.SoundGroup = Sounds;

                            if PrimaryPart then
                                Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                                Sound.RollOffMinDistance = 250;
                                Sound.RollOffMaxDistance = 2000;
                            end;

                            Sound.Parent = PrimaryPart or game:GetService("SoundService");
                            Sound:Play();
                            local PrimaryPart2 = u1196.PrimaryPart;
                            local Sound2 = Instance.new("Sound");
                            Sound2.SoundId = "rbxassetid://" .. 139661906665359;
                            Sound2.Volume = 1;
                            Sound2.Looped = false;
                            Sound2.SoundGroup = Sounds;

                            if PrimaryPart2 then
                                Sound2.RollOffMode = Enum.RollOffMode.InverseTapered;
                                Sound2.RollOffMinDistance = 250;
                                Sound2.RollOffMaxDistance = 2000;
                            end;

                            Sound2.Parent = PrimaryPart2 or game:GetService("SoundService");
                            Sound2:Play();
                        end;

                        if u1195 and Circle then
                            u1200 = {};
                            pcall(function() -- Line: 5730
                                -- upvalues: u1200 (ref), u1195 (ref), Airstrike (ref), u1199 (ref), ServerTimeNow (copy), Circle (copy)
                                local v1222 = u1195.new(Airstrike.Fall.Mesh.RingMesh);
                                table.insert(u1200, v1222:EmitRate(7, u1199 - ServerTimeNow + 0.2, Circle));
                                local v1223 = u1195.new(Airstrike.Fall.Mesh.ImpactShockwave);
                                table.insert(u1200, v1223:EmitRate(3, u1199 - ServerTimeNow + 0.2, Circle));
                            end);
                        end;
                    end;

                    if u1196 then
                        local v1224 = (ServerTimeNow - u1197) / math.max(u1199 - u1197, 0.001);
                        local math_clamp_ret = math.clamp(v1224, 0, 1);

                        if u988 and u1201 then
                            u1196:PivotTo(u1201);
                        elseif u988 then
                            local v1225 = ServerTimeNow - u1197;
                            local math_max_ret = math.max(u1199 - u1197, 0.001);
                            local v1226 = 1.5707963267948966 + math.exp(-1.76 * v1225) * (u1204 - 1.5707963267948966) * (math.cos(1.32 * v1225) + math.sin(1.32 * v1225) * 1.3333333333333333);
                            local v1227 = math.min(v1225 / math_max_ret, 1) ^ 2 * 2 + 0.6;
                            local math_rad_ret = math.rad(v1227);
                            local v1228 = u1206 * CFrame.Angles(-v1226, 0, 0) * CFrame.Angles(0, 0.6 * v1225 * v1225, 0) * CFrame.Angles(math_rad_ret * math.noise(v1225 * 11, 3.7), 0, math_rad_ret * math.noise(v1225 * 11, 9.1));

                            if Root.Parent then
                                Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                            end;

                            local v1229 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                            local v1230 = v1229 and v1229.Position or Position - Vector3.new(0, 3, 0);
                            local v1231 = Root.Parent and Root.Parent:FindFirstChild("Head");

                            if v1231 then
                                if u1168 then
                                    local ViewportSize = workspace.CurrentCamera.ViewportSize;
                                    local v1232 = 0.5 * ViewportSize.X / math.max(ViewportSize.Y, 1);
                                    local v1233 = Vector3.new(v1232, -0.05, -1).Unit * 2.2;
                                    v1230 = v1231.Position - (v1228 * CFrame_lookAt_ret):VectorToWorldSpace(v1233) - v1228:VectorToWorldSpace(CFrame_lookAt_ret.Position);
                                else
                                    v1230 = v1231.Position + Vector3.new(0, v1231.Size.Y / 2 + 0.3, 0);
                                end;
                            end;

                            local math_min_ret = math.min(v1225, math_max_ret);
                            u1196:PivotTo(CFrame.new(u1198 + u1203 * math_min_ret + (v1230 - u1198 - u1203 * math_max_ret) * (math_min_ret * math_min_ret / (math_max_ret * math_max_ret))) * v1228);

                            if math_clamp_ret >= 1 then
                                u1201 = u1196:GetPivot();
                                u1202 = ServerTimeNow + (u1168 and 0.03 or 0);
                                local success, result = pcall(require, game.ReplicatedStorage.VFXCore.VFXCorePlayer);
                                local JustNuke = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("JustNuke");
                                local u1234 = v1231 and v1231.Position;

                                if not u1234 then
                                    if Root.Parent then
                                        Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                                    end;

                                    local v1235 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                                    u1234 = v1235 and v1235.Position or Position - Vector3.new(0, 3, 0);
                                end;

                                local Attachment = Instance.new("Attachment");
                                Attachment.Parent = workspace.Terrain;
                                Attachment.WorldPosition = u1234;
                                local Sound = Instance.new("Sound");
                                Sound.SoundId = "rbxassetid://" .. 85337926971444;
                                Sound.Volume = 0.5;
                                Sound.Looped = false;
                                Sound.SoundGroup = Sounds;

                                if Attachment then
                                    Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                                    Sound.RollOffMinDistance = 250;
                                    Sound.RollOffMaxDistance = 2000;
                                end;

                                Sound.Parent = Attachment or game:GetService("SoundService");
                                Sound:Play();
                                local Sound2 = Instance.new("Sound");
                                Sound2.SoundId = "rbxassetid://" .. 119830715007834;
                                Sound2.Volume = 0.5;
                                Sound2.Looped = false;
                                Sound2.SoundGroup = Sounds;

                                if Attachment then
                                    Sound2.RollOffMode = Enum.RollOffMode.InverseTapered;
                                    Sound2.RollOffMinDistance = 250;
                                    Sound2.RollOffMaxDistance = 2000;
                                end;

                                Sound2.Parent = Attachment or game:GetService("SoundService");
                                Sound2:Play();
                                game:GetService("Debris"):AddItem(Attachment, 10);
                                local Victim = u984.Victim;

                                if typeof(Victim) == "Instance" then
                                    for _, v in ipairs({ 0.35, 2.3 }) do
                                        task.delay(v, function() -- Line: 5776
                                            -- upvalues: Victim (copy)
                                            local v1236 = Victim.Parent and Victim:FindFirstChildOfClass("Humanoid");

                                            if v1236 then
                                                v1236 = v1236:FindFirstChildOfClass("Animator");
                                            end;

                                            if v1236 and #v1236:GetPlayingAnimationTracks() == 0 then
                                                for _, descendant in ipairs(Victim:GetDescendants()) do
                                                    if descendant:IsA("Motor6D") then
                                                        descendant.Transform = CFrame.identity;
                                                    end;
                                                end;
                                            end;
                                        end);
                                    end;
                                end;

                                local shared_repfire = shared.repfire;

                                if shared_repfire then
                                    local v1237 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
                                    local v1238 = v1237 and ((v1237.Position - u1234).Magnitude or (1 / 0)) or (1 / 0);

                                    if u1168 or v1238 < 500 then
                                        local v1239 = u1168 and 1 or math.clamp(1 - v1238 / 500, 0.3, 1);
                                        pcall(shared_repfire, {
                                            Effect = "Camshake",
                                            Last = 0.6,
                                            Intensity = 9 * v1239
                                        });
                                        local success2, result2 = pcall(require, game.ReplicatedStorage.Emotes.VFX.VfxMods.BulletsOfDoom.lightingmanager);

                                        if success2 and result2 then
                                            local v1240 = u1168 and 1000000 or 500;
                                            local v1241 = false;

                                            for _, v in ipairs({ 0, 30, 80 }) do
                                                local _, v1242 = workspace.CurrentCamera:WorldToViewportPoint(u1234 + Vector3.new(0, v, 0));
                                                v1241 = v1241 or v1242;
                                            end;

                                            local v1243 = not u932;

                                            if v1243 then
                                                if v1238 <= 65 then
                                                    local v1244 = LocalPlayer.Character and Root:IsDescendantOf(LocalPlayer.Character);
                                                    v1243 = not v1244;
                                                else
                                                    v1243 = false;
                                                end;
                                            end;

                                            if v1241 or v1243 then
                                                local Trigger = result2.Trigger;
                                                local v1245 = {
                                                    FadeInTime = 0,
                                                    RequiresLineOfSight = false,
                                                    Source = u1234,
                                                    SustainTime = v1243 and 4.5 or 1.8,
                                                    FadeOutTime = v1243 and 3 or 1.6,
                                                    MaxDistance = v1240,
                                                    Instances = nukeLook()
                                                };
                                                pcall(Trigger, v1245);
                                                local Trigger2 = result2.Trigger;
                                                local v1246 = {
                                                    FadeInTime = 0,
                                                    RequiresLineOfSight = false,
                                                    Source = u1234,
                                                    SustainTime = v1243 and 0.5 or 0.12,
                                                    FadeOutTime = v1243 and 2 or 0.7,
                                                    MaxDistance = v1240,
                                                    Instances = {
                                                        {
                                                            Class = "ColorCorrectionEffect",
                                                            Properties = {
                                                                TintColor = Color3.new(1, 0.72, 0.55)
                                                            }
                                                        }
                                                    }
                                                };
                                                pcall(Trigger2, v1246);
                                            end;

                                            pcall(result2.Trigger, {
                                                Source = u1234,
                                                MaxDistance = v1240,
                                                ShakeSettings = {
                                                    FadeInTime = 0,
                                                    SustainTime = 0.6,
                                                    FadeOutTime = 1.6,
                                                    Intensity = 1.6 * v1239
                                                }
                                            });
                                        end;
                                    end;

                                    if u1168 or shared.cull.work(u1234, 70) then
                                        task.spawn(function() -- Line: 5822
                                            -- upvalues: RunService (ref), shared_repfire (copy), u1234 (copy), u932 (ref), u933 (ref), LocalPlayer (ref)
                                            for i, v in ipairs({ { 16, 9, 3 }, { 12, 5, 2 }, { 8, 2.5, 1.4 } }) do
                                                if i > 1 then
                                                    RunService.RenderStepped:Wait();
                                                end;

                                                local v1247 = {
                                                    Effect = "Ground Crater",
                                                    Seed = math.random(1, 2000000000),
                                                    start = u1234 + Vector3.new(0, 2, 0),
                                                    ["end"] = Vector3.new(0, -30, 0)
                                                };
                                                local v1248 = v[1];

                                                if u932 then
                                                    v1248 = math.ceil(v1248 * u933.Rocks) or v1248;
                                                end;

                                                v1247.amount = v1248;
                                                v1247.size = v[2];
                                                v1247.sizemult = v[3];
                                                v1247.Closerr = true;
                                                v1247.nosound = true;
                                                v1247.dontcollide = LocalPlayer;
                                                pcall(shared_repfire, v1247);
                                            end;
                                        end);
                                    end;
                                end;

                                if success and JustNuke then
                                    playNuke(result, JustNuke, u1234);
                                end;
                            end;
                        else
                            if Root.Parent then
                                Position = (Root.CFrame * CFrame.new(0, 0, -2)).Position;
                            end;

                            local v1249 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
                            local v1250 = v1249 and v1249.Position or Position - Vector3.new(0, 3, 0);
                            local v1251 = u1198:Lerp(v1250, math_clamp_ret * math_clamp_ret);
                            u1196:PivotTo(CFrame.new(v1251, v1251 + (v1250 - u1198)) * CFrame.Angles(1.5707963267948966, 0, 0));
                        end;

                        if math_clamp_ret >= 1 and (not u988 or u1202 <= ServerTimeNow) then
                            u1196:Destroy();
                            u1196 = false;
                            camStop();
                            u1170 = true;

                            if u1169 then
                                u1194();
                            end;

                            if u1173 then
                                u1173:Destroy();
                                u1173 = nil;
                            end;

                            for _, v in ipairs(u1200 or {}) do
                                pcall(function() -- Line: 5866
                                    -- upvalues: v (copy)
                                    v:Disconnect();
                                end);
                            end;
                        end;
                    end;

                    if u1168 and (not u1170 and u1039 - 0.5 <= ServerTimeNow) then
                        local v1252 = u1167 or (u1196 or nil);

                        if v1252 then
                            if not u1169 then
                                camStart();

                                for _, v in ipairs(u1175) do
                                    v:Play();
                                    game:GetService("Debris"):AddItem(v, 8);
                                end;
                            end;

                            if not (u1167 or u1174) then
                                u1174 = true;

                                if u1173 then
                                    u1173:Play();
                                end;
                            end;

                            local v1253;

                            if u1197 then
                                local v1254 = (ServerTimeNow - u1197) / math.max(u1199 - u1197, 0.4);
                                local math_clamp_ret = math.clamp(v1254, 0, 1);
                                v1253 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                            else
                                v1253 = 0;
                            end;

                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            workspace_CurrentCamera.CFrame = v1252:GetPivot() * CFrame_lookAt_ret;
                            workspace_CurrentCamera.FieldOfView = v1253 * 10 + 80;
                        end;
                    end;

                    local v1255 = u988;

                    if v1255 then
                        if u1196 == false then
                            v1255 = u1208 and ServerTimeNow - u1208 >= 2.4 and true or u1039 + 20 < ServerTimeNow;
                        else
                            v1255 = false;
                        end;
                    end;

                    local v1256 = not u988;

                    if v1256 then
                        if u1196 == false then
                            v1256 = u1039 + u993 < ServerTimeNow;
                        else
                            v1256 = false;
                        end;
                    end;

                    if v1255 or v1256 or (u988 and 45 or 30) < os.clock() - os_clock_ret then
                        finish();
                    end;
                end);
            end);

            return CONTINUE;
        end;

        return v931;
    end)(),
    (function(...) -- Line: 5914
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local v1297 = {
            FNFStep = function(p1257, p1258, p1259, p1260) -- Line: 5922, Name: FNFStep
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Resources.FNF.Stage).step(p1257.Hit, p1257.Keys, p1257.Anim);

                return CONTINUE;
            end,

            FNFPreload = function(p1261, p1262, p1263, p1264) -- Line: 5929, Name: FNFPreload
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Resources.FNF.Stage).preload();

                return CONTINUE;
            end,

            FNFStart = function(u1265, p1266, p1267, p1268) -- Line: 5936, Name: FNFStart
                -- upvalues: plr (copy), CONTINUE (copy)
                local function _(p1269) -- Line: 5939
                    -- upvalues: plr (ref)
                    local Character = plr.Character;

                    if Character then
                        Character = Character:FindFirstChild("Communicate");
                    end;

                    if Character then
                        Character:FireServer(p1269);
                    end;
                end;

                local function _(p1270) -- Line: 5946
                    -- upvalues: u1265 (copy), plr (ref)
                    if u1265.Session and (u1265.Mode ~= "crowd" or p1270.Quit) then
                        p1270.Goal = "FNF";
                        p1270.Session = u1265.Session;
                        local Character = plr.Character;

                        if Character then
                            Character = Character:FindFirstChild("Communicate");
                        end;

                        if Character then
                            Character:FireServer(p1270);
                        end;
                    end;
                end;

                require(game.ReplicatedStorage.Resources.FNF.Game).start({
                    song = u1265.Song,
                    difficulty = u1265.Difficulty,
                    startAt = u1265.StartAt,
                    side = u1265.Side,
                    cpu = u1265.Cpu,
                    mode = u1265.Mode,
                    role = u1265.Role,
                    bf = u1265.Bf,
                    pico = u1265.Pico,
                    speakers = u1265.Speakers,
                    stage = u1265.Stage,
                    session = u1265.Session,

                    onJudge = function(p1271, p1272) -- Line: 5966, Name: onJudge
                        -- upvalues: u1265 (copy), plr (ref)
                        local v1273 = {
                            Idx = p1271,
                            Rating = p1272
                        };

                        if u1265.Session and (u1265.Mode ~= "crowd" or v1273.Quit) then
                            v1273.Goal = "FNF";
                            v1273.Session = u1265.Session;
                            local Character = plr.Character;

                            if Character then
                                Character = Character:FindFirstChild("Communicate");
                            end;

                            if Character then
                                Character:FireServer(v1273);
                            end;
                        end;
                    end,

                    onScore = function(p1274) -- Line: 5969, Name: onScore
                        -- upvalues: u1265 (copy), plr (ref)
                        local v1275 = {
                            Score = p1274
                        };

                        if u1265.Session and (u1265.Mode ~= "crowd" or v1275.Quit) then
                            v1275.Goal = "FNF";
                            v1275.Session = u1265.Session;
                            local Character = plr.Character;

                            if Character then
                                Character = Character:FindFirstChild("Communicate");
                            end;

                            if Character then
                                Character:FireServer(v1275);
                            end;
                        end;
                    end,

                    onQuit = function() -- Line: 5972, Name: onQuit
                        -- upvalues: u1265 (copy), plr (ref)
                        local v1276 = {
                            Quit = true
                        };

                        if u1265.Session and (u1265.Mode ~= "crowd" or v1276.Quit) then
                            v1276.Goal = "FNF";
                            v1276.Session = u1265.Session;
                            local Character = plr.Character;

                            if Character then
                                Character = Character:FindFirstChild("Communicate");
                            end;

                            if Character then
                                Character:FireServer(v1276);
                            end;
                        end;
                    end
                });

                return CONTINUE;
            end,

            FNFRelay = function(p1277, p1278, p1279, p1280) -- Line: 5980, Name: FNFRelay
                -- upvalues: CONTINUE (copy)
                local Game = require(game.ReplicatedStorage.Resources.FNF.Game);
                local v1281 = Game.active();

                if v1281 and v1281.opts.session == p1277.Session then
                    if p1278 == "FNFResult" then
                        Game.remoteResult(p1277.Idx, p1277.Rating);
                    elseif p1278 == "FNFScore" then
                        Game.setScores(p1277.Mine, p1277.Score);
                    else
                        Game.cancel();
                    end;
                end;

                return CONTINUE;
            end,

            FNFAudience = function(p1282, p1283, p1284, p1285) -- Line: 5997, Name: FNFAudience
                -- upvalues: CONTINUE (copy)
                require(game.ReplicatedStorage.Resources.FNF.Game).audience({
                    session = p1282.Session,
                    song = p1282.Song,
                    startAt = p1282.StartAt,
                    speakers = p1282.Speakers,
                    bf = p1282.Bf,
                    pico = p1282.Pico
                });

                return CONTINUE;
            end,

            FNFSpeakerDrop = function(p1286, p1287, p1288, p1289) -- Line: 6011, Name: FNFSpeakerDrop
                -- upvalues: CONTINUE (copy)
                local u1290 = {};

                for _, v in ipairs(type(p1286.Speakers) == "table" and (p1286.Speakers or {}) or {}) do
                    if typeof(v) == "Instance" and (v:IsA("Model") and v.Parent) then
                        local _, v1291 = v:GetBoundingBox();
                        local v1292 = {
                            m = v,
                            base = v:GetPivot(),
                            size = v1291.Magnitude
                        };
                        table.insert(u1290, v1292);
                    end;
                end;

                table.sort(u1290, function(p1293, p1294) -- Line: 6020
                    return p1293.size > p1294.size;
                end);

                for _, v in ipairs(u1290) do
                    v.m:PivotTo(v.base + v.base.UpVector * 45);
                end;

                if #u1290 > 0 then
                    task.spawn(function() -- Line: 6027
                        -- upvalues: u1290 (copy)
                        local TweenService = game:GetService("TweenService");
                        local os_clock_ret = os.clock();
                        local v1295 = false;

                        while not v1295 do
                            local v1296 = os.clock() - os_clock_ret;
                            v1295 = true;

                            for i, v in ipairs(u1290) do
                                local math_clamp_ret = math.clamp((v1296 - (i - 1) * 0.3) / 0.35, 0, 1);

                                if math_clamp_ret < 1 then
                                    v1295 = false;
                                end;

                                if v.m.Parent then
                                    v.m:PivotTo(v.base + v.base.UpVector * (45 * (1 - TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.In))));
                                end;
                            end;

                            if not v1295 then
                                game:GetService("RunService").RenderStepped:Wait();
                            end;
                        end;
                    end);
                end;

                return CONTINUE;
            end
        };
        local u1298 = {};
        local u1299 = {};
        local u1300 = {
            category = "Effects",
            assetKey = "FlashyKicks_HitVfx_5ca231",
            name = "HitVfx",
            id = "5ca2318a-3101-4631-9921-930f018e794a",
            fxTimeScale = 1.08,
            fxScaleRandom = true,
            rayDistance = 100,
            rndRot = {
                x = 0,
                y = 180,
                z = 0
            },
            rotation = {
                x = 0,
                y = 0,
                z = 0
            },
            spin = {
                x = 0,
                y = 0,
                z = 0
            },
            groundDir = {
                x = 0,
                y = -1,
                z = 0
            }
        };

        local function u1311(p1301, p1302) -- Line: 6069
            -- upvalues: u1298 (ref)
            local u1303 = require(p1301);

            if u1298.src ~= u1303 then
                u1298 = {
                    src = u1303
                };
            end;

            local v1304 = u1298[p1302];

            if v1304 ~= nil then
                return v1304 or nil;
            end;

            local success, result = pcall(function() -- Line: 6078
                -- upvalues: u1303 (copy)
                return game:GetService("HttpService"):JSONDecode(u1303);
            end);

            if not (success and (type(result) == "table" and type(result.branches) == "table")) then
                u1298[p1302] = false;

                return nil;
            end;

            local defaultBranch = result.defaultBranch;
            local v1305;

            if defaultBranch then
                v1305 = result.branches[defaultBranch];
            else
                v1305 = defaultBranch;
            end;

            if not v1305 then
                defaultBranch, v1305 = next(result.branches);
            end;

            local v1306 = v1305 and v1305.layers and v1305.layers[p1302];

            if not v1306 then
                u1298[p1302] = false;

                return nil;
            end;

            local v1307 = {};

            for i, v in pairs(result) do
                v1307[i] = v;
            end;

            local v1308 = {};

            for i, v in pairs(v1305) do
                v1308[i] = v;
            end;

            local v1309 = {};

            for i, v in pairs(v1306) do
                v1309[i] = v;
            end;

            local v1310 = {};

            for _, v in ipairs(v1306.blocks or {}) do
                if v.name ~= "HitVfx" and (v.name ~= "BarrageKinda" and v.name ~= "Shape") then
                    table.insert(v1310, v);
                end;
            end;

            v1309.blocks = v1310;
            v1308.layers = { v1309 };
            v1307.branches = {
                [defaultBranch] = v1308
            };
            v1307.defaultBranch = defaultBranch;
            u1298[p1302] = v1307;

            return v1307;
        end;

        local function u1316(p1312) -- Line: 6121
            -- upvalues: u1298 (ref), u1300 (copy)
            local u1313 = require(p1312);

            if u1298.src ~= u1313 then
                u1298 = {
                    src = u1313
                };
            end;

            if u1298.hit == nil then
                local v1314 = nil;
                local success, result = pcall(function() -- Line: 6128
                    -- upvalues: u1313 (copy)
                    return game:GetService("HttpService"):JSONDecode(u1313);
                end);

                if success and (type(result) == "table" and type(result.branches) == "table") then
                    for _, v in pairs(result.branches) do
                        for _, v2 in ipairs(v.layers or {}) do
                            for _, v3 in ipairs(v2.blocks or {}) do
                                if v3.name == "HitVfx" and not v1314 then
                                    v1314 = v3;
                                end;
                            end;
                        end;
                    end;
                end;

                local v1315 = {};

                for i, v in pairs(v1314 or u1300) do
                    v1315[i] = v;
                end;

                v1315.fxEmit = nil;
                v1315.fxRate = nil;
                v1315.time = 0;
                v1315.duration = 1;
                v1315.positionType = "Weld";
                u1298.hit = v1315;
            end;

            return u1298.hit;
        end;

        local u1317 = {};

        local function u1325(p1318, p1319, p1320) -- Line: 6157
            -- upvalues: u1317 (copy)
            local v1321 = p1319 and p1319:FindFirstChild(p1320) or p1318:FindFirstChild("Assets") and p1318.Assets:FindFirstChild(p1320);

            if not v1321 then
                return nil;
            end;

            local v1322 = tostring(v1321:GetAttribute("VFXCoreBlobHash"));
            local v1323 = u1317[p1320];

            if v1323 and (v1323.tpl == v1321 and v1323.hash == v1322) then
                return v1323.folder;
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "FlashyKicksBurstAssets";
            local v1324 = v1321:Clone();

            for _, descendant in ipairs(v1324:GetDescendants()) do
                if descendant:GetAttribute("VFXCoreMeshSpec") == true and descendant:GetAttribute("MMEmit") == "Rate" then
                    descendant:SetAttribute("MMEmit", "Burst");
                end;
            end;

            v1324.Parent = Folder;
            u1317[p1320] = {
                tpl = v1321,
                hash = v1322,
                folder = Folder
            };

            return Folder;
        end;

        local function u1331(p1326, p1327) -- Line: 6180
            -- upvalues: u1298 (ref)
            local u1328 = require(p1326);

            if u1298.src ~= u1328 then
                u1298 = {
                    src = u1328
                };
            end;

            u1298.named = u1298.named or {};
            local v1329 = u1298.named[p1327];

            if v1329 ~= nil then
                return v1329 or nil;
            end;

            local v1330 = false;
            local success, result = pcall(function() -- Line: 6191
                -- upvalues: u1328 (copy)
                return game:GetService("HttpService"):JSONDecode(u1328);
            end);

            if success and (type(result) == "table" and type(result.branches) == "table") then
                for _, v in pairs(result.branches) do
                    for _, v2 in ipairs(v.layers or {}) do
                        for _, v3 in ipairs(v2.blocks or {}) do
                            if v3.name == p1327 and not v1330 then
                                v1330 = v3;
                            end;
                        end;
                    end;
                end;
            end;

            u1298.named[p1327] = v1330;

            return v1330 or nil;
        end;

        function v1297.FlashyKicksVFX(p1332, p1333, p1334, p1335) -- Line: 6209
            -- upvalues: CONTINUE (copy), u1299 (copy), u1316 (copy), u1331 (copy), u1325 (copy), u1311 (copy)
            local Char = p1332.Char;

            if typeof(Char) ~= "Instance" then
                return CONTINUE;
            end;

            if p1332.Stop then
                local v1336 = u1299[Char];
                u1299[Char] = nil;

                if v1336 then
                    for _, v in pairs(v1336) do
                        pcall(function() -- Line: 6220
                            -- upvalues: v (copy)
                            v:Release();
                        end);
                    end;
                end;

                return CONTINUE;
            end;

            if not Char.Parent then
                return CONTINUE;
            end;

            local VFXCore = game.ReplicatedStorage:FindFirstChild("VFXCore");
            local v1337;

            if VFXCore then
                v1337 = VFXCore:FindFirstChild("Skills");
            else
                v1337 = VFXCore;
            end;

            if not v1337 then
                return CONTINUE;
            end;

            local v1338 = nil;
            local v1339 = nil;
            local v1340 = nil;
            local v1341 = nil;

            for _, child in ipairs(v1337:GetChildren()) do
                if child.Name == "FlashyKicks" and child:IsA("Folder") then
                    local FlashyKicks = child:FindFirstChild("FlashyKicks", true);
                    local v1342 = child:GetAttribute("Built") or "";
                    local v1343 = tostring(v1342);

                    if FlashyKicks and (FlashyKicks:IsA("ModuleScript") and (not v1338 or v1338 < v1343)) then
                        v1341 = child:FindFirstChild("Assets");
                        v1340 = child;
                        v1339 = FlashyKicks;
                        v1338 = v1343;
                    end;
                end;
            end;

            if not v1339 then
                v1339 = v1337:FindFirstChild("FlashyKicks");

                if not (v1339 and v1339:IsA("ModuleScript")) then
                    return CONTINUE;
                end;
            end;

            if typeof(p1332.HitOn) ~= "Instance" then
                if p1332.BurstOn ~= nil then
                    local v1344 = type(p1332.BurstOn) == "table" and p1332.BurstOn or { p1332.BurstOn };
                    local VFXCorePlayer = require(VFXCore.VFXCorePlayer);

                    for _, v in ipairs(v1344) do
                        local v1345 = u1331(v1339, (tostring(v)));

                        if v1345 then
                            local v1346 = {};

                            for i, v2 in pairs(v1345) do
                                v1346[i] = v2;
                            end;

                            v1346.time = 0;
                            local v1347;

                            if v1346.category == "Motion" then
                                v1346.mbEmit = nil;
                                v1346.mbRate = nil;
                                v1346.mbRateTrack = nil;
                                v1347 = v1341;
                            else
                                v1346.duration = 0.6;
                                v1346.fxEmit = nil;
                                v1346.fxRate = nil;
                                v1347 = u1325(VFXCore, v1341, (tostring(v1346.assetKey)));
                            end;

                            if v1347 ~= nil or v1346.category == "Motion" then
                                VFXCorePlayer.play({
                                    name = "FlashyKicksBurst",
                                    defaultBranch = "Branch 1",
                                    branches = {
                                        ["Branch 1"] = {
                                            layers = {
                                                {
                                                    visible = true,
                                                    blocks = { v1346 }
                                                }
                                            }
                                        }
                                    }
                                }, {
                                    speed = 1,
                                    character = Char,
                                    assets = v1347,
                                    parent = workspace.Thrown
                                });
                            end;
                        end;
                    end;

                    return CONTINUE;
                end;

                if v1340 and v1340:GetAttribute("HitVfxOnly") then
                    return CONTINUE;
                end;

                local v1348 = u1311(v1339, p1332.Layer or 2);

                if not v1348 then
                    return CONTINUE;
                end;

                local v1349 = require(VFXCore.VFXCorePlayer).play(v1348, {
                    speed = 1,
                    whitelistOverride = true,
                    character = Char,
                    assets = v1341,
                    parent = workspace.Thrown,
                    whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                });

                if type(p1332.Time) == "number" and p1332.Time > 0 then
                    v1349:SetTime(p1332.Time);
                end;

                if p1332.Layer == 2 or not u1299[Char] then
                    u1299[Char] = {};
                end;

                table.insert(u1299[Char], v1349);

                for i in pairs(u1299) do
                    if not i.Parent then
                        u1299[i] = nil;
                    end;
                end;

                return CONTINUE;
            end;

            local HitOn = p1332.HitOn;

            if not (HitOn.Parent and (HitOn.PrimaryPart or HitOn:FindFirstChild("HumanoidRootPart"))) then
                return CONTINUE;
            end;

            local v1350 = {};

            for i, v in pairs((u1316(v1339))) do
                v1350[i] = v;
            end;

            v1350.offset = {
                x = (math.random() * 2 - 1) * 0.9,
                y = -1.3 + math.random() * 2.9,
                z = -math.random() * 0.7
            };
            v1350.referenceTarget = {
                kind = "rig",
                name = "",
                path = ""
            };
            local play = require(VFXCore.VFXCorePlayer).play;
            local v1351 = {
                name = "FlashyKicksHitVfx",
                defaultBranch = "Branch 1",
                branches = {
                    ["Branch 1"] = {
                        layers = {
                            {
                                visible = true,
                                blocks = { v1350 }
                            }
                        }
                    }
                }
            };
            local v1352 = {
                speed = 1,
                character = HitOn
            };

            if not (v1341 and (v1341:FindFirstChild((tostring(v1350.assetKey))) and v1341)) then
                v1341 = nil;
            end;

            v1352.assets = v1341;
            v1352.parent = workspace.Thrown;
            play(v1351, v1352);

            return CONTINUE;
        end;

        return v1297;
    end)(),
    (function(...) -- Line: 6348
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local RunService = game:GetService("RunService");
        local Debris = game:GetService("Debris");
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local SoundService = game:GetService("SoundService");
        local u1353 = {
            Start = 0.35,
            Twist = 20,
            Rise = 0.25,
            Sink = 0.7,
            Tilt = 6,
            ShardRise = 0.8,
            Late = 1,
            Own = 0.3,
            Touch = 1.5,
            Falling = 25,
            Smoke = "1102",
            Far = 450,
            Fade = 0.45,
            Lag = { 0.03, 0.1 },
            SmokeRing = { 6, 0.5 },
            Crater = {
                Spike = {
                    Radius = 12.5,
                    Rock = 2.1,
                    Rocks = 10
                },
                Cube = {
                    Radius = 5.5,
                    Rock = 1.1,
                    Rocks = 8,
                    Sound = true
                }
            },
            Shake = {
                Range = 130,
                Spike = 8,
                SpikeLast = 0.5,
                Freeze = 4,
                Break = 4,
                BreakRange = 70
            },
            Bits = {
                Count = 8,
                Fast = 3,
                Transparency = 0.2,
                Gravity = 140,
                Size = { 1.4, 4.2 },
                Out = { 16, 36 },
                Up = { 26, 48 },
                FastOut = { 45, 65 },
                FastUp = { 55, 75 },
                Color = Color3.fromRGB(165, 220, 255)
            },
            Chunks = {
                Count = 14,
                Transparency = 0.3,
                Gravity = 150,
                Size = { 1.4, 3.6 },
                Wide = { 0.35, 0.75 },
                Thick = { 0.1, 0.26 },
                Out = { 14, 34 },
                Up = { 18, 42 }
            },
            Lie = { 0.6, 1.4 },
            Ball = {
                Lag = 0.1,
                LagIn = 0.2,
                Reach = 0.15,
                Blend = 10,
                BlendMax = 30,
                Lost = 1.5,
                FadeIn = 0.2,
                Spin = 9,
                Shake = 0.45,
                ShakeRange = 90,
                Land = 5,
                LandRange = 90,
                Caught = 4,
                Burst = 6,
                BurstRange = 80,
                Trail = {
                    Rate = 26,
                    Big = 8,
                    Side = 0.7,
                    Fade = 0.4,
                    Size = { 0.6, 1.5 },
                    BigSize = { 1.6, 2.6 },
                    Life = { 1.6, 2.4 },
                    Rise = { 0.1, 0.25 }
                },
                Crater = {
                    Radius = 6.5,
                    Rock = 1.3,
                    Rocks = 9,
                    Sound = true
                },
                Chunk = {
                    Out = 40,
                    Up = 25,
                    Forward = 10,
                    Carry = 0.6,
                    Gravity = 118
                },
                Split = { "rbxassetid://109876682864944", 3 }
            },
            Grow = {
                Time = 0.2,
                Duration = 0.65,
                Start = 0.12,
                Peak = 1.15,
                Hop = 1.2,
                Rebound = 0.3,
                Squash = 0.14,
                SquashBack = 0.06,
                Shake = 5,
                Near = 2.5,
                Range = 40
            },
            Ride = {
                Speed = 75,
                StartSpeed = 95,
                StartTime = 1,
                Kick = 45,
                Accel = 120,
                Coast = 18,
                Turn = 130,
                Steer = 6,
                AirTurn = 0.35,
                Grip = 10,
                Feel = 1.5,
                Stand = 3,
                AirSpin = 0.25,
                SpinUp = 10,
                Clear = 14,
                Caught = 6,
                Hit = 4,
                Cam = {
                    Distance = 26,
                    Height = 6,
                    Pitch = -13,
                    Low = -70,
                    High = 5,
                    Swing = 6,
                    Wait = 1.5,
                    Return = 3,
                    Follow = 15,
                    BlendIn = 0.35,
                    BlendOut = 0.45,
                    Fov = 10
                },
                Pieces = { {
                        Name = "Head",
                        Dir = Vector3.new(0, 0.35, -1),
                        Poke = 1,
                        Face = true
                    }, {
                        Name = "Left Arm",
                        Dir = Vector3.new(-1, 0.25, -0.3),
                        Poke = 0.75
                    }, {
                        Name = "Right Arm",
                        Dir = Vector3.new(1, 0.25, -0.3),
                        Poke = 0.75
                    }, {
                        Name = "Left Leg",
                        Dir = Vector3.new(-0.45, 0.3, 0.9),
                        Poke = 0.7
                    }, {
                        Name = "Right Leg",
                        Dir = Vector3.new(0.45, 0.3, 0.9),
                        Poke = 0.7
                    } }
            },
            Slick = {
                Base = 15.5,
                Grow = 0.4,
                Wave = 65,
                Start = 0.2,
                Fade = 0.8,
                Rate = 0.6,
                MinRate = 2,
                Smoke = 0.55,
                Shake = 5,
                ShakeRange = 80,
                Bits = 9,
                Slip = 3,
                Trip = {
                    Id = "rbxassetid://115491849527635",
                    Volume = 1.5,
                    Near = 15,
                    Far = 140,
                    Copies = 6
                }
            },
            Flash = {
                Hold = 0.08,
                Fade = 0.6,
                Color = Color3.fromRGB(225, 245, 255)
            }
        };
        local Random_new_ret = Random.new();
        local u1354 = {};
        local u1355 = nil;
        local u1356 = {};
        local u1357 = false;

        local function between(p1358) -- Line: 6438
            -- upvalues: Random_new_ret (copy)
            return Random_new_ret:NextNumber(p1358[1], p1358[2]);
        end;

        local function race(...) -- Line: 6442
            -- upvalues: ReplicatedStorage (copy)
            local RaceGame = ReplicatedStorage:FindFirstChild("RaceGame");

            for _, v in ipairs({ ... }) do
                if RaceGame then
                    RaceGame = RaceGame:FindFirstChild(v);
                end;
            end;

            return RaceGame;
        end;

        local function eye() -- Line: 6450
            local workspace_CurrentCamera = workspace.CurrentCamera;

            return workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
        end;

        local function share() -- Line: 6455
            -- upvalues: plr (copy)
            return (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;
        end;

        local function sound(p1359, p1360, p1361) -- Line: 6459
            -- upvalues: race (copy), SoundService (copy), Debris (copy)
            local v1362 = race("KartSounds", p1359);

            if not v1362 then
                return nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.Name = "TrashcanEventSound";
            Attachment.Position = p1360;
            local v1363 = v1362:Clone();
            v1363.SoundGroup = SoundService:FindFirstChild("Sounds");
            v1363.Looped = p1361 == true;
            v1363.Parent = Attachment;
            Attachment.Parent = workspace.Terrain;
            v1363:Play();
            Debris:AddItem(Attachment, p1361 and 20 or 6);

            return v1363, Attachment;
        end;

        local function smoke(p1364, p1365) -- Line: 6477
            -- upvalues: race (copy), u1353 (copy), plr (copy), Debris (copy)
            local v1366 = race("KartVFX", u1353.Smoke);

            if v1366 then
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1364.Position).Magnitude <= u1353.Far then
                    local Part = Instance.new("Part");
                    Part.Name = "TrashcanEventSmoke";
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Transparency = 1;
                    Part.Size = Vector3.new(0.1, 0.1, 0.1);
                    Part.CFrame = p1364;
                    Part.Parent = workspace.Thrown;

                    for _, v in ipairs(p1365) do
                        local v1367 = v1366:Clone();
                        v1367.CFrame = v * v1366.CFrame;
                        v1367.Parent = Part;

                        for _, descendant in ipairs(v1367:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                                local v1368 = descendant:GetAttribute("EmitCount") or 1;
                                local v1369 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;
                                local math_round_ret = math.round(v1368 * v1369);
                                local math_max_ret = math.max(1, math_round_ret);
                                task.delay(descendant:GetAttribute("EmitDelay") or 0, descendant.Emit, descendant, math_max_ret);
                            end;
                        end;
                    end;

                    Debris:AddItem(Part, 6);
                end;
            end;
        end;

        local function canBurst(p1370, p1371, p1372) -- Line: 6507
            -- upvalues: ReplicatedStorage (copy), u1353 (copy), plr (copy), Debris (copy)
            local ChristmasCan = ReplicatedStorage.Resources:FindFirstChild("ChristmasCan");

            if ChristmasCan then
                ChristmasCan = ChristmasCan:FindFirstChild(p1370);
            end;

            if ChristmasCan then
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1371.Position).Magnitude <= u1353.Far then
                    local v1373 = ChristmasCan:Clone();
                    v1373.Name = "TrashcanEventBurst";
                    v1373.CFrame = p1371;

                    if p1372 and p1372.Parent then
                        v1373.CFrame = p1372.CFrame;
                        v1373.Anchored = false;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = p1372;
                        Weld.Part1 = v1373;
                        Weld.Parent = v1373;
                    end;

                    v1373.Parent = workspace.Thrown;

                    for _, descendant in ipairs(v1373:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local task_delay = task.delay;
                            local v1374 = descendant:GetAttribute("EmitDelay") or 0;
                            local Emit = descendant.Emit;
                            local v1375 = descendant:GetAttribute("EmitCount") or 1;
                            local v1376 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;
                            local math_round_ret = math.round(v1375 * v1376);
                            task_delay(v1374, Emit, descendant, (math.max(1, math_round_ret)));
                        end;
                    end;

                    Debris:AddItem(v1373, 5);
                end;
            end;
        end;

        local function canAura(u1377) -- Line: 6533
            -- upvalues: ReplicatedStorage (copy), RunService (copy), Debris (copy)
            local ChristmasCan = ReplicatedStorage.Resources:FindFirstChild("ChristmasCan");

            if not (ChristmasCan and (u1377 and u1377:IsDescendantOf(workspace))) then
                return;
            end;

            local u1378 = ChristmasCan.Aura:Clone();
            u1378.Name = "TrashcanEventAura";
            u1378.CFrame = u1377.CFrame;
            u1378.Parent = workspace.Thrown;

            local function run(p1379) -- Line: 6542
                -- upvalues: u1378 (copy)
                for _, descendant in ipairs(u1378:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = p1379;
                    end;
                end;
            end;

            run(true);
            local u1380 = nil;
            u1380 = RunService.RenderStepped:Connect(function() -- Line: 6551
                -- upvalues: u1377 (copy), u1378 (copy), u1380 (ref), run (copy), Debris (ref)
                local v1381;

                if u1377.Parent == workspace.Thrown then
                    v1381 = not u1377:HasTag("SmoothProjectile");
                else
                    v1381 = false;
                end;

                if u1378.Parent and (u1377:IsDescendantOf(workspace) and not (v1381 or (u1377:GetAttribute("Done") or u1377:FindFirstChild("HeldSnowball")))) then
                    u1378.CFrame = u1377.CFrame;

                    return;
                end;

                u1380:Disconnect();
                run(false);
                Debris:AddItem(u1378, 5);
            end);
        end;

        local function shake(p1382, p1383, p1384, p1385) -- Line: 6563
            -- upvalues: plr (copy), Shared (copy)
            local v1386 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");
            local v1387 = v1386 and (v1386.Position - p1382).Magnitude or (1 / 0);

            if v1387 < p1384 then
                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = p1383 * (1 - v1387 / p1384),
                    Last = p1385
                });
            end;
        end;

        local function crater(p1388, p1389, p1390) -- Line: 6571
            -- upvalues: Shared (copy)
            Shared.repfire({
                Effect = "Ground Crater",
                Seed = p1390,
                start = p1388 + Vector3.new(0, 0.3, 0),
                ["end"] = Vector3.new(0, -14, 0),
                amount = p1389.Rocks,
                nosound = not p1389.Sound,
                nosmoke = true,
                sizemult = p1389.Rock,
                size = p1389.Radius / 5.25
            });
        end;

        local function stepBits(p1391) -- Line: 6583
            -- upvalues: u1354 (copy), Random_new_ret (copy), u1353 (copy), ts (copy), Debris (copy), u1355 (ref)
            for i = #u1354, 1, -1 do
                local v1392 = u1354[i];
                local part = v1392.part;
                local v1393;

                if part.Parent then
                    v1392.vel = v1392.vel - Vector3.new(0, v1392.gravity * p1391, 0);
                    local v1394 = (part.CFrame + v1392.vel * p1391) * CFrame.fromAxisAngle(v1392.axis, v1392.spin * p1391);

                    if v1394.Y > v1392.floor or v1392.vel.Y >= 0 then
                        part.CFrame = v1394;
                        v1393 = i;
                    elseif v1392.bounced or v1392.vel.Magnitude <= 14 then
                        table.remove(u1354, i);
                        part.CFrame = v1392.round and CFrame.new(v1394.X, v1392.floor, v1394.Z) * v1394.Rotation or CFrame.new(v1394.X, v1392.floor, v1394.Z) * CFrame.Angles(0, Random_new_ret:NextNumber(0, 6.283185307179586), v1392.thinX and 1.5707963267948966 or 0);
                        local Lie = u1353.Lie;
                        local v1395 = Random_new_ret:NextNumber(Lie[1], Lie[2]);
                        ts:Create(part, TweenInfo.new(u1353.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, v1395), {
                            Transparency = 1,
                            Size = part.Size * 0.3
                        }):Play();
                        Debris:AddItem(part, v1395 + u1353.Fade + 0.1);
                        v1393 = i;
                    else
                        v1392.bounced = true;
                        v1392.vel = Vector3.new(v1392.vel.X, -v1392.vel.Y, v1392.vel.Z) * 0.33;
                        v1392.spin = v1392.spin * 0.5;
                        part.CFrame = v1394 + Vector3.new(0, v1392.floor - v1394.Y, 0);
                        v1393 = i;
                    end;
                else
                    table.remove(u1354, i);
                    v1393 = i;
                end;
            end;

            if #u1354 == 0 then
                u1355:Disconnect();
                u1355 = nil;
            end;
        end;

        local function fling(p1396, p1397, p1398, p1399, p1400) -- Line: 6614
            -- upvalues: Random_new_ret (copy), Debris (copy), u1354 (copy), u1355 (ref), RunService (copy), stepBits (copy)
            local Instance_new_ret = Instance.new(p1400 and "WedgePart" or "Part");
            Instance_new_ret.Name = "IceBit";
            Instance_new_ret.Anchored = true;
            Instance_new_ret.CanCollide = false;
            Instance_new_ret.CanQuery = false;
            Instance_new_ret.CanTouch = false;
            Instance_new_ret.CastShadow = false;
            Instance_new_ret.Material = Enum.Material.Glass;
            Instance_new_ret.Color = p1399.color;
            Instance_new_ret.Transparency = p1399.transparency;
            Instance_new_ret.Size = p1396;
            Instance_new_ret.CFrame = CFrame.new(p1397) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
            Instance_new_ret.Parent = workspace.Thrown;
            Debris:AddItem(Instance_new_ret, 8);
            local v1401 = p1396.X < p1396.Y;
            local v1402 = {
                part = Instance_new_ret,
                vel = p1398,
                axis = Random_new_ret:NextUnitVector(),
                spin = Random_new_ret:NextNumber(8, 18),
                floor = p1399.floor + (v1401 and p1396.X or p1396.Y) / 2,
                gravity = p1399.gravity,
                thinX = v1401
            };
            table.insert(u1354, v1402);

            if not u1355 then
                u1355 = RunService.Heartbeat:Connect(stepBits);
            end;
        end;

        local function round(p1403) -- Line: 6636
            -- upvalues: Random_new_ret (copy)
            local v1404 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local math_cos_ret = math.cos(v1404);
            local math_sin_ret = math.sin(v1404);

            return Vector3.new(math_cos_ret, 0, math_sin_ret) * (p1403 or 1);
        end;

        local function spike(p1405) -- Line: 6641
            -- upvalues: race (copy), u1353 (copy), Debris (copy), ts (copy), smoke (copy), plr (copy), Random_new_ret (copy), fling (copy), sound (copy), shake (copy), crater (copy)
            local v1406 = race("IceAssets", "Spike");
            local v1407 = workspace:GetServerTimeNow() - p1405.Start;

            if not v1406 or p1405.Stand - 0.5 < v1407 then
                return;
            end;

            local Random_new_ret2 = Random.new(p1405.Seed);
            local v1408 = v1406:Clone();
            v1408.Name = "TrashcanIceSpike";
            v1408:ScaleTo(p1405.Height / v1408.Shell.Size.Y);
            local X = v1408.Shell.Size.X;
            local v1409 = Random_new_ret2:NextNumber(0, 6.283185307179586);
            local CFrame_new_ret = CFrame.new(p1405.At);
            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
            local math_cos_ret = math.cos(v1409);
            local math_sin_ret = math.sin(v1409);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v1410 = Random_new_ret2:NextNumber(0, u1353.Tilt);
            local v1411 = CFrame_new_ret * CFrame_fromAxisAngle(Vector3_new_ret, (math.rad(v1410))) * CFrame.Angles(0, Random_new_ret2:NextNumber(0, 6.283185307179586), 0);
            v1408:PivotTo(v1411);
            local v1412 = {};
            local u1413 = {};
            local v1414 = {};

            for _, descendant in ipairs(v1408:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;

                    if not descendant:GetAttribute("GlintZone") then
                        local v1415 = v1411:ToObjectSpace(descendant.CFrame);
                        local UpVector = v1415.UpVector;
                        local v1416 = (v1415.Y + UpVector.Y * descendant.Size.Y * u1353.Start / 2 + 0.3) / math.max(UpVector.Y, 0.2);
                        local v1417 = descendant.Name == "Shell";
                        local v1418 = {
                            part = descendant,
                            cf = descendant.CFrame,
                            size = descendant.Size,
                            hidden = v1411 * (v1415 - UpVector * v1416) * CFrame.Angles(0, math.rad(-u1353.Twist), 0),
                            small = descendant.Size * u1353.Start,
                            lag = v1417 and 0 or Random_new_ret2:NextNumber(u1353.Lag[1], u1353.Lag[2]),
                            time = u1353.Rise * (v1417 and 1 or u1353.ShardRise)
                        };
                        table.insert(v1412, v1418);
                        descendant.CFrame = v1418.hidden;
                        descendant.Size = v1418.small;
                    end;
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                    table.insert(u1413, descendant);
                elseif descendant:IsA("Light") then
                    table.insert(v1414, { descendant, descendant.Brightness });
                    descendant.Brightness = 0;
                end;
            end;

            v1408.Parent = workspace.Thrown;
            Debris:AddItem(v1408, p1405.Stand + 3);

            for _, v in ipairs(v1412) do
                ts:Create(v.part, TweenInfo.new(v.time, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, v.lag), {
                    CFrame = v.cf,
                    Size = v.size
                }):Play();
            end;

            for _, v in ipairs(v1414) do
                ts:Create(v[1], TweenInfo.new(u1353.Rise), {
                    Brightness = v[2]
                }):Play();
            end;

            if v1407 < u1353.Late then
                local v1419 = { CFrame.identity };

                for i = 1, u1353.SmokeRing[1] do
                    local v1420 = i / u1353.SmokeRing[1] * 3.141592653589793 * 2;
                    local CFrame_new = CFrame.new;
                    local v1421 = math.cos(v1420) * X * u1353.SmokeRing[2];
                    local v1422 = math.sin(v1420) * X * u1353.SmokeRing[2];
                    table.insert(v1419, CFrame_new(v1421, 0, v1422));
                    local _ = i;
                end;

                smoke(CFrame.new(p1405.At + Vector3.new(0, 0.3, 0)), v1419);
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1405.At).Magnitude < u1353.Far then
                    local Bits = u1353.Bits;
                    local v1423 = {
                        color = Bits.Color,
                        transparency = Bits.Transparency,
                        floor = p1405.At.Y,
                        gravity = Bits.Gravity
                    };
                    local v1424 = Bits.Count + Bits.Fast;
                    local v1425 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;

                    for i = 1, math.round(v1424 * v1425) do
                        local v1426 = Bits.Count < i;
                        local v1427 = Random_new_ret:NextNumber(0, 6.283185307179586);
                        local math_cos_ret2 = math.cos(v1427);
                        local math_sin_ret2 = math.sin(v1427);
                        local v1428 = Vector3.new(math_cos_ret2, 0, math_sin_ret2) * 1;
                        local v1429 = Bits.Size[1] + (Bits.Size[2] - Bits.Size[1]) * Random_new_ret:NextNumber() ^ 1.8;
                        local math_max_ret = math.max(0.12, v1429 * 0.07);
                        local v1430 = v1429 * Random_new_ret:NextNumber(0.7, 1);
                        local Vector3_new_ret2 = Vector3.new(math_max_ret, v1429, v1430);
                        local v1431 = p1405.At + v1428 * X * 0.35 + Vector3.new(0, 0.5, 0);
                        local v1432 = v1426 and Bits.FastOut or Bits.Out;
                        local v1433 = v1428 * Random_new_ret:NextNumber(v1432[1], v1432[2]);
                        local v1434 = v1426 and Bits.FastUp or Bits.Up;
                        local v1435 = Random_new_ret:NextNumber(v1434[1], v1434[2]);
                        fling(Vector3_new_ret2, v1431, v1433 + Vector3.new(0, v1435, 0), v1423);
                        local _ = i;
                    end;
                end;

                sound("IceShard", p1405.At);
                shake(p1405.At, u1353.Shake.Spike, u1353.Shake.Range, u1353.Shake.SpikeLast);
                task.spawn(crater, p1405.At, u1353.Crater.Spike, p1405.Seed);
            end;

            local v1436, v1437 = sound("IceShardAmbience", p1405.At, true);

            if v1436 then
                local Volume = v1436.Volume;
                v1436.Volume = 0;
                ts:Create(v1436, TweenInfo.new(1.5), {
                    Volume = Volume
                }):Play();
            end;

            task.delay(u1353.Rise, function() -- Line: 6724
                -- upvalues: u1413 (copy)
                for _, v in ipairs(u1413) do
                    v.Enabled = true;
                end;
            end);
            task.wait((math.max(p1405.Stand - v1407, 0)));

            if not v1408.Parent then
                return;
            end;

            for _, v in ipairs(u1413) do
                v.Enabled = false;
            end;

            local TweenInfo_new_ret = TweenInfo.new(u1353.Sink, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

            for _, v in ipairs(v1412) do
                ts:Create(v.part, TweenInfo_new_ret, {
                    CFrame = v.hidden,
                    Size = v.small
                }):Play();
            end;

            for _, v in ipairs(v1414) do
                ts:Create(v[1], TweenInfo_new_ret, {
                    Brightness = 0
                }):Play();
            end;

            if v1436 then
                ts:Create(v1436, TweenInfo_new_ret, {
                    Volume = 0
                }):Play();
            end;

            task.wait(u1353.Sink);
            v1408:Destroy();

            if v1437 then
                v1437:Destroy();
            end;
        end;

        local function flash(p1438) -- Line: 6753
            -- upvalues: u1353 (copy), ts (copy), Debris (copy)
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = u1353.Flash.Color;
            Highlight.OutlineColor = u1353.Flash.Color;
            Highlight.FillTransparency = 0.1;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Adornee = p1438;
            Highlight.Parent = p1438;
            ts:Create(Highlight, TweenInfo.new(u1353.Flash.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, u1353.Flash.Hold), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            Debris:AddItem(Highlight, u1353.Flash.Hold + u1353.Flash.Fade + 0.1);
        end;

        local function screenFlash(p1439) -- Line: 6765
            -- upvalues: race (copy)
            local v1440 = race("KartShared", "KartConfig");
            local v1441 = race("KartShared", "ScreenFlash");

            if v1440 and v1441 then
                require(v1441).flash(require(v1440)[p1439]);
            end;
        end;

        local function frost() -- Line: 6772
            -- upvalues: race (copy), plr (copy), Debris (copy), ts (copy)
            local u1442 = race("KartShared", "KartConfig");

            if u1442 then
                u1442 = require(u1442).IceVignette;
            end;

            if not u1442 then
                return function() -- Line: 6776
                end;
            end;

            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "TrashcanFrost";
            ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
            ScreenGui.ClipToDeviceSafeArea = false;
            ScreenGui.ResetOnSpawn = true;
            ScreenGui.DisplayOrder = 49;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = u1442.Image;
            ImageLabel.ImageTransparency = 1;
            ImageLabel.Parent = ScreenGui;
            ScreenGui.Parent = plr:WaitForChild("PlayerGui");
            Debris:AddItem(ScreenGui, 10);
            local v1443 = ts:Create(ImageLabel, TweenInfo.new(u1442.FadeIn), {
                ImageTransparency = 1 - u1442.Flash
            });
            v1443.Completed:Once(function(p1444) -- Line: 6793
                -- upvalues: ts (ref), ImageLabel (copy), u1442 (copy)
                if p1444 == Enum.PlaybackState.Completed then
                    ts:Create(ImageLabel, TweenInfo.new(u1442.Settle), {
                        ImageTransparency = 1 - u1442.Strength
                    }):Play();
                end;
            end);
            v1443:Play();

            return function() -- Line: 6799
                -- upvalues: ts (ref), ImageLabel (copy), u1442 (copy), Debris (ref), ScreenGui (copy)
                ts:Create(ImageLabel, TweenInfo.new(u1442.FadeOut), {
                    ImageTransparency = 1
                }):Play();
                Debris:AddItem(ScreenGui, u1442.FadeOut + 0.05);
            end;
        end;

        local function makeTrail(p1445) -- Line: 6805
            -- upvalues: race (copy), Debris (copy)
            local v1446 = race("IceAssets", "CubeTrail");

            if not v1446 then
                return nil;
            end;

            local Part = Instance.new("Part");
            Part.Name = "TrashcanIceTrail";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(0.1, 0.1, 0.1);
            local Attachment = Instance.new("Attachment", Part);
            local Attachment2 = Instance.new("Attachment", Part);
            local v1447 = v1446:Clone();
            v1447.Color = ColorSequence.new(p1445, p1445:Lerp(Color3.new(1, 1, 1), 0.3));
            v1447.Attachment0 = Attachment;
            v1447.Attachment1 = Attachment2;
            v1447.Parent = Part;
            Debris:AddItem(Part, 8);

            return {
                carrier = Part,
                a = Attachment,
                b = Attachment2,
                trail = v1447,
                width = v1446:GetAttribute("Width") or 5,
                lead = v1446:GetAttribute("Lead") or 0
            };
        end;

        local function moveTrail(p1448, p1449, p1450) -- Line: 6828
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v1451 = p1450:Cross((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1449);
            local Unit = (v1451.Magnitude < 0.001 and (p1448.across or Vector3.new(1, 0, 0)) or v1451).Unit;

            if p1448.across and Unit:Dot(p1448.across) < 0 then
                Unit = -Unit;
            end;

            p1448.across = Unit;
            p1448.carrier.CFrame = CFrame.new(p1449 + (p1450.Magnitude > 0.001 and (p1450.Unit * p1448.lead or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0)));
            p1448.a.Position = -Unit * p1448.width / 2;
            p1448.b.Position = Unit * p1448.width / 2;
        end;

        local function mapRay(p1452, p1453) -- Line: 6843
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.RespectCanCollide = true;

            return workspace:Raycast(p1452, p1453, RaycastParams_new_ret);
        end;

        local function shatter(p1454, p1455, p1456) -- Line: 6851
            -- upvalues: u1356 (copy), Debris (copy), race (copy), u1353 (copy), plr (copy), Random_new_ret (copy), fling (copy), smoke (copy), sound (copy), shake (copy)
            if u1356[p1454.char] == p1454 then
                u1356[p1454.char] = nil;
            end;

            for _, v in ipairs(p1454.cons) do
                v:Disconnect();
            end;

            if p1454.trail then
                p1454.trail.trail.Enabled = false;
                Debris:AddItem(p1454.trail.carrier, p1454.trail.trail.Lifetime + 0.1);
            end;

            local size = p1454.size;
            local color = p1454.color;

            if p1454.thaw then
                p1454.char:SetAttribute("Balloon", nil);
                p1454.thaw();
                local v1457 = race("KartShared", "KartConfig");
                local v1458 = race("KartShared", "ScreenFlash");

                if v1457 and v1458 then
                    require(v1458).flash(require(v1457).IceBreakFlash);
                end;
            end;

            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.RespectCanCollide = true;
            local v1459 = workspace:Raycast(p1455.Position, Vector3.new(0, -60, 0), RaycastParams_new_ret);
            local v1460 = v1459 and v1459.Position or p1455.Position - Vector3.new(0, size.Y / 2, 0);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1455.Position).Magnitude < u1353.Far then
                local Chunks = u1353.Chunks;
                local v1461 = {
                    color = color:Lerp(Color3.new(1, 1, 1), 0.45),
                    transparency = Chunks.Transparency,
                    floor = v1460.Y,
                    gravity = Chunks.Gravity
                };
                local v1462 = p1456 * Vector3.new(1, 0, 1) * 0.25;
                local Count = Chunks.Count;
                local v1463 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;

                for i = 1, math.round(Count * v1463) do
                    local Size = Chunks.Size;
                    local v1464 = Random_new_ret:NextNumber(Size[1], Size[2]);
                    local Wide = Chunks.Wide;
                    local v1465 = v1464 * Random_new_ret:NextNumber(Wide[1], Wide[2]);
                    local Thick = Chunks.Thick;
                    local v1466 = Random_new_ret:NextNumber(Thick[1], Thick[2]);
                    local v1467 = Random_new_ret:NextNumber() < 0.5;
                    local v1468 = Random_new_ret:NextNumber(-0.4, 0.4) * size.X;
                    local v1469 = Random_new_ret:NextNumber(-0.3, 0.4) * size.Y;
                    local v1470 = Random_new_ret:NextNumber(-0.4, 0.4) * size.Z;
                    local v1471 = p1455 * Vector3.new(v1468, v1469, v1470);
                    local v1472 = (v1471 - p1455.Position) * Vector3.new(1, 0, 1);
                    local v1473 = v1472.Magnitude > 0.3 and v1472.Unit;

                    if not v1473 then
                        local v1474 = Random_new_ret:NextNumber(0, 6.283185307179586);
                        local math_cos_ret = math.cos(v1474);
                        local math_sin_ret = math.sin(v1474);
                        v1473 = Vector3.new(math_cos_ret, 0, math_sin_ret) * 1;
                    end;

                    local v1475 = v1467 and Vector3.new(v1466, v1465, v1464) or Vector3.new(v1464, v1466, v1465);
                    local Out = Chunks.Out;
                    local v1476 = v1473 * Random_new_ret:NextNumber(Out[1], Out[2]);
                    local Up = Chunks.Up;
                    local v1477 = Random_new_ret:NextNumber(Up[1], Up[2]);
                    fling(v1475, v1471, v1476 + Vector3.new(0, v1477, 0) + v1462, v1461, v1467);
                    local _ = i;
                end;
            end;

            smoke(CFrame.new(p1455.Y - v1460.Y < size.Magnitude / 2 + 1 and v1460 and v1460 or p1455.Position), { CFrame.identity });
            sound("IceCubeLand", p1455.Position);
            shake(p1455.Position, u1353.Shake.Break, u1353.Shake.BreakRange, 0.35);
        end;

        local function land(p1478, p1479) -- Line: 6894
            -- upvalues: smoke (copy), shake (copy), u1353 (copy), crater (copy)
            p1478.landed = true;

            if p1478.trail then
                p1478.trail.trail.Enabled = false;
            end;

            smoke(CFrame.new(p1479), { CFrame.identity });
            shake(p1479, u1353.Shake.Break, u1353.Shake.BreakRange, 0.35);
            task.spawn(crater, p1479, u1353.Crater.Cube, math.floor(p1478.start * 10) % 1000000000);
        end;

        local function launch(u1480, u1481, u1482) -- Line: 6904
            -- upvalues: RunService (copy), u1353 (copy)
            local char = u1480.char;
            local os_clock_ret = os.clock();
            char:SetAttribute("Balloon", true);
            table.insert(u1480.cons, RunService.PreSimulation:Connect(function() -- Line: 6908
                -- upvalues: char (copy), u1480 (copy), u1481 (copy), os_clock_ret (copy), u1353 (ref), u1482 (copy)
                for _, v in ipairs({ "Torso", "Head" }) do
                    local v1483 = char:FindFirstChild(v);

                    if v1483 then
                        v1483.CanCollide = false;
                    end;
                end;

                if u1480.launched or (u1481.Anchored or u1481.ReceiveAge > 0 and os.clock() - os_clock_ret < u1353.Own) then
                    return;
                end;

                u1480.launched = true;

                for _, child in ipairs(u1481:GetChildren()) do
                    if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") then
                        child:Destroy();
                    end;
                end;

                local v1484 = u1481;
                v1484.CFrame = v1484.CFrame + Vector3.new(0, u1482.Lift, 0);
                u1481.AssemblyLinearVelocity = u1482.Vel;
                u1481.AssemblyAngularVelocity = u1482.Spin;
            end));
        end;

        local function freeze(p1485) -- Line: 6930
            -- upvalues: u1356 (copy), shatter (copy), makeTrail (copy), flash (copy), sound (copy), smoke (copy), plr (copy), frost (copy), race (copy), Shared (copy), u1353 (copy), launch (copy), RunService (copy), mapRay (copy), land (copy), moveTrail (copy)
            local Char = p1485.Char;
            local Cube = p1485.Cube;
            local u1486;

            if Char then
                u1486 = Char:FindFirstChild("HumanoidRootPart");
            else
                u1486 = Char;
            end;

            local v1487 = p1485.Start + p1485.Time - workspace:GetServerTimeNow();

            if not (u1486 and (Cube and (Cube.Parent and v1487 > 0))) then
                return;
            end;

            local v1488 = u1356[Char];

            if v1488 then
                shatter(v1488, v1488.cf, Vector3.new(0, 0, 0));
            end;

            local u1489 = os.clock() + v1487 + 1;
            local u1490 = {
                char = Char,
                start = p1485.Start,
                cube = Cube,
                cf = Cube.CFrame,
                size = Cube.Size,
                color = Cube.Color,
                cons = {},
                trail = makeTrail(Cube.Color)
            };
            u1356[Char] = u1490;

            if u1490.trail then
                u1490.trail.carrier.CFrame = Cube.CFrame;
                u1490.trail.carrier.Parent = workspace.Thrown;
            end;

            local u1491 = {};

            for _, descendant in ipairs(Char:GetDescendants()) do
                if descendant:IsA("Motor6D") and (descendant.Part0 and (descendant.Part1 and (descendant.Part0.Parent == Char and descendant.Part1.Parent == Char))) then
                    table.insert(u1491, descendant);
                end;
            end;

            flash(Cube);
            local v1492 = Cube.Position - Vector3.new(0, Cube.Size.Y / 2, 0);
            sound("IceShardVictim", v1492);
            smoke(CFrame.new(v1492), { CFrame.identity });

            if Char == plr.Character then
                u1490.thaw = frost();
                local v1493 = race("KartShared", "KartConfig");
                local v1494 = race("KartShared", "ScreenFlash");

                if v1493 and v1494 then
                    require(v1494).flash(require(v1493).IceFreezeFlash);
                end;

                Shared.repfire({
                    Effect = "Camshake",
                    Last = 0.3,
                    Intensity = u1353.Shake.Freeze
                });
                launch(u1490, u1486, p1485);
            end;

            table.insert(u1490.cons, RunService.Stepped:Connect(function() -- Line: 6964
                -- upvalues: u1491 (copy)
                for _, v in ipairs(u1491) do
                    v.Transform = CFrame.identity;
                end;
            end));
            local u1495 = false;
            table.insert(u1490.cons, RunService.RenderStepped:Connect(function() -- Line: 6970
                -- upvalues: u1489 (copy), Char (copy), u1486 (copy), Cube (copy), shatter (ref), u1490 (copy), mapRay (ref), u1353 (ref), u1495 (ref), land (ref), moveTrail (ref)
                if u1489 <= os.clock() or not (Char.Parent and (u1486.Parent and Cube.Parent)) then
                    return shatter(u1490, u1490.cf, Vector3.new(0, 0, 0));
                end;

                local CFrame2 = Cube.CFrame;
                local AssemblyLinearVelocity = u1486.AssemblyLinearVelocity;
                u1490.cf = CFrame2;

                if u1490.landed then
                    return;
                end;

                local v1496 = mapRay(CFrame2.Position, (Vector3.new(0, -u1490.size.Y / 2 - u1353.Touch, 0)));

                if u1495 and v1496 then
                    return land(u1490, v1496.Position);
                end;

                u1495 = u1495 or AssemblyLinearVelocity.Y < -u1353.Falling;

                if u1490.trail then
                    moveTrail(u1490.trail, CFrame2.Position, AssemblyLinearVelocity);
                end;
            end));
        end;

        local u1497 = {};

        local function soundOn(p1498, p1499, p1500) -- Line: 6991
            -- upvalues: race (copy), SoundService (copy)
            local v1501 = race("KartSounds", p1498);

            if not v1501 then
                return nil;
            end;

            local v1502 = v1501:Clone();
            v1502.SoundGroup = SoundService:FindFirstChild("Sounds");
            v1502.Looped = p1500 == true;
            v1502.Parent = p1499;
            v1502:Play();

            return v1502;
        end;

        local function grow(p1503) -- Line: 7004
            -- upvalues: Shared (copy), u1353 (copy), SoundService (copy), smoke (copy), flash (copy), plr (copy), shake (copy), RunService (copy)
            local Can = p1503.Can;
            local u1504;

            if Can then
                u1504 = Can:WaitForChild("HeldSnowball", 1);
            else
                u1504 = Can;
            end;

            local u1505;

            if u1504 then
                u1505 = u1504:WaitForChild("HeldWeld", 1);
            else
                u1505 = u1504;
            end;

            if not u1505 then
                return;
            end;

            Shared.repfire({
                Type = "splitcan",
                cframe = Can.CFrame
            });
            local Sound = Instance.new("Sound");
            Sound.SoundId = u1353.Ball.Split[1];
            Sound.Volume = u1353.Ball.Split[2];
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = u1504;
            Sound:Play();
            smoke(CFrame.new(Can.Position), { CFrame.identity });
            flash(u1504);
            local Grow = u1353.Grow;

            if plr.Character and Can:IsDescendantOf(plr.Character) then
                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = Grow.Shake
                });
            else
                shake(Can.Position, Grow.Near, Grow.Range);
            end;

            local Size = u1504.Size;
            local C0 = u1505.C0;
            local Position = C0.Position;
            local u1506 = Position.Magnitude > 0.01 and (Position.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local os_clock_ret = os.clock();
            local u1507 = nil;
            u1507 = RunService.RenderStepped:Connect(function() -- Line: 7031
                -- upvalues: os_clock_ret (copy), u1504 (copy), u1505 (copy), Grow (copy), u1507 (ref), Size (copy), C0 (copy), u1506 (copy), Position (copy)
                local v1508 = os.clock() - os_clock_ret;

                if u1504.Parent and (u1505.Parent and (not u1504:GetAttribute("Flying") and Grow.Duration > v1508)) then
                    local v1509, v1510, v1511, v1512;

                    if v1508 < Grow.Time then
                        v1509 = 1 - (1 - v1508 / Grow.Time) ^ 3;
                        v1510 = Grow.Start + (Grow.Peak - Grow.Start) * v1509;
                        v1511 = Grow.Hop * v1509;
                        v1512 = 0;
                    else
                        local v1513 = (v1508 - Grow.Time) / (Grow.Duration - Grow.Time);
                        v1510 = 1 + (Grow.Peak - 1) * (1 - v1513) ^ 3;
                        v1511 = v1513 < 0.35 and Grow.Hop * (1 - (v1513 / 0.35) ^ 2) or (v1513 < 0.7 and (Grow.Rebound * math.sin(3.141592653589793 * (v1513 - 0.35) / 0.35) or 0) or 0);
                        v1512 = Grow.Squash * math.exp(-((v1513 - 0.35) / 0.08) ^ 2) + Grow.SquashBack * math.exp(-((v1513 - 0.7) / 0.07) ^ 2);
                        v1509 = 1;
                    end;

                    u1504.Size = Size * v1510 * Vector3.new(1 + v1512 * 0.5, 1 - v1512, 1 + v1512 * 0.5);
                    u1505.C0 = CFrame.new(u1506 * (Position.Magnitude * v1509 + v1511)) * C0.Rotation;

                    return;
                end;

                u1507:Disconnect();
                u1504.Size = Size;

                if not u1504:GetAttribute("Flying") then
                    u1505.C0 = C0;
                end;
            end);
        end;

        local function flying(p1514) -- Line: 7059
            -- upvalues: RunService (copy), u1353 (copy)
            local Can = p1514.Can;
            local u1515;

            if Can then
                u1515 = Can:FindFirstChild("HeldSnowball");
            else
                u1515 = Can;
            end;

            local u1516;

            if u1515 then
                u1516 = u1515:FindFirstChild("HeldWeld");
            else
                u1516 = u1515;
            end;

            if not u1516 then
                return;
            end;

            u1515:SetAttribute("Flying", true);
            local Position = u1516.C0.Position;
            local Rotation = u1515.CFrame.Rotation;
            local Position2 = Can.Position;
            local u1517 = 0;
            local u1518 = nil;
            u1518 = RunService.RenderStepped:Connect(function(p1519) -- Line: 7071
                -- upvalues: Can (copy), u1516 (copy), u1518 (ref), Position2 (ref), u1517 (ref), u1353 (ref), u1515 (copy), Position (copy), Rotation (copy)
                if not (Can.Parent and u1516.Parent) then
                    return u1518:Disconnect();
                end;

                local v1520 = (Can.Position - Position2) * Vector3.new(1, 0, 1);
                Position2 = Can.Position;
                u1517 = u1517 + u1353.Ball.Spin * p1519;

                if v1520.Magnitude > 0.05 then
                    u1515:SetAttribute("Axle", (Vector3.new(0, 1, 0)):Cross(v1520.Unit));
                end;

                local Attribute = u1515:GetAttribute("Axle");

                if Attribute then
                    u1516.C0 = CFrame.new(Position) * Can.CFrame.Rotation:Inverse() * CFrame.fromAxisAngle(Attribute, u1517) * Rotation;
                end;
            end);
        end;

        local function snowTrail(p1521, p1522) -- Line: 7088
            -- upvalues: u1353 (copy), mapRay (copy), Random_new_ret (copy), ts (copy), Debris (copy)
            local Trail = u1353.Ball.Trail;
            local v1523 = mapRay(p1522.Position, (Vector3.new(0, -p1521.radius - 3, 0)));

            if not v1523 then
                return;
            end;

            local v1524, v1525;

            if Random_new_ret:NextInteger(1, Trail.Big) == 1 then
                local BigSize = Trail.BigSize;
                v1524 = Random_new_ret:NextNumber(BigSize[1], BigSize[2]);

                if not v1524 then
                    v1525 = Trail.Size;
                    v1524 = Random_new_ret:NextNumber(v1525[1], v1525[2]);
                end;
            else
                v1525 = Trail.Size;
                v1524 = Random_new_ret:NextNumber(v1525[1], v1525[2]);
            end;

            local v1526 = v1523.Position + p1521.axle * Random_new_ret:NextNumber(-p1521.radius, p1521.radius) * Trail.Side;
            local v1527 = CFrame.new(v1526) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
            local Part = Instance.new("Part");
            Part.Name = "SnowBit";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Snow;
            Part.Color = p1521.ball.Color;
            Part.Size = Vector3.new(1, 1, 1) * v1524;
            Part.CFrame = v1527 - Vector3.new(0, v1524 / 2, 0);
            Part.Parent = workspace.Thrown;
            local Rise = Trail.Rise;
            ts:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(Rise[1], Rise[2]), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                CFrame = v1527
            }):Play();
            local Life = Trail.Life;
            local v1528 = Random_new_ret:NextNumber(Life[1], Life[2]);
            ts:Create(Part, TweenInfo.new(Trail.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, v1528), {
                Size = Vector3.new(1, 1, 1) * v1524 * 0.1,
                CFrame = v1527 - Vector3.new(0, v1524 / 2, 0)
            }):Play();
            Debris:AddItem(Part, v1528 + Trail.Fade + 0.1);
        end;

        local function burstBall(p1529, p1530, p1531) -- Line: 7115
            -- upvalues: mapRay (copy), sound (copy), smoke (copy), shake (copy), u1353 (copy), race (copy), Debris (copy), flash (copy), u1354 (copy), Random_new_ret (copy), u1355 (ref), RunService (copy), stepBits (copy)
            local v1532 = mapRay(p1529.Position, (Vector3.new(0, -p1530 - 20, 0)));
            local v1533 = v1532 and v1532.Position or p1529.Position - Vector3.new(0, p1530, 0);
            sound("SnowBoulderEnd", p1529.Position);
            smoke(CFrame.new(v1533), { CFrame.identity, CFrame.new(p1530 * 0.6, 0, 0), CFrame.new(-p1530 * 0.6, 0, 0) });
            shake(p1529.Position, u1353.Ball.Burst, u1353.Ball.BurstRange, 0.4);
            local v1534 = race("SnowAssets", "SnowBoulderParts");

            if v1534 then
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1529.Position).Magnitude <= u1353.Far then
                    local Chunk = u1353.Ball.Chunk;
                    local v1535 = race("SnowAssets", "ChunkTrail");
                    local v1536 = p1531 * Vector3.new(1, 0, 1);
                    local v1537 = v1536.Magnitude > 0.1 and (v1536.Unit or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
                    local v1538 = v1534:Clone();
                    v1538:PivotTo(p1529);

                    for _, descendant in ipairs(v1538:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Name = "SnowChunk";
                            descendant.Anchored = true;
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;

                            if v1535 then
                                local Attachment = Instance.new("Attachment", descendant);
                                local Attachment2 = Instance.new("Attachment", descendant);
                                local v1539 = v1535:GetAttribute("Width") or 4;
                                Attachment.Position = Vector3.new(0, v1539 / 2, 0);
                                Attachment2.Position = Vector3.new(0, -v1539 / 2, 0);
                                local v1540 = v1535:Clone();
                                v1540.Attachment0 = Attachment;
                                v1540.Attachment1 = Attachment2;
                                v1540.Parent = descendant;
                            end;

                            local v1541 = (descendant.Position - p1529.Position) * Vector3.new(1, 0.3, 1);
                            local v1542;

                            if v1541.Magnitude > 0.01 then
                                v1542 = v1541.Unit or v1537;
                            else
                                v1542 = v1537;
                            end;

                            descendant.Parent = workspace.Thrown;
                            Debris:AddItem(descendant, 8);
                            flash(descendant);
                            local v1543 = {
                                round = true,
                                part = descendant,
                                axis = Random_new_ret:NextUnitVector(),
                                spin = Random_new_ret:NextNumber(2, 6),
                                gravity = Chunk.Gravity,
                                floor = v1533.Y + math.min(descendant.Size.X, descendant.Size.Y, descendant.Size.Z) * 0.4
                            };
                            local v1544 = v1536 * Chunk.Carry + v1537 * Chunk.Forward + v1542 * Chunk.Out * Random_new_ret:NextNumber(0.8, 1.2);
                            local v1545 = Chunk.Up * Random_new_ret:NextNumber(0.8, 1.2);
                            v1543.vel = v1544 + Vector3.new(0, v1545, 0);
                            table.insert(u1354, v1543);
                        end;
                    end;

                    v1538:Destroy();

                    if not u1355 then
                        u1355 = RunService.Heartbeat:Connect(stepBits);
                    end;
                end;
            end;
        end;

        local function pathNow(p1546, p1547) -- Line: 7166
            -- upvalues: u1353 (copy)
            local path = p1546.path;

            while path[2] and path[2].t <= p1547 do
                table.remove(path, 1);
            end;

            local v1548 = path[1];
            local v1549 = path[2];

            if not v1549 then
                if p1546.stopT then
                    return v1548.cf;
                end;

                return v1548.cf + p1546.vel * math.clamp(p1547 - v1548.t, 0, u1353.Ball.Reach);
            end;

            local cf = v1548.cf;
            local cf2 = v1549.cf;
            local v1550 = (p1547 - v1548.t) / math.max(v1549.t - v1548.t, 0.001);

            return cf:Lerp(cf2, (math.clamp(v1550, 0, 1)));
        end;

        local function roll(u1551) -- Line: 7181
            -- upvalues: u1353 (copy), u1497 (copy), race (copy), SoundService (copy), ts (copy), RunService (copy), burstBall (copy), pathNow (copy), plr (copy), snowTrail (copy)
            local Ball = u1551.Ball;

            if typeof(Ball) ~= "Instance" then
                return;
            end;

            local Ball2 = u1353.Ball;
            local u1552 = {
                axle = Vector3.new(1, 0, 0),
                shift = Vector3.new(0, 0, 0),
                acc = 0,
                shook = 0,
                ball = Ball,
                radius = Ball.Size.X / 2,
                path = {
                    {
                        t = u1551.T,
                        cf = u1551.Start
                    }
                },
                vel = u1551.Vel,
                clock = u1551.T - os.clock(),
                born = os.clock(),
                heard = os.clock(),
                stuck = {}
            };
            u1497[u1551.Id] = u1552;
            local Held = u1551.Held;

            if typeof(Held) == "Instance" then
                local v1553 = Held.Position - u1551.Start.Position;
                u1552.shift = v1553.Magnitude < Ball2.BlendMax and v1553 or Vector3.new(0, 0, 0);
                Held.LocalTransparencyModifier = 1;
            end;

            function u1552.landed() -- Line: 7195
                -- upvalues: u1552 (copy), Ball (copy), race (ref), SoundService (ref), ts (ref), Ball2 (copy)
                u1552.landed = nil;
                local v1554 = Ball;
                local v1555 = race("KartSounds", "SnowBoulderStart");

                if v1555 then
                    local v1556 = v1555:Clone();
                    v1556.SoundGroup = SoundService:FindFirstChild("Sounds");
                    v1556.Looped = false;
                    v1556.Parent = v1554;
                    v1556:Play();
                end;

                local v1557 = Ball;
                local v1558 = race("KartSounds", "SnowBoulderRolling");
                local v1559;

                if v1558 then
                    v1559 = v1558:Clone();
                    v1559.SoundGroup = SoundService:FindFirstChild("Sounds");
                    v1559.Looped = true;
                    v1559.Parent = v1557;
                    v1559:Play();
                else
                    v1559 = nil;
                end;

                if v1559 then
                    local Volume = v1559.Volume;
                    v1559.Volume = 0;
                    ts:Create(v1559, TweenInfo.new(Ball2.FadeIn), {
                        Volume = Volume
                    }):Play();
                end;
            end;

            local u1560 = u1551.Start.Position + u1552.shift;
            local u1561 = nil;
            u1561 = RunService.RenderStepped:Connect(function(p1562) -- Line: 7207
                -- upvalues: u1552 (copy), Ball2 (copy), Ball (copy), u1561 (ref), u1497 (ref), u1551 (copy), u1560 (ref), burstBall (ref), pathNow (ref), plr (ref), u1353 (ref), snowTrail (ref)
                local os_clock_ret = os.clock();
                local v1563 = os_clock_ret + u1552.clock - math.min((os_clock_ret - u1552.born) * Ball2.LagIn, Ball2.Lag);

                if os_clock_ret - u1552.heard > Ball2.Lost or not (Ball.Parent and (not u1552.stopT or u1552.stopT > v1563)) then
                    u1561:Disconnect();
                    u1497[u1551.Id] = nil;
                    local v1564 = u1552.stopT and u1552.path[#u1552.path].cf or CFrame.new(u1560);
                    Ball:Destroy();
                    burstBall(v1564, u1552.radius, u1552.vel);

                    return;
                end;

                local v1565 = u1552;
                v1565.shift = v1565.shift * math.exp(-Ball2.Blend * p1562);
                local v1566 = pathNow(u1552, v1563) + u1552.shift;
                Ball.CFrame = v1566;
                local v1567 = (v1566.Position - u1560) * Vector3.new(1, 0, 1);
                u1560 = v1566.Position;

                if v1567.Magnitude > 0.05 then
                    u1552.axle = (Vector3.new(0, 1, 0)):Cross(v1567.Unit);
                end;

                for _, v in ipairs(u1552.stuck) do
                    if v.root.Parent and v.root.Anchored then
                        v.root.CFrame = v1566 * v.rel;
                    end;
                end;

                local acc = u1552.acc;
                local v1568 = p1562 * Ball2.Trail.Rate;
                local v1569 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;
                u1552.acc = math.min(acc + v1568 * v1569, 3);

                while u1552.acc >= 1 do
                    local v1570 = u1552;
                    v1570.acc = v1570.acc - 1;
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - v1566.Position).Magnitude < u1353.Far then
                        snowTrail(u1552, v1566);
                    end;
                end;

                u1552.shook = math.min(u1552.shook + p1562, 0.1);

                while u1552.shook >= 0.016666666666666666 do
                    local v1571 = u1552;
                    v1571.shook = v1571.shook - 0.016666666666666666;
                    local v1572 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");
                    local v1573 = v1572 and (Ball2.Shake * (1 - (v1572.Position - v1566.Position).Magnitude / Ball2.ShakeRange) or 0) or 0;

                    if v1573 > 0 and shared.addshake then
                        shared.addshake(v1573);
                    end;
                end;
            end);
        end;

        local function pathPoint(p1574) -- Line: 7251
            -- upvalues: u1497 (copy), plr (copy), Shared (copy), u1353 (copy)
            local v1575 = u1497[p1574.Id];

            if not v1575 then
                return;
            end;

            local v1576 = v1575.path[#v1575.path];

            if p1574.T > v1576.t then
                if p1574.Kind == "Path" then
                    v1575.vel = (p1574.CF.Position - v1576.cf.Position) * Vector3.new(1, 0, 1) / math.max(p1574.T - v1576.t, 0.001);
                end;

                table.insert(v1575.path, {
                    t = p1574.T,
                    cf = p1574.CF
                });
            end;

            v1575.heard = os.clock();
            v1575.clock = v1575.clock + (p1574.T - os.clock() - v1575.clock) * 0.1;

            if p1574.Kind == "Stop" then
                v1575.stopT = p1574.T;
                v1575.vel = p1574.Vel;

                for _, v in ipairs(v1575.stuck) do
                    if v.char == plr.Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = u1353.Ball.Burst
                        });
                    end;
                end;
            end;
        end;

        local function caught(u1577) -- Line: 7276
            -- upvalues: u1497 (copy), plr (copy), Shared (copy), u1353 (copy), RunService (copy), pathNow (copy)
            local u1578 = u1497[u1577.Id];
            local u1579 = u1577.Char and u1577.Char:FindFirstChild("HumanoidRootPart");

            if not (u1578 and u1579) then
                return;
            end;

            table.insert(u1578.stuck, {
                char = u1577.Char,
                root = u1579,
                rel = u1577.Rel
            });

            if u1577.Char == plr.Character then
                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = u1353.Ball.Caught
                });
                local u1580 = "SnowCaught" .. tostring(u1577.Id);
                local Position = u1579.Position;
                local os_clock_ret = os.clock();
                RunService:BindToRenderStep(u1580, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 7287
                    -- upvalues: u1497 (ref), u1577 (copy), u1578 (copy), u1579 (copy), RunService (ref), u1580 (copy), u1353 (ref), pathNow (ref), os_clock_ret (copy), Position (copy)
                    if u1497[u1577.Id] == u1578 and u1579.Parent then
                        if u1579.Anchored then
                            local os_clock_ret2 = os.clock();
                            local v1581 = pathNow(u1578, os_clock_ret2 + u1578.clock - math.min((os_clock_ret2 - u1578.born) * u1353.Ball.LagIn, u1353.Ball.Lag)).Position + u1578.shift;
                            local math_min_ret = math.min((os_clock_ret2 - os_clock_ret) / 0.25, 1);
                            u1579.CFrame = CFrame.new(Position:Lerp(v1581, math_min_ret * math_min_ret * (3 - math_min_ret * 2)));
                        end;

                        return;
                    end;

                    RunService:UnbindFromRenderStep(u1580);
                end);
            end;
        end;

        local u1582 = {};

        local function angleTo(p1583, p1584) -- Line: 7306
            return (p1584 - p1583 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
        end;

        local function yawOf(p1585) -- Line: 7310
            return math.atan2(-p1585.X, -p1585.Z);
        end;

        local function copyPart(p1586) -- Line: 7314
            local Archivable = p1586.Archivable;
            p1586.Archivable = true;
            local v1587 = p1586:Clone();
            p1586.Archivable = Archivable;

            if not v1587 then
                return nil;
            end;

            for _, descendant in ipairs(v1587:GetDescendants()) do
                if descendant:IsA("JointInstance") or (descendant:IsA("WeldConstraint") or (descendant:IsA("Constraint") or (descendant:IsA("BaseScript") or (descendant:IsA("Accessory") or descendant:IsA("Sound"))))) then
                    descendant:Destroy();
                end;
            end;

            v1587.Anchored = false;
            v1587.CanCollide = false;
            v1587.CanQuery = false;
            v1587.CanTouch = false;
            v1587.Massless = true;
            v1587.LocalTransparencyModifier = 0;

            return v1587;
        end;

        local function glue(p1588, p1589) -- Line: 7336
            local Weld = Instance.new("Weld");
            Weld.Part0 = p1588;
            Weld.Part1 = p1589;
            Weld.C0 = p1588.CFrame:ToObjectSpace(p1589.CFrame);
            Weld.Parent = p1589;
        end;

        local function headwear(p1590, p1591, p1592) -- Line: 7344
            -- upvalues: copyPart (copy)
            local FakeHead = p1590:FindFirstChild("FakeHead");

            for _, descendant in ipairs(p1590:GetDescendants()) do
                local v1593 = descendant:IsA("Accessory") and descendant:FindFirstChild("Handle");

                if v1593 and v1593:IsA("BasePart") then
                    local v1594 = false;

                    for _, descendant2 in ipairs(descendant:GetDescendants()) do
                        if (descendant2:IsA("JointInstance") or descendant2:IsA("WeldConstraint")) and (descendant2.Part0 == v1593 or descendant2.Part1 == v1593) then
                            local v1595 = descendant2.Part0 == v1593 and descendant2.Part1 or descendant2.Part0;

                            if not v1594 then
                                if v1595 == p1591 then
                                    v1594 = true;
                                elseif FakeHead == nil then
                                    v1594 = false;
                                else
                                    v1594 = v1595 == FakeHead;
                                end;
                            end;
                        end;
                    end;

                    if v1594 then
                        v1594 = copyPart(v1593);
                    end;

                    if v1594 then
                        v1594.CFrame = p1592.CFrame * p1591.CFrame:ToObjectSpace(v1593.CFrame);
                        v1594.Parent = p1592;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = p1592;
                        Weld.Part1 = v1594;
                        Weld.C0 = p1592.CFrame:ToObjectSpace(v1594.CFrame);
                        Weld.Parent = v1594;
                    end;
                end;
            end;
        end;

        local function pokeOut(p1596, p1597) -- Line: 7366
            -- upvalues: u1353 (copy), copyPart (copy), headwear (copy)
            local v1598 = p1597.Size.X / 2 * 0.95;
            local Model = Instance.new("Model");
            Model.Name = "SnowPieces";
            local Humanoid = Instance.new("Humanoid");
            Humanoid.RigType = Enum.HumanoidRigType.R6;
            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            Humanoid.RequiresNeck = false;
            Humanoid.BreakJointsOnDeath = false;
            Humanoid.EvaluateStateMachine = false;
            Humanoid.Parent = Model;

            for _, child in ipairs(p1596:GetChildren()) do
                if child:IsA("Clothing") or child:IsA("BodyColors") then
                    local Archivable = child.Archivable;
                    child.Archivable = true;
                    local v1599 = child:Clone();
                    child.Archivable = Archivable;

                    if v1599 then
                        v1599.Parent = Model;
                    end;
                end;
            end;

            for _, v in ipairs(u1353.Ride.Pieces) do
                local v1600 = p1596:FindFirstChild(v.Name);
                local v1601 = v1600 and v1600:IsA("BasePart") and copyPart(v1600);

                if v1601 then
                    local Unit = v.Dir.Unit;
                    local v1602 = Unit * (v1598 + (v.Face and v1601.Size.Z or v1601.Size.Y) / 2 * (2 * v.Poke - 1));
                    local CFrame_lookAt_ret = CFrame.lookAt(v1602, v1602 + Unit);

                    if not v.Face then
                        CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.Angles(1.5707963267948966, 0, 0);
                    end;

                    v1601.CFrame = p1597.CFrame * CFrame_lookAt_ret;
                    v1601.Parent = Model;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = p1597;
                    Weld.Part1 = v1601;
                    Weld.C0 = p1597.CFrame:ToObjectSpace(v1601.CFrame);
                    Weld.Parent = v1601;

                    if v.Face then
                        headwear(p1596, v1600, v1601);
                    end;
                end;
            end;

            Model.Parent = p1597;
        end;

        local function conceal(p1603) -- Line: 7411
            -- upvalues: RunService (copy)
            local u1604 = {};
            local u1605 = {};

            local function take(p1606) -- Line: 7413
                -- upvalues: u1604 (copy), u1605 (copy)
                if not (p1606:IsA("BasePart") or p1606:IsA("Decal")) then
                    if (p1606:IsA("ParticleEmitter") or (p1606:IsA("Beam") or (p1606:IsA("Trail") or (p1606:IsA("Light") or p1606:IsA("Highlight"))))) and p1606.Enabled then
                        u1605[p1606] = true;
                        p1606.Enabled = false;
                    end;

                    return;
                end;

                u1604[p1606] = p1606.LocalTransparencyModifier;
                p1606.LocalTransparencyModifier = 1;
            end;

            for _, descendant in ipairs(p1603:GetDescendants()) do
                take(descendant);
            end;

            local u1607 = p1603.DescendantAdded:Connect(take);
            local u1608 = RunService.PreRender:Connect(function() -- Line: 7426
                -- upvalues: u1604 (copy), u1605 (copy)
                for i in pairs(u1604) do
                    if i.LocalTransparencyModifier ~= 1 then
                        i.LocalTransparencyModifier = 1;
                    end;
                end;

                for i in pairs(u1605) do
                    if i.Enabled then
                        i.Enabled = false;
                    end;
                end;
            end);

            return function() -- Line: 7438
                -- upvalues: u1607 (copy), u1608 (copy), u1604 (copy), u1605 (copy)
                u1607:Disconnect();
                u1608:Disconnect();

                for i, v in pairs(u1604) do
                    i.LocalTransparencyModifier = v;
                end;

                for i in pairs(u1605) do
                    i.Enabled = true;
                end;
            end;
        end;

        local u1609 = nil;

        local function steering() -- Line: 7451
            -- upvalues: u1609 (ref), plr (copy)
            if not u1609 then
                local PlayerScripts = plr:FindFirstChild("PlayerScripts");

                if PlayerScripts then
                    PlayerScripts = PlayerScripts:FindFirstChild("PlayerModule");
                end;

                if PlayerScripts then
                    pcall(function() -- Line: 7456
                        -- upvalues: u1609 (ref), PlayerScripts (copy)
                        u1609 = require(PlayerScripts):GetControls();
                    end);
                end;
            end;

            local v1610 = 0;

            if u1609 then
                local success, result = pcall(u1609.GetMoveVector, u1609);

                if success and typeof(result) == "Vector3" then
                    v1610 = result.X;
                end;
            end;

            local UserInputService = game:GetService("UserInputService");

            if math.abs(v1610) < 0.05 and not UserInputService:GetFocusedTextBox() then
                local Enum_KeyCode = Enum.KeyCode;
                v1610 = ((UserInputService:IsKeyDown(Enum_KeyCode.D) or UserInputService:IsKeyDown(Enum_KeyCode.Right)) and 1 or 0) - ((UserInputService:IsKeyDown(Enum_KeyCode.A) or UserInputService:IsKeyDown(Enum_KeyCode.Left)) and 1 or 0);
            end;

            return math.clamp(v1610, -1, 1);
        end;

        local function approach(p1611, p1612, p1613) -- Line: 7476
            return p1611 + math.clamp(p1612 - p1611, -p1613, p1613);
        end;

        local function chase(u1614) -- Line: 7480
            -- upvalues: u1353 (copy), plr (copy), ts (copy), RunService (copy), mapRay (copy)
            local Cam = u1353.Ride.Cam;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local u1615 = "TrashcanSnow" .. u1614.id;
            local os_clock_ret = os.clock();
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local LookVector = CFrame2.LookVector;
            local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
            local u1616 = 0;
            local math_clamp_ret = math.clamp(CFrame2.LookVector.Y, -1, 1);
            local math_asin_ret = math.asin(math_clamp_ret);
            local u1617 = 0;
            local math_rad_ret = math.rad(Cam.Pitch);
            local Rotation = CFrame2.Rotation;
            local u1618 = u1614.root.Position.Y + u1614.lift;
            local u1619 = plr:GetAttribute("S_FOV") or 70;
            local u1620 = nil;
            ts:Create(workspace_CurrentCamera, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                FieldOfView = u1619 + Cam.Fov
            }):Play();
            RunService:BindToRenderStep(u1615 .. "Pre", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 7494
                -- upvalues: workspace_CurrentCamera (copy), Rotation (ref)
                workspace_CurrentCamera.CFrame = Rotation + workspace_CurrentCamera.CFrame.Position;
            end);

            local function stop() -- Line: 7497
                -- upvalues: RunService (ref), u1615 (copy)
                RunService:UnbindFromRenderStep(u1615 .. "Pre");
                RunService:UnbindFromRenderStep(u1615);
            end;

            RunService:BindToRenderStep(u1615, Enum.RenderPriority.Camera.Value + 2, function(p1621) -- Line: 7501
                -- upvalues: u1614 (copy), u1620 (ref), ts (ref), workspace_CurrentCamera (copy), u1619 (copy), Cam (copy), Rotation (ref), stop (copy), u1616 (ref), math_asin_ret (ref), u1617 (ref), math_rad_ret (copy), math_atan2_ret (ref), u1618 (ref), mapRay (ref), os_clock_ret (copy), CFrame2 (copy)
                local os_clock_ret2 = os.clock();

                if u1614.ended and not u1620 then
                    u1620 = os_clock_ret2;
                    ts:Create(workspace_CurrentCamera, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        FieldOfView = u1619
                    }):Play();
                end;

                local v1622 = u1620 and (math.clamp((os_clock_ret2 - u1620) / Cam.BlendOut, 0, 1) or 0) or 0;

                if v1622 >= 1 or (not u1614.root.Parent or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable) then
                    workspace_CurrentCamera.CFrame = Rotation + workspace_CurrentCamera.CFrame.Position;

                    return stop();
                end;

                local CFrame3 = workspace_CurrentCamera.CFrame;
                local LookVector2 = Rotation.LookVector;
                local LookVector3 = CFrame3.LookVector;
                local math_atan2_ret2 = math.atan2(-LookVector2.X, -LookVector2.Z);
                local v1623 = (math.atan2(-LookVector3.X, -LookVector3.Z) - math_atan2_ret2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
                local math_clamp_ret2 = math.clamp(LookVector3.Y, -1, 1);
                local math_asin_ret2 = math.asin(math_clamp_ret2);
                local math_clamp_ret3 = math.clamp(LookVector2.Y, -1, 1);
                local v1624 = math_asin_ret2 - math.asin(math_clamp_ret3);

                if math.abs(v1623) + math.abs(v1624) > 0.001 then
                    u1616 = u1616 + v1623;
                    math_asin_ret = math_asin_ret + v1624;
                    u1617 = os_clock_ret2;
                elseif os_clock_ret2 - u1617 > Cam.Wait and not u1620 then
                    local v1625 = 1 - math.exp(-Cam.Return * p1621);
                    u1616 = u1616 - ((u1616 - 0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v1625;
                    math_asin_ret = math_asin_ret + (math_rad_ret - math_asin_ret) * v1625;
                end;

                if not u1620 then
                    math_atan2_ret = math_atan2_ret + ((u1614.yaw - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (1 - math.exp(-Cam.Swing * p1621));
                end;

                local math_rad_ret2 = math.rad(Cam.Low);
                local math_rad_ret3 = math.rad(Cam.High);
                math_asin_ret = math.clamp(math_asin_ret, math_rad_ret2, math_rad_ret3);
                Rotation = CFrame.Angles(0, math_atan2_ret + u1616, 0) * CFrame.Angles(math_asin_ret, 0, 0);
                local Position = u1614.root.Position;
                u1618 = u1618 + (Position.Y + u1614.lift - u1618) * (1 - math.exp(-Cam.Follow * p1621));
                local Vector3_new_ret = Vector3.new(Position.X, u1618 + Cam.Height, Position.Z);
                local v1626 = Rotation * Vector3.new(0, 0, Cam.Distance);
                local v1627 = mapRay(Vector3.new(Position.X, u1618, Position.Z), (Vector3.new(0, Cam.Height + 1, 0)));

                if v1627 then
                    Vector3_new_ret = Vector3.new(Position.X, v1627.Position.Y - 1, Position.Z);
                end;

                local v1628 = mapRay(Vector3_new_ret, v1626 + v1626.Unit);

                if v1628 then
                    v1626 = v1626.Unit * math.max((v1628.Position - Vector3_new_ret).Magnitude - 1, 2);
                end;

                local v1629 = 1 - (1 - math.clamp((os_clock_ret2 - os_clock_ret) / Cam.BlendIn, 0, 1)) ^ 2;
                local v1630 = Rotation + CFrame2.Position:Lerp((Rotation + Vector3_new_ret + v1626).Position, v1629);

                if u1620 then
                    v1630 = Rotation + v1630.Position:Lerp(CFrame3.Position, v1622 * v1622 * (3 - 2 * v1622));
                end;

                local v1631 = shared.shakes or { 0, 0, 0 };
                workspace_CurrentCamera.CFrame = v1630 * CFrame.Angles(math.rad(v1631[1] * 0.35), math.rad(v1631[2] * 0.35), (math.rad(v1631[3] * 0.35)));
                workspace_CurrentCamera.Focus = CFrame.new(Vector3_new_ret);
            end);
        end;

        local function driver(u1632) -- Line: 7556
            -- upvalues: u1353 (copy), mapRay (copy), chase (copy), RunService (copy), Shared (copy), steering (copy)
            local Ride = u1353.Ride;
            local root = u1632.root;
            local shell = u1632.shell;
            local LookVector = workspace.CurrentCamera.CFrame.LookVector;
            u1632.yaw = math.atan2(-LookVector.X, -LookVector.Z);
            local v1633 = mapRay(root.Position + Vector3.new(0, 2, 0), (Vector3.new(0, -Ride.Stand - 2, 0)));
            local Position = root.Position;

            if v1633 then
                local X = Position.X;
                local math_max_ret = math.max(Position.Y, v1633.Position.Y + Ride.Stand);
                Position = Vector3.new(X, math_max_ret, Position.Z);
            end;

            root.CFrame = CFrame.new(Position) * CFrame.Angles(0, u1632.yaw, 0);
            root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            root.AssemblyLinearVelocity = root.CFrame.LookVector * Ride.StartSpeed + Vector3.new(0, Ride.Kick, 0);
            shell.CanCollide = true;
            u1632.char:SetAttribute("Balloon", true);
            local u1634 = {};
            local u1635 = 0;
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace };
            local u1636 = 0;
            local u1637 = true;
            chase(u1632);
            table.insert(u1632.cons, RunService.PreSimulation:Connect(function(p1638) -- Line: 7576
                -- upvalues: u1632 (copy), root (copy), u1635 (ref), shell (copy), Ride (copy), OverlapParams_new_ret (copy), u1634 (copy), mapRay (ref), u1637 (ref), Shared (ref), u1353 (ref), u1636 (ref), steering (ref)
                if u1632.ended or (not root.Parent or root.Anchored) then
                    return;
                end;

                for _, v in ipairs({ "Torso", "Head" }) do
                    local v1639 = u1632.char:FindFirstChild(v);

                    if v1639 then
                        v1639.CanCollide = false;
                    end;
                end;

                u1635 = u1635 - p1638;

                if u1635 <= 0 then
                    u1635 = 0.05;

                    for _, v in ipairs(workspace:GetPartBoundsInRadius(shell.Position, u1632.radius + Ride.Clear, OverlapParams_new_ret)) do
                        local Parent = v.Parent;

                        if v.CanCollide and not u1634[v] and (Parent and (Parent.Name == "Bench" or Parent.Name == "Trashcan") or (v:GetAttribute("IsTree") ~= nil or v.Name == "TreeRoot")) then
                            u1634[v] = true;
                            local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
                            NoCollisionConstraint.Part0 = shell;
                            NoCollisionConstraint.Part1 = v;
                            NoCollisionConstraint.Parent = shell;
                        end;
                    end;
                end;

                local v1640 = mapRay(shell.Position, (Vector3.new(0, -u1632.radius - Ride.Feel, 0))) ~= nil;

                if v1640 and (u1637 and os.clock() - u1632.born > 0.2) then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = u1353.Ball.Land
                    });
                end;

                u1637 = not v1640;
                u1632.grounded = v1640;
                local v1641 = u1636;
                local v1642 = steering();
                local v1643 = Ride.Steer * p1638;
                u1636 = v1641 + math.clamp(v1642 - v1641, -v1643, v1643);
                local v1644 = u1632;
                v1644.yaw = v1644.yaw - math.rad(Ride.Turn) * u1636 * (v1640 and 1 or Ride.AirTurn) * p1638;
                local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
                local CFrame_Angles_ret = CFrame.Angles(0, u1632.yaw, 0);

                if v1640 then
                    local v1645 = AssemblyLinearVelocity:Dot(CFrame_Angles_ret.LookVector);
                    local v1646 = AssemblyLinearVelocity:Dot(CFrame_Angles_ret.RightVector);
                    local v1647 = os.clock() - u1632.born < Ride.StartTime and Ride.StartSpeed or Ride.Speed;
                    local v1648 = (v1647 < v1645 and Ride.Coast or Ride.Accel) * p1638;
                    local v1649 = v1645 + math.clamp(v1647 - v1645, -v1648, v1648);
                    local v1650 = v1646 * math.exp(-Ride.Grip * p1638);
                    AssemblyLinearVelocity = CFrame_Angles_ret.LookVector * v1649 + CFrame_Angles_ret.RightVector * v1650 + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
                end;

                root.CFrame = CFrame_Angles_ret + root.Position;
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                root.AssemblyLinearVelocity = AssemblyLinearVelocity;
            end));
        end;

        local function endRide(p1651, p1652) -- Line: 7623
            -- upvalues: u1582 (copy), race (copy), Shared (copy), u1353 (copy), burstBall (copy), flash (copy)
            if p1651.ended then
                return;
            end;

            p1651.ended = true;
            u1582[p1651.id] = nil;

            for _, v in ipairs(p1651.cons) do
                v:Disconnect();
            end;

            p1651.show();

            if p1651.mine then
                p1651.char:SetAttribute("Balloon", nil);
                local v1653 = race("KartShared", "KartConfig");
                local v1654 = race("KartShared", "ScreenFlash");

                if v1653 and v1654 then
                    require(v1654).flash(require(v1653).BoulderFlash);
                end;

                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = u1353.Ball.Burst
                });

                if p1652 and (p1651.root.Parent and not p1651.root.Anchored) then
                    p1651.root.AssemblyLinearVelocity = CFrame.Angles(0, p1651.yaw, 0).LookVector * p1652.Z + Vector3.new(0, p1652.Y, 0);
                end;
            end;

            if p1651.ball.Parent then
                p1651.ball:Destroy();
            end;

            burstBall(p1651.cf, p1651.radius, p1651.vel);
            flash(p1651.char);
        end;

        local function rideBall(u1655) -- Line: 7648
            -- upvalues: u1353 (copy), plr (copy), u1582 (copy), pokeOut (copy), conceal (copy), flash (copy), race (copy), SoundService (copy), smoke (copy), ts (copy), Shared (copy), driver (copy), RunService (copy), endRide (copy), mapRay (copy), snowTrail (copy)
            local Char = u1655.Char;
            local Ball = u1655.Ball;
            local u1656;

            if Char then
                u1656 = Char:FindFirstChild("HumanoidRootPart");
            else
                u1656 = Char;
            end;

            local u1657;

            if Ball then
                u1657 = Ball:WaitForChild("SnowMotor", 1);
            else
                u1657 = Ball;
            end;

            local v1658;

            if Ball then
                v1658 = Ball:WaitForChild("SnowShell", 1);
            else
                v1658 = Ball;
            end;

            if not (u1656 and (u1657 and v1658)) then
                return;
            end;

            local Ride = u1353.Ride;
            local u1659 = {
                vel = Vector3.new(0, 0, 0),
                axle = Vector3.new(1, 0, 0),
                acc = 0,
                shook = 0,
                yaw = 0,
                id = u1655.Id,
                char = Char,
                root = u1656,
                ball = Ball,
                shell = v1658,
                lift = u1655.Lift,
                radius = Ball.Size.X / 2,
                mine = Char == plr.Character,
                cons = {},
                born = os.clock(),
                cf = Ball.CFrame
            };
            u1582[u1659.id] = u1659;
            Ball.CollisionGroup = v1658.CollisionGroup;
            pcall(pokeOut, Char, Ball);
            u1659.show = conceal(Char);
            flash(Ball);
            local v1660 = race("KartSounds", "SnowBoulderStart");

            if v1660 then
                local v1661 = v1660:Clone();
                v1661.SoundGroup = SoundService:FindFirstChild("Sounds");
                v1661.Looped = false;
                v1661.Parent = Ball;
                v1661:Play();
            end;

            smoke(CFrame.new(u1656.Position - Vector3.new(0, Ride.Stand, 0)), { CFrame.identity });
            local v1662 = race("KartSounds", "SnowBoulderRolling");
            local v1663;

            if v1662 then
                v1663 = v1662:Clone();
                v1663.SoundGroup = SoundService:FindFirstChild("Sounds");
                v1663.Looped = true;
                v1663.Parent = Ball;
                v1663:Play();
            else
                v1663 = nil;
            end;

            if v1663 then
                local Volume = v1663.Volume;
                v1663.Volume = 0;
                ts:Create(v1663, TweenInfo.new(u1353.Ball.FadeIn), {
                    Volume = Volume
                }):Play();
            end;

            if u1659.mine then
                local v1664 = race("KartShared", "KartConfig");
                local v1665 = race("KartShared", "ScreenFlash");

                if v1664 and v1665 then
                    require(v1665).flash(require(v1664).BoulderFlash);
                end;

                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = Ride.Caught
                });
                driver(u1659);
            end;

            local Position = u1656.Position;
            local u1666 = 0;
            local AirSpin = Ride.AirSpin;
            table.insert(u1659.cons, RunService.PreRender:Connect(function(p1667) -- Line: 7677
                -- upvalues: Ball (copy), u1656 (copy), Char (copy), u1659 (copy), u1655 (copy), endRide (ref), Position (ref), mapRay (ref), Ride (copy), AirSpin (ref), u1666 (ref), u1657 (copy), u1353 (ref), plr (ref), snowTrail (ref)
                if not (Ball.Parent and (u1656.Parent and (Char.Parent and os.clock() - u1659.born <= u1655.Time + 2))) then
                    return endRide(u1659);
                end;

                local v1668 = (u1656.Position - Position) * Vector3.new(1, 0, 1);
                Position = u1656.Position;

                if v1668.Magnitude < 20 then
                    u1659.vel = u1659.vel:Lerp(v1668 / math.max(p1667, 0.001), 1 - math.exp(-12 * p1667));
                end;

                if v1668.Magnitude > 0.05 then
                    u1659.axle = (Vector3.new(0, 1, 0)):Cross(v1668.Unit);
                end;

                local v1669 = mapRay(u1656.Position + Vector3.new(0, u1659.lift, 0), (Vector3.new(0, -u1659.radius - Ride.Feel, 0))) ~= nil;
                AirSpin = AirSpin + ((v1669 and 1 or Ride.AirSpin) - AirSpin) * (1 - math.exp(-Ride.SpinUp * p1667));
                u1666 = (u1666 - v1668:Dot(u1656.CFrame.LookVector) / u1659.radius * AirSpin) % 6.283185307179586;
                u1657.C0 = CFrame.new(0, u1659.lift, 0) * CFrame.Angles(u1666, 0, 0);
                u1659.cf = u1656.CFrame * u1657.C0;

                if v1669 then
                    local acc = u1659.acc;
                    local v1670 = p1667 * u1353.Ball.Trail.Rate;
                    local v1671 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;
                    u1659.acc = math.min(acc + v1670 * v1671, 3);

                    while u1659.acc >= 1 do
                        local v1672 = u1659;
                        v1672.acc = v1672.acc - 1;
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - u1659.cf.Position).Magnitude < u1353.Far then
                            snowTrail(u1659, CFrame.new(u1659.cf.Position));
                        end;
                    end;
                end;

                u1659.shook = math.min(u1659.shook + p1667, 0.1);

                while u1659.shook >= 0.016666666666666666 do
                    local v1673 = u1659;
                    v1673.shook = v1673.shook - 0.016666666666666666;
                    local v1674 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart");
                    local v1675 = v1674 and u1353.Ball.Shake * (1 - (v1674.Position - u1659.cf.Position).Magnitude / u1353.Ball.ShakeRange) or 0;

                    if v1675 > 0 and shared.addshake then
                        shared.addshake(v1675);
                    end;
                end;
            end));
        end;

        local function iceTemplate() -- Line: 7715
            -- upvalues: ReplicatedStorage (copy)
            local Resources = ReplicatedStorage:FindFirstChild("Resources");

            if Resources then
                Resources = Resources:FindFirstChild("ChristmasIce");
            end;

            return Resources;
        end;

        local function scaled(p1676, p1677) -- Line: 7720
            local v1678 = {};

            for i, v in ipairs(p1676.Keypoints) do
                v1678[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p1677, v.Envelope * p1677);
            end;

            return NumberSequence.new(v1678);
        end;

        local function slick(p1679) -- Line: 7728
            -- upvalues: u1353 (copy), ReplicatedStorage (copy), Debris (copy), scaled (copy), plr (copy), ts (copy), sound (copy), shake (copy), smoke (copy), Random_new_ret (copy), fling (copy)
            local Slick = u1353.Slick;
            local Resources = ReplicatedStorage:FindFirstChild("Resources");

            if Resources then
                Resources = Resources:FindFirstChild("ChristmasIce");
            end;

            local v1680 = workspace:GetServerTimeNow() - p1679.Start;

            if not Resources or p1679.Time - 0.5 < v1680 then
                return;
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "TrashcanIceFloor";
            Folder.Parent = workspace.Thrown;
            Debris:AddItem(Folder, p1679.Time + 6);
            local v1681 = {};
            local v1682 = {};

            for _, v in ipairs(p1679.Discs) do
                local v1683 = v[1];
                local v1684 = v[2];
                local v1685 = v[3];
                local v1686 = Resources:Clone();
                v1686.Name = "Ice";
                v1686.CFrame = v1683 * CFrame.Angles(0, 0, 1.5707963267948966);
                local Vector3_new_ret = Vector3.new(v1686.Size.X, v1684, v1685);
                v1686.Size = Vector3.new(v1686.Size.X, v1684 * Slick.Start, v1685 * Slick.Start);
                v1686.Parent = Folder;
                local v1687 = v1684 / Slick.Base;
                local u1688 = {};

                for _, descendant in ipairs(v1686:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Size = scaled(descendant.Size, v1687);
                        descendant.Speed = NumberRange.new(descendant.Speed.Min * v1687, descendant.Speed.Max * v1687);
                        descendant.Rate = math.max(descendant.Rate * v1687 * v1687 * Slick.Rate, Slick.MinRate) * ((plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1);
                        table.insert(u1688, descendant);
                        table.insert(v1681, descendant);
                    end;
                end;

                local v1689 = ((v1683.Position - p1679.At) * Vector3.new(1, 0, 1)).Magnitude / Slick.Wave;
                ts:Create(v1686, TweenInfo.new(Slick.Grow, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v1689), {
                    Size = Vector3_new_ret
                }):Play();
                task.delay(v1689 + Slick.Grow * 0.5, function() -- Line: 7761
                    -- upvalues: u1688 (copy)
                    for _, v2 in ipairs(u1688) do
                        v2.Enabled = true;
                    end;
                end);
                table.insert(v1682, { v1686, Vector3_new_ret });
            end;

            if v1680 < u1353.Late then
                sound("IceShard", p1679.At);
                shake(p1679.At, Slick.Shake, Slick.ShakeRange);
                smoke(CFrame.new(p1679.At + Vector3.new(0, 0.3, 0)), { CFrame.identity });
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if ((workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)) - p1679.At).Magnitude < u1353.Far then
                    local Bits = u1353.Bits;
                    local v1690 = {
                        color = Resources.Color,
                        transparency = Bits.Transparency,
                        floor = p1679.At.Y,
                        gravity = Bits.Gravity
                    };
                    local Bits2 = Slick.Bits;
                    local v1691 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 0.5 or 1;

                    for i = 1, math.round(Bits2 * v1691) do
                        local v1692 = Random_new_ret:NextNumber(0, 6.283185307179586);
                        local math_cos_ret = math.cos(v1692);
                        local math_sin_ret = math.sin(v1692);
                        local v1693 = Vector3.new(math_cos_ret, 0, math_sin_ret) * 1;
                        local v1694 = { 0.8, 2 };
                        local v1695 = Random_new_ret:NextNumber(v1694[1], v1694[2]);
                        local v1696 = v1695 * Random_new_ret:NextNumber(0.7, 1);
                        local Vector3_new_ret = Vector3.new(0.14, v1695, v1696);
                        local v1697 = p1679.At + v1693 * 3 + Vector3.new(0, 0.5, 0);
                        local Out = Bits.Out;
                        local v1698 = v1693 * Random_new_ret:NextNumber(Out[1], Out[2]);
                        local Up = Bits.Up;
                        local v1699 = Random_new_ret:NextNumber(Up[1], Up[2]) * 0.7;
                        fling(Vector3_new_ret, v1697, v1698 + Vector3.new(0, v1699, 0), v1690);
                        local _ = i;
                    end;
                end;
            end;

            task.wait((math.max(p1679.Time - v1680, 0)));

            for _, v in ipairs(v1681) do
                v.Enabled = false;
            end;

            for _, v in ipairs(v1682) do
                ts:Create(v[1], TweenInfo.new(Slick.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Transparency = 1,
                    Size = Vector3.new(v[2].X, v[2].Y * 0.5, v[2].Z * 0.5)
                }):Play();
            end;

            Debris:AddItem(Folder, 4.5);
        end;

        local u1700 = {};
        local u1701 = 0;

        local function tripSound() -- Line: 7794
            -- upvalues: u1353 (copy), SoundService (copy)
            local Trip = u1353.Slick.Trip;
            local Sound = Instance.new("Sound");
            Sound.Name = "TrashcanTrip";
            Sound.SoundId = Trip.Id;
            Sound.Volume = Trip.Volume;
            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
            Sound.RollOffMinDistance = Trip.Near;
            Sound.RollOffMaxDistance = Trip.Far;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");

            return Sound;
        end;

        local function readyTrips() -- Line: 7807
            -- upvalues: u1700 (copy), u1353 (copy), SoundService (copy)
            for i = #u1700, 1, -1 do
                local v1702;

                if u1700[i]:IsDescendantOf(workspace) then
                    v1702 = i;
                else
                    table.remove(u1700, i);
                    v1702 = i;
                end;
            end;

            while #u1700 < u1353.Slick.Trip.Copies do
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "TrashcanTripSpot";
                Attachment:SetAttribute("ExemptAtt", true);
                local Trip = u1353.Slick.Trip;
                local Sound = Instance.new("Sound");
                Sound.Name = "TrashcanTrip";
                Sound.SoundId = Trip.Id;
                Sound.Volume = Trip.Volume;
                Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                Sound.RollOffMinDistance = Trip.Near;
                Sound.RollOffMaxDistance = Trip.Far;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                Sound.Parent = Attachment;
                Attachment.Parent = workspace.Terrain;
                table.insert(u1700, Sound);
            end;
        end;

        local function slipping(p1703) -- Line: 7824
            -- upvalues: readyTrips (copy), u1701 (ref), u1700 (copy), Random_new_ret (copy), plr (copy), Shared (copy), u1353 (copy), RunService (copy)
            local v1704 = p1703.Char and p1703.Char:FindFirstChild("HumanoidRootPart");

            if not v1704 then
                return;
            end;

            readyTrips();
            u1701 = u1701 % #u1700 + 1;
            local v1705 = u1700[u1701];
            v1705.Parent.Position = v1704.Position;
            v1705.PlaybackSpeed = Random_new_ret:NextNumber(0.94, 1.08);
            v1705.TimePosition = 0;
            v1705:Play();

            if p1703.Char ~= plr.Character then
                return;
            end;

            Shared.repfire({
                Effect = "Camshake",
                Intensity = u1353.Slick.Slip
            });
            local os_clock_ret = os.clock();

            while not p1703.Char:FindFirstChild("Ragdoll") and os.clock() - os_clock_ret < 0.5 do
                RunService.Heartbeat:Wait();
            end;

            if p1703.Char:FindFirstChild("Ragdoll") and v1704.Parent then
                v1704.AssemblyAngularVelocity = p1703.Dir:Cross(Vector3.new(0, 1, 0)) * p1703.Tip;
            end;
        end;

        local function warm(p1706) -- Line: 7849
            -- upvalues: u1357 (ref), race (copy), u1353 (copy), ReplicatedStorage (copy), readyTrips (copy)
            if u1357 then
                return;
            end;

            u1357 = true;
            local u1707 = {};
            local v1708 = race("IceAssets", "Spike");
            local v1709 = race("IceAssets", "IceCube");
            local v1710 = race("KartVFX", u1353.Smoke);
            local v1711 = race("SnowAssets");
            local Resources = ReplicatedStorage:FindFirstChild("Resources");

            if Resources then
                Resources = Resources:FindFirstChild("ChristmasIce");
            end;

            u1707[1], u1707[2], u1707[3], u1707[4], u1707[5], u1707[6] = v1708, v1709, v1710, v1711, Resources, ReplicatedStorage.Resources:FindFirstChild("ChristmasCan");
            readyTrips();

            if p1706 then
                table.insert(u1707, p1706);
            end;

            for _, v in ipairs({ "IceShard", "IceShardAmbience", "IceShardVictim", "IceCubeLand", "SnowBoulderStart", "SnowBoulderRolling", "SnowBoulderEnd" }) do
                table.insert(u1707, race("KartSounds", v));
            end;

            task.spawn(pcall, function() -- Line: 7861
                -- upvalues: u1707 (copy)
                game:GetService("ContentProvider"):PreloadAsync(u1707);
            end);
        end;

        return {
            TrashcanEvent = function(p1712, p1713, p1714, p1715) -- Line: 7868, Name: TrashcanEvent
                -- upvalues: warm (copy), u1356 (copy), shatter (copy), plr (copy), spike (copy), freeze (copy), grow (copy), flying (copy), roll (copy), pathPoint (copy), caught (copy), rideBall (copy), u1582 (copy), endRide (copy), Shared (copy), u1353 (copy), slick (copy), slipping (copy), canBurst (copy), canAura (copy), burstBall (copy), u1497 (copy), shake (copy), smoke (copy), crater (copy), CONTINUE (copy)
                if p1712.Kind == "Warm" then
                    warm(p1712.Mesh);
                elseif p1712.Kind == "Break" then
                    local v1716 = p1712.Char and u1356[p1712.Char];

                    if v1716 and v1716.start == p1712.Start then
                        shatter(v1716, v1716.cf, Vector3.new(0, 0, 0));
                    end;
                elseif not plr:GetAttribute("InRace") then
                    if p1712.Kind == "Spike" then
                        task.spawn(spike, p1712);
                    elseif p1712.Kind == "Freeze" then
                        freeze(p1712);
                    elseif p1712.Kind == "Grow" then
                        task.spawn(grow, p1712);
                    elseif p1712.Kind == "Throw" then
                        flying(p1712);
                    elseif p1712.Kind == "Roll" then
                        roll(p1712);
                    elseif p1712.Kind == "Path" or p1712.Kind == "Stop" then
                        pathPoint(p1712);
                    elseif p1712.Kind == "Stick" then
                        caught(p1712);
                    elseif p1712.Kind == "Ride" then
                        task.spawn(rideBall, p1712);
                    elseif p1712.Kind == "RideEnd" then
                        if u1582[p1712.Id] then
                            endRide(u1582[p1712.Id], p1712.Pop);
                        end;
                    elseif p1712.Kind == "Bowl" then
                        if p1712.Char == plr.Character or p1712.Hit == plr.Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = u1353.Ride.Hit
                            });
                        end;
                    elseif p1712.Kind == "Slick" then
                        task.spawn(slick, p1712);
                    elseif p1712.Kind == "Slip" then
                        task.spawn(slipping, p1712);
                    elseif p1712.Kind == "Grab" then
                        canBurst("Grab", p1712.CF, p1712.Can);
                        canAura(p1712.Can);
                    elseif p1712.Kind == "Burst" then
                        canBurst("Burst", CFrame.new(p1712.At + Vector3.new(0, 3, 0)));
                    elseif p1712.Kind == "Puff" then
                        burstBall(CFrame.new(p1712.At + Vector3.new(0, 4, 0)), 4, Vector3.new(0, 0, 0));
                    elseif p1712.Kind == "Land" then
                        local v1717 = u1497[p1712.Id];

                        if v1717 and v1717.landed then
                            v1717.landed();
                        end;

                        shake(p1712.At, u1353.Ball.Land, u1353.Ball.LandRange, 0.35);
                        smoke(CFrame.new(p1712.At), { CFrame.identity });
                        task.spawn(crater, p1712.At, u1353.Ball.Crater, p1712.Seed);
                    end;
                end;

                return CONTINUE;
            end
        };
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;