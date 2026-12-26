-- ModuleScript: E05_E07
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E05_E07

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({ (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local Util = Shared.Util;
        local cutscenes = Shared.cutscenes;
        local smartEmit = Shared.smartEmit;
        local BasicParams = Shared.BasicParams;
        local Debris = Shared.Debris;
        local rnum = Shared.rnum;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local emulateEnvironment = Shared.emulateEnvironment;
        local RenderCrescent = Shared.RenderCrescent;

        return {
            KJWallCombo = function(p2, p3, p4, p5) -- Line: 25, Name: KJWallCombo
                -- upvalues: emulateEnvironment (copy), Shared (copy), ts (copy), plr (copy), cutscenes (copy), lerp (copy), CONTINUE (copy)
                local char = p2.char;
                local hit = p2.hit;
                local u6 = {};
                local KJEffects = game.ReplicatedStorage.Resources.KJEffects;
                local _, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, u6, 15);
                task.spawn(function() -- Line: 33
                    -- upvalues: char (copy), hit (copy), KJEffects (copy), u6 (copy), Shared (ref), ts (ref)
                    local workspace_Thrown = workspace.Thrown;
                    local v7 = char;
                    local Torso = v7.Torso;
                    local HumanoidRootPart = v7.HumanoidRootPart;
                    local HumanoidRootPart2 = hit.HumanoidRootPart;
                    local KJWallCombo = KJEffects.KJWallCombo;
                    task.wait(0.15);
                    local v8 = KJWallCombo.slam:Clone();
                    table.insert(u6, v8);
                    v8.CFrame = HumanoidRootPart2.CFrame * CFrame.new(0, 0.7, 2.25);
                    v8.Parent = workspace_Thrown;
                    local v9 = workspace:Raycast(HumanoidRootPart.Position, HumanoidRootPart.CFrame.LookVector * 20, params);

                    if v9 then
                        for _, descendant in v8:GetDescendants() do
                            if descendant:GetAttribute("ChangeColor") then
                                descendant.Color = ColorSequence.new(v9.Instance.Color);
                            end;
                        end;
                    end;

                    Shared.g_Emit(v8, true);
                    task.wait(2.7);
                    local v10 = KJWallCombo.feet:Clone();
                    table.insert(u6, v10);
                    v10.CFrame = HumanoidRootPart.CFrame * CFrame.new(0.7870006561279297, -2.7, 1.7350006103515625) * CFrame.Angles(1.5707963267948966, 0, 0);
                    v10.Parent = workspace_Thrown;
                    local v11 = workspace:Raycast(Torso.CFrame.Position, Vector3.new(0, -10, 0), params);

                    if v11 then
                        for _, descendant in v10:GetDescendants() do
                            if descendant:GetAttribute("ChangeColor") then
                                descendant.Color = ColorSequence.new(v11.Instance.Color);
                            end;
                        end;
                    end;

                    Shared.g_Emit(v10, true);
                    local v12 = {};

                    for _, v in { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" } do
                        local v13 = v7:FindFirstChild(v);

                        if v13 then
                            for _, child in KJWallCombo.UserAura:GetChildren() do
                                local u14 = child:Clone();
                                table.insert(u6, u14);
                                u14.Parent = v13;
                                table.insert(v12, u14);
                                task.delay(math.random(1, 10) / 100, function() -- Line: 94
                                    -- upvalues: u14 (copy)
                                    u14.Enabled = true;
                                end);
                                Shared.g_Emit(u14, false);
                            end;
                        end;
                    end;

                    local v15 = KJWallCombo.hold:Clone();
                    table.insert(u6, v15);
                    v15.CFrame = HumanoidRootPart2.CFrame * CFrame.new(0, 0, 1);
                    v15.Parent = workspace_Thrown;
                    local PointLight = v15.Attachment.PointLight;

                    for _, descendant in v15:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    task.spawn(function() -- Line: 115
                        -- upvalues: ts (ref), PointLight (copy)
                        local os_clock_ret = os.clock();

                        repeat
                            task.wait(0.03333333333333333);
                            ts:Create(PointLight, TweenInfo.new(0.03333333333333333), {
                                Brightness = math.random(1, 60) * 0.1
                            }):Play();
                        until os.clock() - os_clock_ret > 2.8;

                        ts:Create(PointLight, TweenInfo.new(1), {
                            Brightness = 0
                        }):Play();
                    end);
                    task.wait(2.8);

                    for _, descendant in v15:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(3, v15.Destroy, v15);
                    task.wait(0.2);
                    local v16 = KJWallCombo.FinalImpact:Clone();
                    table.insert(u6, v16);
                    v16.CFrame = HumanoidRootPart2.CFrame * CFrame.new(0, 0, 1) * CFrame.Angles(0, -1.5707963267948966, 0) * CFrame.new(0, 0, -1);
                    v16.Parent = workspace_Thrown;
                    Shared.g_Emit(v16, true);
                    local SpotLight = v16.Origin.SpotLight;
                    table.insert(u6, SpotLight);
                    ts:Create(SpotLight, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Brightness = 35
                    }):Play();
                    task.delay(0.3, function() -- Line: 153
                        -- upvalues: ts (ref), SpotLight (copy)
                        ts:Create(SpotLight, TweenInfo.new(0.5), {
                            Brightness = 0
                        }):Play();
                    end);
                    task.wait(0.4);

                    for _, v in v12 do
                        v.Enabled = false;
                        task.delay(v.Lifetime.Max, v.Destroy, v);
                    end;
                end);

                if char == plr.Character or hit == plr.Character then
                    local u17 = {};

                    for i = 1, 73 do
                        local v18 = KJEffects.Walls[i];
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Image = v18.Texture;
                        ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1);
                        ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                        ImageLabel.ZIndex = i;
                        ImageLabel.Parent = plr.PlayerGui.MobileJunk;
                        u17[i] = ImageLabel;
                        local _ = i;
                    end;

                    local u19 = 0;
                    local u20 = nil;
                    local u21 = 0;
                    local u22 = Shared.g_KJWC or require(cutscenes.KJ);

                    if not Shared.g_KJWC then
                        Shared.g_KJWC = u22;
                    end;

                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    shared.SetCore(false, nil, true);
                    local u23 = tick();
                    local Character = plr.Character;
                    local u24 = false;
                    local PrimaryPart = char.PrimaryPart;
                    u20 = game:GetService("RunService").RenderStepped:Connect(function(p25) -- Line: 204
                        -- upvalues: u19 (ref), u22 (copy), Character (copy), workspace_CurrentCamera (copy), u24 (ref), u17 (copy), u21 (ref), u23 (copy), lerp (ref), PrimaryPart (copy), u20 (ref), ts (ref)
                        local v26 = p25 * 60;
                        u19 = u19 + v26;
                        local math_ceil_ret = math.ceil(u19);
                        local v27 = tonumber(math_ceil_ret);
                        local v28 = u22[v27];

                        if Character.Parent and (v28 and v27 <= 358) then
                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            end;

                            if v27 >= 175 and not u24 then
                                u24 = true;
                                task.spawn(function() -- Line: 219
                                    -- upvalues: u17 (ref)
                                    local u29 = nil;
                                    local u30 = 1;
                                    local u31 = nil;
                                    u31 = shared.loop(function() -- Line: 222
                                        -- upvalues: u17 (ref), u30 (ref), u31 (ref), u29 (ref)
                                        local v32 = u17[u30];

                                        if not v32 then
                                            for _, v in pairs(u17) do
                                                v:Destroy();
                                            end;

                                            return u31();
                                        end;

                                        u30 = u30 + 1;
                                        v32.Size = UDim2.new(1, 0, 1, 0);

                                        if u29 then
                                            u29:Destroy();
                                        end;

                                        u29 = v32;
                                    end, 24);
                                end);
                            end;

                            u21 = u21 + v26;

                            if v28 then
                                if tick() - u23 > 0.7 then
                                    workspace_CurrentCamera.FieldOfView = v28.fov;
                                else
                                    workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v28.fov, 1 - 0.009 ^ p25);
                                end;
                            end;

                            if v28 then
                                if tick() - u23 > 0.7 then
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(PrimaryPart.CFrame * v28.cframe, 1 - 9e-42 ^ p25);

                                    return;
                                end;

                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(PrimaryPart.CFrame * v28.cframe, 1 - 0.00009 ^ p25);
                            end;
                        else
                            u20:Disconnect();
                            shared.SetCore(true, nil, true);
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                            }):Play();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            AfterimageAura = function(u33, p34, p35, p36) -- Line: 286, Name: AfterimageAura
                -- upvalues: CONTINUE (copy)
                local char = u33.char;
                local PrimaryPart = char.PrimaryPart;
                local RootJoint = PrimaryPart.RootJoint;
                local Torso = char.Torso;
                local Bind = u33.Bind;

                for i = 1, 1 do
                    char.Archivable = true;
                    local u37 = char:Clone();
                    task.delay(80, function() -- Line: 301
                        -- upvalues: u37 (ref)
                        if u37 and u37.Parent then
                            return u37:Destroy();
                        end;
                    end);
                    u37.Parent = workspace.Thrown;
                    local _ = i;

                    for _, descendant in pairs(u37:GetDescendants()) do
                        if descendant:GetAttribute("EmoteProperty") then
                            descendant:Destroy();
                        end;
                    end;

                    local function r(p38) -- Line: 312
                        return Random.new():NextNumber(-p38, p38);
                    end;

                    for _, descendant in pairs(u37:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "untouchable";
                            descendant.Transparency = math.clamp(0.8, descendant.Transparency, 2000000000);
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;

                            if descendant.Name:find("Head") then
                                descendant.Transparency = 1;
                            end;
                        elseif descendant:IsA("Sound") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Highlight") or (descendant:IsA("BaseScript") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("Fire") or descendant:IsA("Smoke"))))))) then
                            descendant:Destroy();
                        end;
                    end;

                    local u39 = {};

                    for _, v in pairs({ char, u37 }) do
                        local v40 = v;

                        for _, v2 in pairs({ "Left Leg", "Right Leg", "Left Arm", "Right Arm", "Torso", "Head" }) do
                            local v41 = v40:FindFirstChild(v2);

                            if v41 then
                                for _, child in pairs(game.ReplicatedStorage.Resources.Fast:GetChildren()) do
                                    local v42 = child:Clone();
                                    v42.Parent = v41;

                                    if v40 == char then
                                        table.insert(u39, v42);
                                    else
                                        shared.resizeparticle(v42, 2, "Transparency");
                                    end;
                                end;
                            end;
                        end;
                    end;

                    u37.Name = "";
                    u37.Humanoid.DisplayName = "";
                    local u43 = nil;
                    u43 = char.Humanoid.AnimationPlayed:Connect(function(p44) -- Line: 349
                        -- upvalues: Bind (copy), u43 (ref), u37 (ref)
                        if not Bind.Parent then
                            return u43:Disconnect();
                        end;

                        local u45 = u37.Humanoid:LoadAnimation(p44.Animation);
                        u45:Play(nil, nil, p44.Speed);
                        p44.Stopped:Once(function() -- Line: 355
                            -- upvalues: u45 (copy)
                            u45:Stop();
                        end);
                    end);

                    for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                        local u46 = u37.Humanoid:LoadAnimation(v.Animation);
                        u46:Play(nil, nil, v.Speed);
                        u46.TimePosition = v.TimePosition;
                        v.Stopped:Once(function() -- Line: 364
                            -- upvalues: u46 (copy)
                            u46:Stop();
                        end);
                    end;

                    local u47 = -1;

                    local function upd() -- Line: 370
                        -- upvalues: u47 (ref), u39 (copy)
                        local v48 = u47 == 0;

                        for _, v in pairs(u39) do
                            v.Enabled = v48;

                            if v48 then
                                v.LightEmission = 0;
                            else
                                v.LightEmission = 100;
                            end;
                        end;
                    end;

                    local u49 = nil;
                    u49 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 383
                        -- upvalues: char (copy), u39 (copy), u37 (ref), u49 (ref), Bind (copy), Torso (copy), u47 (ref), PrimaryPart (copy), u33 (copy), RootJoint (copy)
                        if not (char and char.Parent) then
                            for _, v in pairs(u39) do
                                v.Enabled = false;
                                game:GetService("Debris"):AddItem(v, 1);
                            end;

                            game.Debris:AddItem(u37, 0.1);

                            return u49:Disconnect();
                        end;

                        if not Bind.Parent then
                            u37:Destroy();

                            for _, v in pairs(u39) do
                                v.Enabled = false;
                                game:GetService("Debris"):AddItem(v, 1);
                            end;

                            return u49:Disconnect();
                        end;

                        if not (u37 and u37.Parent) then
                            for _, v in pairs(u39) do
                                v.Enabled = false;
                                game:GetService("Debris"):AddItem(v, 1);
                            end;

                            game.Debris:AddItem(u37, 0.1);

                            return u49:Disconnect();
                        end;

                        local Transparency = Torso.Transparency;

                        if Transparency ~= u47 then
                            u47 = Transparency;
                            local v50 = u47 == 0;

                            for _, v in pairs(u39) do
                                v.Enabled = v50;

                                if v50 then
                                    v.LightEmission = 0;
                                else
                                    v.LightEmission = 100;
                                end;
                            end;
                        end;

                        local v51 = PrimaryPart.CFrame * CFrame.new(Random.new():NextNumber(-4, 4) * Bind.Value, Random.new():NextNumber(-1, 1) * Bind.Value, Random.new():NextNumber(-2, 2) * Bind.Value);

                        if Transparency == 1 or not u33.Bypass and (char:FindFirstChild("Freeze") or (char:FindFirstChild("Slowed") or char:FindFirstChild("Ragdoll"))) then
                            v51 = CFrame.new(10000, 10000, 10000);
                        end;

                        u37:SetPrimaryPartCFrame(v51);
                        RootJoint.C0 = CFrame.new(Random.new():NextNumber(-1, 1) / 40 * Bind.Value, Random.new():NextNumber(-1, 1) / 40 * Bind.Value, Random.new():NextNumber(-1, 1) / 40 * Bind.Value) * CFrame.Angles(-1.5707963267948966, 0, 3.141592653589793);
                    end);
                    task.delay(60, function() -- Line: 423
                        -- upvalues: u49 (ref), u39 (copy), u37 (ref)
                        if u49.Connected then
                            u49:Disconnect();

                            for _, v in pairs(u39) do
                                v.Enabled = false;
                                game:GetService("Debris"):AddItem(v, 1);
                            end;

                            game.Debris:AddItem(u37, 0.1);
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            DropkickWholeMoveSequence = function(u52, p53, p54, p55) -- Line: 439, Name: DropkickWholeMoveSequence
                -- upvalues: emulateEnvironment (copy), Shared (copy), ts (copy), plr (copy), cutscenes (copy), lerp (copy), Util (copy), smartEmit (copy), Debris (copy), BasicParams (copy), CONTINUE (copy)
                local char = u52.char;
                local hit = u52.hit;
                local KJEffects = game.ReplicatedStorage.Resources.KJEffects;
                local u56, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 25);
                local bind = u52.bind;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u57 = Destruction.RideKeep(u52.ogrootcfr);
                local CFrame_new_ret = CFrame.new(0, 0.15, -174.531);
                local u58 = {};

                local function dkNow() -- Line: 452
                    -- upvalues: Destruction (copy), u57 (copy), char (copy), CFrame_new_ret (copy)
                    local v59 = Destruction.RideGet(u57);
                    local Pivot = char:GetPivot();

                    if Destruction.RidePart(Pivot.Position) then
                        return v59;
                    end;

                    local v60 = Destruction.RideFrame(u57.Ride);

                    if v60 then
                        v60 = Destruction.RidePart((v60 * CFrame.new(0, 10, 0)).Position);
                    end;

                    if v60 or (Pivot.Position - v59.Position).Magnitude > 87 then
                        return Pivot * CFrame_new_ret:Inverse();
                    end;

                    return v59;
                end;

                local function dkMark(p61) -- Line: 465
                    -- upvalues: u57 (copy), u58 (copy), u52 (copy)
                    if type(u57) == "table" then
                        u58[p61] = u52.ogrootcfr:ToObjectSpace(p61.CFrame);
                    end;
                end;

                local function dkPlace(p62) -- Line: 470
                    -- upvalues: u58 (copy), dkNow (copy)
                    local v63 = u58[p62];

                    if v63 and p62.Parent then
                        local v64 = dkNow();
                        p62.CFrame = v64 * v63;

                        return v64;
                    end;
                end;

                local function dkTween(p65, p66, p67) -- Line: 478
                    -- upvalues: u58 (copy), dkNow (copy), u52 (copy), Shared (ref), ts (ref)
                    local v68 = u58[p65];
                    local v69;

                    if v68 and p65.Parent then
                        v69 = dkNow();
                        p65.CFrame = v69 * v68;
                    else
                        v69 = nil;
                    end;

                    if v69 and p67.CFrame then
                        p67.CFrame = v69 * u52.ogrootcfr:ToObjectSpace(p67.CFrame);

                        return Shared.RideTween(p65, p66, p67);
                    end;

                    local v70 = ts:Create(p65, p66, p67);
                    v70:Play();

                    return v70;
                end;

                local function dkHold(p71, p72) -- Line: 488
                    -- upvalues: u58 (copy), dkNow (copy), Destruction (copy)
                    local v73 = u58[p71];
                    local v74;

                    if v73 and p71.Parent then
                        v74 = dkNow();
                        p71.CFrame = v74 * v73;
                    else
                        v74 = nil;
                    end;

                    local v75, v76;

                    if v74 then
                        v75, v76 = Destruction.RidePart(p71.Position);
                    else
                        v75 = nil;
                        v76 = nil;
                    end;

                    if v75 and v76 then
                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = p71.CFrame;
                        Destruction.RideFollow(p71, CFrameValue, v75, v76:Inverse(), p72);
                    end;
                end;

                if not u52.humanoid and char == plr.Character then
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://18169288949";
                    char.Humanoid:LoadAnimation(Animation):Play();

                    return;
                end;

                function Shared.g_EaseOutSixtic(p77) -- Line: 508
                    return p77 ^ 6;
                end;

                local u78 = nil;
                local u79 = nil;
                local u80 = plr.Character == char and true or plr.Character == hit;
                task.spawn(function() -- Line: 516
                    -- upvalues: u80 (copy), Shared (ref), cutscenes (ref), char (copy), u52 (copy), plr (ref), lerp (ref), u57 (copy), dkNow (copy), u78 (ref), u79 (ref), ts (ref)
                    if not u80 then
                        return;
                    end;

                    local u81 = 0;
                    local u82 = nil;
                    local u83 = 0;
                    local u84 = Shared.g_DROPKICK or require(cutscenes.Dropkick);

                    if not Shared.g_DROPKICK then
                        Shared.g_DROPKICK = u84;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://17363383992",
                        Volume = 2,
                        Parent = char
                    }):Play();
                    local Bind = u52.Bind;
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if not plr.Character then
                        task.delay(2.84, function() -- Line: 540
                            -- upvalues: Bind (copy)
                            if Bind.Parent then
                            end;
                        end);

                        return;
                    end;

                    shared.SetCore(false, nil, true);
                    local u85 = tick();
                    local Folder = Instance.new("Folder");
                    Folder.Name = "NoRotate";
                    Folder.Parent = char;
                    char:SetAttribute("NoHeadFollow", true);
                    local Character = plr.Character;
                    u82 = game:GetService("RunService").RenderStepped:Connect(function(p86) -- Line: 559
                        -- upvalues: u81 (ref), u84 (copy), Bind (copy), Character (copy), workspace_CurrentCamera (copy), u83 (ref), u85 (copy), lerp (ref), char (ref), u52 (ref), plr (ref), u57 (ref), dkNow (ref), Folder (copy), u78 (ref), u79 (ref), u82 (ref), ts (ref)
                        local v87 = p86 * 60;
                        u81 = u81 + v87;
                        local math_ceil_ret = math.ceil(u81);
                        local v88 = tonumber(math_ceil_ret);
                        local v89 = u84[v88 >= 922 and 2000000000 or v88];

                        if v89 and (Bind.Parent and Character.Parent) then
                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            end;

                            u83 = u83 + v87;

                            if v89 then
                                if tick() - u85 > 0.5 then
                                    workspace_CurrentCamera.FieldOfView = v89.fov;
                                else
                                    workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v89.fov, 0.25);
                                end;
                            end;

                            if char:FindFirstChild("NoRotate") then
                                if tick() - u85 > 0.5 then
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(u52.CameraPart.CFrame, 0.9);

                                    return;
                                end;

                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(u52.CameraPart.CFrame, 0.25);
                            end;
                        else
                            if plr.Character == char then
                                pcall(function() -- Line: 596
                                    -- upvalues: char (ref), u57 (ref), dkNow (ref), u52 (ref), Folder (ref)
                                    local u90 = require(char.CharacterHandler:FindFirstChild("AnimationPlayer") or char.CharacterHandler:WaitForChild("AnimationPlayer"));

                                    local function v92(p91) -- Line: 599
                                        -- upvalues: u90 (copy), char (ref)
                                        return u90.playAnimation(game.FindFirstChild(char, "Humanoid"), p91);
                                    end;

                                    local v93 = nil;

                                    for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                                        if v.Animation.AnimationId == "rbxassetid://17420452843" then
                                            v93 = v;
                                        end;
                                    end;

                                    v92(17420414480):Play(0);

                                    if v93 then
                                        v93:Stop(0);
                                    end;

                                    char:PivotTo((type(u57) == "table" and dkNow() or u52.ogrootcfr) * CFrame.new(0, 0.15, -174.531));
                                    task.delay(0.5, function() -- Line: 616
                                        -- upvalues: Folder (ref)
                                        Folder:Destroy();
                                    end);
                                end);
                            end;

                            if u78 then
                                u78:Destroy();
                            end;

                            if u79 then
                                u79:Destroy();
                            end;

                            u82:Disconnect();
                            shared.SetCore(true, nil, true);
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            task.delay(0.5, function() -- Line: 632
                                -- upvalues: char (ref)
                                char:SetAttribute("NoHeadFollow", false);
                            end);
                            ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                            }):Play();
                        end;
                    end);
                end);
                char:PivotTo(u52.ogrootcfr);
                local Pivot = char:GetPivot();
                local Torso = hit:FindFirstChild("Torso");
                local HumanoidRootPart = hit:FindFirstChild("HumanoidRootPart");
                char:FindFirstChild("Torso");
                char:FindFirstChild("HumanoidRootPart");
                local u94 = u56.speedlines:Clone();
                u94.CFrame = Pivot * CFrame.new(-4.55, 11.47, 1.5);

                if u80 then
                    u94.Parent = workspace.Thrown;
                end;

                Util:EnabledAllVisuals(u94);
                task.delay(2.5, function() -- Line: 668
                    -- upvalues: u94 (copy), ts (ref)
                    for _, child in pairs(u94:GetChildren()) do
                        ts:Create(child, TweenInfo.new(0.767, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                            Rate = 0
                        }):Play();
                    end;
                end);
                task.delay(0.3, function() -- Line: 686
                    -- upvalues: KJEffects (copy), Torso (copy), HumanoidRootPart (copy), smartEmit (ref)
                    local v95 = KJEffects.DropkickExtra.firstHit:Clone();
                    v95.Position = Torso.Position;
                    v95.Anchored = true;
                    v95.CFrame = HumanoidRootPart.CFrame;
                    v95.Parent = workspace.Thrown;

                    for _, descendant in v95:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.delay(3, v95.Destroy, v95);
                end);
                local u96 = u56.ImpactFloorBeams:Clone();
                u96.CFrame = Pivot * CFrame.new(-0.969, -2.5, 5.084);
                u96.Parent = workspace.Thrown;
                task.delay(4.7, function() -- Line: 712
                    -- upvalues: Debris (ref), u94 (copy), bind (copy), u96 (copy), ts (ref), Util (ref), Shared (ref)
                    Debris:AddItem(u94, 1);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    u96.floortradmillthin.hellooooo.TextureSpeed = -9;
                    u96.floortradmillthin.byeeeee.TextureSpeed = -4;
                    ts:Create(u96.floortradmillthin.byeeeee, TweenInfo.new(1.267, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        TextureSpeed = -0.2
                    }):Play();
                    ts:Create(u96.floortradmillthin.hellooooo, TweenInfo.new(1.267, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        TextureSpeed = -0.2
                    }):Play();
                    Util:UnixConnection2(4.95, function(p97) -- Line: 751
                        -- upvalues: ts (ref), Util (ref), u96 (ref)
                        local v98 = Util:Lerp(0, 1, (ts:GetValue(p97, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)));
                        u96.floortradmillthin.byeeeee.Transparency = NumberSequence.new(v98);
                        u96.floortradmillthin.hellooooo.Transparency = NumberSequence.new(v98);
                    end);
                    Util:UnixConnection2(7.05, function(p99) -- Line: 764
                        -- upvalues: ts (ref), Util (ref), u96 (ref)
                        local v100 = Util:Lerp(0.3, 1, (ts:GetValue(p99, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)));
                        u96.windone["12893198328"].Transparency = NumberSequence.new(v100);
                        u96.windone11["12718273187"].Transparency = NumberSequence.new(v100);
                    end);
                    Util:UnixConnection2(2.684, function(p101) -- Line: 776
                        -- upvalues: Shared (ref), Util (ref), u96 (ref)
                        local v102 = Util:Lerp(7, 0.2, (Shared.g_EaseOutSixtic(p101)));
                        u96.windone["12893198328"].TextureSpeed = v102;
                        u96.windone11["12718273187"].TextureSpeed = v102;
                    end);
                    Debris:AddItem(u96, 10);
                end);

                if not (bind and bind.Parent) then
                    return;
                end;

                local u103 = u56.FlashWaveone:Clone();
                u103.CFrame = Pivot * CFrame.new(1.43, 1.55, -164) * CFrame.Angles(0, -1.5707963267948966, 0);
                u103.Decal.Transparency = 0;
                u103.Mesh.Scale = Vector3.new(0, 0, 0);
                u103.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u103] = u52.ogrootcfr:ToObjectSpace(u103.CFrame);
                end;

                local u104 = u56.FlashWavetwo:Clone();
                u104.CFrame = Pivot * CFrame.new(1.43, 1.55, -125.91) * CFrame.Angles(1.5707963267948966, -0.6806784082777885, 1.5707963267948966);
                u104.Decal.Transparency = 0;
                u104.Mesh.Scale = Vector3.new(0, 0, 0);
                u104.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u104] = u52.ogrootcfr:ToObjectSpace(u104.CFrame);
                end;

                local u105 = u56.FlashWavethree:Clone();
                u105.CFrame = Pivot * CFrame.new(1.13, 1.328, -56.41) * CFrame.Angles(-1.5707963267948966, 0.4537856055185257, -1.5707963267948966);
                u105.Decal.Transparency = -1;
                u105.Mesh.Scale = Vector3.new(0, 0, 0);
                u105.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u105] = u52.ogrootcfr:ToObjectSpace(u105.CFrame);
                end;

                local u106 = u56.thingnearthree:Clone();
                u106.Decal.Transparency = -1;
                u106.Mesh.Scale = Vector3.new(0, 0, 0);
                u106.CFrame = Pivot * CFrame.new(1.13, 1.328, -56.41) * CFrame.Angles(-1.5707963267948966, 0.4537856055185257, -1.5707963267948966);
                u106.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u106] = u52.ogrootcfr:ToObjectSpace(u106.CFrame);
                end;

                local u107 = u56.thingneartwo:Clone();
                u107.Decal.Transparency = 0;
                u107.Mesh.Scale = Vector3.new(0, 0, 0);
                u107.CFrame = Pivot * CFrame.new(1.13, 1.32, -113.66) * CFrame.Angles(1.5707963267948966, 1.0471975511965976, 1.5707963267948966);
                u107.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u107] = u52.ogrootcfr:ToObjectSpace(u107.CFrame);
                end;

                local u108 = u56.thingnearone:Clone();
                u108.CFrame = Pivot * CFrame.new(1.135, 1.32, -166.315) * CFrame.Angles(-1.5707963267948966, 0.4537856055185257, -1.5707963267948966);
                u108.Decal.Transparency = 0.5;
                u108.Mesh.Scale = Vector3.new(0, 0, 0);
                u108.Parent = workspace.Thrown;

                if type(u57) == "table" then
                    u58[u108] = u52.ogrootcfr:ToObjectSpace(u108.CFrame);
                end;

                task.delay(4.4, function() -- Line: 837
                    -- upvalues: bind (copy), Util (ref), u103 (copy), ts (ref), dkTween (copy), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    Util:UnixConnection2(1.55, function(p109) -- Line: 847
                        -- upvalues: u103 (ref)
                        local v110 = (Vector3.new(0, 0, 0)):Lerp(Vector3.new(0.256, 0.119, 0.122), p109);
                        u103.Mesh.Scale = v110;
                    end);
                    task.delay(1.55, function() -- Line: 857
                        -- upvalues: bind (ref), ts (ref), u103 (ref)
                        if not (bind and bind.Parent) then
                            return;
                        end;

                        ts:Create(u103.Mesh, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                            Scale = Vector3.new(0.256, 0.119, 0.122)
                        }):Play();
                    end);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u103.Decal, TweenInfo.new(1.967, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        Transparency = 0.6
                    }):Play();
                    task.delay(1.967, function() -- Line: 890
                        -- upvalues: ts (ref), u103 (ref)
                        ts:Create(u103.Decal, TweenInfo.new(2.383, Enum.EasingStyle.Linear), {
                            Transparency = 1
                        }):Play();
                    end);
                    dkTween(u103, TweenInfo.new(4.417, Enum.EasingStyle.Linear), {
                        CFrame = Pivot * CFrame.new(1.435, 1.55, -160.76) * CFrame.Angles(1.5707963267948966, 0.291469985083053, 1.5707963267948966)
                    });
                    Debris:AddItem(u103, 10);
                end);
                task.delay(4.7, function() -- Line: 918
                    -- upvalues: bind (copy), ts (ref), u104 (copy), dkTween (copy), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u104.Mesh, TweenInfo.new(2.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(1, 0.5, 0.5)
                    }):Play();
                    task.delay(2.5, function() -- Line: 937
                        -- upvalues: ts (ref), u104 (ref)
                        ts:Create(u104.Mesh, TweenInfo.new(0.984, Enum.EasingStyle.Linear), {
                            Scale = Vector3.new(1, 0.5, 0.5)
                        }):Play();
                    end);
                    ts:Create(u104.Decal, TweenInfo.new(3.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    dkTween(u104, TweenInfo.new(3.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        CFrame = Pivot * CFrame.new(1.43, 1.5, -135.84) * CFrame.Angles(-1.5707963267948966, -0.888896188040712, -1.5707963267948966)
                    });
                    Debris:AddItem(u104, 10);
                end);
                task.delay(4.684, function() -- Line: 979
                    -- upvalues: bind (copy), ts (ref), u105 (copy), dkTween (copy), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u105.Mesh, TweenInfo.new(0.733, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(3, 3, 3)
                    }):Play();
                    task.delay(0.733, function() -- Line: 995
                        -- upvalues: bind (ref), ts (ref), u105 (ref)
                        if not (bind and bind.Parent) then
                            return;
                        end;

                        ts:Create(u105.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                            Scale = Vector3.new(2, 2, 2)
                        }):Play();
                    end);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u105.Decal, TweenInfo.new(0.85, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    dkTween(u105, TweenInfo.new(1.583, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        CFrame = Pivot * CFrame.new(1.13, 1.32, -81.52) * CFrame.Angles(-1.5707963267948966, -0.7578219612159379, -1.5707963267948966)
                    });
                    Debris:AddItem(u105, 10);
                end);
                task.delay(4.7, function() -- Line: 1044
                    -- upvalues: bind (copy), dkHold (copy), u108 (copy), ts (ref), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    dkHold(u108, 5);
                    ts:Create(u108.Mesh, TweenInfo.new(3.184, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(0.13, 0.2, 0.2)
                    }):Play();
                    task.delay(3.184, function() -- Line: 1061
                        -- upvalues: ts (ref), u108 (ref)
                        ts:Create(u108.Mesh, TweenInfo.new(1.583, Enum.EasingStyle.Linear), {
                            Scale = Vector3.new(0.13, 0.2, 0.2)
                        }):Play();
                    end);
                    ts:Create(u108.Decal, TweenInfo.new(3.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 0.8
                    }):Play();
                    task.delay(3.75, function() -- Line: 1086
                        -- upvalues: ts (ref), u108 (ref)
                        ts:Create(u108.Decal, TweenInfo.new(1.017, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                            Transparency = 1
                        }):Play();
                    end);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u108, TweenInfo.new(1.183, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        CFrame = Pivot * CFrame.new(1.13, 1.32, -166.31) * CFrame.Angles(-1.5707963267948966, -0.4003785304074992, -1.5707963267948966)
                    });
                    Debris:AddItem(u108, 10);
                end);
                task.delay(4.7, function() -- Line: 1113
                    -- upvalues: bind (copy), Util (ref), Shared (ref), u107 (copy), ts (ref), dkTween (copy), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    Util:UnixConnection2(0.85, function(p111) -- Line: 1121
                        -- upvalues: Shared (ref), u107 (ref)
                        local v112 = (Vector3.new(0, 0, 0)):Lerp(Vector3.new(1, 2, 2), (Shared.g_EaseOutSixtic(p111)));
                        u107.Mesh.Scale = v112;
                    end);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u107.Decal, TweenInfo.new(1.667, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    dkTween(u107, TweenInfo.new(1.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        CFrame = Pivot * CFrame.new(1.13, 1.32, -124.75)
                    });
                    Debris:AddItem(u107, 10);
                end);
                task.delay(1.4, function() -- Line: 1163
                    -- upvalues: bind (copy), Torso (copy), BasicParams (ref), KJEffects (copy), smartEmit (ref), HumanoidRootPart (copy)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    local function doSlam() -- Line: 1167
                        -- upvalues: bind (ref), Torso (ref), BasicParams (ref), KJEffects (ref), smartEmit (ref)
                        if not (bind and bind.Parent) then
                            return;
                        end;

                        local v113 = workspace:Raycast(Torso.Position, Vector3.new(0, -10, 0), BasicParams);

                        if v113 then
                            local v114 = KJEffects.DropkickExtra.slam:Clone();
                            v114.CFrame = CFrame.lookAt(v113.Position, v113.Position + v113.Normal);
                            v114.Parent = workspace.Thrown;

                            for _, descendant in v114:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    if descendant:GetAttribute("ChangeColor") then
                                        descendant.Color = ColorSequence.new(v113.Instance.Color);
                                    end;

                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            task.delay(2, v114.Destroy, v114);
                        end;
                    end;

                    doSlam();
                    task.wait(0.6);
                    doSlam();
                    task.wait(0.55);
                    doSlam();
                    task.wait(0.58);

                    if not (bind and bind.Parent) then
                        return;
                    end;

                    local v115 = KJEffects.DropkickExtra.drag:Clone();
                    v115.Parent = workspace.Thrown;
                    local v116 = workspace:Raycast(Torso.Position, Vector3.new(0, -10, 0), BasicParams);

                    if v116 then
                        for _, descendant in v115:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("ChangeColor") then
                                descendant.Color = ColorSequence.new(v116.Instance.Color);
                            end;
                        end;
                    end;

                    local os_clock_ret = os.clock();

                    while true do
                        task.wait(0.03333333333333333);

                        if not (bind and bind.Parent) then
                            break;
                        end;

                        v115.CFrame = CFrame.new(Torso.Position, Torso.Position + HumanoidRootPart.CFrame.LookVector) * CFrame.new(0, -1.8, 2) * CFrame.fromEulerAnglesXYZ(0, 0, 0);

                        if os.clock() - os_clock_ret > 0.7 then
                            for _, descendant in v115:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            task.wait(2.4);
                            v115:Destroy();

                            return;
                        end;
                    end;
                end);
                task.delay(4.684, function() -- Line: 1252
                    -- upvalues: bind (copy), ts (ref), u106 (copy), dkTween (copy), Pivot (copy), Debris (ref)
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    ts:Create(u106.Mesh, TweenInfo.new(0.733, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(3, 3, 3)
                    }):Play();
                    task.delay(0.733, function() -- Line: 1268
                        -- upvalues: ts (ref), u106 (ref)
                        ts:Create(u106.Mesh, TweenInfo.new(0.734, Enum.EasingStyle.Linear), {
                            Scale = Vector3.new(2, 2, 2)
                        }):Play();
                    end);
                    ts:Create(u106.Decal, TweenInfo.new(0.85, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    dkTween(u106, TweenInfo.new(6.267, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        CFrame = Pivot * CFrame.new(1.13, 1.32, -81.52) * CFrame.Angles(-1.5707963267948966, -0.7578219612159379, -1.5707963267948966)
                    });
                    Debris:AddItem(u106, 12);
                end);

                if bind and bind.Parent then
                    local u117;

                    if u80 then
                        u117 = u56.ImpactFrames:Clone();

                        for _, child in pairs(u117:GetChildren()) do
                            child.Size = UDim2.new(0, 1, 0, 1);
                            child.Visible = true;
                        end;

                        u117.Parent = plr.PlayerGui;
                        u79 = u56.Text:Clone();

                        for _, child in pairs(u79:GetChildren()) do
                            child.Size = UDim2.new(0, 1, 0, 1);
                            child.Visible = true;
                        end;

                        u79.Parent = plr.PlayerGui;
                    else
                        u117 = nil;
                    end;

                    task.delay(9.017, function() -- Line: 1332
                        -- upvalues: bind (copy), u80 (copy), u117 (ref), u79 (ref), u78 (ref), u56 (copy), Pivot (copy), u57 (copy), u58 (copy), u52 (copy), dkHold (copy), Util (ref)
                        if not (bind and bind.Parent) then
                            return;
                        end;

                        if not u80 then
                            return;
                        end;

                        task.spawn(function() -- Line: 1338
                            -- upvalues: u117 (ref), u79 (ref), bind (ref)
                            local v118 = nil;

                            for i = 1, 8 do
                                if v118 then
                                    v118.Visible = false;
                                end;

                                v118 = u117["Frame" .. i];
                                v118.Size = UDim2.new(1, 0, 1, 0);
                                task.wait(0.03);
                                local _ = i;
                            end;

                            u117:Destroy();
                            task.wait(1.25);
                            local u119 = nil;
                            game:GetService("RunService");
                            local u120 = u79;

                            local function weight(p121) -- Line: 1356
                                local v122 = tick();

                                repeat
                                    task.wait();
                                until p121 < tick() - v122;
                            end;

                            if not (bind and bind.Parent) then
                                return;
                            end;

                            task.spawn(function() -- Line: 1363
                                -- upvalues: bind (ref), u79 (ref), u120 (copy), u119 (ref), weight (copy)
                                for i = 1, 4 do
                                    if not (bind and bind.Parent) then
                                        return;
                                    end;

                                    for _, child in pairs(u79:GetChildren()) do
                                        child.AnchorPoint = Vector2.new(0, 0);
                                        child.Position = UDim2.new(0, 0, 0, 0);
                                        child.Size = UDim2.new(0, 1, 0, 1);
                                    end;

                                    local v123 = u120["Frame" .. i];
                                    v123.AnchorPoint = Vector2.new(0.5, 0.5);
                                    v123.Position = UDim2.new(0.5, 0, 0.5, 0);
                                    v123.Size = UDim2.new(1, 0, 1, 0);
                                    u119 = v123;
                                    weight(0.015);
                                end;
                            end);
                            task.delay(0.517, function() -- Line: 1387
                                -- upvalues: u120 (copy), weight (copy)
                                for i = 5, 8 do
                                    for _, child in pairs(u120:GetChildren()) do
                                        child.AnchorPoint = Vector2.new(0, 0);
                                        child.Position = UDim2.new(0, 0, 0, 0);
                                        child.Size = UDim2.new(0, 1, 0, 1);
                                    end;

                                    local v124 = u120["Frame" .. i];
                                    v124.AnchorPoint = Vector2.new(0.5, 0.5);
                                    v124.Position = UDim2.new(0.5, 0, 0.5, 0);
                                    v124.Size = UDim2.new(1, 0, 1, 0);
                                    weight(0.015);
                                end;
                            end);
                            task.delay(1.05, function() -- Line: 1407
                                -- upvalues: u120 (copy), weight (copy)
                                for i = 9, 12 do
                                    for _, child in pairs(u120:GetChildren()) do
                                        child.AnchorPoint = Vector2.new(0, 0);
                                        child.Position = UDim2.new(0, 0, 0, 0);
                                        child.Size = UDim2.new(0, 1, 0, 1);
                                    end;

                                    local v125 = u120["Frame" .. i];
                                    v125.AnchorPoint = Vector2.new(0.5, 0.5);
                                    v125.Position = UDim2.new(0.5, 0, 0.5, 0);
                                    v125.Size = UDim2.new(1, 0, 1, 0);
                                    weight(0.015);
                                end;
                            end);
                            task.delay(1.583, function() -- Line: 1427
                                -- upvalues: u120 (copy), weight (copy)
                                for i = 13, 16 do
                                    for _, child in pairs(u120:GetChildren()) do
                                        child.AnchorPoint = Vector2.new(0, 0);
                                        child.Position = UDim2.new(0, 0, 0, 0);
                                        child.Size = UDim2.new(0, 1, 0, 1);
                                    end;

                                    local v126 = u120["Frame" .. i];
                                    v126.AnchorPoint = Vector2.new(0.5, 0.5);
                                    v126.Position = UDim2.new(0.5, 0, 0.5, 0);
                                    v126.Size = UDim2.new(1, 0, 1, 0);
                                    weight(0.02);
                                end;
                            end);
                        end);

                        if not (bind and bind.Parent) then
                            return;
                        end;

                        u78 = u56["202020BACKSCREEN"]:Clone();
                        game.Debris:AddItem(u78, 9);
                        u78.CFrame = Pivot * CFrame.new(0.33, -2.1, -178.11) * CFrame.Angles(0, 0, 0);
                        u78.Parent = workspace.Thrown;
                        local v127 = u78;

                        if type(u57) == "table" then
                            u58[v127] = u52.ogrootcfr:ToObjectSpace(v127.CFrame);
                        end;

                        dkHold(u78, 9);
                        Util:EnabledAllVisuals(u78);
                    end);

                    return CONTINUE;
                end;
            end,

            DropKickStartUpSpeedLines = function(p128, p129, p130, p131) -- Line: 1469, Name: DropKickStartUpSpeedLines
                -- upvalues: emulateEnvironment (copy), Debris (copy), ts (copy), Util (copy), CONTINUE (copy)
                local char = p128.char;
                local Bind = p128.Bind;
                local v132 = {};
                local v133, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, v132, 15);
                local u134 = v133.speedlinesandstuff:Clone();
                u134.CFrame = char:GetPivot() * CFrame.new(-0.8190155029296875, 6.149988174438477, -102.91497802734375);
                u134.Parent = workspace.Thrown;
                local thespeedthingunderultik = u134.thespeedthingunderultik;
                table.insert(v132, thespeedthingunderultik);
                thespeedthingunderultik.CFrame = char:GetPivot() * CFrame.new(-0.01898956298828125, -2.950000047683716, 23.18499755859375);
                thespeedthingunderultik.Parent = workspace.Thrown;
                local u135 = false;
                local u136 = false;

                local function EndBeamSeqeunce() -- Line: 1489
                    -- upvalues: u136 (ref), Debris (ref), u134 (copy), thespeedthingunderultik (copy), ts (ref)
                    u136 = true;
                    Debris:AddItem(u134, 4);
                    Debris:AddItem(thespeedthingunderultik, 4);
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 0;
                    local NumberValue2 = Instance.new("NumberValue");
                    NumberValue2.Value = 6;
                    ts:Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 1
                    }):Play();
                    ts:Create(NumberValue2, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 0
                    }):Play();
                    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1509
                        -- upvalues: u134 (ref), NumberValue (copy), thespeedthingunderultik (ref)
                        for _, descendant in pairs(u134:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Transparency = NumberSequence.new(NumberValue.Value);
                            end;
                        end;

                        for _, descendant in pairs(thespeedthingunderultik:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Transparency = NumberSequence.new(NumberValue.Value);
                            end;
                        end;
                    end);
                    NumberValue2:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1523
                        -- upvalues: u134 (ref), NumberValue2 (copy), thespeedthingunderultik (ref)
                        for _, descendant in pairs(u134:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.TextureSpeed = NumberValue2.Value;
                            end;
                        end;

                        for _, descendant in pairs(thespeedthingunderultik:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.TextureSpeed = NumberValue2.Value;
                            end;
                        end;
                    end);
                end;

                (function() -- Line: 1538, Name: BeamSequence
                    -- upvalues: u135 (ref), u134 (copy), thespeedthingunderultik (copy), Util (ref), EndBeamSeqeunce (copy), u136 (ref)
                    if u135 then
                        return;
                    end;

                    for _, descendant in pairs(u134:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Transparency = NumberSequence.new(1);
                            descendant.TextureSpeed = 6;
                        end;
                    end;

                    for _, descendant in pairs(thespeedthingunderultik:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Transparency = NumberSequence.new(1);
                            descendant.TextureSpeed = 6;
                        end;
                    end;

                    Util:UnixConnection2(1.5, function(p137, p138, p139) -- Line: 1554
                        -- upvalues: u134 (ref), thespeedthingunderultik (ref)
                        for _, descendant in pairs(u134:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Transparency = NumberSequence.new(p139);
                            end;
                        end;

                        for _, descendant in pairs(thespeedthingunderultik:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Transparency = NumberSequence.new(p139);
                            end;
                        end;
                    end, function() -- Line: 1570
                        -- upvalues: u135 (ref), EndBeamSeqeunce (ref)
                        if not u135 then
                            return true;
                        end;

                        EndBeamSeqeunce();

                        return false;
                    end);
                    task.delay(1.5, function() -- Line: 1579
                        -- upvalues: u135 (ref), u136 (ref), EndBeamSeqeunce (ref), Util (ref), u134 (ref), thespeedthingunderultik (ref)
                        if u135 and u136 then
                            return;
                        end;

                        if u135 and not u136 then
                            EndBeamSeqeunce();

                            return;
                        end;

                        Util:UnixConnection(4.617, function(p140) -- Line: 1583
                            -- upvalues: Util (ref), u134 (ref), thespeedthingunderultik (ref)
                            local v141 = Util:Lerp(6, 0, p140);

                            for _, descendant in pairs(u134:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Transparency = NumberSequence.new(p140);
                                    descendant.TextureSpeed = v141;
                                end;
                            end;

                            for _, descendant in pairs(thespeedthingunderultik:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Transparency = NumberSequence.new(p140);
                                    descendant.TextureSpeed = v141;
                                end;
                            end;
                        end, function() -- Line: 1603
                            -- upvalues: u135 (ref), EndBeamSeqeunce (ref)
                            if not u135 then
                                return true;
                            end;

                            EndBeamSeqeunce();

                            return false;
                        end);
                    end);
                end)();
                Util:EnabledAllVisuals(u134);
                local u142 = {};

                for _, child in pairs(u134:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        ts:Create(child, TweenInfo.new(0.95, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), {
                            Rate = 900
                        }):Play();
                        task.delay(0.95, function() -- Line: 1629
                            -- upvalues: ts (ref), child (copy), u142 (copy)
                            local v143 = ts:Create(child, TweenInfo.new(3.75, Enum.EasingStyle.Linear), {
                                Rate = 0
                            });
                            v143:Play();
                            table.insert(u142, v143);
                        end);
                    end;
                end;

                local u144 = nil;
                u144 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1651
                    -- upvalues: Bind (copy), u134 (copy), char (copy), thespeedthingunderultik (copy), u135 (ref), u142 (copy), u144 (ref), Debris (ref)
                    if Bind and Bind.Parent then
                        u134.CFrame = char:GetPivot() * CFrame.new(-0.819, 6.149, -102.914);
                        thespeedthingunderultik.CFrame = char:GetPivot() * CFrame.new(-0.01, -2.95, 23.18);

                        return;
                    end;

                    u135 = true;

                    for i, v in pairs(u142) do
                        table.remove(u142, i);
                        v:Cancel();
                        v:Destroy();
                    end;

                    for _, descendant in pairs(u134:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    u144:Disconnect();
                    u144 = nil;
                    Debris:AddItem(u134, 6);
                end);

                return CONTINUE;
            end,

            RestoreCore = function(p145, p146, p147, p148) -- Line: 1687, Name: RestoreCore
                -- upvalues: CONTINUE (copy)
                shared.SetCore(true, nil, true);

                return CONTINUE;
            end,

            FirstImpact = function(p149, p150, p151, p152) -- Line: 1695, Name: FirstImpact
                -- upvalues: emulateEnvironment (copy), smartEmit (copy), ts (copy), CONTINUE (copy)
                local _ = p149.Char;
                local v153 = {};
                local _, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, v153, 15);
                local hit = p149.hit;
                local u154 = game.ReplicatedStorage.Resources.KJEffects.ImpactEffect.Attachment:Clone();
                table.insert(v153, u154);
                u154.Parent = hit.PrimaryPart;

                for _, child in u154:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        smartEmit(child, child:GetAttribute("EmitCount"));
                        child.TimeScale = 0.075;
                        ts:Create(child, TweenInfo.new(0.347, Enum.EasingStyle.Linear), {
                            TimeScale = 0.001
                        }):Play();
                    end;
                end;

                task.delay(p149.tim, function() -- Line: 1717
                    -- upvalues: u154 (copy)
                    for _, child in pairs(u154:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.TimeScale = 1;
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            KJImpact = function(p155, p156, p157, p158) -- Line: 1729, Name: KJImpact
                -- upvalues: emulateEnvironment (copy), smartEmit (copy), Debris (copy), CONTINUE (copy)
                local _ = p155.Char;
                local v159 = {};
                local _, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, v159, 15);
                local hit = p155.hit;
                local v160 = game.ReplicatedStorage.Resources.KJEffects.ImpactEffect2.Attachment:Clone();
                table.insert(v159, v160);
                v160.Parent = hit.PrimaryPart;

                for _, child in v160:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        smartEmit(child, child:GetAttribute("EmitCount"));
                        child.TimeScale = 0;
                        task.delay(p155.tim, function() -- Line: 1744
                            -- upvalues: child (copy)
                            child.TimeScale = 1;
                        end);
                    end;
                end;

                Debris:AddItem(v160, 4);

                return CONTINUE;
            end,

            KJAwaken = function(p161, p162, p163, p164) -- Line: 1756, Name: KJAwaken
                -- upvalues: emulateEnvironment (copy), Util (copy), Debris (copy), plr (copy), CONTINUE (copy)
                local Char = p161.Char;
                local v165 = nil;
                local u166, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 15);

                local function AwakenParticlesEmit1() -- Line: 1764
                    -- upvalues: u166 (copy), Char (copy), Util (ref), Debris (ref)
                    local v167 = u166["fine...Emit"]:Clone();
                    v167.CFrame = Char:GetPivot();
                    v167.Parent = workspace.Thrown;
                    Util:EmitParticlesAlt(v167);
                    Debris:AddItem(v167, 3);
                end;

                if p161.Emit then
                    return AwakenParticlesEmit1();
                end;

                if not p161.humanoid and Char == plr.Character then
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://18169288949";
                    Char.Humanoid:LoadAnimation(Animation):Play();

                    return;
                end;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://17140902079" then
                        v165 = v;
                        break;
                    end;
                end;

                local u168 = u166["fine...1"]:Clone();
                game.Debris:AddItem(u168, 10);
                u168.CFrame = Char:GetPivot();
                u168.Anchored = false;

                for _, descendant in pairs(u168:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                u168.Parent = workspace.Thrown;
                local Weld = Instance.new("Weld");
                Weld.Part0 = Char.PrimaryPart;
                Weld.Part1 = u168;
                Weld.Parent = u168;
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://17150550302",
                    TimePosition = 0.3,
                    Volume = 4
                });
                shared_sfx_ret.Parent = Char.Torso;
                local shared_sfx_ret2 = shared.sfx({
                    SoundId = "rbxassetid://17150550559",
                    TimePosition = 0.6,
                    Volume = 2
                });
                shared_sfx_ret2.Parent = Char.Torso;

                local function TweenTheReds(p169: number, u170: number) -- Line: 1821
                    -- upvalues: u168 (copy), Util (ref)
                    for _, child in pairs(u168:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            local Value = child.Transparency.Keypoints[1].Value;
                            Util:UnixConnection2(p169, function(p171) -- Line: 1831
                                -- upvalues: Util (ref), Value (copy), u170 (copy), child (copy)
                                local v172 = Util:Lerp(Value, u170, p171);
                                child.Transparency = NumberSequence.new(v172);
                            end);
                        end;
                    end;
                end;

                local function AwakenParticlesEmit2() -- Line: 1845
                    -- upvalues: u166 (copy), Char (copy), Util (ref), Debris (ref)
                    local v173 = u166["fine...Emit2"]:Clone();
                    v173.CFrame = Char:GetPivot();
                    v173.Parent = workspace.Thrown;
                    Util:EmitParticlesAlt(v173);
                    Debris:AddItem(v173, 3);
                end;

                v165:GetMarkerReachedSignal("ParticleActivate"):Once(function() -- Line: 1856
                    -- upvalues: shared_sfx_ret (copy), shared_sfx_ret2 (copy), u166 (copy), Char (copy), Util (ref), Debris (ref), u168 (copy), TweenTheReds (copy)
                    shared_sfx_ret:Resume();
                    shared_sfx_ret2:Resume();
                    local v174 = u166["fine...Emit"]:Clone();
                    v174.CFrame = Char:GetPivot();
                    v174.Parent = workspace.Thrown;
                    Util:EmitParticlesAlt(v174);
                    Debris:AddItem(v174, 3);
                    Util:EnabledAllVisuals(u168);
                    TweenTheReds(0.1, 0.94);
                end);
                v165:GetMarkerReachedSignal("TweenStuff"):Once(function() -- Line: 1870
                    -- upvalues: TweenTheReds (copy)
                    TweenTheReds(0.334, 0.91);
                end);
                tick();
                v165:GetMarkerReachedSignal("StartLoop"):Once(function() -- Line: 1877
                end);
                v165:GetMarkerReachedSignal("AwakenFinale"):Once(function() -- Line: 1880
                    -- upvalues: u166 (copy), Char (copy), Util (ref), Debris (ref), u168 (copy)
                    local v175 = u166["fine...Emit2"]:Clone();
                    v175.CFrame = Char:GetPivot();
                    v175.Parent = workspace.Thrown;
                    Util:EmitParticlesAlt(v175);
                    Debris:AddItem(v175, 3);
                    Util:DisableAllVisuals(u168);
                end);

                return CONTINUE;
            end,

            KJJumpBack = function(p176, p177, p178, p179) -- Line: 1890, Name: KJJumpBack
                -- upvalues: emulateEnvironment (copy), Shared (copy), ts (copy), Debris (copy), CONTINUE (copy)
                local Character = p176.Character;
                local _ = Character.PrimaryPart;
                local v180 = {};
                local v181, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, v180, 5);
                local u182 = v181.Smoke1:Clone();
                u182.CFrame = Character:GetPivot() * CFrame.new(-0.5975227355957031, -2.9642860889434814, 0.355224609375);
                u182.Parent = workspace.Thrown;
                local u183 = Shared.g_QuickWeld(Character.Torso, u182, Character.PrimaryPart, v180);
                task.delay(0.23, function() -- Line: 1904
                    -- upvalues: u183 (copy), u182 (copy)
                    u183:Destroy();
                    u182:Destroy();
                end);
                local v184 = v181.Ultikwind1:Clone();
                v184.CFrame = Character:GetPivot() * CFrame.new(-0.2682533264160156, -0.11571979522705078, -1.545166015625) * CFrame.Angles(0, 1.5707963267948966, 0);
                v184.Parent = workspace.Thrown;
                ts:Create(v184, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v184.CFrame * CFrame.new(-0.2685203552246094, -0.11599993705749512, 1.2762451171875) * CFrame.Angles(3.141592653589793, 0, 0)
                }):Play();
                ts:Create(v184.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0.5, 0.2, 0.2)
                }):Play();
                ts:Create(v184.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                Debris:AddItem(v184, 0.3);

                return CONTINUE;
            end,

            SpinnerDownwardMesh = function(p185, p186, p187, p188) -- Line: 1929, Name: SpinnerDownwardMesh
                -- upvalues: emulateEnvironment (copy), ts (copy), Debris (copy), CONTINUE (copy)
                local char = p185.char;
                local _ = char.PrimaryPart;
                local v189, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 5);
                local v190 = v189.SpinnerDownMesh:Clone();
                v190.CFrame = char:GetPivot() * CFrame.new(0.000225067138671875, 6.520999908447266, -0.000244140625) * CFrame.Angles(0, 0, 1.5707963267948966);
                v190.Parent = workspace.Thrown;
                ts:Create(v190.Decal, TweenInfo.new(0.12, Enum.EasingStyle.Linear), {
                    Transparency = 1
                }):Play();
                ts:Create(v190.Mesh, TweenInfo.new(0.12, Enum.EasingStyle.Linear), {
                    Scale = Vector3.new(0, 1, 1)
                }):Play();
                ts:Create(v190, TweenInfo.new(0.12, Enum.EasingStyle.Linear), {
                    CFrame = v190.CFrame * CFrame.new(-10.327, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                }):Play();
                Debris:AddItem(v190, 0.4);

                return CONTINUE;
            end,

            EndingWind = function(p191, p192, p193, p194) -- Line: 1979, Name: EndingWind
                -- upvalues: emulateEnvironment (copy), rnum (copy), ts (copy), Debris (copy), Util (copy), BasicParams (copy), CONTINUE (copy)
                local char = p191.char;
                local _ = char.PrimaryPart;
                local u195, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 5);
                local v196 = u195.SpinnerEndWind:Clone();
                v196.CFrame = char:GetPivot() * CFrame.new(0.5, -1.100000023841858, -1);
                v196.Parent = workspace.Thrown;
                task.spawn(function() -- Line: 1990
                    -- upvalues: u195 (copy), char (copy), rnum (ref), ts (ref), Debris (ref)
                    for i = 1, 2 do
                        local v197 = u195.CollateralWind:Clone();
                        v197.Transparency = 0.8;
                        local Pivot = char:GetPivot();
                        local CFrame_Angles = CFrame.Angles;
                        local v198 = rnum(-15, 15);
                        local math_rad_ret = math.rad(v198);
                        local v199 = rnum(0, 90);
                        local v200 = rnum(-15, 15);
                        v197.CFrame = Pivot * CFrame_Angles(math_rad_ret, v199, (math.rad(v200)));
                        v197.Parent = workspace.Thrown;
                        ts:Create(v197, TweenInfo.new(rnum(0.2, 0.5), Enum.EasingStyle.Sine), {
                            Transparency = 1,
                            Size = Vector3.new(103.5644, 15.157, 100.3145),
                            CFrame = v197.CFrame * CFrame.Angles(0, 2.0943951023931953, 0)
                        }):Play();
                        Debris:AddItem(v197, 1);
                        local v201 = u195.CollateralWind2:Clone();
                        v201.Transparency = 0.8;
                        local Pivot2 = char:GetPivot();
                        local CFrame_Angles2 = CFrame.Angles;
                        local v202 = rnum(-15, 15);
                        local math_rad_ret2 = math.rad(v202);
                        local v203 = rnum(0, 360);
                        local math_rad_ret3 = math.rad(v203);
                        local v204 = rnum(-15, 15);
                        v201.CFrame = Pivot2 * CFrame_Angles2(math_rad_ret2, math_rad_ret3, (math.rad(v204)));
                        v201.Parent = workspace.Thrown;
                        ts:Create(v201, TweenInfo.new(rnum(0.2, 0.5), Enum.EasingStyle.Sine), {
                            Transparency = 1,
                            Size = Vector3.new(82.44, 22.014, 82.44),
                            CFrame = v201.CFrame * CFrame.Angles(0, -2.0943951023931953, 0)
                        }):Play();
                        Debris:AddItem(v201, 1);
                        task.wait(0.03);
                        local _ = i;
                    end;
                end);
                Util:EmitParticlesAlt(v196);
                Debris:AddItem(v196, 4);
                local v205 = workspace:Raycast(char:GetPivot().Position + Vector3.new(0, 1, 0), Vector3.new(-0, -16, -0), BasicParams);

                if v205 then
                    local v206 = Util:ConvertNormalPosToCF(v205.Normal, v205.Position);
                    local u207 = u195.grouncracknoclippinglolo:Clone();
                    u207.CFrame = v206;
                    u207.Parent = workspace.Thrown;
                    task.delay(2, function() -- Line: 2054
                        -- upvalues: ts (ref), u207 (copy), Debris (ref)
                        ts:Create(u207.dekal, TweenInfo.new(0.5), {
                            Transparency = 1
                        }):Play();
                        Debris:AddItem(u207, 1);
                    end);
                end;

                return CONTINUE;
            end,

            KJSpin = function(p208, p209, p210, p211) -- Line: 2073, Name: KJSpin
                -- upvalues: emulateEnvironment (copy), rnum (copy), Util (copy), ts (copy), Debris (copy), CONTINUE (copy)
                local _ = p208.Character.PrimaryPart;
                local v212 = {};
                local u213, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, v212, 5);
                local SpinParticlesOffset = p208.SpinParticlesOffset;
                local BeamOffset = p208.BeamOffset;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u214, u215 = Destruction.RidePart(SpinParticlesOffset.Position);
                local u216 = {};

                local function GenerateSmallRocks(p217, p218) -- Line: 2090
                    -- upvalues: rnum (ref), u213 (copy), u216 (copy), u214 (copy), u215 (copy), Destruction (copy)
                    local v219 = 6.283185307179586 / p218;

                    for i = 1, p218 do
                        local v220 = rnum(0.25, 0.75);
                        local v221 = u213.FloatingRock:Clone();
                        local CFrame_Angles = CFrame.Angles;
                        local v222 = rnum(-180, 180);
                        v221.CFrame = p217 * CFrame_Angles(0, math.rad(v222), 0) * CFrame.new(0, 0, -10);
                        v221.Size = Vector3.new(v220, v220, v220);
                        v221.Anchored = true;
                        v221.CanCollide = false;
                        v221.Massless = true;
                        v221.CanQuery = false;
                        v221.Parent = workspace.Thrown;

                        for _, descendant in pairs(v221:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local v223 = math.random(1, 2) == 1;
                        local v224 = math.random(1, 2) == 1;
                        local v225 = math.random(1, 2) == 1;
                        local v226 = {};
                        local v227 = v219 * i + rnum(0.012421, 0.75);
                        v226.CurrentAngle = math.clamp(v227, 0, 6.283185307179586);
                        v226.LastPosition = v221.Position;
                        v226.InverseAngleX = v223;
                        v226.InverseAngleZ = v224;
                        v226.InverseAngleY = v225;
                        v226.YOffset = rnum(-0.1, 0.1);
                        v226.TossDirection = Vector3.new(0, 0, 0);
                        u216[v221] = v226;

                        if u214 and u215 then
                            local CFrameValue = Instance.new("CFrameValue");
                            CFrameValue.Value = v221.CFrame;
                            u216[v221].Val = CFrameValue;
                            u216[v221].Follow = Destruction.RideFollow(v221, CFrameValue, u214, u215:Inverse(), 1);
                        end;
                    end;
                end;

                local u228 = u213.RUNAROUNDWIND:Clone();
                u228.CFrame = SpinParticlesOffset;
                u228.Parent = workspace.Thrown;
                Util:EnabledAllVisuals(u228);
                local u229 = u213.spinbeam:Clone();
                u229.CFrame = BeamOffset;
                u229.Parent = workspace.Thrown;
                Util:EnabledAllVisuals(u229);
                ts:Create(u229.beam2.Beam, TweenInfo.new(0.66, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    TextureSpeed = 0
                }):Play();
                Util:UnixConnection2(0.66, function(p230) -- Line: 2151
                    -- upvalues: Util (ref), u229 (copy)
                    local v231 = Util:Lerp(0.5, 1, p230);
                    u229.beam2.Beam.Transparency = NumberSequence.new(v231);
                end);
                task.delay(0.66, function() -- Line: 2159
                    -- upvalues: Util (ref), u228 (copy), u229 (copy), Debris (ref)
                    Util:DisableAllVisuals(u228);
                    Util:DisableAllVisuals(u229);
                    Debris:AddItem(u228, 1.5);
                    Debris:AddItem(u229, 1.5);
                end);
                GenerateSmallRocks(SpinParticlesOffset, rnum(10, 14, true));
                local os_clock_ret = os.clock();
                local u232 = nil;
                u232 = game:GetService("RunService").RenderStepped:Connect(function(p233) -- Line: 2169
                    -- upvalues: os_clock_ret (copy), u232 (ref), u216 (copy), rnum (ref), ts (ref), Debris (ref), SpinParticlesOffset (copy)
                    if os.clock() - os_clock_ret <= 0.66 then
                        for i, v in pairs(u216) do
                            local v234 = (v.CurrentAngle + p233 * 30) % 6.283185307179586;
                            local v235;

                            if v.InverseAngleX then
                                v235 = -v234 or v234;
                            else
                                v235 = v234;
                            end;

                            local v236;

                            if v.InverseAngleY then
                                v236 = -v234 or v234;
                            else
                                v236 = v234;
                            end;

                            local v237;

                            if v.InverseAngleZ then
                                v237 = -v234 or v234;
                            else
                                v237 = v234;
                            end;

                            local YOffset = v.YOffset;
                            local v238 = CFrame.new(SpinParticlesOffset.Position) * CFrame.new(math.cos(v234) * 10, YOffset, math.sin(v234) * 10) * CFrame.Angles(math.cos(v235), math.sin(v236), (math.sin(v237)));
                            v.CurrentAngle = v234;

                            if v.Val then
                                v.Val.Value = v238;
                                v.TossDirection = (v.LastPosition - v238.Position).Unit;
                                v.LastPosition = v238.Position;
                            else
                                i.CFrame = v238;
                                v.TossDirection = (v.LastPosition - i.Position).Unit;
                                v.LastPosition = i.Position;
                            end;
                        end;

                        return;
                    end;

                    u232:Disconnect();
                    u232 = nil;

                    for i, v in pairs(u216) do
                        if v.Follow then
                            v.Follow:Disconnect();
                        end;

                        i.Anchored = false;
                        i.CanCollide = true;
                        i.AssemblyLinearVelocity = -v.TossDirection * 50;
                        local v239 = rnum(-30, 30);
                        local v240 = rnum(-30, 30);
                        i.AssemblyAngularVelocity = Vector3.new(v239, v240, rnum(-30, 30));
                        task.delay(1, function() -- Line: 2184
                            -- upvalues: ts (ref), i (copy), Debris (ref)
                            ts:Create(i, TweenInfo.new(0.45), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                            Debris:AddItem(i, 0.47);
                        end);
                        u216[i] = nil;
                    end;
                end);
                table.insert(v212, u232);

                return CONTINUE;
            end,

            KJKick = function(p241, p242, p243, p244) -- Line: 2231, Name: KJKick
                -- upvalues: emulateEnvironment (copy), ray (copy), Util (copy), Debris (copy), ts (copy), CONTINUE (copy)
                local _ = p241.Character.PrimaryPart;
                local v245, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 5);
                local ParticleOffset = p241.ParticleOffset;
                local MeshOffset = p241.MeshOffset;
                local v246 = v245.lastkick:Clone();
                v246.CFrame = ParticleOffset;
                v246.Parent = workspace.Thrown;
                local v247, v248 = ray({
                    dir = Vector3.new(0, -50, 0),
                    orig = ParticleOffset.Position + Vector3.new(0, 1, 0)
                });

                if v247 then
                    v246.smoker.WorldPosition = v248;
                    v246.smoker.smoke.Color = ColorSequence.new(v247.Color);
                else
                    v246.smoker:Destroy();
                end;

                Util:EmitParticlesAlt(v246);
                Debris:AddItem(v246, 2);
                local v249 = v245.lastkickframe:Clone();
                v249.CFrame = MeshOffset;
                v249.Parent = workspace.Thrown;
                ts:Create(v249.Mesh, TweenInfo.new(0.06, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(1, 0, 0)
                }):Play();
                ts:Create(v249, TweenInfo.new(0.06, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    CFrame = v249.CFrame * CFrame.Angles(3.141592653589793, 0, 0)
                }):Play();
                Debris:AddItem(v249, 0.4);

                return CONTINUE;
            end,

            KJUppercut = function(p250, p251, p252, p253) -- Line: 2282, Name: KJUppercut
                -- upvalues: emulateEnvironment (copy), ts (copy), ray (copy), Util (copy), Debris (copy), CONTINUE (copy)
                local _ = p250.Character.PrimaryPart;
                local v254, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 5);
                local CF = p250.CF;
                local ShowaveCF = p250.ShowaveCF;
                local v255 = v254.uppercutimpact:Clone();
                v255.CFrame = CF;
                v255.Parent = workspace.Thrown;
                ts:Create(v255, TweenInfo.new(0.06, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    CFrame = v255.CFrame * CFrame.new(0, 7.076, 0)
                }):Play();
                ts:Create(v255.Mesh, TweenInfo.new(0.06, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0.7, 0, 0)
                }):Play();
                local v256 = v254.uppercutmesh:Clone();
                v256.CFrame = ShowaveCF;
                v256.Parent = workspace.Thrown;
                ts:Create(v256, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    CFrame = v256.CFrame * CFrame.new(-11.931, 0, 0) * CFrame.Angles(-3.141592653589793, 0, 0)
                }):Play();
                ts:Create(v256.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0, 0.6, 0.6)
                }):Play();
                ts:Create(v256.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                local v257, v258 = ray({
                    dir = Vector3.new(0, -50, 0),
                    orig = CF.Position + Vector3.new(0, 1, 0)
                });

                if v257 then
                    local Color = v257.Color;
                    local v259 = v254.UPPERCUTSMOKE:Clone();
                    v259.Size = Vector3.new(5, 5, 5);
                    v259.Position = v258;
                    v259.Parent = workspace.Thrown;
                    v259.UPPERCUTSMOKE["1"].Color = ColorSequence.new(Color);
                    v259.UPPERCUTSMOKE["2"].Color = ColorSequence.new(Color);
                    Util:EmitParticlesAlt(v259);
                    Debris:AddItem(v259, 2);
                end;

                Debris:AddItem(v256, 1);
                Debris:AddItem(v255, 1);

                return CONTINUE;
            end,

            KJPunch = function(p260, p261, p262, p263) -- Line: 2353, Name: KJPunch
                -- upvalues: emulateEnvironment (copy), ts (copy), Debris (copy), ray (copy), smartEmit (copy), CONTINUE (copy)
                local _ = p260.Character.PrimaryPart;
                local v264, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, {}, 5);
                local Start = p260.Start;
                local MeshImpactOffset = p260.MeshImpactOffset;
                local DustOffset = p260.DustOffset;
                local v265 = v264["1and2"]:Clone();
                v265.CFrame = Start;
                v265.Parent = workspace.Thrown;
                local v266 = v264.hit1and2mesh:Clone();
                v266.CFrame = MeshImpactOffset;
                v266.Parent = workspace.Thrown;
                ts:Create(v266.Mesh, TweenInfo.new(0.05), {
                    Scale = Vector3.new(0, 40, 0)
                }):Play();
                ts:Create(v266, TweenInfo.new(0.05), {
                    CFrame = v266.CFrame * CFrame.new(-0.7975234985351562, 5.012999534606934, -12.126739501953125)
                }):Play();
                Debris:AddItem(v266, 0.6);
                local v267 = ray({
                    dir = Vector3.new(0, -20, 0),
                    orig = DustOffset.Position + Vector3.new(0, 1, 0)
                });

                if v267 then
                    local v268 = v264["1and2smoke"]:Clone();
                    v268.CFrame = DustOffset;
                    v268["1and2smoke"]["1"].Color = ColorSequence.new(v267.Color);
                    v268["1and2smoke"]["2"].Color = ColorSequence.new(v267.Color);
                    v268.Parent = workspace.Thrown;

                    for _, descendant in pairs(v268:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"), descendant:GetAttribute("EmitDelay"));
                        end;
                    end;
                end;

                for _, descendant in pairs(v265:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"), descendant:GetAttribute("EmitDelay"));
                    end;
                end;

                Debris:AddItem(v265, 1);
                Debris:AddItem(v266, 1);

                return CONTINUE;
            end,

            SwiftSweep = function(p269, p270, p271, p272) -- Line: 2415, Name: SwiftSweep
                -- upvalues: emulateEnvironment (copy), ts (copy), smartEmit (copy), RenderCrescent (copy), CONTINUE (copy)
                local Character = p269.Character;
                local _ = Character.PrimaryPart;
                local u273 = {};
                local u274, _ = emulateEnvironment(game.ReplicatedStorage.Resources.KJEffects, u273, 5);

                if not p269.Hit then
                    local u275 = u274.SweepCresc:Clone();
                    u275.CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0, -2.632, 0) * CFrame.Angles(0, 0.6981317007977318, 3.141592653589793);
                    u275.Parent = workspace.Thrown;
                    ts:Create(u275.Decal, TweenInfo.new(0.133, Enum.EasingStyle.Linear), {
                        Transparency = 0.8
                    }):Play();
                    task.delay(0.133, function() -- Line: 2483
                        -- upvalues: ts (ref), u275 (copy)
                        ts:Create(u275.Decal, TweenInfo.new(0.217, Enum.EasingStyle.Linear), {
                            Transparency = 1
                        }):Play();
                    end);
                    ts:Create(u275, TweenInfo.new(0.183, Enum.EasingStyle.Linear), {
                        CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0, -2.632, 0) * CFrame.Angles(0, 2.6179938779914944, 3.141592653589793)
                    }):Play();
                    task.delay(0.183, function() -- Line: 2502
                        -- upvalues: ts (ref), u275 (copy), Character (copy)
                        ts:Create(u275, TweenInfo.new(0.167, Enum.EasingStyle.Linear), {
                            CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0, -2.632, 0) * CFrame.Angles(0, 4.886921905584122, 3.141592653589793)
                        }):Play();
                    end);
                    task.delay(0.033, function() -- Line: 2513
                        -- upvalues: u274 (copy), Character (copy), ts (ref)
                        local u276 = u274.particlespinner:Clone();
                        u276.CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(0, 0.1484577061746377, 0);
                        u276.Parent = workspace.Thrown;
                        u276.Attachment.ParticleEmitter.Enabled = true;
                        u276.Attachment.rocks.Enabled = true;
                        ts:Create(u276, TweenInfo.new(0.167, Enum.EasingStyle.Linear), {
                            CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0, -2.632, 0) * CFrame.Angles(0, 2.9670597283903604, 0)
                        }):Play();
                        task.delay(0.167, function() -- Line: 2532
                            -- upvalues: u276 (copy)
                            u276.Attachment.ParticleEmitter.Enabled = false;
                            u276.Attachment.rocks.Enabled = false;
                            game:GetService("Debris"):AddItem(u276, 9);
                        end);
                    end);

                    return CONTINUE;
                end;

                local v277 = u274.FollowUpCresc:Clone();
                local v278 = u274.SweepHitMesh:Clone();
                v278.CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(2.16400146484375, -2.9619998931884766, -4.4180297851562) * CFrame.Angles(0, 0, -1.5707963267948966);
                v278.Parent = workspace.Thrown;
                ts:Create(v278.Mesh, TweenInfo.new(0.133, Enum.EasingStyle.Linear), {
                    Scale = Vector3.new(0, 20, 0)
                }):Play();
                ts:Create(v278, TweenInfo.new(0.133, Enum.EasingStyle.Linear), {
                    CFrame = Character.HumanoidRootPart.CFrame * CFrame.new(0.5640029907226562, -2.9619998931884766, -4.41802978515625) * CFrame.Angles(0, 0, -1.5707963267948966)
                }):Play();
                task.delay(0.083, function() -- Line: 2450
                    -- upvalues: u273 (copy), Character (copy), smartEmit (ref)
                    local v279 = game.ReplicatedStorage.Resources.KJEffects.LegSweepHit.Hit:Clone();
                    table.insert(u273, v279);
                    v279.Parent = Character.HumanoidRootPart;
                    smartEmit(v279["15"], v279["15"].Name);
                    game:GetService("Debris"):AddItem(v279, 0.5);
                end);
                RenderCrescent(Character, "FollowUpKick", 1, v277);
            end
        };
    end)(), (function(...) -- Line: 2546
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local sfx = Shared.sfx;
        local ray = Shared.ray;
        local bezier = Shared.bezier;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            DeathFX2 = function(u280, p281, p282, p283) -- Line: 2571, Name: DeathFX2
                -- upvalues: emulateEnvironment (copy), ts (copy), rnum (copy), PlayAttachment (copy), CONTINUE (copy)
                local Character = u280.Character;

                if not Character then
                    return;
                end;

                local v284 = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart;

                if v284 then
                    local v285 = {};
                    local v286, v287 = emulateEnvironment(game.ReplicatedStorage.Resources.DeathEffect, v285, 5);

                    local function setCharacterFullyHidden(p288) -- Line: 2585
                        for _, descendant in pairs(p288:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1;
                            elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                descendant.Transparency = 1;
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                                descendant.Rate = 0;
                            end;
                        end;

                        for _, descendant in pairs(p288:GetDescendants()) do
                            if descendant:IsA("Motor6D") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    local u290 = (function(p289) -- Line: 2603, Name: getShatterColor
                        if typeof(p289) == "Color3" then
                            return p289;
                        end;

                        if typeof(p289) ~= "Vector3" then
                            return Color3.fromRGB(96, 120, 255);
                        end;

                        local Color3_fromRGB = Color3.fromRGB;
                        local math_floor_ret = math.floor(p289.X);
                        local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
                        local math_floor_ret2 = math.floor(p289.Y);
                        local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 255);
                        local math_floor_ret3 = math.floor(p289.Z);

                        return Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(math_floor_ret3, 0, 255)));
                    end)(u280.Color);
                    local Vector3_new_ret = Vector3.new(u290.R, u290.G, u290.B);
                    local u291;

                    if u280 then
                        if u280.UseCustomMoveShatterOverrides == true then
                            u291 = workspace:GetAttribute("CustomMovesEnabled") == true;
                        else
                            u291 = false;
                        end;
                    else
                        u291 = u280;
                    end;

                    local function recolorTemplateVisuals(p292) -- Line: 2620
                        -- upvalues: u290 (copy), u291 (copy), Vector3_new_ret (copy)
                        if p292:IsA("BasePart") then
                            p292.Color = u290;

                            return;
                        end;

                        if u291 == true and (p292:IsA("Decal") or p292:IsA("Texture")) then
                            p292.Color3 = u290;

                            return;
                        end;

                        if p292:IsA("ParticleEmitter") or (p292:IsA("Trail") or p292:IsA("Beam")) then
                            p292.Color = ColorSequence.new(u290);

                            return;
                        end;

                        if p292:IsA("PointLight") or (p292:IsA("SpotLight") or p292:IsA("SurfaceLight")) then
                            p292.Color = u290;

                            return;
                        end;

                        if p292:IsA("FileMesh") or p292:IsA("SpecialMesh") then
                            p292.VertexColor = Vector3_new_ret;
                        end;
                    end;

                    local v294 = u291 and function(u293) -- Line: 2642
                        -- upvalues: Vector3_new_ret (copy)
                        if not (u293 and u293:IsA("BasePart")) then
                            return;
                        end;

                        if u293.Name ~= "Head" and u293:GetAttribute("__CustomMoveShatterAccessoryHandle") ~= true then
                            return;
                        end;

                        if u293:IsA("MeshPart") then
                            local success, result = pcall(function() -- Line: 2655
                                -- upvalues: u293 (copy)
                                return u293.TextureID;
                            end);

                            if success and (type(result) == "string" and result ~= "") then
                                pcall(function() -- Line: 2659
                                    -- upvalues: u293 (copy)
                                    u293.TextureID = "";
                                end);
                            end;
                        end;

                        for _, descendant in pairs(u293:GetDescendants()) do
                            if descendant:IsA("SurfaceAppearance") then
                                descendant:Destroy();
                            elseif descendant:IsA("FileMesh") or descendant:IsA("SpecialMesh") then
                                local success, result = pcall(function() -- Line: 2669
                                    -- upvalues: descendant (copy)
                                    return descendant.TextureId;
                                end);

                                if success and (type(result) == "string" and result ~= "") then
                                    pcall(function() -- Line: 2673
                                        -- upvalues: descendant (copy)
                                        descendant.TextureId = "";
                                    end);
                                end;

                                descendant.VertexColor = Vector3_new_ret;
                            end;
                        end;
                    end;
                    shared.sfx({
                        SoundId = "rbxassetid://16748133819",
                        Volume = 2,
                        CFrame = v284.CFrame
                    }):Play();
                    local u295 = false;
                    local u301 = (function(p296) -- Line: 2691, Name: FakeClone
                        -- upvalues: Character (copy), u295 (ref), u280 (copy), u291 (copy)
                        local Model = Instance.new("Model");
                        local v297 = false;

                        for _, descendant in pairs(p296:GetDescendants()) do
                            local v298 = true;

                            if Character:IsA("Model") and tostring(Character) == "Mech" then
                                u295 = true;

                                if descendant:IsA("BasePart") then
                                    local v299 = (shared.OnScreen(descendant.Position) or (u280.Forced or p296 == game.Players.LocalPlayer.Character)) and true or false;

                                    if descendant.Size.X > 1 and (descendant.Size.Y > 1 and (descendant.Size.Z > 1 and v299)) then
                                        if not v297 then
                                            game.Debris:AddItem(Model, 3);
                                            v297 = true;
                                        end;
                                    else
                                        v298 = false;
                                    end;
                                end;
                            end;

                            if descendant:IsA("BasePart") and v298 then
                                local v300 = descendant:Clone();

                                if u291 and descendant:FindFirstAncestorWhichIsA("Accessory") ~= nil then
                                    v300:SetAttribute("__CustomMoveShatterAccessoryHandle", true);
                                end;

                                for _, descendant2 in pairs(v300:GetDescendants()) do
                                    if descendant2:IsA("Motor6D") or (descendant2:IsA("ParticleEmitter") or (descendant2:GetAttribute("Cosmetic") or (descendant2:IsA("Weld") or (descendant2:IsA("BallSocketConstraint") or (descendant2:IsA("BillboardGui") or descendant2:IsA("Sound")))))) then
                                        descendant2:Destroy();
                                    end;
                                end;

                                v300.Anchored = true;
                                v300.CollisionGroup = "nocol";
                                v300.CanQuery = false;
                                v300.CanTouch = false;
                                v300.Parent = Model;

                                if descendant.Name == "HumanoidRootPart" then
                                    Model.PrimaryPart = v300;
                                end;
                            end;
                        end;

                        return Model;
                    end)(Character);

                    if not u295 then
                        setCharacterFullyHidden(Character);
                    end;

                    for _, descendant in pairs(u301:GetDescendants()) do
                        if descendant:IsA("BallSocketConstraint") then
                            descendant:Destroy();
                        end;

                        local v302;

                        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                            descendant.Transparency = 1;
                            descendant.Material = Enum.Material.Neon;
                            descendant.Color = u290;
                            local v303 = descendant:FindFirstChildOfClass("FileMesh");

                            if v303 then
                                v303.VertexColor = Vector3_new_ret;
                            end;

                            if v294 then
                                v294(descendant);
                            end;

                            ts:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                Transparency = 0
                            }):Play();
                            local v304 = descendant:FindFirstChildOfClass("SpecialMesh");

                            if v304 then
                                v304.TextureId = "";
                                v304.VertexColor = Vector3_new_ret;
                                local v305 = v286.Template:Clone();
                                recolorTemplateVisuals(v305);
                                v302 = descendant;

                                for _, descendant2 in pairs(v305:GetDescendants()) do
                                    recolorTemplateVisuals(descendant2);
                                end;

                                v305.Parent = v302;
                            else
                                v302 = descendant;
                            end;
                        else
                            v302 = descendant;
                        end;

                        if v302:IsA("Decal") or v302:IsA("Texture") then
                            v302.Transparency = 1;
                        end;
                    end;

                    u301.Parent = workspace.Thrown;
                    table.insert(v285, u301);
                    u301:ScaleTo(1.05);

                    if u280.Stay then
                        task.spawn(function() -- Line: 2786
                            -- upvalues: u301 (copy), Character (copy)
                            local v306 = tick();

                            while tick() - v306 < 0.25 and task.wait() do
                                for _, descendant in pairs(u301:GetDescendants()) do
                                    if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                                        local v307 = Character:FindFirstChild(descendant.Name, true);

                                        if v307 then
                                            descendant.CFrame = v307.CFrame;
                                        end;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    if u295 then
                        task.delay(1e-6, function() -- Line: 2802
                            -- upvalues: Character (copy)
                            Character:Destroy("");
                        end);
                    end;

                    task.wait(0.25);
                    local v308 = { -11, 11 };
                    local u309 = {};

                    for _, descendant in pairs(u301:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                            local v310 = descendant.CFrame * CFrame.new(rnum(v308[1], v308[2]), rnum(0, v308[2] / 2), rnum(v308[1], v308[2]));
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(0, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(0, 360);
                            u309[descendant] = v310 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        end;
                    end;

                    for i, _ in pairs(u309) do
                        local v311 = i:FindFirstChildOfClass("SpecialMesh");
                        local v312 = rnum(1, 2);

                        if v311 then
                            ts:Create(v311, TweenInfo.new(v312, Enum.EasingStyle.Exponential), {
                                Scale = Vector3.new(0, 0, 0)
                            }):Play();
                        else
                            ts:Create(i, TweenInfo.new(v312, Enum.EasingStyle.Exponential), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                        end;

                        game.Debris:AddItem(i, v312);
                    end;

                    local v313 = v287._maid:give(v286.Brother:Clone());
                    v313:SetPrimaryPartCFrame(v284.CFrame);
                    v313:ScaleTo(0.5);
                    v313.Parent = workspace.Thrown;
                    PlayAttachment(v313);
                    task.spawn(function() -- Line: 2837
                        -- upvalues: u309 (copy)
                        local v314 = tick();

                        while tick() - v314 < 3 do
                            for i, v in pairs(u309) do
                                i.CFrame = i.CFrame:Lerp(v, 0.1);
                            end;

                            game:GetService("RunService").Heartbeat:Wait();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            DeathFX = function(u315, p316, p317, p318) -- Line: 2853, Name: DeathFX
                -- upvalues: emulateEnvironment (copy), ts (copy), rnum (copy), PlayAttachment (copy), CONTINUE (copy)
                local Character = u315.Character;
                Character:SetAttribute("deathfxed", true);

                if not (Character:GetAttribute("BreakJointed") or (Character:FindFirstChild("Mech") or Character:GetAttribute("deathfxed"))) then
                    local PrimaryPart = Character.PrimaryPart;
                    local v319 = {};
                    local v320, v321 = emulateEnvironment(game.ReplicatedStorage.Resources.DeathEffect, v319, 5);
                    shared.sfx({
                        SoundId = "rbxassetid://16748133819",
                        Volume = 2,
                        CFrame = PrimaryPart.CFrame
                    }):Play();
                    local u322 = false;
                    local u323 = {
                        Sword = true,
                        Cannon = true,
                        SpiderLegs = true
                    };
                    local u335 = (function(p324) -- Line: 2874, Name: FakeClone
                        -- upvalues: u322 (ref), u315 (copy), u323 (copy)
                        local Model = Instance.new("Model");
                        local v325 = false;
                        local v326 = p324:IsA("Model") and tostring(p324) == "Mech";
                        local v327 = p324 == game.Players.LocalPlayer.Character;
                        local Descendants = p324:GetDescendants();

                        for i = 1, #Descendants do
                            local v328 = Descendants[i];
                            local v329 = true;

                            if v326 then
                                u322 = true;

                                if v328:IsA("BasePart") then
                                    local v330 = (shared.OnScreen(v328.Position) or (u315.Forced or v327)) and true or false;
                                    local Size = v328.Size;

                                    if Size.X > 1 and (Size.Y > 1 and (Size.Z > 1 and v330)) then
                                        if not v325 then
                                            game.Debris:AddItem(Model, 3);
                                            v325 = true;
                                        end;
                                    else
                                        v329 = false;
                                    end;
                                end;
                            end;

                            local v331;

                            if v329 and (v328:IsA("BasePart") and not u323[v328.Name]) then
                                local v332 = v328:Clone();
                                local Descendants2 = v332:GetDescendants();
                                v331 = i;

                                for i2 = 1, #Descendants2 do
                                    local v333 = Descendants2[i2];
                                    local v334;

                                    if v333:IsA("Motor6D") or (v333:IsA("ParticleEmitter") or (v333:IsA("Weld") or (v333:IsA("BallSocketConstraint") or (v333:IsA("BillboardGui") or (v333:IsA("Sound") or v333:GetAttribute("Cosmetic")))))) then
                                        v333:Destroy();
                                        v334 = i2;
                                    else
                                        v334 = i2;
                                    end;
                                end;

                                v332.Anchored = true;
                                v332.CollisionGroup = "nocol";
                                v332.CanQuery = false;
                                v332.CanTouch = false;
                                v332.Parent = Model;

                                if v328.Name == "HumanoidRootPart" then
                                    Model.PrimaryPart = v328;
                                end;
                            else
                                v331 = i;
                            end;
                        end;

                        return Model;
                    end)(Character);
                    local Neon = Enum.Material.Neon;
                    local Color3_fromRGB_ret = Color3.fromRGB(96, 120, 255);
                    local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Sine);
                    local Descendants = u335:GetDescendants();
                    local u336 = {};
                    local u337 = 0;
                    local u338 = {};

                    for i = 1, #Descendants do
                        local v339 = Descendants[i];
                        local v340;

                        if v339:IsA("BallSocketConstraint") then
                            v339:Destroy();
                            v340 = i;
                        elseif v339:IsA("BasePart") then
                            if v339.Name == "HumanoidRootPart" or u323[v339.Name] then
                                v340 = i;
                            else
                                v339.Transparency = 1;
                                v339.Material = Neon;
                                v339.Color = Color3_fromRGB_ret;
                                ts:Create(v339, TweenInfo_new_ret, {
                                    Transparency = 0
                                }):Play();
                                local v341 = v339:FindFirstChildOfClass("SpecialMesh");

                                if v341 then
                                    v341.TextureId = "";
                                    v320.Template:Clone().Parent = v339;
                                end;

                                local v342 = v339.CFrame * CFrame.new(rnum(-11, 11), rnum(0, 5.5), rnum(-11, 11));
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(0, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(0, 360);
                                u336[v339] = v342 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                u337 = u337 + 1;
                                u338[u337] = v339;
                                v340 = i;
                            end;
                        elseif v339:IsA("Decal") then
                            v339.Transparency = 1;
                            v340 = i;
                        else
                            v340 = i;
                        end;
                    end;

                    u335.Parent = workspace.Thrown;
                    table.insert(v319, u335);
                    u335:ScaleTo(1.05);

                    if u315.Stay then
                        task.spawn(function() -- Line: 2989
                            -- upvalues: u335 (copy), Character (copy)
                            local Descendants2 = u335:GetDescendants();
                            local v343 = 0;
                            local v344 = {};

                            for i = 1, #Descendants2 do
                                local v345 = Descendants2[i];
                                local v346;

                                if v345:IsA("BasePart") and v345.Name ~= "HumanoidRootPart" then
                                    local v347 = Character:FindFirstChild(v345.Name, true);

                                    if v347 then
                                        v343 = v343 + 1;
                                        v344[v343] = {
                                            clone = v345,
                                            source = v347
                                        };
                                        v346 = i;
                                    else
                                        v346 = i;
                                    end;
                                else
                                    v346 = i;
                                end;
                            end;

                            local v348 = tick();

                            while tick() - v348 < 0.25 and task.wait() do
                                for i = 1, v343 do
                                    local v349 = v344[i];
                                    local v350;

                                    if v349.source.Parent then
                                        v349.clone.CFrame = v349.source.CFrame;
                                        v350 = i;
                                    else
                                        v350 = i;
                                    end;
                                end;
                            end;
                        end);
                    end;

                    if u322 then
                        task.delay(1e-6, function() -- Line: 3017
                            -- upvalues: Character (copy)
                            Character:Destroy();
                        end);
                    end;

                    task.wait(0.25);

                    if not (u322 or u315.notransparency) then
                        local Descendants2 = Character:GetDescendants();

                        for i = 1, #Descendants2 do
                            local v351 = Descendants2[i];
                            local v352;

                            if v351:IsA("BasePart") or v351:IsA("Decal") then
                                v351.Transparency = 1;
                                v352 = i;
                            elseif v351:IsA("ParticleEmitter") then
                                v351.Enabled = false;
                                v351.Rate = 0;
                                v352 = i;
                            elseif v351:IsA("Motor6D") then
                                v351.Enabled = false;
                                v352 = i;
                            else
                                v352 = i;
                            end;
                        end;
                    end;

                    for i = 1, u337 do
                        local v353 = u338[i];
                        local v354 = rnum(1, 2);
                        local TweenInfo_new_ret2 = TweenInfo.new(v354, Enum.EasingStyle.Exponential);
                        local v355 = v353:FindFirstChildOfClass("SpecialMesh");

                        if v355 then
                            ts:Create(v355, TweenInfo_new_ret2, {
                                Scale = Vector3.new(0, 0, 0)
                            }):Play();
                        else
                            ts:Create(v353, TweenInfo_new_ret2, {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                        end;

                        game.Debris:AddItem(v353, v354);
                        local _ = i;
                    end;

                    local v356 = v321._maid:give(v320.Brother:Clone());
                    v356:SetPrimaryPartCFrame(PrimaryPart.CFrame);
                    v356:ScaleTo(0.5);
                    v356.Parent = workspace.Thrown;
                    PlayAttachment(v356);
                    task.spawn(function() -- Line: 3062
                        -- upvalues: u337 (ref), u338 (copy), u336 (copy)
                        local v357 = tick();

                        while tick() - v357 < 3 do
                            for i = 1, u337 do
                                local v358 = u338[i];
                                local v359;

                                if v358.Parent then
                                    v358.CFrame = v358.CFrame:Lerp(u336[v358], 0.1);
                                    v359 = i;
                                else
                                    v359 = i;
                                end;
                            end;

                            task.wait(0.033);
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            PurpleAwaken = function(u360, p361, p362, p363) -- Line: 3080, Name: PurpleAwaken
                -- upvalues: emulateEnvironment (copy), plr (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), PlayTween (copy), PlayMesh (copy), CONTINUE (copy)
                local char = u360.char;
                local _ = u360.id;
                local PrimaryPart = char.PrimaryPart;
                local u364, u365 = emulateEnvironment(game.ReplicatedStorage.Resources.Dragon, {}, 10);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local _ = workspace.Thrown;
                local Random_new_ret = Random.new();

                if char == plr.Character or shared.cull.work(u360.cfr.Position, 150) then
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u366 = Destruction.RideKeep(u360.cfr);
                    Shared.RideCapture(PrimaryPart, 7);

                    if char == plr.Character then
                        TweenService:Create(plr, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            CameraMinZoomDistance = 37.5
                        }):Play();
                    end;

                    local u367 = u364.Dragon:Clone();
                    local ObjectValue = Instance.new("ObjectValue");
                    ObjectValue.Value = u367;
                    ObjectValue.Name = "DragonCamera";
                    ObjectValue.Parent = char;

                    for _, descendant in pairs(u367:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = 1;
                        end;
                    end;

                    u367.Parent = workspace.Thrown;
                    char:PivotTo(u360.cfr);
                    u367:PivotTo(u360.cfr * CFrame.new(0.000137329102, 10.4784584, 20.4187012));
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://18464381078";
                    local v368 = u367.AnimationController:LoadAnimation(Animation);
                    v368:Play(0);
                    v368:Stop(0);
                    shared.sfx({
                        SoundId = "rbxassetid://18435322138",
                        Volume = 10,
                        Parent = u367.RootPart.Root.LowerJaw.LowerMouth
                    }):Play();

                    if u360.sound then
                        u360.sound.Parent = u367.RootPart.Root.LowerJaw.LowerMouth;
                    end;

                    for i = 1, 2 do
                        shared.sfx({
                            SoundId = "rbxassetid://18435420513",
                            Volume = 10,
                            Parent = u367.RootPart.Root.LowerJaw.LowerMouth
                        }):Play();
                        local _ = i;
                    end;

                    local u369 = u365._maid:give(u364.Brand:Clone());
                    u369:PivotTo(u360.cfr * CFrame.new(0, 0, -15));
                    u369.Parent = workspace_Thrown;
                    local u370 = {};
                    task.delay(0.1, function() -- Line: 3154
                        -- upvalues: u365 (copy), u364 (copy), u370 (copy), workspace_Thrown (copy), LifeScale (ref), PlayAttachment (ref), u367 (copy)
                        for i = 1, 2 do
                            local u371 = u365._maid:give(u364.Eye:Clone());

                            if i == 1 then
                                u371.Name = "Left";
                            else
                                u371.Name = "Right";
                            end;

                            table.insert(u370, u371);
                            u371.Parent = workspace_Thrown;
                            task.delay(0.3, function() -- Line: 3166
                                -- upvalues: LifeScale (ref), u371 (copy), PlayAttachment (ref), i (copy), u367 (ref)
                                LifeScale({
                                    Scale = 0.5,
                                    FX = u371
                                });
                                PlayAttachment(u371);

                                if i == 1 then
                                    shared.sfx({
                                        SoundId = "rbxassetid://18432749286",
                                        Volume = 5,
                                        Parent = u367.RootPart.Root.LowerJaw.LowerMouth
                                    }):Play();
                                end;
                            end);
                            local _ = i;
                        end;

                        task.spawn(function() -- Line: 3180
                            -- upvalues: u367 (ref), u370 (ref)
                            tick();

                            while u367.Parent do
                                for _, v in pairs(u370) do
                                    if v.Name == "Left" then
                                        v.CFrame = u367.RootPart.Root.LowerJaw.WorldCFrame * CFrame.new(5, -5, 5);
                                    else
                                        v.CFrame = u367.RootPart.Root.LowerJaw.WorldCFrame * CFrame.new(-5, -5, 5);
                                    end;
                                end;

                                task.wait();
                            end;
                        end);
                    end);
                    task_wait(0.5);
                    v368:Play();
                    local u372 = u365._maid:give(u364.Elden:Clone());
                    u372:ScaleTo(3);
                    u372.Parent = workspace_Thrown;
                    Able({
                        On = true,
                        FX = u372
                    });
                    task.delay(0.2, function() -- Line: 3207
                        -- upvalues: PlayAttachment (ref), u372 (copy)
                        PlayAttachment(u372);
                    end);
                    local u373 = u365._maid:give(u364.Roar:Clone());
                    u373:SetPrimaryPartCFrame(u367.PrimaryPart.Root.UpperMouth.WorldCFrame);
                    u373:ScaleTo(25);
                    Able({
                        On = false,
                        FX = u373
                    });
                    u373.Parent = workspace_Thrown;
                    task.delay(0.5, function() -- Line: 3220
                        -- upvalues: u370 (copy), Able (ref), u369 (copy), task_wait (copy), PlayTween (ref)
                        for _, v in pairs(u370) do
                            Able({
                                FX = v
                            });
                        end;

                        Able({
                            On = false,
                            FX = u369
                        });
                        task_wait(0.5);

                        for _, descendant in pairs(u369:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                PlayTween(descendant, {
                                    Time = 0.25,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.25);
                            end;
                        end;
                    end);
                    local u374 = 2.8;
                    task.spawn(function() -- Line: 3237
                        -- upvalues: u367 (copy), u372 (copy), u373 (copy), u364 (copy), Random_new_ret (copy), PlayMesh (ref), PrimaryPart (copy), u374 (ref)
                        local v375 = tick();
                        local v376 = 0;
                        local v377 = 0;

                        while u367.Parent and tick() - v375 < 4.4 do
                            v376 = v376 + 1;
                            u372:PivotTo(u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -4, -5) * CFrame.Angles(-1.7453292519943295, 0, 0));
                            u373:SetPrimaryPartCFrame(u367.PrimaryPart.Root.UpperMouth.WorldCFrame * CFrame.new(0, 4, -9));

                            if v376 % 4 == 0 then
                                for i = 1, 2 do
                                    local v378 = u364.WindPurp:Clone();
                                    v378:ScaleTo(Random_new_ret:NextNumber(2, 3) * 0.6);
                                    local v379 = {
                                        T = 0,
                                        Rider = PrimaryPart,
                                        Model = v378
                                    };
                                    local v380 = u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, 15, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v381 = Random_new_ret:NextNumber(-15, 15);
                                    local math_rad_ret = math.rad(v381);
                                    local v382 = Random_new_ret:NextNumber(0, 360);
                                    local math_rad_ret2 = math.rad(v382);
                                    local v383 = Random_new_ret:NextNumber(-15, 15);
                                    v379.Anchor = v380 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v383)));
                                    v379.Info = TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.27), Enum.EasingStyle.Sine);
                                    PlayMesh(v379);
                                    local _ = i;
                                end;
                            end;

                            if v376 % 3 == 0 and (tick() - v375 > 3.8 and tick() - v377 > 0.1) then
                                v377 = tick();
                                local v384, v385, v386 = u367.RootPart.Root.UpperHair.WorldCFrame:ToOrientation();
                                local v387 = CFrame.new(u367.RootPart.Root.UpperHair.WorldCFrame.Position) * CFrame.Angles(0, v385, 0) * CFrame.new(-40, 0, 0) * CFrame.Angles(v384, 0, v386);
                                local v388 = u364.WindFirst:Clone();
                                v388:ScaleTo(u374 * 1);
                                v388.Start.Decal.Transparency = 0.8;
                                PlayMesh({
                                    Rider = PrimaryPart,
                                    Model = v388,
                                    Anchor = v387 * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                                    Info = TweenInfo.new(0.85, Enum.EasingStyle.Sine)
                                });
                                local v389 = u364.SecondWind:Clone();
                                v389:ScaleTo(u374 * 1);
                                v389.Start.Decal.Transparency = 0.8;
                                PlayMesh({
                                    Rider = PrimaryPart,
                                    Model = v389,
                                    Anchor = v387 * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                                    Info = TweenInfo.new(0.45, Enum.EasingStyle.Sine)
                                });
                            end;

                            task.wait();
                        end;
                    end);
                    local u390 = require(char.CharacterHandler:FindFirstChild("AnimationPlayer") or char.CharacterHandler:WaitForChild("AnimationPlayer"));

                    local function u392(p391) -- Line: 3278
                        -- upvalues: u390 (copy), char (copy)
                        return u390.playAnimation(game.FindFirstChild(char, "Humanoid"), p391);
                    end;

                    task.spawn(function() -- Line: 3283
                        -- upvalues: task_wait (copy), char (copy), plr (ref), TweenService (copy), u360 (copy), u367 (copy), Shared (ref), u364 (copy), PrimaryPart (copy), PlayMesh (ref), Random_new_ret (copy), Able (ref), u369 (copy)
                        task_wait(2.2);

                        if char == plr.Character then
                            TweenService:Create(plr, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                CameraMinZoomDistance = 75
                            }):Play();
                        end;

                        for i = 1, 25 do
                            if plr.Character == u360.char or (plr.Character.PrimaryPart.Position - u367.PrimaryPart.Position).magnitude <= 100 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2
                                });
                            end;

                            local v393 = 3;
                            local v394 = u364.Wind1:Clone();
                            v394:ScaleTo(v393 / 10 * 2.5 + 1);
                            local v395 = u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, PrimaryPart.Size.Y * 6 * 2.5, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v394:SetPrimaryPartCFrame(v395 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                            PlayMesh({
                                T = 1,
                                Rider = PrimaryPart,
                                Model = v394,
                                Info = TweenInfo.new(v393 * 0.25, Enum.EasingStyle.Exponential)
                            });
                            local v396 = u364.Wind22:Clone();
                            v396:ScaleTo(v393 / 10 * 2.5 + 0.45);
                            local v397 = u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, PrimaryPart.Size.Y * -3 * 2.5, 0);
                            local CFrame_Angles2 = CFrame.Angles;
                            local math_random_ret2 = math.random(0, 360);
                            v396:SetPrimaryPartCFrame(v397 * CFrame_Angles2(-0.2617993877991494, math.rad(math_random_ret2), 1.5707963267948966));
                            PlayMesh({
                                T = 1,
                                Rider = PrimaryPart,
                                Model = v396,
                                Info = TweenInfo.new(v393 * 0.15, Enum.EasingStyle.Exponential)
                            });
                            local v398 = u364.WindTime:Clone();
                            v398:ScaleTo(Random_new_ret:NextNumber(2, 3) * 1.2);
                            local v399 = {
                                T = 0.95,
                                Rider = PrimaryPart,
                                Model = v398
                            };
                            local v400 = u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -15, 0);
                            local CFrame_Angles3 = CFrame.Angles;
                            local v401 = Random_new_ret:NextNumber(-15, 15);
                            local math_rad_ret = math.rad(v401);
                            local v402 = Random_new_ret:NextNumber(0, 360);
                            local math_rad_ret2 = math.rad(v402);
                            local v403 = Random_new_ret:NextNumber(-15, 15);
                            v399.Anchor = v400 * CFrame_Angles3(math_rad_ret, math_rad_ret2, (math.rad(v403)));
                            v399.Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.37), Enum.EasingStyle.Sine);
                            PlayMesh(v399);
                            local v404 = u364.WindTime:Clone();
                            v404:ScaleTo(Random_new_ret:NextNumber(2, 4) * 1.2);
                            local v405 = {
                                T = 0.85,
                                Rider = PrimaryPart,
                                Model = v404
                            };
                            local v406 = u367.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -15, 0);
                            local CFrame_Angles4 = CFrame.Angles;
                            local v407 = Random_new_ret:NextNumber(-75, 75);
                            local math_rad_ret3 = math.rad(v407);
                            local v408 = Random_new_ret:NextNumber(0, 360);
                            local math_rad_ret4 = math.rad(v408);
                            local v409 = Random_new_ret:NextNumber(-75, 75);
                            v405.Anchor = v406 * CFrame_Angles4(math_rad_ret3, math_rad_ret4, (math.rad(v409)));
                            v405.Info = TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.37), Enum.EasingStyle.Sine);
                            PlayMesh(v405);
                            task_wait(0.05);
                            local _ = i;
                        end;

                        Able({
                            On = false,
                            FX = u369
                        });
                    end);
                    task_wait(0.1);

                    for _, child in pairs(u367:GetChildren()) do
                        if child:IsA("BasePart") then
                            child.Transparency = 1;

                            if child == u367.PrimaryPart or (string.match(string.lower(child.Name), "outline") or child.Name == "Eyes") then
                                if child.Name == "Eyes" then
                                    task.delay(0.3, function() -- Line: 3334
                                        -- upvalues: TweenService (copy), child (copy)
                                        TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Transparency = 0
                                        }):Play();
                                    end);
                                end;
                            else
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                            end;
                        end;
                    end;

                    u374 = 7;
                    task.delay(3.7, function() -- Line: 3344
                        -- upvalues: Destruction (copy), u366 (copy), PrimaryPart (copy)
                        for i = 1, 2 do
                            shared.sfx({
                                SoundId = "rbxassetid://18432748928",
                                Volume = 10,
                                CFrame = Destruction.RideGet(u366) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -20)
                            }):Play();
                            local _ = i;
                        end;
                    end);
                    task.delay(4, function() -- Line: 3353
                        -- upvalues: u360 (copy), char (copy), plr (ref), u392 (copy), ObjectValue (copy), u365 (copy), u364 (copy), Destruction (copy), u366 (copy), PrimaryPart (copy), LifeScale (ref), workspace_Thrown (copy), Shared (ref), PlayAttachment (ref), Able (ref), u372 (copy), u374 (ref), PlayMesh (ref)
                        if u360.sound then
                            u360.sound.Parent = char.PrimaryPart;
                        end;

                        if plr.Character == char then
                            u392(18435383478):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://18435583964",
                                Volume = 2,
                                Parent = char.Torso
                            }):Play();
                            plr.CameraMinZoomDistance = 0.5;
                        end;

                        ObjectValue:Destroy();
                        local v410 = u365._maid:give(u364.Explosion:Clone());
                        v410:SetPrimaryPartCFrame(Destruction.RideGet(u366) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -20));

                        if plr.Character == char then
                            char:PivotTo(v410.PrimaryPart.CFrame + Vector3.new(0, 4, 0));

                            if Destruction.RideOf and (Destruction.RideStep and Destruction.RideOf(PrimaryPart)) then
                                local u411 = Destruction.RideKeep(v410.PrimaryPart.CFrame + Vector3.new(0, 4, 0));
                                local os_clock_ret = os.clock();
                                local u412 = nil;
                                local u413 = nil;
                                u413 = Destruction.RideStep(char, function() -- Line: 3380
                                    -- upvalues: PrimaryPart (ref), Destruction (ref), os_clock_ret (copy), u412 (ref), u413 (ref), u411 (copy)
                                    if not (PrimaryPart.Parent and (Destruction.RideOf(PrimaryPart) and (os.clock() - os_clock_ret <= 4 and (not u412 or os.clock() - u412 <= 0.5)))) then
                                        u413.Disconnect();

                                        return;
                                    end;

                                    if not (u412 or PrimaryPart.Anchored) then
                                        u412 = os.clock();
                                    end;

                                    PrimaryPart.CFrame = Destruction.RideGet(u411);
                                    PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                end);
                            end;
                        end;

                        LifeScale({
                            Scale = 2,
                            FX = v410.GoodWind
                        });
                        LifeScale({
                            Scale = 2.5,
                            FX = v410.Part
                        });
                        v410.Parent = workspace_Thrown;
                        Shared.RidePin(v410, PrimaryPart, 5, true);
                        PlayAttachment(v410);
                        Able({
                            On = false,
                            FX = u372
                        });
                        local CFrame2 = v410.PrimaryPart.CFrame;
                        local v414 = u364.WindFirst:Clone();
                        v414:ScaleTo(u374 * 1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v414,
                            Anchor = CFrame2 * CFrame.new(0, u374 * 9, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(3.995, Enum.EasingStyle.Exponential)
                        });
                        local v415 = u364.SecondWind:Clone();
                        v415:ScaleTo(u374 * 1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v415,
                            Anchor = CFrame2 * CFrame.new(0, u374 * 8, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(2.115, Enum.EasingStyle.Exponential)
                        });
                        local v416 = u364.Mesh:Clone();
                        v416:ScaleTo(u374 * 1);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v416,
                            Anchor = CFrame2 * CFrame.new(0, 17, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(3.5250000000000004, Enum.EasingStyle.Exponential)
                        });
                        local v417 = u364.Mesh2:Clone();
                        v417:ScaleTo(u374 * 0.7);
                        PlayMesh({
                            Rider = PrimaryPart,
                            Model = v417,
                            Anchor = CFrame2 * CFrame.new(0, 27, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(3.5250000000000004, Enum.EasingStyle.Exponential)
                        });
                    end);
                    task_wait(4.2);
                    Able({
                        On = false,
                        FX = u372
                    });
                    task_wait(0.1);

                    for _, child in pairs(u367:GetChildren()) do
                        if child:IsA("BasePart") then
                            TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task_wait(0.5);
                    Able({
                        On = false,
                        FX = u369
                    });
                    Able({
                        On = false,
                        FX = u372
                    });

                    return CONTINUE;
                end;
            end,

            HeadFirst = function(u418, p419, p420, p421) -- Line: 3455, Name: HeadFirst
                -- upvalues: emulateEnvironment (copy), PlayMesh (copy), PlayAttachment (copy), Shared (copy), smartEmit (copy), rnum (copy), CONTINUE (copy)
                local char = u418.char;
                local _ = u418.id;
                local PrimaryPart = char.PrimaryPart;
                local u422 = {};
                local HeadFirst = game.ReplicatedStorage.Resources.HeadFirst;
                local u423, _ = emulateEnvironment(HeadFirst, u422, 10);
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local workspace_Thrown = workspace.Thrown;

                if not u418.Effectz then
                    if u418.Trail then
                        local function EnableTrail(p424, p425, p426) -- Line: 3526
                            -- upvalues: u422 (copy)
                            local v427 = p425.Attachment0:Clone();
                            table.insert(u422, v427);
                            local v428 = p425.Attachment1:Clone();
                            table.insert(u422, v428);
                            v427.Parent = p424;
                            v428.Parent = p424;
                            local v429 = {};

                            for _, child in pairs(p425:GetChildren()) do
                                if child:IsA("Trail") then
                                    local v430 = child:Clone();
                                    v430.Attachment0 = v427;
                                    v430.Attachment1 = v428;
                                    v430.Parent = p424;

                                    if (v430.MaxLength == 0 or v430.MaxLength > 3) and require(game.ReplicatedStorage.Destruction).RidePart(p424.Position) then
                                        v430.MaxLength = 3;
                                    end;

                                    table.insert(v429, v430);
                                end;
                            end;

                            table.insert(v429, v427);
                            table.insert(v429, v428);

                            for _, v in pairs(v429) do
                                game.Debris:AddItem(v, p426);
                            end;

                            return v429;
                        end;

                        EnableTrail(char["Right Leg"], game.ReplicatedStorage.Resources.PurpleM1.FasterM1Trail, 0.25);
                        EnableTrail(char["Left Leg"], game.ReplicatedStorage.Resources.PurpleM1.FasterM1Trail, 0.25);
                        EnableTrail(char["Left Leg"], game.ReplicatedStorage.Resources.PurpleM1.M1Trail, 0.85);

                        if u418.Length then
                            EnableTrail(char["Right Leg"], game.ReplicatedStorage.Resources.PurpleM1.M1Trail, 1.833);
                        end;

                        return;
                    end;

                    if not u418.Kick then
                        local Part = Instance.new("Part");
                        Part.Anchored = true;
                        Part.Transparency = 1;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.Parent = workspace.Thrown;
                        local u431 = nil;
                        u431 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 3681
                            -- upvalues: Part (copy), u431 (ref), char (copy)
                            if not Part.Parent then
                                return u431:Disconnect();
                            end;

                            Part.CFrame = CFrame.new(char.Torso.Position);
                        end);
                        local v432 = HeadFirst.CharFX.LotusSpin:Clone();
                        table.insert(u422, v432);
                        v432.Parent = Part;

                        for _, descendant in pairs(v432:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        local function WindLines(p433) -- Line: 3692
                            -- upvalues: u423 (copy), workspace_Thrown (copy), Part (copy), rnum (ref), TweenService (copy)
                            local u434 = u423.WindSpinning:Clone();
                            u434:ScaleTo(Random.new():NextNumber(0.7, 0.9));
                            local Part2 = u434.Part;
                            Part2.Parent = workspace_Thrown;
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = Part;
                            Weld.Part1 = Part2;
                            local CFrame_new_ret = CFrame.new(
                                0.491699219,
                                -4.5,
                                -0.663682938,
                                1,
                                -9.30575428e-25,
                                0,
                                -9.30575428e-25,
                                1,
                                -8.27180613e-25,
                                0,
                                -8.27180613e-25,
                                1
                            );
                            local CFrame_Angles = CFrame.Angles;
                            local v435 = rnum(0, 360);
                            Weld.C0 = CFrame_new_ret * CFrame_Angles(0, math.rad(v435), 0);
                            Weld.Parent = Part2;
                            task.delay(5, function() -- Line: 3704
                                -- upvalues: u434 (copy), Part2 (copy)
                                u434:Destroy();
                                Part2:Destroy();
                            end);
                            task.wait();
                            local math_clamp_ret = math.clamp(0.7 - p433 / 20, 0.3, 3);
                            Random.new():NextNumber(1, 2.5);
                            TweenService:Create(Weld, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                C0 = CFrame.Angles(0, 3.141592653589793, 0)
                            }):Play();

                            for _, descendant in pairs(Part2:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Width1 = descendant.Width1 * 2;
                                    TweenService:Create(descendant, TweenInfo.new(math_clamp_ret * Random.new():NextNumber(1, 0.88), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                        Brightness = 0,
                                        TextureSpeed = 1,
                                        Width1 = descendant.Width1 / 4
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(Part2:GetDescendants()) do
                                if descendant:IsA("Attachment") and descendant.Name == "Top" then
                                    local TweenInfo_new_ret = TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                                    local v436 = {};
                                    local Position = descendant.Position;
                                    local v437 = Random.new():NextNumber(-2.5, -22.5);
                                    v436.Position = Position + Vector3.new(0, v437, 0);
                                    TweenService:Create(descendant, TweenInfo_new_ret, v436):Play();
                                end;
                            end;
                        end;

                        local u438 = 0;
                        local u439 = 1;
                        local shared_loop_ret = shared.loop(function() -- Line: 3735
                            -- upvalues: u438 (ref), WindLines (copy), u439 (ref)
                            if tick() - u438 > 0.055 then
                                u438 = tick();
                                WindLines(u439);
                                u439 = u439 + 1;
                            end;
                        end, 60);
                        local v440 = tick();

                        repeat
                            task.wait();
                        until tick() - v440 > (u418.finisher and 3 or 2) or not char:FindFirstChild("Freeze");

                        shared_loop_ret();
                        u431:Disconnect();
                        Part:Destroy();

                        for _, descendant in pairs(v432:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        local v441 = u423.Thing:Clone();
                        v441:ScaleTo(0.75);
                        PlayMesh({
                            T = 0.8,
                            EndT = 1,
                            Model = v441,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                        });
                        local v442 = u423.Thing:Clone();
                        v442:ScaleTo(0.4);
                        PlayMesh({
                            T = 0.8,
                            EndT = 1,
                            Model = v442,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                        local v443 = u423.Br:Clone();
                        v443:ScaleTo(1.4);
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v443,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                        });
                        local v444 = u423.BrDown:Clone();
                        v444:ScaleTo(0.9);
                        PlayMesh({
                            T = 1,
                            EndT = 1,
                            Model = v444,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                        task_wait(0.05);
                        local v445 = u423.Upper:Clone();
                        v445:ScaleTo(0.9);
                        PlayMesh({
                            T = 0.8,
                            EndT = 1,
                            Model = v445,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                        });
                        local v446 = u423.Model:Clone();
                        v446:PivotTo(PrimaryPart.CFrame * CFrame.new(0, -0.5, 0));
                        v446:ScaleTo(2);
                        v446.Parent = workspace.Thrown;
                        PlayAttachment(v446);

                        local function WindLinesImpact(p447) -- Line: 3751
                            -- upvalues: u423 (copy), u418 (copy), char (copy), workspace_Thrown (copy), TweenService (copy)
                            local u448 = u423.WindSpinning:Clone();
                            u448:ScaleTo(Random.new():NextNumber(1.35, 2.5) * 1.25 * (u418.finisher and 2 or 1));
                            local Part2 = u448.Part;
                            Part2.Anchored = true;
                            local v449 = char.HumanoidRootPart.CFrame + Vector3.new(0, -5, -1.5);
                            local CFrame_Angles = CFrame.Angles;
                            local v450 = Random.new():NextNumber(0, 360);
                            Part2.CFrame = v449 * CFrame_Angles(0, math.rad(v450), 0);
                            Part2.Parent = workspace_Thrown;
                            task.delay(5, function() -- Line: 3760
                                -- upvalues: u448 (copy), Part2 (copy)
                                u448:Destroy();
                                Part2:Destroy();
                            end);
                            local u451 = p447 * Random.new():NextNumber(0.8, 1.2);
                            local u452 = Random.new():NextNumber(1.25, 2.5);
                            TweenService:Create(Part2, TweenInfo.new(u451, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Orientation = Part2.Orientation + Vector3.new(0, 180, 0)
                            }):Play();
                            local TweenInfo_new_ret = TweenInfo.new(u451, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
                            task.spawn(function() -- Line: 3772
                                -- upvalues: Part2 (copy), u452 (copy), TweenService (ref), u451 (copy), TweenInfo_new_ret (copy)
                                for _, descendant in pairs(Part2:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local CurveSize0 = descendant.CurveSize0;
                                        local CurveSize1 = descendant.CurveSize1;
                                        descendant.Brightness = 0.5;
                                        descendant.CurveSize0 = 0;
                                        descendant.CurveSize1 = 0;
                                        descendant.Width1 = descendant.Width1 * u452;
                                        descendant.TextureSpeed = descendant.TextureSpeed * Random.new():NextNumber(0.8, 1.2);
                                        descendant.TextureLength = descendant.TextureLength * Random.new():NextNumber(0.9, 1.1);
                                        TweenService:Create(descendant, TweenInfo.new(u451 * Random.new():NextNumber(1, 0.88), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                            Brightness = 0,
                                            TextureSpeed = 0.25,
                                            Width1 = descendant.Width1 / 4
                                        }):Play();
                                        TweenService:Create(descendant, TweenInfo_new_ret, {
                                            CurveSize0 = CurveSize0,
                                            CurveSize1 = CurveSize1
                                        }):Play();
                                    end;
                                end;
                            end);

                            for _, descendant in pairs(Part2:GetDescendants()) do
                                if descendant:IsA("Attachment") and descendant.Name == "Top" then
                                    local Position = descendant.Position;
                                    descendant.Position = Vector3.new(0, 0, 0);
                                    local v453 = {};
                                    local v454 = Random.new():NextNumber(10, -25);
                                    v453.Position = Position + Vector3.new(0, v454, 0);
                                    TweenService:Create(descendant, TweenInfo_new_ret, v453):Play();
                                end;
                            end;
                        end;

                        for i = 1, 2 do
                            WindLinesImpact(0.45);
                            task.wait(0.02);
                            WindLinesImpact(1.2);
                            task.wait(0.02);
                            local _ = i;
                        end;

                        return CONTINUE;
                    end;

                    if not (u418.Impact or u418.Weld) then
                        Shared.RideShrink(char, { 18182425133, 18182456608, 136370737633649, 130301810149072, 74844382738532, 135176411681880 }, 80, 8);
                    end;

                    local function KickShockwave() -- Line: 3568
                        -- upvalues: u423 (copy), char (copy), Shared (ref), u422 (copy), TweenService (copy), smartEmit (ref)
                        local u455 = u423.KickShockwave:Clone();
                        u455.Parent = workspace.Thrown;
                        task.delay(1, function() -- Line: 3572
                            -- upvalues: u455 (copy)
                            u455:Destroy();
                        end);
                        u455:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame * CFrame.new(0, -0.375, 0));

                        for _, descendant in pairs(u455:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = false;
                                Shared.g_QuickWeld(char.PrimaryPart, descendant, workspace.Thrown, u422);
                            end;
                        end;

                        u455:ScaleTo(0.65);
                        TweenService:Create(u455.Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1,
                            Size = u455.End.Size,
                            CFrame = u455.End.CFrame
                        }):Play();
                        local Secondary = u455.Secondary;
                        local CFrame2 = u455.Secondary.PrimaryPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        Secondary:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math.rad(math_random_ret), 0, 0));
                        TweenService:Create(u455.Secondary.Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1,
                            Size = u455.Secondary.End.Size,
                            CFrame = u455.Secondary.End.CFrame
                        }):Play();
                        task.delay(0.001, function() -- Line: 3594
                            if math.random(1, 2) == 1 then
                            end;
                        end);
                        task.spawn(function() -- Line: 3604
                            -- upvalues: u455 (copy), Shared (ref), char (ref), u422 (ref), TweenService (ref)
                            local Shockwave = u455.Shockwave;
                            local CFrame3 = Shockwave.PrimaryPart.CFrame;
                            local CFrame_Angles2 = CFrame.Angles;
                            local math_random_ret2 = math.random(0, 360);
                            Shockwave:SetPrimaryPartCFrame(CFrame3 * CFrame_Angles2(math.rad(math_random_ret2), 0, 0));
                            Shared.g_QuickWeld(char.PrimaryPart, Shockwave.PrimaryPart, workspace.Thrown, u422);
                            Shockwave.PrimaryPart.Anchored = false;
                            local Start = u455.Shockwave.Start;
                            local End = u455.Shockwave.End;
                            TweenService:Create(Start, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                CFrame = End.CFrame
                            }):Play();
                            TweenService:Create(Start.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Scale = End.Mesh.Scale
                            }):Play();
                            TweenService:Create(Start.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end);
                        task.spawn(function() -- Line: 3621
                            -- upvalues: u455 (copy), Shared (ref), char (ref), u422 (ref), TweenService (ref)
                            local ShockwaveThin = u455.ShockwaveThin;
                            local CFrame3 = ShockwaveThin.PrimaryPart.CFrame;
                            local CFrame_Angles2 = CFrame.Angles;
                            local math_random_ret2 = math.random(0, 360);
                            ShockwaveThin:SetPrimaryPartCFrame(CFrame3 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                            Shared.g_QuickWeld(char.PrimaryPart, ShockwaveThin.PrimaryPart, workspace.Thrown, u422);
                            ShockwaveThin.PrimaryPart.Anchored = false;
                            local Start = ShockwaveThin.Start;
                            local End = ShockwaveThin.End;
                            TweenService:Create(Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                CFrame = End.CFrame
                            }):Play();
                            TweenService:Create(Start.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Scale = End.Mesh.Scale
                            }):Play();
                            TweenService:Create(Start.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end);

                        for _, descendant in pairs(u455.Particle:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end;

                    if u418.Impact then
                        (function() -- Line: 3643, Name: UpwardsImpact
                            -- upvalues: u423 (copy), char (copy), workspace_Thrown (copy), smartEmit (ref), TweenService (copy)
                            local u456 = u423.UpKickBig:Clone();
                            u456:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame * CFrame.new(0, 4, -2) * CFrame.Angles(-0.20943951023931956, 0, 0));
                            u456.Parent = workspace_Thrown;
                            task.delay(2, function() -- Line: 3647
                                -- upvalues: u456 (copy)
                                u456:Destroy();
                            end);

                            for _, descendant in pairs(u456.Particle:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            local Ring = u456.Ring;
                            Ring.Transparency = 0.05;
                            local RingEnd = u456.RingEnd;
                            TweenService:Create(Ring, TweenInfo.new(0.265, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = RingEnd.Size,
                                CFrame = RingEnd.CFrame
                            }):Play();
                            local Ring2 = u456.Ring2;
                            Ring2.Transparency = 0.2;
                            local RingEnd2 = u456.RingEnd2;
                            TweenService:Create(Ring2, TweenInfo.new(0.19, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = RingEnd2.Size,
                                CFrame = RingEnd2.CFrame
                            }):Play();
                        end)();
                    end;

                    KickShockwave();

                    return;
                end;

                local v457 = u423.Thing:Clone();
                v457:ScaleTo(0.75);
                PlayMesh({
                    T = 0.8,
                    EndT = 1,
                    Model = v457,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                });
                local v458 = u423.Thing:Clone();
                v458:ScaleTo(0.4);
                PlayMesh({
                    T = 0.8,
                    EndT = 1,
                    Model = v458,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                });
                local v459 = u423.Br:Clone();
                v459:ScaleTo(1.4);
                PlayMesh({
                    T = 1,
                    EndT = 1,
                    Model = v459,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                });
                task_wait(0.05);
                local v460 = u423.Model:Clone();
                v460.Part.Attachment["4"]:Destroy();
                v460:PivotTo(PrimaryPart.CFrame * CFrame.new(
                    1.25508118,
                    -2.13430786,
                    -1.32826233,
                    0.758894801,
                    -0.0053775236,
                    -0.65119195,
                    0.16220054,
                    0.970012307,
                    0.181017309,
                    0.630690575,
                    -0.242996708,
                    0.737009406
                ));
                v460:ScaleTo(u418.Effectz);
                v460.Parent = workspace.Thrown;
                PlayAttachment(v460);
            end,

            CopyMe = function(p461, p462, p463, p464) -- Line: 3847, Name: CopyMe
                -- upvalues: CONTINUE (copy)
                local char = p461.char;
                local copy = p461.copy;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u465 = Destruction.RideOf(char) ~= nil;
                local u466 = nil;
                local u467 = nil;
                local u468 = nil;
                u468 = Destruction.RideStep(char, function(p469) -- Line: 3856
                    -- upvalues: char (copy), copy (copy), u468 (ref), u465 (copy), Destruction (copy), u466 (ref), u467 (ref)
                    if not (char.Parent and (copy and copy.Parent)) then
                        return u468:Disconnect();
                    end;

                    local v470 = u465 and Destruction.RideMap({
                        Goal = copy.Value
                    }).Goal;
                    local v471, v472;

                    if v470 then
                        v471, v472 = Destruction.RidePart(v470.Position);
                    else
                        v471 = nil;
                        v472 = nil;
                    end;

                    if v471 ~= u466 then
                        local v473 = u466 and u467 and Destruction.RideFrame(u466);
                        local v474;

                        if v472 and v473 then
                            v474 = v472:ToObjectSpace(v473 * u467) or nil;
                        else
                            v474 = nil;
                        end;

                        u467 = v474;
                        u466 = v471;
                    end;

                    if not v472 then
                        char.PrimaryPart.CFrame = char.PrimaryPart.CFrame:lerp(copy.Value, 1 - 5e-7 ^ p469);

                        return;
                    end;

                    u467 = (u467 or v472:ToObjectSpace(char.PrimaryPart.CFrame)):Lerp(v472:ToObjectSpace(v470), 1 - 5e-7 ^ p469);
                    char.PrimaryPart.CFrame = v472 * u467;
                end);
                table.insert({}, u468);

                return CONTINUE;
            end,

            CopyTP = function(p475, p476, p477, p478) -- Line: 3883, Name: CopyTP
                -- upvalues: CONTINUE (copy)
                local _ = p475.position;
                local id = p475.id;
                local v479 = nil;

                for _, v in pairs(p475.hit.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                        v479 = v;
                        break;
                    end;
                end;

                if v479 then
                    return CONTINUE;
                end;
            end,

            GenericSlam = function(p480, p481, p482, p483) -- Line: 3903, Name: GenericSlam
                -- upvalues: emulateEnvironment (copy), ray (copy), Shared (copy), sfx (copy), smartEmit (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), plr (copy), CONTINUE (copy)
                local crab = p480.crab;
                local _ = p480.id;
                local _ = crab.PrimaryPart;
                local v484, v485 = emulateEnvironment(game.ReplicatedStorage.Resources.GenericSlam, {}, 12);
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local _ = task.wait;
                local PrimaryPart = crab.PrimaryPart;

                if p480.CFrame and not p480.DontConvert then
                    local v486 = { p480.CFrame:GetComponents() };

                    for i, _ in pairs(v486) do
                        if i <= 3 then
                            v486[i] = v486[i] * crab:GetScale();
                        end;
                    end;

                    p480.CFrame = CFrame.new(unpack(v486));
                end;

                p480.Scale = p480.Scale or 1;
                local v487 = PrimaryPart.CFrame * (p480.CFrame or CFrame.new(10 * crab:GetScale(), -30 * crab:GetScale(), -55 * crab:GetScale()));

                if p480.DontConvert then
                    v487 = p480.CFrame;
                end;

                local v488;

                if ray({
                    dir = Vector3.new(0, -35, 0),
                    orig = v487.Position + Vector3.new(0, 25, 0)
                }) == workspace.Terrain or Shared.waterPlaneTop(v487.Position) then
                    sfx({
                        Volume = 7,
                        SoundId = ({ "rbxassetid://18922743710", "rbxassetid://18922743936", "rbxassetid://18922744361" })[math.random(1, 3)],
                        CFrame = v487
                    }):Play();
                    v488 = game.ReplicatedStorage.Resources.Splash:Clone();
                    game:GetService("Debris"):AddItem(v488, 5);
                    v488:ScaleTo(8 * p480.Scale * crab:GetScale());
                    v488.PrimaryPart.CFrame = v487;
                    v488.Parent = workspace.Thrown;

                    for _, descendant in pairs(v488:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                else
                    v488 = QuickFX({
                        FX = v484.Slam,
                        Anchor = v487,
                        Maid = v485._maid
                    });
                    v488:ScaleTo(2.5 * p480.Scale * crab:GetScale());
                    PlayAttachment(v488);
                    sfx({
                        PlaybackSpeed = 1.25,
                        Volume = 2.5,
                        SoundId = ({ "rbxassetid://14768130053", "rbxassetid://14925941916", "rbxassetid://14925860174" })[math.random(1, 3)],
                        CFrame = v487
                    }):Play();
                end;

                local v489 = v484.ReverseWind:Clone();
                v489:ScaleTo(5 * p480.Scale * crab:GetScale());
                PlayMesh({
                    Model = v489,
                    Anchor = v488.PrimaryPart.CFrame,
                    Info = TweenInfo.new(1.4, Enum.EasingStyle.Quint)
                });
                local v490 = v484.ReverseWind:Clone();
                v490:ScaleTo(5 * p480.Scale * crab:GetScale());
                PlayMesh({
                    Model = v490,
                    Anchor = v488.PrimaryPart.CFrame * CFrame.new(0, 5 * crab:GetScale(), 0),
                    Info = TweenInfo.new(0.7, Enum.EasingStyle.Quint)
                });
                local v491 = v484.ReverseWind2:Clone();
                v491:ScaleTo(5 * p480.Scale * crab:GetScale());
                PlayMesh({
                    Model = v491,
                    Anchor = v488.PrimaryPart.CFrame,
                    Info = TweenInfo.new(3.6, Enum.EasingStyle.Quint)
                });
                local v492 = sfx(p480.sound);
                v492.Parent = v488.PrimaryPart;
                v492:Play();

                if plr.Character == p480.char or (plr.Character.PrimaryPart.Position - v488.PrimaryPart.Position).magnitude <= 100 then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = v490:GetScale() * 1.5
                    });
                end;

                return CONTINUE;
            end,

            GenericSlash = function(u493, p494, p495, p496) -- Line: 4000, Name: GenericSlash
                -- upvalues: emulateEnvironment (copy), plr (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), QuickFX (copy), rnum (copy), bezier (copy), CONTINUE (copy)
                local crab = u493.crab;
                local _ = u493.id;
                local _ = crab.PrimaryPart;
                local u497 = {};
                local u498, u499 = emulateEnvironment(game.ReplicatedStorage.Resources.CrabSlash, u497, 24);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = crab.PrimaryPart;
                local Random_new_ret = Random.new();

                if u493.CFrame then
                    local v500 = { u493.CFrame:GetComponents() };

                    for i, _ in pairs(v500) do
                        if i <= 3 then
                            v500[i] = v500[i] * crab:GetScale();
                        end;
                    end;

                    u493.CFrame = CFrame.new(unpack(v500));
                end;

                u493.Scale = u493.Scale or 1;
                local u501 = crab.RootPart.Body["L.UpperArm"]["L.LowerArm"]["L.ClawHolder"]["L.LowerClaw"];

                if u493.Right then
                    u501 = crab.RootPart.Body["R.UpperArm"]["R.LowerArm"]["R.ClawHolder"]["R.LowerClaw"];
                end;

                local u502 = nil;
                task_wait(0.2);
                local u503 = tick();
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

                if plr.Character == u493.char or (plr.Character.PrimaryPart.Position - u501.WorldCFrame.Position).magnitude <= 100 then
                    task.delay(0.2, function() -- Line: 4044
                        -- upvalues: Shared (ref)
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 10
                        });
                    end);
                end;

                local u504 = {};
                local u505 = {};
                local u506 = {};
                local u507 = {};
                local u508 = {};
                local u509 = false;
                local u510 = nil;
                u510 = shared.loop(function() -- Line: 4058
                    -- upvalues: u504 (copy), u506 (copy), u505 (copy), task_wait (copy), u507 (copy), u508 (copy), u509 (ref), u510 (ref)
                    local v511 = #u504;

                    for i = v511, 1, -1 do
                        local v512 = u506[i] + 1;
                        local v513;

                        if u505[i][v512] then
                            u506[i] = v512;
                            v513 = i;
                        else
                            u504[i]:Destroy();
                            local v514 = u505[v511];
                            local v515 = u506[v511];
                            u504[i] = u504[v511];
                            u505[i] = v514;
                            u506[i] = v515;
                            u504[v511] = nil;
                            u505[v511] = nil;
                            u506[v511] = nil;
                            v511 = v511 - 1;
                            v513 = i;
                        end;
                    end;

                    if v511 > 0 then
                        task_wait(0.001);

                        for i = 1, v511 do
                            local v516 = u504[i];
                            local v517, v518, v519 = v516.CFrame:ToOrientation();
                            v516.CFrame = CFrame.new(u505[i][u506[i]]) * CFrame.Angles(v517, v518, v519);
                            local _ = i;
                        end;
                    end;

                    for i = 1, #u507 do
                        v511 = v511 + 1;
                        local v520 = u508[i];
                        u504[v511] = u507[i];
                        u505[v511] = v520;
                        u506[v511] = 0;
                        local _ = i;
                    end;

                    table.clear(u507);
                    table.clear(u508);

                    if u509 and v511 == 0 then
                        return u510();
                    end;
                end, 60);
                local u521 = nil;
                u521 = shared.loop(function() -- Line: 4090
                    -- upvalues: u503 (copy), u502 (ref), crab (copy), LifeScale (ref), PlayAttachment (ref), Able (ref), u509 (ref), u521 (ref), u501 (ref), RaycastParams_new_ret (copy), QuickFX (ref), u498 (copy), u499 (copy), Random_new_ret (copy), rnum (ref), u493 (copy), u497 (copy), workspace_Thrown (copy), PrimaryPart (copy), bezier (ref), TweenService (copy), u507 (copy), u508 (copy)
                    if tick() - u503 > 0.4 then
                        if u502 then
                            u502:SetPrimaryPartCFrame(u502.PrimaryPart.CFrame * CFrame.new(0, -6 * crab:GetScale(), 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                            LifeScale({
                                Scale = 0.5,
                                FX = u502
                            });
                            PlayAttachment(u502);
                            Able({
                                On = false,
                                FX = u502
                            });
                        end;

                        u509 = true;

                        return u521();
                    end;

                    local WorldCFrame = u501.WorldCFrame;
                    local v522 = game.Workspace:Raycast(WorldCFrame.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

                    if v522 and v522.Instance ~= workspace.Terrain then
                        if not u502 then
                            u502 = QuickFX({
                                FX = u498.Slam,
                                Maid = u499._maid,
                                Anchor = WorldCFrame
                            });
                            u502:ScaleTo(2 * crab:GetScale());
                            Able({
                                On = true,
                                FX = u502
                            });
                        end;

                        if u502 then
                            u502:SetPrimaryPartCFrame(CFrame.new(v522.Position) * CFrame.new(0, 10 * crab:GetScale(), 0));
                        end;
                    end;

                    for i = 1, math.random(1, 3) do
                        local v523 = WorldCFrame * CFrame.new(Random_new_ret:NextNumber(-20, 20), 5, Random_new_ret:NextNumber(-20, 20));
                        local v524 = game.Workspace:Raycast(v523.p, Vector3.new(0, -50, 0));
                        local v525;

                        if v524 then
                            local Part = Instance.new("Part");
                            Part.Anchored = true;
                            Part.CanCollide = false;
                            Part.CanTouch = false;
                            Part.CanQuery = false;
                            local v526 = rnum(1, 2);
                            local v527 = rnum(1, 2);
                            Part.Size = Vector3.new(v526, v527, rnum(1, 2)) * 3.25 * u493.hitbox:GetScale();
                            local v528 = u499._maid:give(Part);
                            table.insert(u497, v528);
                            v528.CFrame = WorldCFrame;
                            v528.Parent = workspace_Thrown;
                            local v529 = v524.Position + Vector3.new(0, PrimaryPart.Size.Y * 1.5, 0);
                            local Magnitude = (WorldCFrame.Position - v529).Magnitude;
                            local v530 = Random_new_ret:NextNumber(10, 20);
                            local v531 = CFrame.new(WorldCFrame.Position, v529) * CFrame.new(0, 0, -Magnitude / 2) * CFrame.new(0, v530, -Magnitude / 2);
                            local math_clamp_ret = math.clamp(Magnitude, 20, (1 / 0));
                            v525 = i;
                            local v532 = {};

                            for i2 = 0, math_clamp_ret do
                                table.insert(v532, bezier(i2 / math_clamp_ret, WorldCFrame.Position, v531.Position, v529));
                                local _ = i2;
                            end;

                            v528.Size = v528.Size * Random_new_ret:NextNumber(1.35, 1.45);

                            if v524 == workspace.Terrain then
                                v528.Material = Enum.Material.Sand;
                                v528.Color = Color3.fromRGB(227, 206, 157);
                            else
                                v528.Material = v524.Material;
                                v528.Color = v524.Instance.Color;
                            end;

                            TweenService:Create(v528, TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.5), Enum.EasingStyle.Sine), {
                                Size = Vector3.new(0, 0, 0)
                            }):Play();
                            table.insert(u507, v528);
                            table.insert(u508, v532);
                        else
                            v525 = i;
                        end;
                    end;
                end, 60);

                return CONTINUE;
            end,

            CrabBeam = function(p533, p534, p535, p536) -- Line: 4173, Name: CrabBeam
                -- upvalues: emulateEnvironment (copy), LifeScale (copy), RaiseZIndex (copy), PlayAttachment (copy), sfx (copy), QuickFX (copy), CONTINUE (copy)
                local crab = p533.crab;
                local _ = p533.id;
                local _ = crab.PrimaryPart;
                local u537, u538 = emulateEnvironment(game.ReplicatedStorage.Resources.CrabBeam, {}, 15);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = crab.PrimaryPart;
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

                local function Laser(p539, u540) -- Line: 4193
                    -- upvalues: u538 (copy), u537 (copy), LifeScale (ref), crab (copy), RaiseZIndex (ref), workspace_Thrown (copy), PlayAttachment (ref), task_wait (copy), sfx (ref), RaycastParams_new_ret (copy), TweenService (copy)
                    for i, v in pairs(p539) do
                        task.spawn(function() -- Line: 4195
                            -- upvalues: u538 (ref), u537 (ref), LifeScale (ref), crab (ref), RaiseZIndex (ref), v (copy), i (copy), workspace_Thrown (ref), PlayAttachment (ref), task_wait (ref)
                            for i2 = 1, 4 do
                                local v541 = u538._maid:give(u537.Blast:Clone());
                                LifeScale({
                                    Scale = 0.5,
                                    FX = v541
                                });
                                v541:ScaleTo(4.1 * crab:GetScale());
                                RaiseZIndex({
                                    Count = -1.5,
                                    FX = v541
                                });
                                v541:SetPrimaryPartCFrame(v.WorldCFrame * i);
                                v541.Parent = workspace_Thrown;
                                PlayAttachment(v541);
                                task_wait(0.05);
                                local _ = i2;
                            end;
                        end);
                        task_wait(0.1);
                    end;

                    task_wait(0.1);
                    local u542 = {};
                    local u543 = nil;
                    local u544 = {};
                    local u545 = false;

                    local function Stop() -- Line: 4217
                        -- upvalues: u545 (ref), u544 (copy), u542 (copy)
                        if not u545 then
                            u545 = true;

                            for _, v in pairs(u544) do
                                v:Stop();
                            end;

                            for _, v in pairs(u542) do
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    elseif descendant:IsA("Beam") then
                                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            Width1 = 0,
                                            Width0 = 0
                                        }):Play();
                                    end;
                                end;
                            end;
                        end;
                    end;

                    for i, v in pairs(p539) do
                        local u546 = u538._maid:give(u537.Beamy:Clone());
                        u546:ScaleTo(6 * crab:GetScale());
                        u546:SetPrimaryPartCFrame(v.WorldCFrame * i);
                        u546.Parent = workspace_Thrown;
                        local v547 = sfx({
                            SoundId = "rbxassetid://18887888861",
                            Looped = true,
                            Volume = 3,
                            Parent = u546.End
                        });
                        v547:Play();
                        table.insert(u544, v547);
                        task.spawn(function() -- Line: 4250
                            -- upvalues: u546 (copy), v (copy), i (copy)
                            while u546.Parent do
                                u546:SetPrimaryPartCFrame(v.WorldCFrame * i);
                                task.wait();
                            end;
                        end);
                        local u548 = v;

                        for _, descendant in pairs(u546:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Width0 = descendant.Width0 * 0.5;
                                descendant.Width1 = descendant.Width1 * 0.5;
                            end;
                        end;

                        LifeScale({
                            Scale = 0.5,
                            FX = u546.End
                        });
                        local _ = u546.PrimaryPart.End.C0;
                        u546.PrimaryPart.End.C0 = CFrame.new(0, 0, 0);
                        local u549 = 0.4;
                        local u550 = nil;
                        table.insert(u542, u546);
                        local u551 = nil;
                        task.spawn(function() -- Line: 4279
                            -- upvalues: u546 (copy), u545 (ref), u549 (ref), RaycastParams_new_ret (ref), u540 (copy), u550 (ref), u551 (ref), u538 (ref), u537 (ref), workspace_Thrown (ref), u548 (copy), TweenService (ref), u543 (ref), task_wait (ref)
                            local v552 = tick();

                            while u546.PrimaryPart:FindFirstChild("End") and not u545 do
                                if tick() - v552 > 0.1 then
                                    u549 = 0.05;
                                end;

                                local v553 = game.Workspace:Raycast(u546.PrimaryPart.Position, u546.PrimaryPart.CFrame.lookVector * 308, RaycastParams_new_ret);

                                if v553 then
                                    if not ((u540 <= 1 or u550) and (u551 == v553.Normal or u540 <= 1)) then
                                        if u550 then
                                            for _, child in pairs(u550:GetChildren()) do
                                                if child:IsA("ParticleEmitter") then
                                                    child.Enabled = false;
                                                end;
                                            end;

                                            game:GetService("Debris"):AddItem(u550, 9);
                                        end;

                                        u550 = u538._maid:give(u537.Trail:Clone());
                                        local u554 = u550;
                                        task.delay(10, function() -- Line: 4302
                                            -- upvalues: u554 (copy)
                                            if u554.Parent then
                                                for _, child in pairs(u554:GetChildren()) do
                                                    if child:IsA("ParticleEmitter") then
                                                        child.Enabled = false;
                                                    end;
                                                end;
                                            end;
                                        end);
                                        game.Debris:AddItem(u550, 15);
                                        u550.Parent = workspace_Thrown;
                                        u551 = v553.Normal;

                                        for _, child in pairs(u550:GetChildren()) do
                                            if child:IsA("ParticleEmitter") then
                                                child.Enabled = true;
                                            end;
                                        end;
                                    end;

                                    if u550 then
                                        u550.CFrame = CFrame.new(v553.Position, v553.Position + v553.Normal) * CFrame.new(0, 0, -1);
                                    end;

                                    local Magnitude = (u548.WorldCFrame.Position - v553.Position).Magnitude;
                                    TweenService:Create(u546.PrimaryPart.End, TweenInfo.new(u549, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0, -Magnitude)
                                    }):Play();
                                    TweenService:Create(u546.PrimaryPart.Length, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0, -Magnitude / 2)
                                    }):Play();
                                    TweenService:Create(u546.Length, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(2, 2, Magnitude / 2)
                                    }):Play();

                                    if not u543 then
                                        u543 = v553.Normal;
                                    end;
                                else
                                    if u550 and u550.Parent then
                                        game.Debris:AddItem(u550, 8);

                                        for _, child in pairs(u550:GetChildren()) do
                                            if child:IsA("ParticleEmitter") then
                                                child.Enabled = false;
                                            end;
                                        end;

                                        u550 = nil;
                                    end;

                                    TweenService:Create(u546.PrimaryPart.End, TweenInfo.new(u549, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0, -308)
                                    }):Play();
                                    TweenService:Create(u546.PrimaryPart.Length, TweenInfo.new(u549, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0, -154)
                                    }):Play();
                                    TweenService:Create(u546.Length, TweenInfo.new(u549, Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(2, 2, 308)
                                    }):Play();
                                end;

                                task_wait(0.01);
                            end;
                        end);
                    end;

                    for i, v in pairs(p539) do
                        local u555 = u538._maid:give(u537.Distance:Clone());
                        u555:ScaleTo(2.7 * crab:GetScale());
                        u555:SetPrimaryPartCFrame(v.WorldCFrame * i);
                        u555.Parent = workspace_Thrown;
                        task.spawn(function() -- Line: 4368
                            -- upvalues: u555 (copy), v (copy), i (copy)
                            while u555.Parent do
                                u555:SetPrimaryPartCFrame(v.WorldCFrame * i);
                                task.wait();
                            end;
                        end);

                        for _, descendant in pairs(u555:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                local Attribute = descendant:GetAttribute("EmitDelay");

                                if Attribute then
                                    descendant:SetAttribute("EmitDelay", Attribute * 0.6);
                                end;
                            end;
                        end;

                        LifeScale({
                            Scale = 0.6,
                            FX = u555
                        });
                        PlayAttachment(u555);
                    end;

                    task_wait(u540);
                    Stop();
                end;

                local u556 = {
                    [CFrame.new(0, -1 * crab:GetScale(), 7 * crab:GetScale()) * CFrame.Angles(1.5707963267948966, 0, 0)] = crab.RootPart.Body["R.UpperArm"]["R.LowerArm"]["R.ClawHolder"]["R.LowerClaw"],
                    [CFrame.new(0, -1 * crab:GetScale(), 7 * crab:GetScale()) * CFrame.Angles(1.5707963267948966, 0, 0)] = crab.RootPart.Body["L.UpperArm"]["L.LowerArm"]["L.ClawHolder"]["L.LowerClaw"]
                };
                task.spawn(function() -- Line: 4399
                    -- upvalues: Laser (copy), u556 (copy)
                    Laser(u556, 5.3);
                end);
                task.delay(6.7, function() -- Line: 4403
                    -- upvalues: crab (copy), Laser (copy), task_wait (copy), QuickFX (ref), u537 (copy), u538 (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref), sfx (ref)
                    local u557 = {
                        [CFrame.new(0, -1, 7) * CFrame.Angles(1.5707963267948966, 0, 0)] = crab.RootPart.Body["L.UpperArm"]["L.LowerArm"]["L.ClawHolder"]["L.LowerClaw"]
                    };
                    task.spawn(function() -- Line: 4410
                        -- upvalues: Laser (ref), u557 (copy)
                        Laser(u557, 0.5);
                    end);
                    task_wait(0.3);
                    local v558 = QuickFX({
                        FX = u537.Explo,
                        Maid = u538._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(10 * crab:GetScale(), -30 * crab:GetScale(), -55 * crab:GetScale())
                    });
                    v558:ScaleTo(1.5);
                    LifeScale({
                        Scale = 1.5,
                        FX = v558
                    });
                    PlayAttachment(v558);
                    sfx({
                        SoundId = "rbxassetid://18887534958",
                        Volume = 10,
                        CFrame = v558.PrimaryPart.CFrame
                    }):Play();
                    task.wait(0.2);
                    local v559 = QuickFX({
                        FX = u537.Explo,
                        Maid = u538._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(10 * crab:GetScale(), -30 * crab:GetScale(), -55 * crab:GetScale())
                    });
                    v559:ScaleTo(2);
                    LifeScale({
                        Scale = 1.5,
                        FX = v559
                    });
                    PlayAttachment(v559);
                end);

                return CONTINUE;
            end
        };
    end)(), (function(...) -- Line: 4440
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local MeshFlipbooks = Shared.MeshFlipbooks;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local bezier = Shared.bezier;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            FangEffects = function(p560, p561, p562, p563) -- Line: 4465, Name: FangEffects
                -- upvalues: emulateEnvironment (copy), plr (copy), QuickFX (copy), PlayTween (copy), PlayMesh (copy), cs (copy), Lib (copy), PlayAttachment (copy), LifeScale (copy), Able (copy), Shared (copy), RaiseZIndex (copy), incam (copy), bezier (copy), ray (copy), CONTINUE (copy)
                local char = p560.char;
                local hit = p560.hit;
                local id = p560.id;
                local u564 = nil;
                local PrimaryPart = char.PrimaryPart;
                local u565 = {};
                local Fang = game.ReplicatedStorage.Resources.Fang;
                local u566, u567 = emulateEnvironment(Fang, u565, 24);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();

                if char ~= plr.Character and (hit ~= plr.Character and (PrimaryPart and not shared.cull.work(PrimaryPart.Position, 150))) then
                    return;
                end;

                if id ~= true then
                    for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                            u564 = v;
                            break;
                        end;
                    end;
                end;

                local u568 = {};
                local shared_flashhide = shared.flashhide;

                if not shared_flashhide then
                    shared_flashhide = setmetatable({}, {
                        __mode = "k"
                    });
                    shared.flashhide = shared_flashhide;
                end;

                local function TP(u569, p570) -- Line: 4506
                    -- upvalues: shared_flashhide (ref), u568 (ref), char (copy), task_wait (copy)
                    local v571 = p570 or 0.9;

                    for i = 1, 6 do
                        local v572 = shared_flashhide[u569];
                        local v573;

                        if v572 then
                            v573 = i;
                        else
                            v572 = {
                                depth = 0,
                                prev = {},
                                old = {}
                            };
                            shared_flashhide[u569] = v572;
                            v573 = i;

                            for _, descendant in pairs(u569:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    v572.prev[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                elseif descendant:IsA("ParticleEmitter") then
                                    v572.old[descendant] = descendant.Enabled;
                                end;
                            end;
                        end;

                        v572.depth = v572.depth + 1;
                        u568 = v572.prev;

                        for i2 in pairs(v572.prev) do
                            i2.Transparency = 1;
                        end;

                        for i2 in pairs(v572.old) do
                            i2.Enabled = false;
                        end;

                        if v571 and (v573 == 6 and u569 == char) then
                            task.delay(v571 - 0.2, function() -- Line: 4531
                                -- upvalues: u569 (copy)
                                shared.sfx({
                                    SoundId = "rbxassetid://18876959559",
                                    Volume = 3.5,
                                    Parent = u569.Torso
                                }):Play();
                            end);
                        end;

                        if v573 < 6 then
                            task_wait(0.05);
                        else
                            task_wait(v571);
                        end;

                        v572.depth = v572.depth - 1;

                        if v572.depth <= 0 then
                            if shared_flashhide[u569] == v572 then
                                shared_flashhide[u569] = nil;
                            end;

                            for i2, v in pairs(v572.old) do
                                i2.Enabled = v;
                            end;

                            for i2, v in pairs(v572.prev) do
                                i2.Transparency = v;
                            end;
                        end;

                        task_wait(0.05);
                    end;
                end;

                local function RunSequence() -- Line: 4562
                    -- upvalues: QuickFX (ref), u566 (copy), PrimaryPart (copy), u567 (copy), PlayTween (ref), TweenService (copy), u564 (ref), PlayMesh (ref)
                    local v574 = QuickFX({
                        FX = u566.Dash,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 1, 8) * CFrame.Angles(0, 0, 0),
                        Maid = u567._maid
                    });

                    for _, descendant in pairs(v574:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            task.delay(0.5, function() -- Line: 4570
                                -- upvalues: PlayTween (ref), descendant (copy), TweenService (ref)
                                PlayTween(descendant, {
                                    Time = 1,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                            end);
                        elseif descendant:IsA("Attachment") and string.match(descendant.Name, "Near") then
                            descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, -15);
                            TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                CFrame = descendant.CFrame * CFrame.new(0, 5, 70)
                            }):Play();
                        end;
                    end;

                    TweenService:Create(v574.PrimaryPart, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                        CFrame = v574.PrimaryPart.CFrame * CFrame.new(0, 0, -59)
                    }):Play();
                    task.spawn(function() -- Line: 4585
                        -- upvalues: u564 (ref), u566 (ref), PlayMesh (ref), PrimaryPart (ref)
                        local v575 = tick();

                        while tick() - v575 < 10 and u564.IsPlaying do
                            local v576 = u566.RunGrad:Clone();
                            v576:ScaleTo(0.2);
                            PlayMesh({
                                Model = v576,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -4.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                                Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                            });
                            local v577 = u566.RunGrad2:Clone();
                            v577:ScaleTo(0.5);
                            PlayMesh({
                                Model = v577,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -4.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                                Info = TweenInfo.new(0.35, Enum.EasingStyle.Exponential)
                            });
                            task.wait(0.1);
                        end;
                    end);
                end;

                if p560.run then
                    return RunSequence();
                end;

                local u578 = false;

                local function u586(p579, p580, p581) -- Line: 4603
                    -- upvalues: u565 (copy), u578 (ref), PlayTween (ref)
                    local v582 = p580.Attachment0:Clone();
                    table.insert(u565, v582);
                    local v583 = p580.Attachment1:Clone();
                    table.insert(u565, v583);
                    v582.Parent = p579;
                    v583.Parent = p579;
                    local u584 = {};

                    for _, child in pairs(p580:GetChildren()) do
                        if child:IsA("Trail") then
                            local v585 = child:Clone();
                            v585.Attachment0 = v582;
                            v585.Attachment1 = v583;
                            v585.Parent = p579;

                            if (v585.MaxLength == 0 or v585.MaxLength > 3) and require(game.ReplicatedStorage.Destruction).RidePart(p579.Position) then
                                v585.MaxLength = 3;
                            end;

                            if not u578 then
                                u578 = true;
                                child.Lifetime = child.Lifetime * 1;
                            end;

                            table.insert(u584, v585);
                        end;
                    end;

                    table.insert(u584, v582);
                    table.insert(u584, v583);
                    task.delay(p581 * 0.5, function() -- Line: 4631
                        -- upvalues: u584 (copy), PlayTween (ref)
                        for _, v in pairs(u584) do
                            if v:IsA("Trail") then
                                PlayTween(v, {
                                    Time = 0.5,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                            end;
                        end;
                    end);

                    for _, v in pairs(u584) do
                        game.Debris:AddItem(v, p581);
                    end;

                    return u584;
                end;

                local function JumpAndKick() -- Line: 4646
                    -- upvalues: task_wait (copy), cs (ref), char (copy), QuickFX (ref), u566 (copy), u567 (copy), Lib (ref), char (copy), PrimaryPart (copy), PlayAttachment (ref), PlayMesh (ref), PlayTween (ref), TweenService (copy), u586 (copy), Fang (copy), LifeScale (ref)
                    task_wait(0.2);
                    local Tagged = cs:GetTagged("RockFang" .. char.Name);
                    local v587 = Tagged[#Tagged];
                    local v588 = QuickFX({
                        Ray = true,
                        FX = u566.GoodWind2,
                        Maid = u567._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                    });

                    if v588 then
                        PlayAttachment(v588);
                    end;

                    if not v587 then
                        return;
                    end;

                    local CFrame_new_ret = CFrame.new(0, 0, 0);
                    local v589 = u566.UpwaveRock:Clone();
                    v589:ScaleTo(0.3);
                    PlayMesh({
                        Model = v589,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, -3, -4) * CFrame.Angles(-1.5707963267948966, 0, -1.5707963267948966),
                        Info = TweenInfo.new(0.45, Enum.EasingStyle.Exponential)
                    });
                    local u590 = QuickFX({
                        FX = u566.Spinning,
                        Anchor = char.Torso.CFrame * CFrame_new_ret,
                        Maid = u567._maid
                    });

                    for _, descendant in pairs(u590:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            task.delay(0.5, function() -- Line: 4666
                                -- upvalues: PlayTween (ref), descendant (copy), TweenService (ref)
                                PlayTween(descendant, {
                                    Time = 1,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                            end);
                        end;
                    end;

                    task.delay(0.4, function() -- Line: 4673
                        -- upvalues: u590 (copy)
                        for _, descendant in pairs(u590:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 4680
                        -- upvalues: u590 (copy), char (ref), CFrame_new_ret (copy)
                        local v591 = tick();

                        while tick() - v591 < 1.4 do
                            u590.PrimaryPart.CFrame = char.Torso.CFrame * CFrame_new_ret;
                            task.wait();
                        end;
                    end);
                    task.delay(0.3, function() -- Line: 4687
                        -- upvalues: u586 (ref), char (ref), Fang (ref), u566 (ref), PlayMesh (ref), Lib (ref), task_wait (ref)
                        u586(char["Left Leg"], Fang.Trail2, 1);
                        u586(char["Right Arm"], Fang.Trail2, 1);
                        u586(char["Left Arm"], Fang.Trail2, 1);
                        task.spawn(function() -- Line: 4695
                            -- upvalues: u566 (ref), PlayMesh (ref), Lib (ref), char (ref), task_wait (ref)
                            for i = 1, 6 do
                                local v592 = u566.WindFirst2:Clone();
                                v592:ScaleTo(0.7);
                                PlayMesh({
                                    Skip = true,
                                    Model = v592,
                                    Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -1, 0) * CFrame.Angles(0.7853981633974483, 0, -1.5707963267948966),
                                    Info = TweenInfo.new(0.325, Enum.EasingStyle.Sine)
                                });
                                local v593 = u566.Bright:Clone();
                                v593:ScaleTo(0.7);
                                PlayMesh({
                                    Skip = true,
                                    Model = v593,
                                    Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -6, -4) * CFrame.Angles(0.7853981633974483, 0, 3.141592653589793),
                                    Info = TweenInfo.new(0.325, Enum.EasingStyle.Sine)
                                });

                                if i % 2 == 0 then
                                    local v594 = u566.SecondWind2:Clone();
                                    v594:ScaleTo(0.7);
                                    PlayMesh({
                                        Model = v594,
                                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -1, 0) * CFrame.Angles(0.7853981633974483, 0, 1.5707963267948966),
                                        Info = TweenInfo.new(0.425, Enum.EasingStyle.Sine)
                                    });
                                    local v595 = u566.Thing4:Clone();
                                    v595:ScaleTo(2.4499999999999997);
                                    PlayMesh({
                                        T = 0.95,
                                        Model = v595,
                                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 1.5707963267948966) * CFrame.new(-5, 0, 0),
                                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                    });
                                end;

                                task_wait(0.1);
                                local _ = i;
                            end;
                        end);
                    end);
                    task_wait(0.2);
                    local v596 = QuickFX({
                        FX = u566.GoodWind,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Maid = u567._maid
                    });
                    LifeScale({
                        Scale = 1.5,
                        FX = v596
                    });
                    PlayAttachment(v596);
                    task_wait(0.2);
                    local v597 = u566.Test2:Clone();
                    v597:ScaleTo(0.35);
                    PlayMesh({
                        T = 0.7,
                        Model = v597,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, 2, -4) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    task_wait(0.1);
                    local v598 = u566.JumpCresc2:Clone();
                    v598:ScaleTo(1.6);
                    PlayMesh({
                        Model = v598,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, -3, -4) * CFrame.Angles(1.5707963267948966, 0, -1.5707963267948966),
                        Info = TweenInfo.new(2.45, Enum.EasingStyle.Exponential)
                    });
                    task_wait(0.7);
                    local v599 = QuickFX({
                        FX = u566.HitAdjusted,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 8, 5) * CFrame.Angles(1.1344640137963142, 0, 3.141592653589793),
                        Maid = u567._maid
                    });
                    PlayAttachment(v599);
                    local v600 = u566.ForwardWave:Clone();
                    v600:ScaleTo(v600:GetScale() * 2);
                    PlayMesh({
                        EndT = 0,
                        Model = v600,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    task_wait(0.1);
                    local v601 = u566.Wind2:Clone();
                    v601:ScaleTo(3.5999999999999996);
                    PlayMesh({
                        Model = v601,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    local v602 = u566.Wind1:Clone();
                    v602:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        Model = v602,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    });
                    local v603 = u566.Bright:Clone();
                    v603:ScaleTo(5.1);
                    PlayMesh({
                        Model = v603,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.new(0, -40, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                    });
                    local v604 = u566.ForwardWave2:Clone();
                    v604:ScaleTo(v600:GetScale() * 2);
                    PlayMesh({
                        EndT = 0,
                        Model = v604,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.new(0, -10, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v605 = u566.ForwardWave3:Clone();
                    v605:ScaleTo(v600:GetScale() * 2);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v605,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.new(0, 70, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v606 = u566.Test2:Clone();
                    v606:ScaleTo(0.5);
                    PlayMesh({
                        T = 0.9,
                        Model = v606,
                        Anchor = v599.PrimaryPart.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                    });
                    task_wait(0.1);
                    local v607 = QuickFX({
                        FX = u566.WindBlast,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(2.6179938779914944, 0, 0),
                        Maid = u567._maid
                    });
                    local PrimaryPart2 = v607.PrimaryPart;
                    PrimaryPart2.Position = PrimaryPart2.Position - Vector3.new(0, 6, 0);
                    v607:ScaleTo(0.7);
                    PlayAttachment(v607);
                    local v608 = QuickFX({
                        FX = u566.RockExplode,
                        Anchor = v587.RockOuter.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Maid = u567._maid
                    });
                    LifeScale({
                        Scale = 1.5,
                        FX = v608
                    });
                    v608:ScaleTo(0.4);
                    PlayAttachment(v608);
                    local v609 = QuickFX({
                        FX = u566.DustGo,
                        Anchor = PrimaryPart.CFrame,
                        Maid = u567._maid
                    });
                    v609:ScaleTo(1.1);
                    LifeScale({
                        Scale = 1.5,
                        FX = v609
                    });
                    PlayAttachment(v609);
                end;

                local function FinalSequence() -- Line: 4781
                    -- upvalues: QuickFX (ref), u566 (copy), u567 (copy), PrimaryPart (copy), Able (ref), LifeScale (ref), PlayMesh (ref), hit (copy), PlayTween (ref), TweenService (copy), Lib (ref), PlayAttachment (ref), task_wait (copy), char (copy), TP (copy)
                    local u610 = QuickFX({
                        FX = u566.SOG,
                        Maid = u567._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                    });
                    Able({
                        On = true,
                        FX = u610
                    });
                    u610:ScaleTo(2);
                    LifeScale({
                        Scale = 2,
                        FX = u610
                    });
                    local v611 = u566.Travel:Clone();
                    v611:ScaleTo(0.5);
                    PlayMesh({
                        T = 0.1,
                        Model = v611,
                        Anchor = PrimaryPart.CFrame * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(5, Enum.EasingStyle.Exponential)
                    });
                    local u612 = QuickFX({
                        FX = u566.Spinning,
                        Anchor = hit.Torso.CFrame,
                        Maid = u567._maid
                    });

                    for _, descendant in pairs(u612:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            task.delay(0.5, function() -- Line: 4798
                                -- upvalues: PlayTween (ref), descendant (copy), TweenService (ref)
                                PlayTween(descendant, {
                                    Time = 1,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                            end);
                        end;
                    end;

                    task.delay(0.4, function() -- Line: 4806
                        -- upvalues: u612 (copy)
                        for _, descendant in pairs(u612:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 4813
                        -- upvalues: u612 (copy), hit (ref)
                        local v613 = tick();

                        while tick() - v613 < 1.7 do
                            u612.PrimaryPart.CFrame = hit.Torso.CFrame;
                            task.wait();
                        end;
                    end);
                    task.spawn(function() -- Line: 4821
                        -- upvalues: PrimaryPart (ref), u610 (copy), hit (ref), Able (ref)
                        local _, v614, _ = PrimaryPart.CFrame:ToOrientation();
                        local v615 = tick();

                        while task.wait() and tick() - v615 < 1.6 do
                            u610.PrimaryPart.CFrame = CFrame.new(hit.Torso.Position.X, PrimaryPart.Position.Y - PrimaryPart.Size.Y * 1.5, hit.Torso.Position.Z) * CFrame.Angles(0, v614 + 3.141592653589793, 0) * CFrame.new(0, 0, 6);
                        end;

                        Able({
                            On = false,
                            FX = u610
                        });
                    end);
                    task.delay(0.2, function() -- Line: 4830
                        -- upvalues: QuickFX (ref), u566 (ref), u567 (ref), Lib (ref), hit (ref), PrimaryPart (ref), PlayAttachment (ref), task_wait (ref), LifeScale (ref)
                        local v616 = QuickFX({
                            Ray = true,
                            FX = u566.General,
                            Maid = u567._maid,
                            Anchor = Lib.getTorsoCF(hit) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                        });

                        if v616 then
                            v616:ScaleTo(0.2);
                            PlayAttachment(v616);
                        end;

                        task_wait(0.45);

                        for i = 1, 4 do
                            local v617 = QuickFX({
                                Ray = true,
                                FX = u566.General,
                                Maid = u567._maid,
                                Anchor = Lib.getTorsoCF(hit) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                            });

                            if v617 then
                                LifeScale({
                                    Scale = 2.5,
                                    FX = v617
                                });
                                v617:ScaleTo(1 - i / 10);
                                PlayAttachment(v617);
                            end;

                            task_wait(i / 10);
                            local _ = i;
                        end;
                    end);
                    task.delay(0.45, function() -- Line: 4849
                        -- upvalues: QuickFX (ref), u566 (ref), u567 (ref), Lib (ref), char (ref), PrimaryPart (ref), PlayAttachment (ref), PlayMesh (ref), task_wait (ref), TP (ref)
                        local v618 = QuickFX({
                            Ray = true,
                            FX = u566.Dust,
                            Maid = u567._maid,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                        });

                        if v618 then
                            PlayAttachment(v618);
                            local v619 = u566.RockUp:Clone();
                            v619:ScaleTo(1.5);
                            PlayMesh({
                                Model = v619,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 0, 0),
                                Info = TweenInfo.new(1.3, Enum.EasingStyle.Exponential)
                            });
                            local v620 = u566.RockUp2:Clone();
                            v620:ScaleTo(0.7);
                            PlayMesh({
                                Model = v620,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                                Info = TweenInfo.new(0.8, Enum.EasingStyle.Exponential)
                            });
                            local v621 = u566.Wind3:Clone();
                            v621:ScaleTo(1);
                            PlayMesh({
                                Model = v621,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(1.8, Enum.EasingStyle.Exponential)
                            });
                            task_wait(0.3);
                            task.spawn(function() -- Line: 4867
                                -- upvalues: TP (ref), char (ref)
                                TP(char, 0.5);
                            end);
                            task_wait(0.4);
                            local v622 = QuickFX({
                                FX = u566.FLASH,
                                Maid = u567._maid,
                                Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                            });
                            PlayAttachment(v622);
                            local v623 = u566.FlashSpin:Clone();
                            v623:ScaleTo(1);
                            PlayMesh({
                                T = 0.7,
                                Model = v623,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                            });
                            local v624 = u566.ReverseWind:Clone();
                            v624:ScaleTo(0.7);
                            PlayMesh({
                                Model = v624,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                            });
                            local v625 = u566.ReverseWind2:Clone();
                            v625:ScaleTo(0.6);
                            PlayMesh({
                                Model = v625,
                                Anchor = v618.PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                            });
                            task.wait(1.1);
                            PlayAttachment((QuickFX({
                                FX = u566.FLASH,
                                Maid = u567._maid,
                                Anchor = v622.PrimaryPart.CFrame * CFrame.new(0, 0, -78)
                            })));
                        end;
                    end);
                end;

                local u626 = {};
                local u627 = {};

                local function EndStart() -- Line: 4898
                    -- upvalues: plr (ref), char (copy), hit (copy), u627 (copy), u626 (copy)
                    if plr.Character == char or plr.Character == hit then
                        shared.sfx({
                            SoundId = "rbxassetid://18879019770",
                            Volume = 7,
                            Parent = workspace
                        }):Play();
                        local u628 = nil;
                        local u629 = 1;
                        local u630 = nil;
                        u630 = shared.loop(function() -- Line: 4907
                            -- upvalues: u627 (ref), u629 (ref), u630 (ref), u628 (ref)
                            local v631 = u627[u629];

                            if not v631 then
                                for _, v in pairs(u627) do
                                    v:Destroy();
                                end;

                                return u630();
                            end;

                            u629 = u629 + 1;
                            v631.Size = UDim2.new(1, 0, 1, 0);

                            if u628 then
                                u628:Destroy();
                            end;

                            u628 = v631;
                        end, 24);
                    end;

                    task.wait(2.65);

                    if plr.Character == char or plr.Character == hit then
                        local u632 = nil;
                        local u633 = 1;
                        local u634 = nil;
                        u634 = shared.loop(function() -- Line: 4928
                            -- upvalues: u626 (ref), u633 (ref), char (ref), u634 (ref), u632 (ref)
                            local v635 = u626[u633];

                            if not v635 then
                                for _, v in pairs(u626) do
                                    v:Destroy();
                                end;

                                local Folder = Instance.new("Folder");
                                Folder.Name = "camexpired";
                                Folder.Parent = char;
                                game:GetService("Debris"):AddItem(Folder, 0.7);

                                return u634();
                            end;

                            u633 = u633 + 1;
                            v635.Size = UDim2.new(1, 0, 1, 0);

                            if u632 then
                                u632:Destroy();
                            end;

                            u632 = v635;
                        end, 24);
                    end;
                end;

                local function OneInch() -- Line: 4947
                    -- upvalues: Fang (copy), u565 (copy), Lib (ref), hit (copy), PlayTween (ref), TweenService (copy), u567 (copy), workspace_Thrown (copy), task_wait (copy), QuickFX (ref), u566 (copy), PlayAttachment (ref), Shared (ref), LifeScale (ref), RaiseZIndex (ref), TP (copy), char (copy), PrimaryPart (copy), PlayMesh (ref), Able (ref)
                    local u636 = Fang.Velocity:Clone();
                    table.insert(u565, u636);
                    u636:PivotTo(Lib.getTorsoCF(hit) * CFrame.new(0, 0, 3));

                    for _, descendant in pairs(u636:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            descendant.TextureSpeed = descendant.TextureSpeed * 2;
                        elseif descendant:IsA("Attachment") and descendant.Name == "A1" then
                            descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, 20);
                            TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                                CFrame = descendant.CFrame * CFrame.new(0, 0, -20)
                            }):Play();
                        end;
                    end;

                    local u637 = u567._maid:give(Instance.new("NumberValue"));
                    u567._maid:giveTask(u637.Changed:Connect(function() -- Line: 4968
                        -- upvalues: u636 (copy), u637 (copy)
                        u636:ScaleTo(u637.Value);
                    end));
                    u636:ScaleTo(0.1);
                    u637.Value = u636:GetScale();
                    u636.Parent = workspace_Thrown;
                    TweenService:Create(u637, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Value = 1
                    }):Play();
                    task_wait(0.4);
                    local u638 = QuickFX({
                        FX = u566.OneInch2,
                        Anchor = Lib.getTorsoCF(hit) * CFrame.new(0, 0, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                        Maid = u567._maid
                    });
                    PlayAttachment(u638);
                    TweenService:Create(u637, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Value = 2
                    }):Play();
                    TweenService:Create(u636.PrimaryPart, TweenInfo.new(0.44999999999999996, Enum.EasingStyle.Sine), {
                        CFrame = u636.PrimaryPart.CFrame * CFrame.new(0, 0, 10)
                    }):Play();

                    for _, descendant in pairs(u636:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.TextureSpeed = descendant.TextureSpeed * 0.5;
                        end;
                    end;

                    task.delay(0.03, function() -- Line: 4992
                        -- upvalues: u638 (copy), TweenService (ref)
                        for _, descendant in pairs(u638:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    TimeScale = 0.03
                                }):Play();
                            end;
                        end;
                    end);
                    local v639 = u566.BouttaGo:Clone();
                    v639.Parent = workspace.Thrown;
                    Shared.g_QuickWeld(v639.PrimaryPart, hit.Torso, workspace.Thrown, u565);
                    v639:ScaleTo(0.7);
                    LifeScale({
                        Scale = 0.2,
                        FX = v639
                    });
                    RaiseZIndex({
                        Count = 4,
                        FX = v639
                    });

                    for _, descendant in pairs(v639:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Rate = descendant.Rate * 4;
                        end;
                    end;

                    task.spawn(function() -- Line: 5013
                        -- upvalues: hit (ref), TP (ref), task_wait (ref)
                        if not (game.Players:GetPlayerFromCharacter(hit) and (hit:GetAttribute("Character") == "Zombie" and hit.Humanoid.Health <= 40)) then
                            TP(hit, 0.05);
                            task_wait(0.1);
                            TP(hit, 0.05);
                        end;
                    end);
                    local u640 = QuickFX({
                        Ray = true,
                        FX = u566.GoodWind2,
                        Maid = u567._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                    });

                    if u640 then
                        u640:ScaleTo(1);
                        PlayAttachment(u640);
                    end;

                    local v641 = u566.SlowGrad:Clone();
                    v641:ScaleTo(2.5);
                    PlayMesh({
                        Model = v641,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(5, Enum.EasingStyle.Sine)
                    });
                    local v642 = u566.TestWind3:Clone();
                    v642:ScaleTo(1.7);
                    PlayMesh({
                        Model = v642,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(4, Enum.EasingStyle.Sine)
                    });
                    task.delay(0.2, function() -- Line: 5042
                        -- upvalues: u640 (copy), TweenService (ref)
                        for _, descendant in pairs(u640:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    TimeScale = 0.03
                                }):Play();
                            end;
                        end;
                    end);
                    task_wait(0.9);
                    v642:Destroy();
                    v641:Destroy();
                    local v643 = u566.SlowGrad:Clone();
                    v643:ScaleTo(2);
                    PlayMesh({
                        Model = v643,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -65.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    Able({
                        On = false,
                        FX = v639
                    });
                    TweenService:Create(u637, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Value = 4
                    }):Play();
                    TweenService:Create(u636.PrimaryPart, TweenInfo.new(0.44999999999999996, Enum.EasingStyle.Sine), {
                        CFrame = u636.PrimaryPart.CFrame * CFrame.new(0, 0, 0)
                    }):Play();

                    for _, descendant in pairs(u636:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.TextureSpeed = descendant.TextureSpeed * 0.3;
                            PlayTween(descendant, {
                                Time = 3.4499999999999997,
                                EasingStyle = "Sine",
                                Goal = {
                                    TextureSpeed = 0.1,
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 3.4499999999999997);
                        elseif descendant:IsA("Attachment") and descendant.Name == "A0" then
                            TweenService:Create(descendant, TweenInfo.new(6.8, Enum.EasingStyle.Exponential), {
                                CFrame = descendant.CFrame * CFrame.new(0, 0, 170)
                            }):Play();
                        end;
                    end;

                    local v644 = u566.TestWind3:Clone();
                    v644:ScaleTo(1.7);
                    PlayMesh({
                        Model = v644,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68.5) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Sine)
                    });
                    local v645 = u566.TestWind2:Clone();
                    v645:ScaleTo(1.5);
                    PlayMesh({
                        T = 1,
                        Model = v645,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    local v646 = u566.TestWind2:Clone();
                    v646:ScaleTo(1.4);
                    PlayMesh({
                        T = 1,
                        Model = v646,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    local v647 = u566.Test2:Clone();
                    v647:ScaleTo(3);
                    PlayMesh({
                        T = 0.8,
                        Model = v647,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    local v648 = u566.Test2Sustain:Clone();
                    v648:ScaleTo(2.35);
                    PlayMesh({
                        T = 0.2,
                        Model = v648,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                    });
                    local v649 = u566.InchRing:Clone();
                    v649:ScaleTo(2);
                    PlayMesh({
                        T = 0,
                        Model = v649,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    local v650 = u566.Travel:Clone();
                    v650:ScaleTo(1);
                    PlayMesh({
                        T = 0,
                        Model = v650,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    local v651 = u566.Bright:Clone();
                    v651:ScaleTo(6);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v651,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    u640:Destroy();
                    local v652 = QuickFX({
                        Ray = true,
                        FX = u566.GoodWind2,
                        Maid = u567._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.8, 0)
                    });

                    if v652 then
                        v652:ScaleTo(3);
                        PlayAttachment(v652);
                    end;

                    local v653 = u566.Linger3:Clone();
                    v653:ScaleTo(2.5);
                    PlayMesh({
                        T = 1,
                        Model = v653,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(4, Enum.EasingStyle.Exponential)
                    });
                    local v654 = u566.LingerLong:Clone();
                    v654:ScaleTo(2);
                    PlayMesh({
                        T = 1,
                        Model = v654,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(5, Enum.EasingStyle.Exponential)
                    });
                    local v655 = u566.LingerLongSmol:Clone();
                    v655:ScaleTo(0.6);
                    PlayMesh({
                        T = 1,
                        Model = v655,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                    });
                    local v656 = u566.Groundthing2:Clone();
                    v656:ScaleTo(2.5);
                    PlayMesh({
                        T = 1,
                        Model = v656,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                    });

                    for _, descendant in pairs(u638:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;

                    for _, descendant in pairs(u640:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;

                    local v657 = QuickFX({
                        FX = u566.InchGo,
                        Anchor = Lib.getTorsoCF(hit) * CFrame.new(0, 0, -20) * CFrame.Angles(3.141592653589793, 0, 0),
                        Maid = u567._maid
                    });
                    v657:ScaleTo(2);
                    PlayAttachment(v657);
                    local v658 = QuickFX({
                        FX = u566.TravelBeam,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -60) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966),
                        Maid = u567._maid
                    });

                    for _, descendant in pairs(v658:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 2.4000000000000004,
                                EasingStyle = "Sine",
                                Goal = {
                                    TextureSpeed = 0.1,
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 2.4000000000000004);
                        end;
                    end;

                    local v659 = u566.ForwardWave3:Clone();
                    v659:ScaleTo(1.5);
                    PlayMesh({
                        T = 1,
                        EndT = 0,
                        Model = v659,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -260) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v660 = u567._maid:give(u566.Placements:Clone());
                    v660:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, -60) * CFrame.Angles(0, 0, 0));
                    v660.Parent = workspace_Thrown;

                    for i = 1, 3 do
                        PlayAttachment(v660:FindFirstChild(i));
                        task_wait(0.15);
                        local _ = i;
                    end;
                end;

                if p560.jump then
                    if plr.Character == char or plr.Character == hit then
                        for i = 1, 10 do
                            local v661 = Fang.Impact[i];
                            local ImageLabel = Instance.new("ImageLabel");
                            ImageLabel.Image = v661.Image;
                            ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1);
                            ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                            ImageLabel.ZIndex = i;
                            ImageLabel.Parent = plr.PlayerGui.MobileJunk;
                            u626[i] = ImageLabel;
                            local _ = i;
                        end;

                        for i = 1, 60 do
                            local v662 = Fang.Purple[i];
                            local ImageLabel = Instance.new("ImageLabel");
                            ImageLabel.Image = v662.Texture;
                            ImageLabel.BackgroundTransparency = 1;
                            ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1);
                            ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                            ImageLabel.ZIndex = i;
                            ImageLabel.Parent = plr.PlayerGui.MobileJunk;
                            u627[i] = ImageLabel;
                            local _ = i;
                        end;
                    end;

                    task.spawn(JumpAndKick);
                    task.delay(1.8, FinalSequence);
                    task.delay(6, EndStart);
                    task.delay(7.935, OneInch);

                    return;
                end;

                local function shockwave(p663) -- Line: 5198
                    -- upvalues: PrimaryPart (copy), u566 (copy), PlayMesh (ref), u567 (copy), workspace_Thrown (copy), TweenService (copy), Random_new_ret (copy), incam (ref), Fang (copy), u565 (copy), bezier (ref), task_wait (copy), QuickFX (ref), LifeScale (ref), PlayAttachment (ref)
                    for i = 1, 1 do
                        local u664 = p663 or PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.2, -i * 11);
                        local v665 = u566.Shockwave:Clone();
                        v665:ScaleTo(1);
                        PlayMesh({
                            Model = v665,
                            Anchor = u664,
                            Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                        });
                        local v666 = u566.Wave1:Clone();
                        v666:ScaleTo(1);
                        PlayMesh({
                            Model = v666,
                            Anchor = u664,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                        });
                        local v667 = u567._maid:give(u566.Hmmm:Clone());
                        v667:SetPrimaryPartCFrame(u664 * CFrame.Angles(0, 3.141592653589793, 0));
                        v667.Parent = workspace_Thrown;
                        local _ = i;

                        for _, descendant in pairs(v667:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Width0 = 0,
                                    Width1 = 0
                                }):Play();
                            elseif descendant:IsA("Attachment") then
                                local CFrame2 = descendant.CFrame;
                                descendant.CFrame = CFrame.new(0, 0, 0);
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    CFrame = CFrame2
                                }):Play();
                            end;
                        end;

                        task.spawn(function() -- Line: 5224
                            -- upvalues: u664 (copy), Random_new_ret (ref), incam (ref), u567 (ref), Fang (ref), u565 (ref), workspace_Thrown (ref), PrimaryPart (ref), bezier (ref), TweenService (ref), task_wait (ref)
                            for i2 = 1, math.random(3, 4) do
                                local v668 = u664 * CFrame.new(Random_new_ret:NextNumber(-20, 20), 5, Random_new_ret:NextNumber(-20, 20));
                                local v669 = game.Workspace:Raycast(v668.p, Vector3.new(0, -50, 0));
                                local u670;

                                if v669 and incam(u664.Position) then
                                    local u671 = u567._maid:give(Fang.Rock:GetChildren()[math.random(1, #Fang.Rock:GetChildren())]:Clone());
                                    table.insert(u565, u671);
                                    u671.CFrame = u664;
                                    u671.Parent = workspace_Thrown;
                                    local u672 = v669.Position + Vector3.new(0, PrimaryPart.Size.Y * 1.5, 0);
                                    local Magnitude = (u664.Position - u672).Magnitude;
                                    local v673 = Random_new_ret:NextNumber(10, 20);
                                    local v674 = CFrame.new(u664.Position, u672) * CFrame.new(0, 0, -Magnitude / 2) * CFrame.new(0, v673, -Magnitude / 2);
                                    local math_clamp_ret = math.clamp(Magnitude, 20, (1 / 0));
                                    u670 = i2;
                                    local u675 = {};

                                    for i3 = 0, math_clamp_ret do
                                        table.insert(u675, bezier(i3 / math_clamp_ret, u664.Position, v674.Position, u672));
                                        local _ = i3;
                                    end;

                                    u671.Size = u671.Size * Random_new_ret:NextNumber(1.1, 1.3);
                                    u671.Material = v669.Material;
                                    u671.Color = v669.Instance.Color;
                                    TweenService:Create(u671, TweenInfo.new(Random_new_ret:NextNumber(0.3, 0.5), Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                    task.spawn(function() -- Line: 5256
                                        -- upvalues: u675 (copy), u670 (copy), u672 (copy), task_wait (ref), u671 (copy)
                                        local u676 = 0;
                                        local u677 = nil;
                                        u677 = shared.loop(function() -- Line: 5258
                                            -- upvalues: u676 (ref), u675 (ref), u677 (ref), u670 (ref), u672 (ref), task_wait (ref), u671 (ref)
                                            u676 = u676 + 1;
                                            local _ = u676 / #u675;
                                            local v678 = u675[u676];

                                            if not v678 then
                                                return u677();
                                            end;

                                            local _ = u675[u670 + 1];
                                            task_wait(0.001);
                                            local v679, v680, v681 = u671.CFrame:ToOrientation();
                                            u671.CFrame = CFrame.new(v678) * CFrame.Angles(v679, v680, v681);
                                        end, 60);
                                    end);
                                else
                                    u670 = i2;
                                end;
                            end;
                        end);
                        local v682 = QuickFX({
                            FX = u566.StageHit,
                            Anchor = u664 * CFrame.new(0, 1, 0),
                            Maid = u567._maid
                        });
                        LifeScale({
                            Scale = 0.2,
                            FX = v682
                        });
                        PlayAttachment(v682);
                        local v683 = u566.SpikeFX2:Clone();
                        v683:ScaleTo(1);
                        PlayMesh({
                            Model = v683,
                            Anchor = u664 * CFrame.new(0, 0, 0),
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
                        });
                    end;
                end;

                if not p560.shockwaveHit then
                    if p560.shockwave then
                        return shockwave(p560.shockwave);
                    end;

                    (function() -- Line: 5500, Name: FirstSequence
                        -- upvalues: task_wait (copy), u566 (copy), PlayMesh (ref), PrimaryPart (copy), QuickFX (ref), u567 (copy), PlayAttachment (ref)
                        task_wait(0.567);
                        local v684 = u566.ForwardWave:Clone();
                        v684:ScaleTo(v684:GetScale() * 1);
                        PlayMesh({
                            EndT = 1,
                            Model = v684,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 6, -2.5) * CFrame.Angles(-0.17453292519943295, 0, -1.5707963267948966),
                            Info = TweenInfo.new(0.12, Enum.EasingStyle.Sine)
                        });
                        task_wait(0.05);
                        local v685 = u566.Wind2:Clone();
                        v685:ScaleTo(1.2);
                        PlayMesh({
                            Model = v685,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 2, 0),
                            Info = TweenInfo.new(1.5, Enum.EasingStyle.Exponential)
                        });
                        local v686 = u566.Wind1:Clone();
                        v686:ScaleTo(0.7);
                        PlayMesh({
                            Model = v686,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 2, 0),
                            Info = TweenInfo.new(0.75, Enum.EasingStyle.Exponential)
                        });
                        local v687 = u566.Linger:Clone();
                        v687:ScaleTo(0.9);
                        PlayMesh({
                            Model = v687,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -2.5, 6) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.75, Enum.EasingStyle.Exponential)
                        });
                        local v688 = u566.Linger2:Clone();
                        v688:ScaleTo(v688:GetScale() * 1);
                        PlayMesh({
                            Model = v688,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -1.5, 6) * CFrame.Angles(-0.4363323129985824, -1.5707963267948966, 0),
                            Info = TweenInfo.new(1.0499999999999998, Enum.EasingStyle.Exponential)
                        });
                        local v689 = u566.Bright:Clone();
                        v689:ScaleTo(2.4);
                        PlayMesh({
                            EndT = 0,
                            Model = v689,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 12, -2),
                            Info = TweenInfo.new(0.26, Enum.EasingStyle.Sine)
                        });
                        local v690 = u566.Bright:Clone();
                        v690:ScaleTo(1.6);
                        PlayMesh({
                            EndT = 0,
                            Model = v690,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 6, -2),
                            Info = TweenInfo.new(0.22100000000000003, Enum.EasingStyle.Sine)
                        });
                        local v691 = u566.Upwave:Clone();
                        v691:ScaleTo(v691:GetScale() * 1);
                        PlayMesh({
                            EndT = 0,
                            Model = v691,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                            Info = TweenInfo.new(0.12, Enum.EasingStyle.Sine)
                        });
                        local v692 = QuickFX({
                            FX = u566.StompSmoke,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.5),
                            Maid = u567._maid
                        });
                        v692:ScaleTo(v692:GetScale() * 1);
                        PlayAttachment(v692);
                        local v693 = u566.Crescent2:Clone();
                        v693:ScaleTo(v693:GetScale() * 1);
                        PlayMesh({
                            EndT = 0,
                            Model = v693,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -2.5, -2) * CFrame.Angles(0.08726646259971647, 0, 0),
                            Info = TweenInfo.new(0.12, Enum.EasingStyle.Sine)
                        });
                        task_wait(0.1);
                    end)();

                    return CONTINUE;
                end;

                local v694 = ray({
                    dir = Vector3.new(0, -50, 0),
                    orig = p560.shockwaveHit.Position
                });
                local u695 = u566.Rack:Clone();
                u695:PivotTo(p560.shockwaveHit * CFrame.new(0, -1, -0.0290527344, 1, 0, 0, 0, 0, -1, 0, 1, 0));

                if v694 then
                    u695.MaterialInner.Material = v694.Material;
                    u695.MaterialInner.Color = v694.Color;
                    u695.MaterialOuter.Material = v694.Material;
                    u695.MaterialOuter.Color = v694.Color;
                end;

                u695.Parent = workspace.Thrown;
                cs:AddTag(u695, "RockFang" .. char.Name);
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://18871380146";
                local u696 = u695.AnimationController:LoadAnimation(Animation);
                u696:Play();
                task.spawn(function() -- Line: 5304
                    -- upvalues: u566 (copy), PrimaryPart (copy), char (copy), u696 (ref), u695 (copy), hit (copy), plr (ref), Shared (ref), u565 (copy)
                    local u697 = u566.CameraRig:Clone();
                    u697:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 0, 0));
                    u697.Parent = workspace.Thrown;
                    local Animation2 = Instance.new("Animation");
                    Animation2.AnimationId = "rbxassetid://18874582671";
                    local u698 = u697.AnimationController:LoadAnimation(Animation2);
                    u698:Play(0);
                    u698.Looped = false;
                    local v699 = tick();

                    repeat
                        task.wait();
                    until tick() - v699 > 3 or char:FindFirstChild("jumpup");

                    if tick() - v699 > 3 then
                        return;
                    end;

                    u696:Stop();
                    local Animation3 = Instance.new("Animation");
                    Animation3.AnimationId = "rbxassetid://18871383442";
                    u695.AnimationController:LoadAnimation(Animation3):Play();
                    task.delay(1.57, function() -- Line: 5324
                        -- upvalues: u695 (ref), hit (ref), plr (ref), char (ref), u698 (ref), PrimaryPart (ref), u697 (copy), Shared (ref), u565 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://18872160339",
                            Volume = 3,
                            Parent = u695.InnerController
                        }):Play();

                        if hit == plr.Character or char == plr.Character then
                            u698:Play(0);
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            workspace_CurrentCamera.FieldOfView = 40;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            shared.SetCore(false, nil, true);
                            local CFrame2 = PrimaryPart.CFrame;
                            local PrimaryPart2 = char.PrimaryPart;
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            local u700 = nil;
                            local u701 = nil;
                            local u702 = char;
                            local Character = plr.Character;
                            local PrimaryPart3 = plr.Character.PrimaryPart;
                            local u703 = false;
                            local u704 = false;
                            local u705 = tick();
                            local u706 = nil;
                            u706 = game:GetService("RunService").Heartbeat:Connect(function(p707) -- Line: 5348
                                -- upvalues: CFrame2 (ref), PrimaryPart (ref), u697 (ref), Character (copy), PrimaryPart3 (copy), u702 (copy), PrimaryPart2 (copy), char (ref), workspace_CurrentCamera (copy), plr (ref), Shared (ref), u706 (ref), u705 (copy), u703 (ref), u704 (ref), Destruction (copy), u700 (ref), u701 (ref)
                                if (CFrame2.Position - PrimaryPart.Position).magnitude <= 10 then
                                    u697:PivotTo(PrimaryPart.CFrame * CFrame.new(-0.5, 0, 1.975));
                                    CFrame2 = PrimaryPart.CFrame;
                                end;

                                if not (u697.Parent and (Character.Parent and (PrimaryPart3.Parent and (u702.Parent and (PrimaryPart2.Parent and not char:FindFirstChild("camexpired")))))) then
                                    workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

                                    if char == plr.Character then
                                        workspace_CurrentCamera.CFrame = CFrame.new((PrimaryPart.CFrame * CFrame.new(0, 5, 10)).Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                                        shared.smoothout(workspace_CurrentCamera.CFrame);
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 10,
                                            Last = 0.85
                                        });
                                    end;

                                    shared.SetCore(true, nil, true);

                                    return u706:Disconnect();
                                end;

                                if tick() - u705 >= 6.517 and not u703 then
                                    u703 = true;
                                    u697:PivotTo(u697.PrimaryPart.CFrame * CFrame.new(0.5, 0, 0));
                                end;

                                if tick() - u705 >= 8.517 and not u704 then
                                    u704 = true;
                                    u697:PivotTo(u697.PrimaryPart.CFrame * CFrame.new(0, 0, -1.2));
                                end;

                                local v708, v709 = Destruction.RidePart(PrimaryPart.Position);

                                if v708 ~= u700 then
                                    u700 = v708;
                                    u701 = nil;
                                end;

                                if tick() - u705 >= 1.917 and tick() - u705 <= 2.05 then
                                    workspace_CurrentCamera.CFrame = u697.CamPart.CFrame;
                                    u701 = v709 and v709:ToObjectSpace(workspace_CurrentCamera.CFrame) or nil;

                                    return;
                                end;

                                if not v709 then
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(u697.CamPart.CFrame, 1 - 9e-14 ^ p707);

                                    return;
                                end;

                                u701 = (u701 or v709:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v709:ToObjectSpace(u697.CamPart.CFrame), 1 - 9e-14 ^ p707);
                                workspace_CurrentCamera.CFrame = v709 * u701;
                            end);
                            table.insert(u565, u706);
                            local u710 = nil;
                            u710 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 5401
                                -- upvalues: u706 (ref), workspace_CurrentCamera (copy), u710 (ref), Destruction (copy), PrimaryPart (ref), u701 (ref), u700 (ref)
                                if not u706.Connected or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                    return u710:Disconnect();
                                end;

                                local v711, v712 = Destruction.RidePart(PrimaryPart.Position);

                                if v712 and (u701 and v711 == u700) then
                                    workspace_CurrentCamera.CFrame = v712 * u701;
                                end;
                            end);
                            table.insert(u565, u710);
                        end;
                    end);
                end);
                local shockwaveHit = p560.shockwaveHit;
                PlayAttachment((QuickFX({
                    FX = u566.StageSmoke,
                    Anchor = shockwaveHit,
                    Maid = u567._maid
                })));
                local v713 = u566.RockUp:Clone();
                v713:ScaleTo(3);
                PlayMesh({
                    Model = v713,
                    Anchor = shockwaveHit * CFrame.new(0, 0, 0),
                    Info = TweenInfo.new(1.3, Enum.EasingStyle.Exponential)
                });
                local v714 = u566.RockUp2:Clone();
                v714:ScaleTo(0.7);
                PlayMesh({
                    Model = v714,
                    Anchor = shockwaveHit * CFrame.new(0, -4, -9) * CFrame.Angles(0.7853981633974483, 0, -1.5707963267948966),
                    Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                });
                local v715 = u566.RockUp3:Clone();
                v715:ScaleTo(0.8);
                PlayMesh({
                    Model = v715,
                    Anchor = shockwaveHit * CFrame.new(0, -3, -7) * CFrame.Angles(0.7853981633974483, 0, -1.5707963267948966),
                    Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                });
                local v716 = u566.RockUp4:Clone();
                v716:ScaleTo(0.8);
                PlayMesh({
                    Model = v716,
                    Anchor = shockwaveHit * CFrame.new(0, -3, -7) * CFrame.Angles(0.7853981633974483, 0, -1.5707963267948966),
                    Info = TweenInfo.new(1.4, Enum.EasingStyle.Exponential)
                });
                local v717 = u566.Crescent:Clone();
                v717:ScaleTo(1.5);
                PlayMesh({
                    EndT = 1,
                    Model = v717,
                    Anchor = shockwaveHit * CFrame.Angles(0.08726646259971647, 3.141592653589793, 0),
                    Info = TweenInfo.new(1.12, Enum.EasingStyle.Exponential)
                });
                local v718 = u566.CrescentLinger:Clone();
                v718:ScaleTo(1.5);
                PlayMesh({
                    EndT = 1,
                    Model = v718,
                    Anchor = shockwaveHit * CFrame.Angles(0.08726646259971647, 3.141592653589793, 0),
                    Info = TweenInfo.new(8.12, Enum.EasingStyle.Exponential)
                });
                local v719 = u567._maid:give(u566.RockStuff:Clone());

                for _, child in pairs(v719:GetChildren()) do
                    u567._maid:give(child);
                    child.Parent = u695.RockOuter;
                end;

                for _, descendant in pairs(u695:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(5, Enum.EasingStyle.Sine), {
                            TextureSpeed = 0
                        }):Play();
                        PlayTween(descendant, {
                            Time = 5,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 5);
                    elseif descendant:IsA("ParticleEmitter") then
                        task.delay(3.5, function() -- Line: 5455
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                end;

                local v720 = shockwaveHit * CFrame.new(0, 0, -5);
                local v721 = QuickFX({
                    FX = u566.StageHit,
                    Anchor = v720,
                    Maid = u567._maid
                });
                LifeScale({
                    Scale = 0.2,
                    FX = v721
                });
                v721:ScaleTo(2);
                PlayAttachment(v721);
                local v722 = u566.SpikeFX2:Clone();
                v722:ScaleTo(2);
                PlayMesh({
                    Model = v722,
                    Anchor = v720 * CFrame.new(0, 0, 0),
                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
                });
                local v723 = u566.Shockwave:Clone();
                v723:ScaleTo(2);
                PlayMesh({
                    Model = v723,
                    Anchor = v720,
                    Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                });
                local v724 = u566.Wave1:Clone();
                v724:ScaleTo(2);
                PlayMesh({
                    Model = v724,
                    Anchor = v720,
                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                });
                local v725 = u567._maid:give(u566.Hmmm:Clone());
                v725:SetPrimaryPartCFrame(v720 * CFrame.Angles(0, 3.141592653589793, 0));
                v725:ScaleTo(2);
                v725.Parent = workspace_Thrown;

                for _, descendant in pairs(v725:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    elseif descendant:IsA("Attachment") then
                        local CFrame2 = descendant.CFrame;
                        descendant.CFrame = CFrame.new(0, 0, 0);
                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            CFrame = CFrame2
                        }):Play();
                    end;
                end;
            end,

            ClawEffects = function(p726, p727, p728, p729) -- Line: 5559, Name: ClawEffects
                -- upvalues: emulateEnvironment (copy), plr (copy), MeshFlipbooks (copy), Lib (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), PlayTween (copy), LifeScale (copy), Shared (copy), CONTINUE (copy)
                local char = p726.char;
                local hit = p726.hit;
                local id = p726.id;
                local u730 = nil;
                local PrimaryPart = char.PrimaryPart;
                local u731, u732 = emulateEnvironment(game.ReplicatedStorage.Resources.Claw, {}, 8);
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();

                if char ~= plr.Character and (hit ~= plr.Character and (PrimaryPart and not shared.cull.work(PrimaryPart.Position, 100))) then
                    return;
                end;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                        u730 = v;
                        break;
                    end;
                end;

                local u733 = {
                    CFrame.new(
                        -0.681274414,
                        -0.00341796875,
                        -5.6879425,
                        -0.0565820038,
                        -1.90045348e-8,
                        -0.998397946,
                        -5.32785194e-9,
                        1,
                        -1.87330862e-8,
                        0.998397946,
                        4.25936131e-9,
                        -0.0565820038
                    ),
                    CFrame.new(
                        -0.681274414,
                        -0.00341796875,
                        -5.6879425,
                        -0.0565820038,
                        -1.90045348e-8,
                        -0.998397946,
                        -5.32785194e-9,
                        1,
                        -1.87330862e-8,
                        0.998397946,
                        4.25936131e-9,
                        -0.0565820038
                    ),
                    CFrame.new(
                        -0.123588562,
                        -0.57019043,
                        -5.10148621,
                        -1,
                        -1.04749795e-7,
                        -1.07288361e-6,
                        -1.04749816e-7,
                        1,
                        2.30172112e-8,
                        1.07288361e-6,
                        2.30173303e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.520149231,
                        0.283294678,
                        -6.25305176,
                        -1,
                        -9.97793208e-8,
                        -5.96046448e-7,
                        -9.97793279e-8,
                        1,
                        2.19046328e-8,
                        5.96046448e-7,
                        2.19046932e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.52015686,
                        -0.740966797,
                        -5.22492218,
                        -1,
                        -8.23651618e-8,
                        -5.96046448e-7,
                        -8.23651689e-8,
                        1,
                        1.80769337e-8,
                        5.96046448e-7,
                        1.80769817e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.752059937,
                        -0.608215332,
                        -6.43431854,
                        -1,
                        -5.26426298e-8,
                        -5.96046448e-7,
                        -5.26426369e-8,
                        1,
                        1.15525634e-8,
                        5.96046448e-7,
                        1.15525935e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.752059937,
                        -0.608215332,
                        -6.43431854,
                        -1,
                        -5.26426298e-8,
                        -5.96046448e-7,
                        -5.26426369e-8,
                        1,
                        1.15525634e-8,
                        5.96046448e-7,
                        1.15525935e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.752059937,
                        -0.608215332,
                        -6.43431854,
                        -1,
                        -5.26426298e-8,
                        -5.96046448e-7,
                        -5.26426369e-8,
                        1,
                        1.15525634e-8,
                        5.96046448e-7,
                        1.15525935e-8,
                        -1
                    ),
                    CFrame.new(
                        -0.135482788,
                        -0.372070312,
                        -5.458992,
                        -1,
                        -2.45717118e-8,
                        -5.96046448e-7,
                        -2.45717153e-8,
                        1,
                        5.39214451e-9,
                        5.96046448e-7,
                        5.39215783e-9,
                        -1
                    ),
                    CFrame.new(
                        0.0779037476,
                        -1.07763672,
                        -4.82855225,
                        -1,
                        -9.72527481e-9,
                        -5.96046448e-7,
                        -9.72527658e-9,
                        1,
                        2.13410378e-9,
                        5.96046448e-7,
                        2.13410933e-9,
                        -1
                    ),
                    CFrame.new(
                        0.181610107,
                        -0.127929688,
                        -5.86321259,
                        -1,
                        2.32240644e-8,
                        -5.96046448e-7,
                        2.3224068e-8,
                        1,
                        -5.09642906e-9,
                        5.96046448e-7,
                        -5.09644327e-9,
                        -1
                    ),
                    CFrame.new(
                        0.181549072,
                        -0.659301758,
                        -5.72239685,
                        -1,
                        5.92318479e-8,
                        -5.96046448e-7,
                        5.92318585e-8,
                        1,
                        -1.29980577e-8,
                        5.96046448e-7,
                        -1.29980959e-8,
                        -1
                    ),
                    CFrame.new(
                        0.181556702,
                        -0.467529297,
                        -5.35212708,
                        -1,
                        1.05984128e-7,
                        -5.96046448e-7,
                        1.05984135e-7,
                        1,
                        -2.32573605e-8,
                        5.96046448e-7,
                        -2.32574191e-8,
                        -1
                    ),
                    CFrame.new(
                        0.181549072,
                        -0.61895752,
                        -5.49699402,
                        -1,
                        5.10067331e-8,
                        -5.96046448e-7,
                        5.10067366e-8,
                        1,
                        -1.11928955e-8,
                        5.96046448e-7,
                        -1.11929248e-8,
                        -1
                    ),
                    CFrame.new(
                        0.181556702,
                        -0.293670654,
                        -5.82006073,
                        -1,
                        -1.1433837e-8,
                        -5.96046448e-7,
                        -1.14338379e-8,
                        1,
                        2.50907473e-9,
                        5.96046448e-7,
                        2.50908161e-9,
                        -1
                    )
                };
                local u734 = 0;

                local function GetVictimTorsoCF() -- Line: 5609
                    -- upvalues: u734 (ref), char (copy), u733 (copy)
                    u734 = u734 + 1;

                    return char.HumanoidRootPart.CFrame * u733[u734];
                end;

                local u735 = { "rbxassetid://14127444698", "rbxassetid://14127393320", "rbxassetid://14127393204", "rbxassetid://14127393113", "rbxassetid://14127392987", "rbxassetid://14127392831", "rbxassetid://14127392695", "rbxassetid://14127392572", "rbxassetid://14127392433", "rbxassetid://14127392308", "rbxassetid://14127448226", "rbxassetid://14127392018", "rbxassetid://14127391892" };

                local function PlaySlash(p736) -- Line: 5637
                    -- upvalues: u732 (copy), u731 (copy), workspace_Thrown (copy), u735 (copy)
                    local v737 = u732._maid:give(u731.Cone:Clone());
                    v737.CFrame = p736;
                    v737.Parent = workspace_Thrown;

                    for i = 1, #u735, 2 do
                        v737.Decal.Texture = u735[i];
                        task.wait(0.2 / #u735);
                        local _ = i;
                    end;
                end;

                local u738, u739;

                if p726.second then
                    u738 = nil;
                    u739 = nil;
                else
                    u738 = Instance.new("BodyVelocity");

                    u739 = function(p740, p741) -- Line: 5657
                        -- upvalues: char (copy), plr (ref), u738 (ref)
                        if char ~= plr.Character then
                            return;
                        end;

                        u738:SetAttribute("Speed", (p741 or 60) + 30);
                    end;

                    u738.Name = "moveme";
                    u738.MaxForce = Vector3.new(40000, 0, 40000);
                    u738:SetAttribute("Speed", 200);
                    u738:SetAttribute("Goto", 5);
                    u738:SetAttribute("End", 1);
                    u738:SetAttribute("Fallout", 0.9);
                    task.delay(3.2, function() -- Line: 5673
                        -- upvalues: u738 (ref)
                        u738:Destroy();
                    end);
                    local v742 = PrimaryPart:FindFirstChildOfClass("BodyVelocity");

                    if v742 then
                        v742:Destroy();
                    end;

                    u738.Parent = PrimaryPart;
                end;

                local function createSlash(p743, p744, p745: number, p746: vector, p747: any) -- Line: 5683
                    -- upvalues: PrimaryPart (copy), MeshFlipbooks (ref)
                    local v748 = PrimaryPart.CFrame * p743 * CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0);
                    local Cone = MeshFlipbooks.new("Cone", MeshFlipbooks.SlashWind0, PrimaryPart, v748, p746, p744);
                    Cone:Play(p745);
                    Cone:TweenCFrame(v748 * CFrame.Angles(0, math.rad(76), 0), TweenInfo.new(p745));
                end;

                local function TripleLine() -- Line: 5695
                    -- upvalues: Lib (ref), char (copy), Random_new_ret (copy), u734 (ref), char (copy), u733 (copy), QuickFX (ref), u731 (copy), u732 (copy), PlayAttachment (ref), workspace_Thrown (copy), TweenService (copy)
                    local CFrame_new_ret = CFrame.new(1, 0, -1);
                    local v749 = Lib.getTorsoCF(char) * CFrame.new(Random_new_ret:NextNumber(-2, 2), 0, Random_new_ret:NextNumber(-2, 2)) * CFrame_new_ret;
                    u734 = u734 + 1;
                    local v750 = char.HumanoidRootPart.CFrame * u733[u734] * CFrame.new(Random_new_ret:NextNumber(-2, 2), 0, Random_new_ret:NextNumber(-2, 2)) * CFrame_new_ret;
                    PlayAttachment((QuickFX({
                        FX = u731.Slashes,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, Random_new_ret:NextNumber(-7, -5), Random_new_ret:NextNumber(-3, 1)),
                        Maid = u732._maid
                    })));

                    for i = 1, 3 do
                        local v751 = v749 * CFrame.new(0, i, 0).Position;
                        local v752 = v750 * CFrame.new(0, i, 0).Position;
                        local v753 = u732._maid:give(u731.ShardSphere:Clone());
                        v753.CFrame = CFrame.new(v751, v752) * CFrame.Angles(0, 0, 0);
                        v753.Parent = workspace_Thrown;
                        v753.Color = Color3.fromRGB(100, 87, 171);
                        local v754 = Random_new_ret:NextNumber(0.5, 0.7) * 2;
                        v753.Size = Vector3.new(0.2, v754, v754);
                        local v755 = (v751 - v752).Magnitude * 5;
                        TweenService:Create(v753, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Size = Vector3.new(v755, 0, 0)
                        }):Play();
                        game.Debris:AddItem(v753, 0.2);
                        local _ = i;
                    end;
                end;

                local function createTripleSlash(p756, p757: vector, p758: number, p759: any) -- Line: 5725
                    -- upvalues: u730 (ref), u738 (ref), u739 (ref), createTripleSlash (copy), Random_new_ret (copy), TripleLine (copy), u731 (copy), PlayMesh (ref), PrimaryPart (copy), Lib (ref), char (copy), createSlash (copy)
                    if not u730.IsPlaying and u738 then
                        u738:Destroy();
                    end;

                    if u739 then
                        u739(nil, 65);
                    end;

                    if not p759 then
                        local v760 = p756 * CFrame.new(0, 0, -0);
                        local CFrame_Angles = CFrame.Angles;
                        local v761 = Random_new_ret:NextNumber(-15, 15);
                        createTripleSlash(v760 * CFrame_Angles(math.rad(v761), 0, 0), p757 * Random_new_ret:NextNumber(1.5, 2), p758 * 1.1, true);
                        TripleLine();
                        local v762 = u731.ForwardWave:Clone();
                        v762:ScaleTo(Random_new_ret:NextNumber(0.15, 0.25));
                        PlayMesh({
                            EndT = 1,
                            Model = v762,
                            Anchor = PrimaryPart.CFrame * p756 * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.07, Enum.EasingStyle.Sine)
                        });
                        local v763 = u731.TestWind3:Clone();
                        v763:ScaleTo(Random_new_ret:NextNumber(0.35, 0.45));
                        local v764 = {
                            EndT = 1,
                            Model = v763
                        };
                        local v765 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -4) * CFrame.Angles(0, -1.5707963267948966, 0);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v764.Anchor = v765 * CFrame_Angles2(math.rad(math_random_ret), 0, 0);
                        v764.Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                        PlayMesh(v764);
                        local v766 = u731.TestWind3:Clone();
                        v766:ScaleTo(Random_new_ret:NextNumber(0.35, 0.45));
                        local v767 = {
                            EndT = 1,
                            Model = v766
                        };
                        local v768 = Lib.getTorsoCF(char) * CFrame.new(0, 0, -4) * CFrame.Angles(0, -1.5707963267948966, 0);
                        local CFrame_Angles3 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        v767.Anchor = v768 * CFrame_Angles3(math.rad(math_random_ret2), 0, 0);
                        v767.Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential);
                        PlayMesh(v767);
                        local v769 = u731.Floor:Clone();
                        v769:ScaleTo(Random_new_ret:NextNumber(0.45, 0.55));
                        PlayMesh({
                            EndT = 1,
                            Model = v769,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.1, -1) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                        local v770 = u731.FPurp:Clone();
                        v770:ScaleTo(Random_new_ret:NextNumber(0.65, 0.75));
                        PlayMesh({
                            EndT = 1,
                            Model = v770,
                            Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.1, -1) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                    end;

                    createSlash(p756 * CFrame.new(0, 0, 0.4), Color3.fromRGB(223, 122, 8455), p758 * 0.5, p757 * 1, 170);
                    createSlash(p756 * CFrame.new(0, 0, 0.1), Color3.fromRGB(223, 122, 8455), p758 * 1, p757 * 0.95, 170);
                    createSlash(p756, Color3.fromRGB(57, 54, 150), p758 * 1, p757 * 1, 170);
                end;

                local function FirstEvent() -- Line: 5770
                    -- upvalues: createTripleSlash (copy), u730 (ref), task_wait (copy)
                    local function SlashSequence(p771) -- Line: 5774
                        -- upvalues: createTripleSlash (ref), u730 (ref), task_wait (ref)
                        createTripleSlash(CFrame.new(1, 0.4, -0.5) * CFrame.Angles(3.141592653589793, 0, 1.1344640137963142), Vector3.new(4, 17, 8), 0.2);
                        createTripleSlash(CFrame.new(1, 0.4, -0.5) * CFrame.Angles(3.141592653589793, 0, 1.1344640137963142), Vector3.new(4, 17, 4), 0.15);

                        if p771 then
                            if not u730.IsPlaying then
                                return;
                            end;

                            task_wait(0.2);
                        else
                            if not u730.IsPlaying then
                                return;
                            end;

                            task_wait(0.4);
                        end;

                        createTripleSlash(CFrame.new(1, 0.4, -1) * CFrame.Angles(3.141592653589793, 0, -1.1344640137963142), Vector3.new(4, 17, 8), 0.2);

                        if not u730.IsPlaying then
                            return;
                        end;

                        task_wait(0.2);

                        if not u730.IsPlaying then
                            return;
                        end;

                        createTripleSlash(CFrame.new(1, 0.8, -2.5) * CFrame.Angles(3.141592653589793, 0, 2.530727415391778), Vector3.new(4, 17, 8), 0.2);
                        task_wait(0.2);

                        if not u730.IsPlaying then
                            return;
                        end;

                        createTripleSlash(CFrame.new(1, 0.4, -3) * CFrame.Angles(3.141592653589793, 0, 1.1344640137963142), Vector3.new(4, 17, 8), 0.2);
                        task_wait(0.2);

                        if not u730.IsPlaying then
                            return;
                        end;

                        createTripleSlash(CFrame.new(1, 1, -3.5) * CFrame.Angles(3.141592653589793, 0, 2.181661564992912), Vector3.new(4, 17, 8), 0.2);
                    end;

                    SlashSequence();

                    if not u730.IsPlaying then
                        return;
                    end;

                    SlashSequence(true);

                    if not u730.IsPlaying then
                        return;
                    end;

                    task_wait(0.2);

                    if not u730.IsPlaying then
                        return;
                    end;

                    createTripleSlash(CFrame.new(1, 0.4, -3.5) * CFrame.Angles(3.141592653589793, 0, 1.1344640137963142), Vector3.new(4, 17, 8), 0.2);
                    task_wait(0.2);

                    if not u730.IsPlaying then
                        return;
                    end;

                    createTripleSlash(CFrame.new(1, 0.5, -3.5) * CFrame.Angles(3.141592653589793, 0, 2.181661564992912), Vector3.new(4, 17, 8), 0.2);
                    task_wait(0.2);

                    if not u730.IsPlaying then
                        return;
                    end;

                    createTripleSlash(CFrame.new(1, 0.4, -3.5) * CFrame.Angles(3.141592653589793, 0, -1.1344640137963142), Vector3.new(4, 17, 8), 0.2);
                end;

                local function HitEvent() -- Line: 5882
                    -- upvalues: char (copy), u730 (ref), QuickFX (ref), u731 (copy), Lib (ref), char (copy), u732 (copy), PlayAttachment (ref), TweenService (copy), PlayMesh (ref), PrimaryPart (copy), task_wait (copy)
                    local v772 = char.PrimaryPart:FindFirstChildOfClass("BodyVelocity");

                    if v772 and v772:GetAttribute("Goto") then
                        v772:SetAttribute("Goto", nil);
                    end;

                    if not u730.IsPlaying then
                        return;
                    end;

                    local v773 = QuickFX({
                        FX = u731.Slow,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0, -3) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Maid = u732._maid
                    });
                    PlayAttachment(v773);

                    for _, descendant in pairs(v773:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                TimeScale = 0.05
                            }):Play();
                        end;
                    end;

                    local v774 = u731.Bigg:Clone();
                    v774:ScaleTo(0.7);
                    PlayMesh({
                        EndT = 1,
                        Model = v774,
                        Anchor = v773.CFrame * CFrame.new(0, 1, 1) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                    });
                    local v775 = u731.Upwave:Clone();
                    v775:ScaleTo(0.7);
                    PlayMesh({
                        EndT = 1,
                        Model = v775,
                        Anchor = v773.CFrame * CFrame.new(0, 1, 1) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(1.5, Enum.EasingStyle.Exponential)
                    });
                    local v776 = QuickFX({
                        FX = u731.Dust,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0),
                        Maid = u732._maid
                    });
                    PlayAttachment(v776);

                    for _, descendant in pairs(v776:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                TimeScale = 0.05
                            }):Play();
                        end;
                    end;

                    local v777 = u731.AG:Clone();
                    v777:ScaleTo(0.7);
                    PlayMesh({
                        EndT = 1,
                        Model = v777,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -1, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                    });
                    task_wait(1.3);

                    for _, descendant in pairs(v773:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;

                    for _, descendant in pairs(v776:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                TimeScale = 1
                            }):Play();
                        end;
                    end;
                end;

                local function SpinEvent() -- Line: 5938
                    -- upvalues: u730 (ref), u732 (copy), u731 (copy), TweenService (copy), Random_new_ret (copy), Lib (ref), char (copy), PlayTween (ref), workspace_Thrown (copy), task_wait (copy), MeshFlipbooks (ref), PrimaryPart (copy), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), Shared (ref)
                    if not u730.IsPlaying then
                        return;
                    end;

                    task.spawn(function() -- Line: 5940
                        -- upvalues: u732 (ref), u731 (ref), TweenService (ref), Random_new_ret (ref), Lib (ref), char (ref), PlayTween (ref), workspace_Thrown (ref), task_wait (ref)
                        local v778 = {};
                        local u779 = {};

                        for i = 1, 6 do
                            local u780 = u732._maid:give(u731.Dragons:Clone());
                            local u781 = u732._maid:give(Instance.new("NumberValue"));
                            u732._maid:giveTask(u781.Changed:Connect(function() -- Line: 5948
                                -- upvalues: u780 (copy), u781 (copy)
                                u780:ScaleTo(u781.Value);
                            end));
                            u781.Value = 0.2;
                            TweenService:Create(u781, TweenInfo.new(Random_new_ret:NextNumber(0.7, 1.5), Enum.EasingStyle.Sine), {
                                Value = Random_new_ret:NextNumber(0.7, 1.2)
                            }):Play();
                            local PrimaryPart2 = u780.PrimaryPart;
                            local v782 = Lib.getTorsoCF(char) * CFrame.new(Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-5, -1));
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            PrimaryPart2.CFrame = v782 * CFrame_Angles(0, 0, (math.rad(math_random_ret)));
                            local _ = i;

                            for _, descendant in pairs(u780:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    local Transparency = descendant.Transparency;
                                    descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                    descendant.TextureSpeed = Random_new_ret:NextNumber(-1, -0.5);
                                    PlayTween(descendant, {
                                        EasingStyle = "Sine",
                                        Time = Random_new_ret:NextNumber(0.3, 0.6),
                                        Goal = {
                                            Transparency = Transparency
                                        }
                                    });
                                    table.insert(v778, descendant);
                                end;
                            end;

                            u779[u780] = {
                                Rate = Random_new_ret:NextNumber(6, 16),
                                Offset = char.Torso.CFrame:ToObjectSpace(u780.PrimaryPart.CFrame)
                            };
                            u780.Parent = workspace_Thrown;
                            game.Debris:AddItem(u780, 2);
                        end;

                        task.spawn(function() -- Line: 5978
                            -- upvalues: char (ref), u779 (copy)
                            local v783 = tick();
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            local v784, v785 = Destruction.RideOf(char);

                            if v784 then
                                for i in pairs(u779) do
                                    i.PrimaryPart:SetAttribute("RideOwn", true);
                                end;
                            end;

                            while tick() - v783 < 2 do
                                local v786;

                                if v784 then
                                    v786 = Destruction.RideFrame(v784);
                                else
                                    v786 = v784;
                                end;

                                local v787;

                                if v786 then
                                    if v785 then
                                        v787 = v786 * v785:Inverse();
                                    else
                                        v787 = v785;
                                    end;
                                else
                                    v787 = v786;
                                end;

                                v785 = v786 or v785;

                                for i, v in pairs(u779) do
                                    local CFrame2 = i.PrimaryPart.CFrame;

                                    if v787 then
                                        CFrame2 = v787 * CFrame2;
                                    end;

                                    i.PrimaryPart.CFrame = CFrame2:Lerp(char.Torso.CFrame * v.Offset, 0.1) * CFrame.Angles(0, 0, (math.rad(v.Rate)));
                                end;

                                task.wait();
                            end;
                        end);
                        task_wait(0.3);

                        for _, v in pairs(v778) do
                            local v788 = Random_new_ret:NextNumber(0.6, 1);
                            PlayTween(v, {
                                EasingStyle = "Sine",
                                Time = v788,
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(v, v788);
                        end;
                    end);

                    local function u795(p789, p790, p791: number, p792: vector, p793: any) -- Line: 6013
                        -- upvalues: char (ref), MeshFlipbooks (ref), PrimaryPart (ref)
                        local v794 = char.Torso.CFrame * p789;
                        local Cone = MeshFlipbooks.new("Cone", MeshFlipbooks.SlashWind0, PrimaryPart, v794, p792, p790);
                        Cone:Play(p791);
                        Cone:TweenCFrame(v794 * CFrame.Angles(0, math.rad(76), 0), TweenInfo.new(p791));
                    end;

                    local u796 = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 1.5707963267948966, 0);
                    local u797 = QuickFX({
                        FX = u731.Spinning,
                        Anchor = char.Torso.CFrame * u796,
                        Maid = u732._maid
                    });
                    local u798 = u732._maid:give(Instance.new("NumberValue"));
                    u732._maid:giveTask(u798.Changed:Connect(function() -- Line: 6026
                        -- upvalues: u797 (copy), u798 (copy)
                        u797:ScaleTo(u798.Value);
                    end));
                    u798.Value = 0.2;
                    TweenService:Create(u798, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Value = 4.8
                    }):Play();

                    for _, descendant in pairs(u797:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            local Transparency = descendant.Transparency;
                            descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                            PlayTween(descendant, {
                                Time = 0.2,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = Transparency
                                }
                            });
                            descendant.TextureSpeed = -5;
                            task.delay(0.6, function() -- Line: 6041
                                -- upvalues: PlayTween (ref), descendant (copy), TweenService (ref)
                                PlayTween(descendant, {
                                    Time = 0.4,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                                game.Debris:AddItem(descendant, 0.6);
                            end);
                        end;
                    end;

                    local v799 = QuickFX({
                        FX = u731.Dust,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0),
                        Maid = u732._maid
                    });
                    v799:ScaleTo(0.7);
                    LifeScale({
                        Scale = 0.5,
                        FX = v799
                    });
                    PlayAttachment(v799);
                    task.delay(0.4, function() -- Line: 6054
                        -- upvalues: u797 (copy)
                        for _, descendant in pairs(u797:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 6063
                        -- upvalues: u797 (copy), char (ref), u796 (copy), u795 (copy), Random_new_ret (ref)
                        local v800 = tick();
                        local v801 = 0;

                        while tick() - v800 < 1 and u797.PrimaryPart do
                            local v802, v803, v804 = u797.PrimaryPart.CFrame:ToOrientation();
                            u797.PrimaryPart.CFrame = CFrame.new(char.Torso.CFrame * u796.Position) * CFrame.Angles(v802, v803, v804);
                            v801 = v801 + 1;

                            if v801 % 4 == 0 then
                                local CFrame_new_ret = CFrame.new(0, 0, 0.1);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                u795(CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0), Color3.fromRGB(223, 122, 8455), 0.2, Vector3.new(4, 17, 4) * Random_new_ret:NextNumber(2, 3), 170);
                            end;

                            task.wait();
                        end;
                    end);
                    task_wait(1);
                    local v805 = u731.SpinWind:Clone();
                    v805:ScaleTo(1.19);
                    PlayMesh({
                        EndT = 1,
                        Model = v805,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 4.8999999999999995, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(1.0499999999999998, Enum.EasingStyle.Exponential)
                    });
                    local v806 = u731.SpinWind:Clone();
                    v806:ScaleTo(1.19);
                    PlayMesh({
                        EndT = 1,
                        Model = v806,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 11.2, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(1.0499999999999998, Enum.EasingStyle.Exponential)
                    });
                    local v807 = u731.SpinWind:Clone();
                    v807:ScaleTo(1.19);
                    PlayMesh({
                        EndT = 1,
                        Model = v807,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 9.799999999999999, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(2.55, Enum.EasingStyle.Exponential)
                    });
                    local v808 = u731.Thing4:Clone();
                    v808:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        EndT = 1,
                        Model = v808,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0.7, -2) * CFrame.Angles(0, 0, -1.5707963267948966),
                        Info = TweenInfo.new(1.7999999999999998, Enum.EasingStyle.Exponential)
                    });
                    local v809 = u731.Bright:Clone();
                    v809:ScaleTo(4.199999999999999);
                    PlayMesh({
                        EndT = 1,
                        Model = v809,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 4.199999999999999, -2) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(1.7999999999999998, Enum.EasingStyle.Exponential)
                    });
                    local v810 = u731.Bright2:Clone();
                    v810:ScaleTo(2.8);
                    PlayMesh({
                        EndT = 1,
                        Model = v810,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 0.7, -2) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(3.3000000000000003, Enum.EasingStyle.Exponential)
                    });
                    local v811 = u731.Grad:Clone();
                    v811:ScaleTo(0.7);
                    PlayMesh({
                        EndT = 1,
                        Model = v811,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 4.8999999999999995, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(2.4000000000000004, Enum.EasingStyle.Exponential)
                    });
                    local v812 = u731.Linger3:Clone();
                    v812:ScaleTo(2.0999999999999996);
                    PlayMesh({
                        EndT = 1,
                        Model = v812,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 11.899999999999999, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(2.4000000000000004, Enum.EasingStyle.Exponential)
                    });
                    local v813 = u731.Final:Clone();
                    v813:ScaleTo(0.9099999999999999);
                    PlayMesh({
                        Model = v813,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 6.3, -2) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(2.4000000000000004, Enum.EasingStyle.Exponential)
                    });
                    local v814 = QuickFX({
                        FX = u731.erm,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 2, 0),
                        Maid = u732._maid
                    });
                    v814:ScaleTo(0.7);
                    PlayAttachment(v814);
                    local u815 = QuickFX({
                        FX = u731.Beams,
                        Maid = u732._maid,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, -6, -2) * CFrame.Angles(1.5707963267948966, 0, 0)
                    });
                    local u816 = u732._maid:give(Instance.new("NumberValue"));
                    u732._maid:giveTask(u816.Changed:Connect(function() -- Line: 6126
                        -- upvalues: u815 (copy), u816 (copy)
                        u815:ScaleTo(u816.Value);
                    end));
                    u816.Value = 1;
                    TweenService:Create(u816, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
                        Value = 3
                    }):Play();
                    Shared.RideTween(u815.PrimaryPart, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                        CFrame = u815.PrimaryPart.CFrame * CFrame.Angles(0, 0, 0.4363323129985824)
                    });

                    for _, descendant in pairs(u815:GetDescendants()) do
                        if descendant.Name == "A1" then
                            TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                CFrame = descendant.CFrame * CFrame.new(0, 10, 10)
                            }):Play();
                        elseif descendant:IsA("Beam") then
                            descendant.TextureSpeed = descendant.TextureSpeed * 0.5;
                            PlayTween(descendant, {
                                Time = 0.75,
                                EasingStyle = "Sine",
                                Goal = {
                                    TextureSpeed = 0.3,
                                    Width0 = 10,
                                    Width1 = 10,
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.75);
                        end;
                    end;
                end;

                if p726.second then
                    task.spawn(HitEvent);
                    task.delay(1.2, SpinEvent);
                else
                    task.spawn(FirstEvent);
                end;

                return CONTINUE;
            end
        };
    end)() }) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;