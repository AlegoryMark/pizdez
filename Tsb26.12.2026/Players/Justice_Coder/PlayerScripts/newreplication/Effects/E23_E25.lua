-- ModuleScript: E23_E25
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E23_E25

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({ (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local getangle = Shared.getangle;
        local ray = Shared.ray;
        local modelinfo = Shared.modelinfo;

        return {
            Omnipunch = function(u2, p3, p4, p5) -- Line: 24, Name: Omnipunch
                -- upvalues: plr (copy), legacy (copy), incam (copy), smartEmit (copy), cs (copy), ts (copy), rnum (copy), modelinfo (copy), getangle (copy), Shared (copy), ray (copy), getavailablepart (copy), CONTINUE (copy)
                local u6 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local Root = u2.Root;
                local u7 = {};

                if p4 then
                    shared.addshake(4);
                    task.spawn(function() -- Line: 33
                        local v8 = tick();
                        local v9 = 4;

                        repeat
                            task.wait();
                            shared.addshake(v9);
                            v9 = v9 * 0.99;
                        until tick() - v8 > 4;
                    end);
                    local u10 = nil;
                    local Bind = u2.Bind;

                    local function omniStart() -- Line: 45
                        -- upvalues: Bind (copy)
                        local StartRide = Bind:FindFirstChild("StartRide");
                        local Attribute = Bind:GetAttribute("startlocal");

                        if StartRide and (StartRide.Value and typeof(Attribute) == "CFrame") then
                            local RideFrame = require(game.ReplicatedStorage.Destruction).RideFrame;
                            local success, result = pcall(RideFrame, StartRide.Value);

                            if success and result then
                                return result * Attribute;
                            end;
                        end;

                        return Bind:GetAttribute("startcfr");
                    end;

                    local Position = Root.Position;
                    local u11 = Root.CFrame * CFrame.new(
                        0,
                        200.0999298,
                        -40.1572266,
                        0.802054107,
                        0.461602062,
                        -0.378989995,
                        -0.58462131,
                        0.476968586,
                        -0.656291902,
                        -0.122179255,
                        0.747947037,
                        0.652417183
                    );
                    local u12 = nil;
                    local u13 = nil;
                    local u14 = {};
                    local Parent = Root.Parent;
                    local u15 = {};
                    local u16 = {};
                    local u17 = {};
                    local u18 = 0;
                    local u19 = {};
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Model = Instance.new("Model");
                    Model.Name = "OmniDebris";
                    Model.Parent = workspace.Thrown;
                    local u20 = {};
                    local u21 = false;
                    local u22 = {};

                    local function u23() -- Line: 78
                        -- upvalues: u21 (ref), u23 (ref), u20 (copy)
                        u21 = true;

                        u23 = function() -- Line: 80
                        end;

                        for _, v in pairs(u20) do
                            if typeof(v) ~= "table" then
                                if typeof(v) == "RBXScriptConnection" then
                                    v:Disconnect();
                                elseif v:IsA("AnimationTrack") then
                                    v:Stop();
                                else
                                    v:Destroy();
                                end;
                            end;
                        end;
                    end;

                    task.delay(30, u23);
                    local u24 = {};
                    local shared_sfx_ret, v25 = shared.sfx({
                        SoundId = "rbxassetid://13892380095",
                        RollOffMaxDistance = 55000,
                        PlaybackSpeed = 0.1,
                        Volume = 10,
                        CFrame = u11
                    });
                    table.insert(u20, v25);
                    table.insert(u24, v25);
                    local u26 = false;
                    local u27 = false;
                    local u28 = "first";
                    local u29 = false;
                    local Part = Instance.new("Part");
                    Part.Transparency = 1;
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3.new(1, 0, 0);
                    Part.Size = Vector3.new(15, 15, 15);
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Parent = workspace.Thrown;
                    table.insert(u20, Part);
                    table.insert(u20, Model);

                    local function despawn(p30) -- Line: 124
                        -- upvalues: u2 (copy), plr (ref), Bind (copy), u20 (copy), legacy (ref), incam (ref), smartEmit (ref)
                        if u2.User ~= plr.Character and Bind.Value ~= plr.Character then
                            local Attachment = Instance.new("Attachment");
                            table.insert(u20, Attachment);
                            local u31 = legacy.ImpactGlow:Clone();
                            u31.Parent = Attachment;
                            Attachment.Parent = workspace.Terrain;
                            Attachment.WorldCFrame = p30;
                            shared.resizeparticle(u31, 2);

                            if incam(p30.Position) then
                                smartEmit(u31, 5);
                            end;

                            task.delay(0.26, function() -- Line: 135
                                -- upvalues: u31 (copy)
                                u31:Destroy();
                            end);
                        end;
                    end;

                    local u32 = false;

                    local function comeBack() -- Line: 142
                        -- upvalues: Bind (copy), u32 (ref), omniStart (copy), plr (ref), workspace_CurrentCamera (copy), cs (ref), ts (ref)
                        local Value = Bind.Value;

                        if u32 or not (Value and (Value.PrimaryPart and Bind:GetAttribute("Survives"))) then
                            return;
                        end;

                        u32 = true;
                        Value:SetPrimaryPartCFrame(omniStart() * Bind:GetAttribute("hitlocal"));

                        for _, v in pairs(Value.Humanoid:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == "rbxassetid://13918074707" or v.Animation.AnimationId == "rbxassetid://13916238703" then
                                v:Stop(0.2);
                            end;
                        end;

                        if Value == plr.Character then
                            workspace_CurrentCamera.CameraSubject = Value.Humanoid;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            shared.SetCore(true);

                            for _, v in pairs(cs:GetTagged("UltimateMusic")) do
                                if v:IsA("Sound") and (v.SoundId == "rbxassetid://14742345676" and v:IsDescendantOf(plr.PlayerGui)) then
                                    ts:Create(v, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Volume = 0
                                    }):Play();
                                    game:GetService("Debris"):AddItem(v, 2.1);
                                end;
                            end;
                        end;
                    end;

                    task.spawn(function() -- Line: 165
                        -- upvalues: u20 (copy), rnum (ref), u32 (ref), Bind (copy), u2 (copy), u28 (ref), Part (ref), Model (copy), modelinfo (ref), u7 (copy), u24 (copy), u29 (ref), u27 (ref), Position (copy), comeBack (copy)
                        local v33 = tick();
                        local CFrameValue = Instance.new("CFrameValue");
                        table.insert(u20, CFrameValue);
                        local v34 = rnum(-1, 1);
                        local v35 = rnum(-1, 1);
                        local v36 = rnum(-1, 1);
                        local v37 = 0;
                        local v38 = true;
                        local v39 = 0;
                        local v40 = 0;

                        while task.wait() and not (u32 or (Bind:GetAttribute("nocframeloop") or not (Bind.Parent and (not Bind:GetAttribute("removeloop") and (u2.User and u2.User.Parent))))) do
                            if u28 ~= "still" then
                                if u28 == "first" then
                                    Part.CFrame = Model:GetBoundingBox();
                                elseif tick() - v33 > 0.1 then
                                    v33 = tick();
                                    Part.CFrame = modelinfo(u7);
                                end;
                            end;

                            for _, v in pairs(u24) do
                                if not v:GetAttribute("Offset") then
                                    v:SetAttribute("Offset", CFrame.new(rnum(-1, 1) * 100, rnum(-1, 1) * 100, rnum(-1, 1) * 100));
                                end;

                                v.WorldCFrame = v.WorldCFrame:lerp(Part.CFrame * v:GetAttribute("Offset"), 0.1);
                            end;

                            local Value = Bind.Value;

                            if Value and Value.Parent then
                                if v38 then
                                    CFrameValue.Value = Value.PrimaryPart.CFrame;
                                    v38 = false;
                                end;

                                if u28 == "still" then
                                    CFrameValue.Value = CFrame.new(Value.PrimaryPart.Position);
                                end;

                                if u29 then
                                    v34 = v34 / 3.75;
                                    v35 = v35 / 3.75;
                                    v36 = v36 / 3.75;
                                    u29 = false;
                                end;

                                if u27 then
                                    Value.PrimaryPart.CFrame = Value.PrimaryPart.CFrame:lerp(CFrame.new(CFrameValue.Value.Position, Position), 0.015);
                                else
                                    Value:SetPrimaryPartCFrame(CFrameValue.Value * CFrame.Angles(math.rad(v40), math.rad(v37), (math.rad(v39))));
                                end;

                                v40 = v40 + v34;
                                v37 = v37 + v35;
                                v39 = v39 + v36;
                                CFrameValue.Value = CFrameValue.Value:lerp(Part.CFrame, 0.1);
                            end;
                        end;

                        comeBack();
                    end);
                    local u41 = tick();

                    local function u86(p42, p43, p44, u45, p46) -- Line: 230
                        -- upvalues: shared_sfx_ret (copy), u10 (ref), u18 (ref), u20 (copy), u14 (copy), u12 (ref), rnum (ref), u19 (copy), u7 (copy), Root (copy), Position (copy), getangle (ref), Part (ref), Parent (copy), Bind (copy), despawn (copy), u13 (ref), u41 (copy), ts (ref), u26 (ref), incam (ref), plr (ref), u2 (copy), u86 (ref), u17 (copy), u28 (ref)
                        shared_sfx_ret:Resume();
                        local u47 = typeof(p42) == "Instance" and p42 or u10;

                        if p42 and p42 == true then
                            u18 = u18 + 1;
                            u47 = game.ReplicatedStorage.Resources.Omni.WooshTwo:Clone();
                            table.insert(u20, u47);
                            u47.CFrame = (u14[u47] or (p44 or u12)).CFrame;
                            u47.Trail.Lifetime = rnum(0.1, 0.2);
                            u47.Trail.MaxLength = 0;

                            for _, child in pairs(u47:GetChildren()) do
                                if child:IsA("Attachment") then
                                    child.Position = child.Position / rnum(1, 2);

                                    if p43 then
                                        u47.Trail.Enabled = false;
                                    end;
                                end;
                            end;

                            u47:SetAttribute("Length", rnum(1, 2.5));
                            u47:SetAttribute("Started", tick());
                            u47.Parent = workspace.Thrown;
                            local _ = u18 % 90 == 0;
                        end;

                        shared_sfx_ret.PlaybackSpeed = math.clamp(shared_sfx_ret.PlaybackSpeed + 0.047, 0, 1.15);
                        local u48 = {};

                        if not u19[u47] then
                            u19[u47] = {};
                        end;

                        for _, v in pairs(u7) do
                            local _ = (v.Position - Root.Position).magnitude;

                            if not (u19[u47][v] or (v.Position.Y <= Position.Y or (v == u12 or v:GetAttribute("Taken") and u45))) then
                                table.insert(u48, v);
                            end;
                        end;

                        if p43 and #u48 > 1 then
                            table.sort(u48, function(p49, p50) -- Line: 283
                                -- upvalues: getangle (ref), u47 (ref)
                                return getangle(u47.CFrame, p50.Position) > getangle(u47.CFrame, p49.Position);
                            end);
                            u48 = { u48[1] };
                        end;

                        local u51;

                        if u45 and (#u48 > 1 and not p46) then
                            table.sort(u48, function(p52, p53) -- Line: 294
                                -- upvalues: Part (ref)
                                return (Part.Position - p53.Position).magnitude > (Part.Position - p52.Position).magnitude;
                            end);
                            u48 = { u48[1] };
                            u48[1]:SetAttribute("Taken", true);
                            u51 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();
                            table.insert(u20, u51);

                            if not u51 then
                                return;
                            end;

                            u51:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                            u51.Parent = workspace.Thrown;
                            u51.PrimaryPart.Anchored = true;
                            u51.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                            u51.Humanoid:ApplyDescription(Parent.Humanoid:GetAppliedDescription());

                            for _, descendant in pairs(u51:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CollisionGroup = "untouchable";
                                    descendant.Massless = true;
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                end;
                            end;
                        else
                            u51 = p46 or nil;
                        end;

                        if #u48 == 0 then
                            return u47:Destroy();
                        end;

                        local u54 = u14[u47] and u14[u47].CFrame or u47.CFrame;
                        local u55 = u48[math.random(#u48)];
                        local v56 = u14[u47];
                        local math_clamp_ret = math.clamp((u55.Position - u47.Position).magnitude / 7000, 0, 0.2);
                        u19[u47][u55] = true;
                        u14[u47] = u55;
                        local CFrame2 = u55.CFrame;

                        if p46 then
                            local Value = Bind.Value;
                            Part = Value.PrimaryPart;

                            if (u47.Position - Part.Position).magnitude <= 85 then
                                despawn(u55.CFrame);
                                u51:Destroy();
                                u55:Destroy();

                                return;
                            end;

                            local v57 = Part.Position + (u47.Position - Part.Position).Unit * math.min(0.5, (Part.Position - u47.Position).magnitude);
                            local Position2 = Part.Position;
                            local Unit = (u47.Position - Part.Position).Unit;
                            local v58 = rnum(16, 49) * 2;
                            local v59 = Position2 + Unit * math.min(v58, (Part.Position - u47.Position).magnitude);
                            CFrame2 = CFrame.new(v59, Part.Position);
                            local CFrame_new_ret = CFrame.new(v57, Part.Position);
                            local v60 = game.ReplicatedStorage.Resources.Omni.Shockwave:Clone();
                            v60.CFrame = CFrame.new(u47.Position, CFrame_new_ret.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                            local Mesh = v60.Mesh;
                            rnum(0.1, 0.11);
                            Mesh.Offset = Vector3.new(0, 0, 0);
                            Mesh.Scale = Mesh:GetAttribute("Scale") or Mesh.Scale;
                            Mesh:SetAttribute("Offset", (Vector3.new()));
                            Mesh:SetAttribute("Scale", Mesh.Scale);
                            Mesh.Scale = Mesh.Scale * Vector3.new(0.2, 1, 0.2);
                            rnum(40, 75);
                            table.insert(u20, v60);
                            table.insert(u20, Mesh);
                            local CFrame_new_ret2 = CFrame.new(u51.PrimaryPart.Position, Value.PrimaryPart.Position);
                            local u61 = 0;
                            local u62 = 20;
                            local NumberValue = Instance.new("NumberValue");
                            local u63 = nil;
                            u63 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 374
                                -- upvalues: u51 (ref), u63 (ref), CFrame_new_ret (ref), CFrame_new_ret2 (copy), u61 (ref), NumberValue (copy), u62 (ref)
                                if not (u51.Parent and u51.PrimaryPart) then
                                    return u63:Disconnect();
                                end;

                                local magnitude = (CFrame_new_ret.Position - u51.PrimaryPart.Position).magnitude;
                                u51.PrimaryPart.CFrame = u51.PrimaryPart.CFrame:lerp(CFrame_new_ret2 + CFrame_new_ret2.lookVector * (u61 + NumberValue.Value), 0.2);
                                u61 = 0;
                                u62 = 60 * (magnitude / 50);
                            end);
                            table.insert(u20, u63);
                            local u64;

                            if u13 then
                                u64 = nil;
                            else
                                u13 = true;
                                u64 = shared.sfx({
                                    SoundId = "rbxassetid://9043364058",
                                    RollOffMaxDistance = 1000,
                                    PlaybackSpeed = 1.5,
                                    Volume = 10,
                                    Parent = Value.PrimaryPart
                                });
                                u64:Play();
                            end;

                            local v65 = 15.8 - (tick() - u41);
                            ts:Create(NumberValue, TweenInfo.new(v65, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Value = (CFrame_new_ret.Position - u51.PrimaryPart.Position).magnitude
                            }):Play();

                            if u64 then
                                task.delay(v65, function() -- Line: 406
                                    -- upvalues: u64 (ref)
                                    u64:Stop();
                                end);
                            end;

                            if v56 then
                                local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                local v66 = {};
                                local CFrame3 = v56.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local v67 = rnum(-360, 360);
                                local math_rad_ret = math.rad(v67);
                                local v68 = rnum(-360, 360);
                                local math_rad_ret2 = math.rad(v68);
                                local v69 = rnum(-360, 360);
                                v66.CFrame = CFrame3 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v69))) + CFrame.new(v56.Position, CFrame_new_ret.Position).lookVector * -rnum(900, 1212);
                                ts:Create(v56, TweenInfo_new_ret, v66):Play();
                            end;
                        end;

                        if u45 and not p46 then
                            task.delay(math_clamp_ret / 2, function() -- Line: 417
                                -- upvalues: u55 (copy)
                                shared.sfx({
                                    Volume = 3,
                                    SoundId = ({ "rbxassetid://13904778148", "rbxassetid://13904778204", "rbxassetid://13904778285", "rbxassetid://13904778359" })[math.random(1, 4)],
                                    Parent = u55
                                }):Play();
                            end);
                            task.delay(math_clamp_ret - 0.05, function() -- Line: 430
                                -- upvalues: u55 (copy)
                                shared.sfx({
                                    Volume = 3,
                                    SoundId = ({ "rbxassetid://13887244087", "rbxassetid://13887244001", "rbxassetid://13887244136" })[math.random(1, 3)],
                                    Parent = u55
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://13887244050",
                                    Volume = 3,
                                    Parent = u55
                                }):Play();
                            end);
                            task.delay(math_clamp_ret, function() -- Line: 446
                                -- upvalues: u55 (copy), u51 (ref), u26 (ref), incam (ref), despawn (ref), Bind (ref), u54 (copy), rnum (ref), ts (ref), u48 (ref), u20 (ref), plr (ref), u2 (ref), u86 (ref), u17 (ref), u47 (ref)
                                u55.Anchored = true;

                                if not u51 or u26 then
                                    if u26 then
                                        u51:Destroy();
                                    end;

                                    if incam(u55.Position) then
                                        task.spawn(function() -- Line: 456
                                            -- upvalues: incam (ref), u55 (ref), despawn (ref)
                                            local v70 = tick();

                                            repeat
                                                task.wait();
                                            until not incam(u55.Position) or tick() - v70 > 5;

                                            despawn(u55.CFrame);
                                            u55:Destroy();
                                        end);

                                        return;
                                    end;

                                    despawn();
                                    u55:Destroy();

                                    return;
                                end;

                                local Animation = Instance.new("Animation");
                                Animation.AnimationId = ({ "rbxassetid://13904623751", "rbxassetid://13904628934", "rbxassetid://13904631851", "rbxassetid://13904634979" })[math.random(1, 4)];
                                local u71 = u51.Humanoid.Animator:LoadAnimation(Animation);
                                u71:Play(0);
                                u71:AdjustSpeed(0.5);
                                u71:GetMarkerReachedSignal("freeze"):Connect(function() -- Line: 479
                                    -- upvalues: u71 (ref)
                                    u71:AdjustSpeed(3);
                                end);
                                u71:GetMarkerReachedSignal("start"):Connect(function() -- Line: 487
                                    -- upvalues: u71 (ref)
                                    u71:AdjustSpeed(1);
                                end);
                                local u72 = {};
                                task.delay(8, function() -- Line: 492
                                    -- upvalues: u72 (copy)
                                    for _, v in pairs(u72) do
                                        v:Disconnect();
                                    end;
                                end);
                                local Value = Bind.Value;
                                local v73 = u55.CFrame + CFrame.new(u54.Position, u55.Position).lookVector * (rnum(7, 12) * 2);
                                local v74 = CFrame.new(v73.Position, Value.PrimaryPart.Position) * CFrame.Angles(1.0471975511965976, 0, 0);
                                ts:Create(u55, TweenInfo.new(rnum(0.6, 1) * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    CFrame = v74
                                }):Play();
                                local u75 = {};

                                if math.random(1, 2) == 1 then
                                    for _, descendant in pairs(u51:GetDescendants()) do
                                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                            table.insert(u75, { descendant, descendant.Transparency });
                                            descendant.Transparency = 1;
                                        end;
                                    end;
                                end;

                                local u76 = nil;
                                u76 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 520
                                    -- upvalues: u51 (ref), u76 (ref), Bind (ref), u48 (ref)
                                    if u51:GetAttribute("NoLoop") then
                                        return u76:Disconnect();
                                    end;

                                    if not (u51 and (u51.Parent and Bind.Parent)) then
                                        return u76:Disconnect();
                                    end;

                                    u51:SetPrimaryPartCFrame(u48[1].CFrame * CFrame.new(0, 0, -u48[1].Size.Z / 2 - 3) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                end);
                                table.insert(u20, u76);
                                local v77 = u71:GetMarkerReachedSignal("move"):Connect(function() -- Line: 531
                                    -- upvalues: u51 (ref)
                                    shared.sfx({
                                        PlaybackSpeed = 0.9,
                                        Volume = 4,
                                        SoundId = ({ "rbxassetid://13891202646", "rbxassetid://13891202799", "rbxassetid://13891202931", "rbxassetid://13891203084" })[math.random(1, 4)],
                                        CFrame = u51.PrimaryPart.CFrame
                                    }):Play();
                                end);
                                table.insert(u20, v77);
                                table.insert(u72, v77);
                                local v79 = u71:GetMarkerReachedSignal("end"):Connect(function() -- Line: 548
                                    -- upvalues: u51 (ref), plr (ref), u2 (ref), Bind (ref), u76 (ref), u75 (copy), u71 (ref), u20 (ref), u86 (ref), u48 (ref), Value (copy), despawn (ref), u55 (ref), rnum (ref)
                                    if not (u51.Parent and u51.PrimaryPart) then
                                        return;
                                    end;

                                    if math.random(1, 2) == 1 and plr.Character ~= u2.User then
                                        local _ = plr.Character == Bind.Value;
                                    end;

                                    u51:SetAttribute("NoLoop", true);
                                    u76:Disconnect();

                                    for _, v in pairs(u75) do
                                        v[1].Transparency = 1;
                                    end;

                                    u71:Stop();
                                    local Animation2 = Instance.new("Animation");
                                    Animation2.AnimationId = ({ "rbxassetid://13905372051", "rbxassetid://13905373891", "rbxassetid://13905377081", "rbxassetid://13905378684" })[math.random(1, 4)];
                                    local v78 = u51.Humanoid.Animator:LoadAnimation(Animation2);
                                    v78:Play(0);
                                    v78:AdjustSpeed(0.1);
                                    table.insert(u20, v78);

                                    if plr.Character ~= Bind.Value and plr.Character ~= u2.User then
                                        u86(u48[1], nil, nil, nil, u51);

                                        return;
                                    end;

                                    local PrimaryPart = u51.PrimaryPart;

                                    if not PrimaryPart then
                                        local _ = Value.PrimaryPart.Position;
                                        local _ = (u51.PrimaryPart.Position - Value.PrimaryPart.Position).Unit;
                                        task.delay(rnum(0, 0.2), function() -- Line: 603
                                            -- upvalues: u75 (ref), u51 (ref), Value (ref), rnum (ref)
                                            for i = 1, 4 do
                                                for _, v in pairs(u75) do
                                                    v[1].Transparency = 1;
                                                end;

                                                task.wait(0.02);

                                                if i == 1 then
                                                    u51:SetPrimaryPartCFrame(CFrame.new((Value.PrimaryPart.CFrame * CFrame.new(rnum(-30, 30), rnum(-30, 30), -rnum(25, 30))).Position, Value.PrimaryPart.Position));
                                                end;

                                                for _, v in pairs(u75) do
                                                    v[1].Transparency = v[2];
                                                end;

                                                task.wait(0.02);
                                            end;
                                        end);
                                        task.spawn(function() -- Line: 622
                                        end);

                                        return;
                                    end;

                                    if (PrimaryPart.Position - Value.PrimaryPart.Position).magnitude > 50 and (plr.Character == u2.User or plr.Character == Bind.Value) and (PrimaryPart.Position - (Value.PrimaryPart.CFrame + Value.PrimaryPart.CFrame.lookVector * 1).Position).magnitude <= (PrimaryPart.Position - (Value.PrimaryPart.CFrame + Value.PrimaryPart.CFrame.lookVector * -1).Position).magnitude then
                                        u51:Destroy();

                                        return;
                                    end;

                                    u51:SetAttribute("NoLoop", true);
                                    despawn(u55.CFrame);
                                    u55:Destroy();
                                    u51:Destroy();
                                end);
                                table.insert(u72, v79);
                                table.insert(u20, v79);
                                table.insert(u17, {
                                    u51,
                                    u71,
                                    u76,
                                    u47,
                                    u48[1]
                                });

                                for _, v in pairs(u75) do
                                    v[1].Transparency = v[2];
                                end;

                                for i = 1, 4 do
                                    local _ = i;

                                    for _, v in pairs(u75) do
                                        v[1].Transparency = 1;
                                    end;

                                    task.wait(0.02);

                                    for _, v in pairs(u75) do
                                        v[1].Transparency = v[2];
                                    end;

                                    task.wait(0.02);
                                end;
                            end);
                        end;

                        if not p46 then
                            ts:Create(u47, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                CFrame = CFrame2
                            }):Play();
                        end;

                        if math.random(1, 35) == 1 and not p46 then
                            shared.sfx({
                                RollOffMaxDistance = 2500,
                                Volume = 0.5,
                                SoundId = ({ "rbxassetid://13893141932", "rbxassetid://13893142007", "rbxassetid://13893141796" })[math.random(1, 3)],
                                CFrame = u54,
                                PlaybackSpeed = rnum(1.5, 2)
                            }):Play();
                        end;

                        if math.random(1, 15) == 1 and not p46 then
                            shared.sfx({
                                Volume = 1,
                                SoundId = ({ "rbxassetid://13891202646", "rbxassetid://13891202799", "rbxassetid://13891202931", "rbxassetid://13891203084" })[math.random(1, 4)],
                                PlaybackSpeed = rnum(0.7, 1.2),
                                Parent = u14[u47]
                            }):Play();
                        end;

                        if math.random(1, 45) == 1 and not p46 then
                            shared.sfx({
                                Volume = 1.5,
                                SoundId = ({ "rbxassetid://13887244087", "rbxassetid://13887244001", "rbxassetid://13887244136" })[math.random(1, 3)],
                                Parent = u14[u47]
                            }):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://13887244050",
                                Volume = 1.5,
                                Parent = u14[u47]
                            }):Play();
                        end;

                        task.delay(math_clamp_ret, function() -- Line: 703
                            -- upvalues: u55 (copy), u12 (ref), u45 (copy), rnum (ref), u20 (ref), ts (ref), u54 (copy)
                            if u55 == u12 or (u45 or u55:GetAttribute("Taken")) then
                                return;
                            end;

                            local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                            local math_random_ret = math.random(-10, 10);
                            local math_random_ret2 = math.random(-5, 5);
                            BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-6, 6)) * rnum(0.5, 1) * 0.25;
                            BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                            BodyAngularVelocity.Parent = u55;
                            game:GetService("Debris"):AddItem(BodyAngularVelocity, 0.15);
                            table.insert(u20, BodyAngularVelocity);

                            if math.random(1, 10) == 1 then
                                local TweenInfo_new_ret = TweenInfo.new(rnum(0.3, 0.6), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                local v80 = {};
                                local v81 = u55.CFrame + CFrame.new(u54.Position, u55.Position).lookVector * rnum(2, 5);
                                local CFrame_Angles = CFrame.Angles;
                                local v82 = rnum(-360, 360);
                                local math_rad_ret = math.rad(v82);
                                local v83 = rnum(-360, 360);
                                local math_rad_ret2 = math.rad(v83);
                                local v84 = rnum(-360, 360);
                                v80.CFrame = v81 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v84)));
                                ts:Create(u55, TweenInfo_new_ret, v80):Play();
                            end;
                        end);

                        if u47 and (u47:GetAttribute("Started") and (u47:GetAttribute("Length") and (tick() - (u47:GetAttribute("Started") or 0) < u47:GetAttribute("Length") and not u45))) then
                            task.delay(rnum(math_clamp_ret + 0.1, math_clamp_ret + 0.3), function() -- Line: 722
                                -- upvalues: u47 (ref), rnum (ref), u18 (ref), u86 (ref)
                                if not u47:GetAttribute("Added") then
                                    u47:SetAttribute("Added", true);

                                    for i = 1, rnum(1, 2, true) do
                                        local v85;

                                        if u18 <= 75 then
                                            u86(true, nil, u47);
                                            v85 = i;
                                        else
                                            v85 = i;
                                        end;
                                    end;
                                end;

                                u86(u47);
                            end);
                        else
                            if u45 or p46 then
                                return;
                            end;

                            u28 = "still";

                            if math.random(1, (plr.Character == Bind.Value or u2.User == plr.Character) and 1 or 2) == 1 then
                                u86(u47, nil, nil, true);
                            end;
                        end;
                    end;

                    local v87 = nil;
                    local u88 = false;

                    for _, v in pairs(u2.User.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://13927612951" then
                            v87 = v;
                        end;
                    end;

                    local function jumpup(p89) -- Line: 760
                        -- upvalues: u88 (ref), u2 (copy), Shared (ref), plr (ref), Bind (copy), ray (ref), Root (copy), legacy (ref), smartEmit (ref), u20 (copy), u10 (ref), u12 (ref), Position (copy), u7 (copy), getangle (ref), u14 (copy), modelinfo (ref), u16 (copy), rnum (ref), ts (ref), u15 (copy), Parent (copy), u28 (ref), u27 (ref), omniStart (copy), workspace_CurrentCamera (copy), comeBack (copy), u32 (ref), u17 (copy), u21 (ref), incam (ref), despawn (copy), u26 (ref), u11 (copy), u24 (copy), u86 (ref)
                        if p89 then
                            p89:Disconnect();
                        end;

                        if not u88 then
                            u88 = true;
                            task.spawn(function() -- Line: 768
                                -- upvalues: u2 (ref)
                                if not workspace:GetAttribute("Raining") then
                                    return;
                                end;

                                local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                                local v90 = u2.User and u2.User:FindFirstChild("Torso");
                                local Position2 = u2.Root.Position;
                                local v91 = SkySplit.CLOUD_HEIGHT - Position2.Y;

                                if not v90 or v91 <= 0 then
                                    return;
                                end;

                                local os_clock_ret = os.clock();
                                local v92 = nil;

                                while os.clock() - os_clock_ret < 2 and v90.Parent do
                                    local v93 = v90.Position.Y - Position2.Y;

                                    if math.min(80, v91) <= v93 then
                                        v92 = Position2 + (v90.Position - Position2) * Vector3.new(1, 0, 1) * (v91 / v93);
                                        break;
                                    end;

                                    game:GetService("RunService").Heartbeat:Wait();
                                end;

                                if not v92 then
                                    return;
                                end;

                                local v94 = (v92 - Position2) * Vector3.new(1, 0, 1);
                                SkySplit.Open("Circle", CFrame.lookAlong(Vector3.new(v92.X, Position2.Y, v92.Z), v94.Magnitude > 0.01 and v94.Unit or Vector3.new(0, 0, -1)), {
                                    Scale = 1.2,
                                    CloudPush = 510,
                                    OpenTime = 0.6,
                                    LightHold = 15,
                                    LightTo = Position2 - Vector3.new(0, 3, 0)
                                });
                            end);

                            for i = 1, 5 do
                                shared.sfx({
                                    SoundId = "rbxassetid://13890571282",
                                    RollOffMaxDistance = 5000,
                                    Volume = 10,
                                    CFrame = u2.Root.CFrame
                                }):Play();
                                local _ = i;
                            end;

                            local u95 = {};

                            for _, descendant in pairs(u2.User:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "nocol";
                                    end;

                                    local v96 = { descendant, descendant:GetAttribute("HiddenTransparency") or descendant.Transparency };
                                    table.insert(u95, v96);
                                    descendant.Transparency = 1;
                                end;
                            end;

                            task.delay(0.2, function() -- Line: 817
                                -- upvalues: u95 (copy)
                                for _, v in pairs(u95) do
                                    if v[1]:IsA("BasePart") then
                                        v[1].CollisionGroup = "playercol";
                                    end;

                                    v[1].Transparency = v[2];
                                end;
                            end);
                            task.spawn(function() -- Line: 826
                                -- upvalues: Shared (ref), u2 (ref)
                                Shared.repfire({
                                    Effect = "Backhand",
                                    Initial = 65,
                                    Transparency = 0,
                                    Time = 0.15,
                                    Down = Vector3.new(0, 0, 0),
                                    Size = 1,
                                    Add = 55,
                                    Origin = u2.Root.CFrame + Vector3.new(0, 45, 0),
                                    CFrame = u2.Root.CFrame + Vector3.new(0, -10, 0)
                                });
                            end);

                            if u2.User ~= plr.Character and Bind.Value ~= plr.Character then
                                task.spawn(function() -- Line: 841
                                    -- upvalues: Shared (ref)
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 5
                                    });
                                end);
                            end;

                            local u97, u98 = ray({
                                dir = Vector3.new(0, -25, 0),
                                orig = Root.Position
                            });
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            u97 = u97;
                            local u99;

                            if u97 then
                                u99 = u97:FindFirstAncestorWhichIsA("Model");
                            end;

                            while u99 and u99:GetAttribute("CarS") == nil do
                                u99 = u99:FindFirstAncestorWhichIsA("Model");
                            end;

                            if u99 then
                                u98 = Destruction.RideKeep(u98) or u98;
                            end;

                            task.delay(0.6, function() -- Line: 860
                                -- upvalues: u98 (ref), Destruction (copy), u98 (copy), u2 (ref), plr (ref), Bind (ref), Shared (ref), u97 (copy), legacy (ref), u99 (ref), smartEmit (ref), u20 (ref)
                                u98 = Destruction.RideGet(u98);

                                for i = 1, 5 do
                                    shared.sfx({
                                        SoundId = "rbxassetid://13905255554",
                                        RollOffMaxDistance = 5000,
                                        Volume = 10,
                                        CFrame = CFrame.new(u98)
                                    }):Play();
                                    local _ = i;
                                end;

                                task.spawn(function() -- Line: 871
                                    -- upvalues: u2 (ref), plr (ref), Bind (ref), Shared (ref)
                                    if u2.User ~= plr.Character and Bind.Value ~= plr.Character then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 19,
                                            Last = 1
                                        });
                                    end;
                                end);

                                if u97 then
                                    local v100 = legacy.Wind:Clone();
                                    v100.Parent = workspace.Thrown;
                                    v100.Position = u98 - Vector3.new(0, 25, 0);
                                    v100.UpSmoke.Color = ColorSequence.new(u97.Color);

                                    if u99 then
                                        local v101, v102 = Destruction.RidePart(u98);

                                        if v101 and v102 then
                                            local CFrameValue = Instance.new("CFrameValue");
                                            CFrameValue.Value = v100.CFrame;
                                            Destruction.RideFollow(v100, CFrameValue, v101, v102:Inverse(), 6);
                                        end;
                                    end;

                                    smartEmit(v100.UpSmoke, 25);
                                    game:service("Debris"):AddItem(v100, 6);
                                    table.insert(u20, v100);
                                end;

                                for i = 1, 5 do
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = u2.Seed + i,
                                        start = Destruction.RideGet(u98) + Vector3.new(0, 0.2, 0),
                                        ["end"] = Vector3.new(0, -14, 0),
                                        size = i * 6,
                                        sizemult = i + 4,
                                        amount = 7,
                                        nodebris = true,
                                        NoUpSmoke = true,
                                        nosound = true,
                                        nosmoke = true,
                                        stronger = i == 1 and {
                                            minus = -3
                                        } or false
                                    });
                                    task.wait(0.095);
                                    local _ = i;
                                end;
                            end);
                            u88 = true;
                            shared.sfx({
                                SoundId = "rbxassetid://13886567958",
                                Volume = 1,
                                Parent = Root
                            }):Play();
                            local u103 = legacy.ImpactGlow:Clone();
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = workspace.Terrain;
                            Attachment.WorldPosition = Root.Position;
                            u103.Parent = Attachment;
                            shared.resizeparticle(u103, 3);
                            table.insert(u20, Attachment);
                            table.insert(u20, u103);
                            smartEmit(u103, 5);
                            game:GetService("Debris"):AddItem(Attachment, 6);
                            task.delay(0.35, function() -- Line: 934
                                -- upvalues: u103 (copy), Attachment (copy)
                                u103:Destroy();
                                Attachment:Destroy();
                            end);
                            local u104 = game.ReplicatedStorage.Resources.Omni.Woosh:Clone();
                            u104.CFrame = Root.CFrame;
                            u104.Parent = workspace.Thrown;
                            u10 = u104;
                            table.insert(u20, u104);
                            local u105 = false;
                            local u106 = nil;
                            u106 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 946
                                -- upvalues: Bind (ref), u106 (ref), u12 (ref), u105 (ref), Position (ref), u104 (copy), Root (ref)
                                if not Bind.Parent then
                                    return u106:Disconnect();
                                end;

                                if u12 and not u105 then
                                    u12.CFrame = u12.CFrame:lerp(CFrame.new(u12.Position, Position), 0.25);
                                end;

                                u104.CFrame = CFrame.new(Root.CFrame.Position, (u12 or CFrame.new()).Position);
                            end);
                            local v107 = 0;

                            for _, v in pairs(u7) do
                                local magnitude = (v.Position - Root.Position).magnitude;

                                if v107 < magnitude and (getangle(Root.CFrame, v.Position) <= 25 and v.Position.Y > Position.Y) then
                                    v107 = magnitude;
                                    u12 = v;
                                end;
                            end;

                            if not u12 then
                                for _, v in pairs(u7) do
                                    local magnitude = (v.Position - Root.Position).magnitude;

                                    if v107 < magnitude then
                                        v107 = magnitude;
                                        u12 = v;
                                    end;
                                end;
                            end;

                            u12.Anchored = true;
                            u12.Parent = workspace.Thrown;
                            table.remove(u7, table.find(u7, u12));
                            u14[u10] = u12;
                            local v108 = modelinfo(u7);

                            for _, v in pairs(u16) do
                                local Parent2 = v.Parent;

                                if Parent2 and Parent2 ~= u12 then
                                    local CFrame_new_ret = CFrame.new(u12.Position, Position);
                                    v.Velocity = v.Velocity + CFrame.new(Parent2.Position, (CFrame_new_ret - CFrame_new_ret.lookVector * 500).Position).LookVector * (rnum(300, 310) * 1.75);
                                    v.Velocity = v.Velocity + CFrame.new(Parent2.Position, v108.Position).lookVector * -100;
                                    v.Velocity = v.Velocity + Vector3.new(0, Parent2.Size.magnitude * 50, 0);
                                    local v109 = CFrame.new(Parent2.Position, (CFrame_new_ret - CFrame_new_ret.lookVector * 500).Position).LookVector * rnum(10, 30);
                                    local Vector3_new_ret = Vector3.new(v109.X, 0, v109.Z);
                                    local TweenInfo_new_ret = TweenInfo.new(rnum(1, 1.5), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                    local v110 = {};
                                    local v111 = rnum(5, 10);
                                    v110.Velocity = Vector3_new_ret / 2 + Vector3.new(0, v111, 0);
                                    ts:Create(v, TweenInfo_new_ret, v110):Play();
                                end;
                            end;

                            task.delay(10, function() -- Line: 1002
                                -- upvalues: u16 (ref), u12 (ref), ts (ref), rnum (ref)
                                for _, v in pairs(u16) do
                                    local Parent2 = v.Parent;

                                    if Parent2 and Parent2 ~= u12 then
                                        ts:Create(v, TweenInfo.new(rnum(6, 7) * 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Velocity = Vector3.new(0, -Parent2.Size.magnitude * 12, 0)
                                        }):Play();
                                    end;
                                end;
                            end);
                            task.delay(0, function() -- Line: 1014
                                -- upvalues: u104 (copy), Root (ref), smartEmit (ref), ts (ref), Bind (ref), u12 (ref)
                                task.delay(0.35, function() -- Line: 1015
                                    -- upvalues: u104 (ref)
                                    u104.Trail.Enabled = false;
                                end);
                                shared.sfx({
                                    SoundId = "rbxassetid://13886746779",
                                    RollOffMaxDistance = 1000,
                                    Volume = 10,
                                    Parent = Root
                                }):Play();

                                for _, v in pairs({ "Effect", "ImpactGlow", "ImpactGlowBigger" }) do
                                    local u112 = u104:FindFirstChild(v);

                                    if u112 then
                                        task.delay(u112:GetAttribute("EmitDelay") or 0, function() -- Line: 1028
                                            -- upvalues: u112 (copy), u104 (ref), smartEmit (ref)
                                            if u112.Name == "ImpactGlowBigger" then
                                                u104.ImpactGlow:Clear();
                                            end;

                                            shared.resizeparticle(u112, 0.96);
                                            smartEmit(u112, u112:GetAttribute("EmitCount"));
                                        end);
                                    end;
                                end;

                                task.delay(0.30000000000000004, function() -- Line: 1038
                                    -- upvalues: u104 (ref), ts (ref), Bind (ref), u12 (ref), smartEmit (ref)
                                    for _, v in pairs({ "Effect", "ImpactGlow", "ImpactGlowBigger" }) do
                                        local v113 = u104:FindFirstChild(v);

                                        if v113 then
                                            v113:Clear();
                                        end;
                                    end;

                                    local Shock = u104.Shock;
                                    local Wind = u104.Wind;
                                    Shock.Decal.Transparency = 0;
                                    Wind.Decal.Transparency = 0;
                                    ts:Create(Shock.Mesh, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Offset = Vector3.new(130, 0, 0),
                                        Scale = Vector3.new(Shock.Mesh.Scale.X * 2.5, 0, 0)
                                    }):Play();
                                    ts:Create(Wind.Mesh, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Offset = Vector3.new(0, 90, 0),
                                        Scale = Vector3.new(Wind.Mesh.Scale.X * 5, Wind.Mesh.Scale.Y * 75, Wind.Mesh.Scale.Z * 5)
                                    }):Play();
                                    ts:Create(Wind.Decal, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Transparency = 1
                                    }):Play();
                                    local u114 = nil;
                                    u114 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1064
                                        -- upvalues: Bind (ref), Wind (copy), Shock (copy), u114 (ref), u104 (ref), u12 (ref)
                                        if not (Bind.Parent and (Wind.Parent and Shock.Parent)) then
                                            return u114:Disconnect();
                                        end;

                                        Shock.CFrame = CFrame.new(u104.Position, u12.Position) * CFrame.Angles(0, -1.5707963267948966, 0);
                                        Wind.CFrame = CFrame.new(u104.Position, u12.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    end);
                                    task.delay(0.13, function() -- Line: 1072
                                        -- upvalues: Wind (copy), Shock (copy), u104 (ref), smartEmit (ref)
                                        Wind:Destroy();
                                        Shock:Destroy();
                                        shared.resizeparticle(u104.ImpactGlow, 1.15);
                                        u104.ImpactGlow.Lifetime = NumberRange.new(1, 1);
                                        u104.ImpactGlow.ZOffset = 1;
                                        smartEmit(u104.ImpactGlow, 5);

                                        for i = 1, 25 do
                                            shared.resizeparticle(u104.ImpactGlow, 0.7);
                                            task.wait();
                                            local _ = i;
                                        end;

                                        u104.ImpactGlow:Clear();
                                    end);
                                end);
                            end);
                            local u115 = CFrame.new(u12.Position, Position) * (CFrame.new(0, 0, -u12.Size.Z / 2 + 3) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            u15[u10] = {};
                            table.insert(u15[u10], u12);
                            local CFrameValue = Instance.new("CFrameValue");
                            CFrameValue.Value = Root.CFrame;
                            local u117 = CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1096
                                -- upvalues: Parent (ref), CFrameValue (copy), u115 (ref)
                                if Parent:GetAttribute("doneso") then
                                    return;
                                end;

                                local Value = CFrameValue.Value;
                                local v116 = {
                                    u115:GetComponents(),
                                    Value.X,
                                    Value.Y,
                                    Value.Z
                                };
                                Parent:PivotTo((CFrame.new(unpack(v116))));
                            end);
                            ts:Create(CFrameValue, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Value = u115
                            }):Play();
                            local shared_sfx_ret2 = shared.sfx({
                                SoundId = "rbxassetid://13893112160",
                                TimePosition = 0.3,
                                Volume = 10,
                                Parent = Root
                            });
                            local PrimaryPart = Bind.Value.PrimaryPart;

                            if plr.Character then
                                local _ = plr.Character.PrimaryPart == Root;
                            end;

                            local u118 = require(Parent.CharacterHandler:FindFirstChild("AnimationPlayer") or Parent.CharacterHandler:WaitForChild("AnimationPlayer"));

                            local function u120(p119) -- Line: 1125
                                -- upvalues: u118 (copy), Parent (ref)
                                return u118.playAnimation(game.FindFirstChild(Parent, "Humanoid"), p119);
                            end;

                            local u121 = nil;
                            local u122 = false;
                            task.delay(0.3, function() -- Line: 1133
                                -- upvalues: u120 (copy), u28 (ref), shared_sfx_ret2 (copy), u12 (ref), u27 (ref), Root (ref), u122 (ref), Bind (ref), legacy (ref), u20 (ref), u2 (ref), plr (ref), omniStart (ref), workspace_CurrentCamera (ref), ts (ref), smartEmit (ref), comeBack (ref), u32 (ref), u17 (ref), u7 (ref), rnum (ref), u21 (ref), Shared (ref), incam (ref), PrimaryPart (copy), Position (ref), despawn (ref), u26 (ref), Parent (ref), u10 (ref), u121 (ref), u11 (ref), u24 (ref), u86 (ref), u105 (ref)
                                local u123 = u120(13891242085);
                                u123:Play(0);
                                local u124 = {};
                                u28 = "jump";
                                shared_sfx_ret2:Resume();
                                shared.sfx({
                                    SoundId = "rbxassetid://13894355394",
                                    Volume = 10,
                                    Parent = u12
                                }):Play();
                                shared.sfx({
                                    Volume = 9,
                                    SoundId = ({ "rbxassetid://13887244087", "rbxassetid://13887244001", "rbxassetid://13887244136" })[math.random(1, 3)],
                                    Parent = u12
                                }):Play();

                                for i = 1, 2 do
                                    shared.sfx({
                                        SoundId = "rbxassetid://13894377513",
                                        Volume = 7,
                                        Parent = u12
                                    }):Play();
                                    local _ = i;
                                end;

                                local MarkerReachedSignal = u123:GetMarkerReachedSignal("freeze");
                                table.insert(u124, MarkerReachedSignal:Connect(function() -- Line: 1162
                                    -- upvalues: u123 (copy)
                                    u123:AdjustSpeed(0);
                                    task.wait(0.5);
                                    u123:AdjustSpeed(1);
                                end));
                                local MarkerReachedSignal2 = u123:GetMarkerReachedSignal("move");
                                table.insert(u124, MarkerReachedSignal2:Connect(function() -- Line: 1168
                                    -- upvalues: u27 (ref), u28 (ref), Root (ref), u12 (ref)
                                    u27 = true;
                                    u28 = "still";
                                    shared.sfx({
                                        Volume = 3,
                                        SoundId = ({ "rbxassetid://3929467229", "rbxassetid://3929467449", "rbxassetid://3929467655", "rbxassetid://3929467888", "rbxassetid://4458759938" })[math.random(1, 5)],
                                        Parent = Root
                                    }):Play();
                                    shared.sfx({
                                        PlaybackSpeed = 0.9,
                                        Volume = 10,
                                        SoundId = ({ "rbxassetid://13891202646", "rbxassetid://13891202799", "rbxassetid://13891202931", "rbxassetid://13891203084" })[math.random(1, 4)],
                                        Parent = u12
                                    }):Play();
                                end));
                                local MarkerReachedSignal3 = u123:GetMarkerReachedSignal("start");
                                table.insert(u124, MarkerReachedSignal3:Connect(function() -- Line: 1199
                                end));
                                local u125 = nil;
                                local MarkerReachedSignal4 = u123:GetMarkerReachedSignal("end");
                                table.insert(u124, MarkerReachedSignal4:Connect(function() -- Line: 1204
                                    -- upvalues: u122 (ref), Bind (ref), legacy (ref), u20 (ref), u2 (ref), plr (ref), omniStart (ref), workspace_CurrentCamera (ref), ts (ref), smartEmit (ref), comeBack (ref), u32 (ref), u17 (ref), u7 (ref), rnum (ref), u21 (ref), u12 (ref), Shared (ref), incam (ref), PrimaryPart (ref), Position (ref), despawn (ref), u26 (ref), u125 (ref), Parent (ref), u10 (ref), u121 (ref), u11 (ref), u24 (ref), u86 (ref)
                                    u122 = true;

                                    local function finish(u126) -- Line: 1207
                                        -- upvalues: Bind (ref), legacy (ref), u20 (ref), u2 (ref), plr (ref), omniStart (ref), workspace_CurrentCamera (ref), ts (ref), smartEmit (ref), comeBack (ref), u32 (ref), u17 (ref), u7 (ref), rnum (ref)
                                        local Value = Bind.Value;
                                        local u127 = legacy.ImpactGlow:Clone();
                                        local Attachment2 = Instance.new("Attachment");
                                        Attachment2.Parent = workspace.Terrain;
                                        table.insert(u20, Attachment2);
                                        Attachment2.WorldPosition = Value.PrimaryPart.Position;
                                        u127.Texture = "rbxassetid://14859461973";
                                        u127.Parent = Attachment2;
                                        table.insert(u20, u127);

                                        if u2.User == plr.Character or Bind.Value == plr.Character then
                                            task.delay(0.75, function() -- Line: 1229
                                                shared.SetCore(true);
                                            end);
                                        end;

                                        local u128;

                                        if u126 or u2.User ~= plr.Character and Bind.Value ~= plr.Character then
                                            u128 = nil;
                                        else
                                            Bind:SetAttribute("doneso", true);

                                            for _, v in pairs(u20) do
                                                if typeof(v) == "RBXScriptConnection" and v then
                                                    v:Disconnect();
                                                end;
                                            end;

                                            if u2.User == plr.Character then
                                                plr.Character:SetPrimaryPartCFrame(omniStart());
                                            elseif not Bind:GetAttribute("Survives") then
                                                plr.Character:SetAttribute("Override", true);
                                                local Part2 = Instance.new("Part");
                                                Part2.Anchored = true;
                                                Part2.CanCollide = false;
                                                Part2.Transparency = 1;
                                                Part2.CanQuery = false;
                                                Part2.CFrame = omniStart();
                                                Part2.Parent = workspace.Thrown;
                                                table.insert(u20, Part2);
                                                workspace_CurrentCamera.CameraSubject = Part2;
                                                workspace_CurrentCamera.CameraType = "Custom";
                                            end;

                                            local u129 = workspace_CurrentCamera.CFrame:ToObjectSpace(Value.PrimaryPart.CFrame);
                                            u128 = Instance.new("Attachment");
                                            u128.Parent = workspace.Terrain;

                                            if Bind.Value == plr.Character or u2.User == plr.Character then
                                                u128.WorldCFrame = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -15);
                                            else
                                                u128.WorldCFrame = workspace_CurrentCamera.CFrame * u129;
                                            end;

                                            table.insert(u20, u128);
                                            u127.Parent = u128;
                                            task.delay(0.5, function() -- Line: 1272
                                                -- upvalues: u128 (ref)
                                                u128:Destroy();
                                            end);
                                            local u130 = nil;
                                            u130 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1276
                                                -- upvalues: u128 (ref), u130 (ref), Bind (ref), plr (ref), workspace_CurrentCamera (ref), u129 (copy)
                                                if not u128.Parent then
                                                    return u130:Disconnect();
                                                end;

                                                if Bind.Value == plr.Character then
                                                    u128.WorldCFrame = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -15);

                                                    return;
                                                end;

                                                u128.WorldCFrame = workspace_CurrentCamera.CFrame * u129;
                                            end);
                                            table.insert(u20, u130);
                                        end;

                                        shared.sfx({
                                            SoundId = "rbxassetid://13925553168",
                                            RollOffMaxDistance = 1000,
                                            CFrame = Value.PrimaryPart.CFrame,
                                            Volume = u126 and 4 or 10,
                                            RollOffMode = Enum.RollOffMode.LinearSquare
                                        }):Play();
                                        u127.ZOffset = u126 and 10 or 4;
                                        u127.Lifetime = NumberRange.new(1, 1);
                                        local NumberValue = Instance.new("NumberValue");

                                        local function updsize(p131) -- Line: 1301
                                            -- upvalues: u127 (copy), NumberValue (copy)
                                            local v132 = {};

                                            for _, v in pairs(u127.Size.Keypoints) do
                                                table.insert(v132, NumberSequenceKeypoint.new(v.Time, p131 or NumberValue.Value, v.Envelope));
                                            end;

                                            u127.Size = NumberSequence.new(v132);
                                        end;

                                        table.insert(u20, NumberValue);
                                        NumberValue:GetPropertyChangedSignal("Value"):Connect(updsize);
                                        NumberValue.Value = u126 and 1250 or 120;
                                        updsize(NumberValue.Value);
                                        ts:Create(NumberValue, TweenInfo.new(u126 and 0.25 or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Value = 0
                                        }):Play();

                                        if u126 then
                                            local v133 = game.ReplicatedStorage.Resources.Omni.Windd.Wind:Clone();
                                            v133.Parent = workspace.Terrain;
                                            v133.WorldPosition = Value.PrimaryPart.Position;
                                            smartEmit(v133.Main, 25);
                                        end;

                                        task.delay(0.03, function() -- Line: 1324
                                            -- upvalues: u128 (ref), workspace_CurrentCamera (ref), comeBack (ref), Value (copy), u32 (ref), u126 (copy), u17 (ref), u7 (ref), rnum (ref)
                                            if u128 then
                                                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                            end;

                                            comeBack();

                                            if Value and not u32 then
                                                for _, descendant in pairs(Value:GetDescendants()) do
                                                    if descendant.Name == "BandageBlood" then
                                                        descendant:Destroy();
                                                    elseif descendant:IsA("SurfaceGui") then
                                                        descendant.Enabled = false;
                                                    end;

                                                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                                        descendant.Transparency = 1;
                                                    elseif descendant:IsA("Trail") or (descendant:IsA("Beam") or descendant:IsA("ParticleEmitter")) then
                                                        descendant:Destroy();
                                                    end;
                                                end;
                                            end;

                                            if u126 then
                                                pcall(function() -- Line: 1349
                                                    -- upvalues: u17 (ref)
                                                    for _, v in pairs(u17) do
                                                        v[1]:SetAttribute("NoLoop", true);
                                                        v[3]:Disconnect();
                                                        v[1]:Destroy();
                                                    end;
                                                end);

                                                for _, v in pairs(u7) do
                                                    if v and v.Parent then
                                                        v:ClearAllChildren();
                                                        v.Anchored = false;
                                                        local BodyVelocity = Instance.new("BodyVelocity");
                                                        BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * (1 / 0);
                                                        BodyVelocity.Velocity = CFrame.new(v.Position, Value.PrimaryPart.Position).lookVector * -rnum(700, 800);
                                                        BodyVelocity.Parent = v;
                                                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                                                    end;
                                                end;
                                            end;
                                        end);
                                        task.delay(1, function() -- Line: 1370
                                            -- upvalues: NumberValue (copy)
                                            NumberValue:Destroy();
                                        end);
                                        smartEmit(u127, 5);
                                    end;

                                    if plr.Character ~= u2.User and plr.Character ~= Bind.Value then
                                        task.delay(10.05, function() -- Line: 1378
                                            -- upvalues: finish (copy)
                                            finish(true);
                                        end);
                                    end;

                                    if plr.Character == u2.User or plr.Character == Bind.Value then
                                        if not u21 then
                                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                        end;

                                        local v134 = game.ReplicatedStorage.Resources.Omni.Fist:Clone();
                                        v134.Size = Vector3.new(1, 1, 1);
                                        v134.CFrame = workspace.Preload.Dirt.CFrame;
                                        v134.Parent = workspace.Thrown;
                                        table.insert(u20, v134);
                                        local shared_sfx_ret3 = shared.sfx({
                                            SoundId = "rbxassetid://1845163717",
                                            TimePosition = 7.5,
                                            Volume = 0,
                                            Parent = workspace
                                        });
                                        shared_sfx_ret3:Play();
                                        ts:Create(shared_sfx_ret3, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Volume = 3
                                        }):Play();
                                        local Value = Bind.Value;
                                        local u135 = workspace_CurrentCamera.CFrame.Position + CFrame.new(workspace_CurrentCamera.CFrame.Position, u12.Position).lookVector * -5;

                                        local function add_sway() -- Line: 1407
                                            local v136 = tick() * 3.141592653589793 / 5;
                                            local v137 = math.sin(v136) * 1;
                                            local _ = v137 * 1.2;
                                            local _ = v137 * 0.8;

                                            return CFrame.new();
                                        end;

                                        local u142 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1419
                                            -- upvalues: u122 (ref), Value (copy), workspace_CurrentCamera (ref), u135 (ref), u12 (ref)
                                            if not u122 then
                                                local CFrame2 = workspace_CurrentCamera.CFrame;
                                                local CFrame_new_ret = CFrame.new(u135, u12.CFrame.Position);
                                                local v138 = tick() * 3.141592653589793 / 5;
                                                local v139 = math.sin(v138) * 1;
                                                local _ = v139 * 1.2;
                                                local _ = v139 * 0.8;
                                                workspace_CurrentCamera.CFrame = CFrame2:lerp(CFrame_new_ret * CFrame.new(), 0.1);

                                                return;
                                            end;

                                            if not (Value and Value.Parent) then
                                                return;
                                            end;

                                            local CFrame2 = workspace_CurrentCamera.CFrame;
                                            local CFrame_new_ret = CFrame.new(u135, Value.Head.Position);
                                            local v140 = tick() * 3.141592653589793 / 5;
                                            local v141 = math.sin(v140) * 1;
                                            local _ = v141 * 1.2;
                                            local _ = v141 * 0.8;
                                            workspace_CurrentCamera.CFrame = CFrame2:lerp(CFrame_new_ret * CFrame.new(), 0.1);
                                        end);
                                        table.insert(u20, u142);
                                        local CFrame2 = u12.CFrame;
                                        task.delay(0, function() -- Line: 1432
                                            -- upvalues: Shared (ref), legacy (ref), workspace_CurrentCamera (ref), u20 (ref), u7 (ref), incam (ref), rnum (ref), Bind (ref), Value (copy), PrimaryPart (ref), CFrame2 (copy), Position (ref), u135 (ref), u142 (ref), despawn (ref), u26 (ref), u17 (ref), plr (ref), u2 (ref), ts (ref), u125 (ref), finish (copy)
                                            if not Shared.g_Bezier then
                                                Shared.g_Bezier = require(legacy.Bezier);
                                            end;

                                            local CFrameValue2 = Instance.new("CFrameValue");
                                            CFrameValue2.Value = workspace_CurrentCamera.CFrame;
                                            local Part2 = Instance.new("Part");
                                            Part2.Anchored = true;
                                            Part2.Size = Vector3.new(17, 17, 17);
                                            Part2.CanCollide = false;
                                            Part2.Transparency = 1;
                                            Part2.Parent = workspace.Thrown;
                                            table.insert(u20, Part2);
                                            table.insert(u20, CFrameValue2);
                                            local u143 = {};
                                            local v145 = Part2.Touched:Connect(function(p144) -- Line: 1450
                                                -- upvalues: u7 (ref), u143 (copy), incam (ref), rnum (ref)
                                                if table.find(u7, p144) and (not u143[p144] and incam(p144.Position)) then
                                                    shared.sfx({
                                                        Volume = 1,
                                                        SoundId = ({ "rbxassetid://4307214211", "rbxassetid://4307213273", "rbxassetid://3932587669", "rbxassetid://3932587334" })[math.random(1, 4)],
                                                        Parent = p144,
                                                        PlaybackSpeed = rnum(1.8, 2)
                                                    }):Play();
                                                    u143[p144] = true;
                                                end;
                                            end);
                                            table.insert(u20, v145);
                                            local u146 = nil;
                                            local u147 = nil;
                                            local u148 = nil;
                                            u148 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1464
                                                -- upvalues: Bind (ref), u148 (ref), Part2 (copy), workspace_CurrentCamera (ref), u146 (ref), Value (ref), u147 (ref), CFrameValue2 (copy)
                                                if not (Bind.Parent and (Bind.Parent.Parent and not Bind:GetAttribute("doneso"))) then
                                                    return u148:Disconnect();
                                                end;

                                                if Part2 then
                                                    Part2.Position = workspace_CurrentCamera.CFrame.Position;
                                                end;

                                                local v149 = shared.shakes or { 0, 0, 0 };
                                                local v150 = u146 or Value.Head.CFrame;
                                                local v151 = (u147 or Value.PrimaryPart.CFrame):toObjectSpace(v150).p + Vector3.new(0 + v149[1], -1.25 + v149[2], 0 + v149[3]);
                                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(CFrame.new(CFrameValue2.Value.Position, v150.Position) + v151, 0.25);
                                            end);
                                            table.insert(u20, u148);
                                            local magnitude = (PrimaryPart.Position - CFrame2.Position).magnitude;
                                            local v152 = ((workspace_CurrentCamera.CFrame.Position - (CFrame2 * CFrame.new(100, 0, 0)).Position).magnitude > (workspace_CurrentCamera.CFrame.Position - (CFrame2 * CFrame.new(-100, 0, 0)).Position).magnitude and "right" or "left") == "right" and -1 or 1;
                                            local CFrame_new_ret = CFrame.new(Value.Head.Position, Position);
                                            local u153 = CFrame_new_ret * CFrame.new(0, 10, -25);
                                            local v154 = Shared.g_Bezier.new(CFrame.new(u135, Value.Head.Position), CFrame_new_ret * CFrame.new(v152 * 100, 0, magnitude / 2), CFrame_new_ret * CFrame.new(v152 * -25, 0, 50), CFrame_new_ret * CFrame.new(v152 * -25, 0, 50), CFrame_new_ret * CFrame.new(v152 * -23, 0, 45), CFrame_new_ret * CFrame.new(v152 * -21, 0, 40), CFrame_new_ret * CFrame.new(v152 * -19, 0, 35), CFrame_new_ret * CFrame.new(v152 * -17, 0, 30), CFrame_new_ret * CFrame.new(v152 * -15, 0, 25), CFrame_new_ret * CFrame.new(v152 * -12.5, 0, 0), u153);
                                            u142:Disconnect();
                                            v154:CreateCFrameTween(CFrameValue2, { "Value" }, TweenInfo.new(7.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)):Play();
                                            local Clouds = workspace.Terrain:FindFirstChild("Clouds");
                                            local u155 = game.Lighting:FindFirstChildOfClass("Sky");
                                            local Atmosphere = game.Lighting.Atmosphere;
                                            local SunRays = game.Lighting.SunRays;
                                            task.delay(3.8, function() -- Line: 1517
                                                -- upvalues: u7 (ref), incam (ref), despawn (ref), u26 (ref), u17 (ref), Value (ref), Bind (ref), plr (ref), u2 (ref), ts (ref), SunRays (copy), Clouds (copy), u155 (copy)
                                                for _, v in pairs(u7) do
                                                    if not v:GetAttribute("Taken") then
                                                        if incam(v.Position) then
                                                            task.spawn(function() -- Line: 1524
                                                                -- upvalues: incam (ref), v (copy), despawn (ref)
                                                                local v156 = tick();

                                                                repeat
                                                                    task.wait();
                                                                until not incam(v.Position) or tick() - v156 > 6;

                                                                despawn(v.CFrame);
                                                                v:Destroy();
                                                            end);
                                                        else
                                                            despawn(v.CFrame);
                                                            v:Destroy();
                                                        end;
                                                    end;
                                                end;

                                                u26 = true;

                                                for _, v in pairs(u17) do
                                                    local PrimaryPart2 = v[1].PrimaryPart;

                                                    if PrimaryPart2 and ((PrimaryPart2.Position - (Value.PrimaryPart.CFrame + Value.PrimaryPart.CFrame.lookVector * 1).Position).magnitude > (PrimaryPart2.Position - (Value.PrimaryPart.CFrame + Value.PrimaryPart.CFrame.lookVector * -1).Position).magnitude and not (incam(PrimaryPart2.Position) or Bind.Value ~= plr.Character and u2.User ~= plr.Character)) then
                                                        despawn(v[5].CFrame);
                                                        v[1]:SetAttribute("NoLoop", true);
                                                        v[3]:Disconnect();
                                                        v[5]:Destroy();
                                                        v[1]:Destroy();
                                                    end;
                                                end;

                                                ts:Create(SunRays, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                    Intensity = 0,
                                                    Spread = 0
                                                }):Play();
                                                Clouds.Density = 0;
                                                ts:Create(u155, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                    SunAngularSize = 0
                                                }):Play();
                                            end);
                                            task.delay(4.3, function() -- Line: 1576
                                                -- upvalues: Value (ref), u20 (ref), u146 (ref), u147 (ref), u153 (copy), ts (ref), plr (ref), u125 (ref), Clouds (copy), Atmosphere (copy), Part2 (copy), rnum (ref), Shared (ref), u17 (ref), despawn (ref), finish (ref), SunRays (copy), u155 (copy)
                                                local u157 = nil;

                                                for _, v in pairs(Value.Humanoid:GetPlayingAnimationTracks()) do
                                                    if v.Animation.AnimationId == "rbxassetid://13916238703" then
                                                        u157 = v;
                                                        break;
                                                    end;
                                                end;

                                                local u158 = Value;
                                                local AnimationPlayer = require(u158.CharacterHandler:WaitForChild("AnimationPlayer"));

                                                local function u160(p159) -- Line: 1589
                                                    -- upvalues: AnimationPlayer (copy), u158 (copy)
                                                    return AnimationPlayer.playAnimation(u158:FindFirstChild("Humanoid"), p159);
                                                end;

                                                tick();
                                                local u161 = nil;
                                                task.delay(1, function() -- Line: 1596
                                                    -- upvalues: u20 (ref), u157 (ref), u160 (copy), u146 (ref), Value (ref), u147 (ref), u153 (ref), u161 (ref), ts (ref), plr (ref)
                                                    table.insert(u20, u157);
                                                    pcall(function() -- Line: 1598
                                                        -- upvalues: u157 (ref), u160 (ref)
                                                        if u157 then
                                                            u157:Stop(0.7);
                                                        end;

                                                        u157 = u160(13918074707);
                                                        u157:Play(0.7);
                                                        u157:AdjustSpeed(1);
                                                    end);
                                                    table.insert(u20, u157);
                                                    u146 = Value.Head.CFrame;
                                                    u147 = Value.PrimaryPart.CFrame;
                                                    local v162 = u147:toObjectSpace(u146).p + Vector3.new(0, -1.25, 0);
                                                    local v163 = CFrame.new(u153.Position, u146.Position) + v162;
                                                    u161 = v163;
                                                    local v164 = v163 + v163.lookVector * 30;
                                                    local v165 = {
                                                        u147:GetComponents(),
                                                        v164.X,
                                                        v164.Y,
                                                        v164.Z
                                                    };
                                                    local CFrame_new_ret2 = CFrame.new(unpack(v165));
                                                    ts:Create(Value.PrimaryPart, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                                        CFrame = CFrame_new_ret2
                                                    }):Play();
                                                    task.delay(4.8172, function() -- Line: 1624
                                                        -- upvalues: plr (ref)
                                                        local v166 = game.ReplicatedStorage.Resources.OmniImpact:Clone();
                                                        v166.Parent = plr.PlayerGui;

                                                        for i = 1, 5 do
                                                            v166[i].ZIndex = i + 1;
                                                            v166[i].Visible = true;
                                                            task.wait(0.03);
                                                            local _ = i;
                                                        end;

                                                        v166:Destroy();
                                                    end);
                                                end);
                                                task.delay(2.1, function() -- Line: 1637
                                                    -- upvalues: u125 (ref), Clouds (ref), u20 (ref), Atmosphere (ref), ts (ref)
                                                    u125 = Instance.new("Folder");
                                                    u125.Name = "Gone";
                                                    u125.Parent = Clouds;
                                                    table.insert(u20, u125);
                                                    Atmosphere.Color = Color3.fromRGB(121, 121, 121);
                                                    Atmosphere.Decay = Color3.new(0, 0, 0);
                                                    ts:Create(Atmosphere, TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                        Haze = 10,
                                                        Density = 0
                                                    }):Play();
                                                end);
                                                Part2:Destroy();
                                                shared.sfx({
                                                    SoundId = "rbxassetid://13917040133",
                                                    Volume = 7,
                                                    Parent = workspace
                                                }):Play();
                                                task.delay(3, function() -- Line: 1666
                                                    -- upvalues: u157 (ref), u161 (ref), rnum (ref), u20 (ref), Shared (ref), u17 (ref), despawn (ref), ts (ref), finish (ref), u125 (ref), Atmosphere (ref), SunRays (ref), Clouds (ref), u155 (ref)
                                                    if u157 then
                                                        u157:AdjustSpeed(0.2);
                                                    end;

                                                    local Fist = game.ReplicatedStorage.Resources.Omni.Fist;
                                                    local v167 = u161;
                                                    local v168 = v167 * CFrame.new(0, 0, -Fist.Size.Z - 750);
                                                    local v169 = v167 * CFrame.new(0, 0, -Fist.Size.Z - 300);
                                                    local v170 = v167 * CFrame.new(0, 0, -Fist.Size.Z - 50);
                                                    local v171 = v167 * CFrame.new(0, 0, -Fist.Size.Z + 100);
                                                    local CFrame_new_ret2 = CFrame.new(v168.Position, u161.Position);
                                                    local CFrame_new_ret3 = CFrame.new(v169.Position, u161.Position);
                                                    local CFrame_new_ret4 = CFrame.new(v170.Position, u161.Position);
                                                    CFrame.new(v171.Position, u161.Position);
                                                    local Random_new_ret = Random.new(1069395829);
                                                    local u172 = rnum;

                                                    local function _(p173, p174) -- Line: 1690
                                                        -- upvalues: u172 (copy), Random_new_ret (copy)
                                                        return u172(p173, p174, nil, Random_new_ret);
                                                    end;

                                                    local u175 = {};

                                                    for i = 1, 30 do
                                                        local v176 = game.ReplicatedStorage.Resources.Omni.Fist:Clone();
                                                        local CFrame_new_ret5 = CFrame.new(i * 15, u172(-500, 500, nil, Random_new_ret), 0);
                                                        v176:SetAttribute("Random", CFrame_new_ret5);
                                                        v176:SetAttribute("is", i);
                                                        v176.CFrame = CFrame.new(CFrame_new_ret2.Position, u161.Position);
                                                        v176.CFrame = v176.CFrame * CFrame.new(CFrame_new_ret5.X / 2, CFrame_new_ret5.Y / 2, CFrame_new_ret5.Z / 2);
                                                        v176.CFrame = CFrame.new(v176.Position, u161.Position);
                                                        v176.Parent = workspace.Thrown;
                                                        table.insert(u20, v176);
                                                        table.insert(u175, v176);
                                                        local _ = i;
                                                    end;

                                                    for i = 1, 30 do
                                                        local v177 = game.ReplicatedStorage.Resources.Omni.Fist:Clone();
                                                        local CFrame_new_ret5 = CFrame.new(-i * 15, u172(-500, 500, nil, Random_new_ret), 0);
                                                        v177:SetAttribute("Random", CFrame_new_ret5);
                                                        v177:SetAttribute("is", -i);
                                                        v177.CFrame = CFrame.new(CFrame_new_ret2.Position, u161.Position);
                                                        v177.CFrame = v177.CFrame * CFrame.new(CFrame_new_ret5.X / 2, CFrame_new_ret5.Y / 2, CFrame_new_ret5.Z / 2);
                                                        v177.CFrame = CFrame.new(v177.Position, u161.Position);
                                                        v177.Parent = workspace.Thrown;
                                                        table.insert(u20, v177);
                                                        table.insert(u175, v177);
                                                        local _ = i;
                                                    end;

                                                    task.delay(0.05, function() -- Line: 1724
                                                        -- upvalues: u175 (copy), CFrame_new_ret3 (ref), u161 (ref), CFrame_new_ret4 (ref), Shared (ref), u17 (ref), despawn (ref), ts (ref), finish (ref), u125 (ref), Atmosphere (ref), SunRays (ref), Clouds (ref), u155 (ref)
                                                        for _, v in pairs(u175) do
                                                            local Attribute = v:GetAttribute("Random");
                                                            local v178 = CFrame_new_ret3 * CFrame.new(Attribute.X / 1, Attribute.Y / 1, Attribute.Z / 1);
                                                            v.CFrame = CFrame.new(v178.Position, u161.Position);
                                                        end;

                                                        task.wait(0.05);

                                                        for _, v in pairs(u175) do
                                                            v.Transparency = 1;
                                                        end;

                                                        task.wait(0.05);

                                                        for _, v in pairs(u175) do
                                                            local v179 = CFrame_new_ret4 * v:GetAttribute("Random");
                                                            v.CFrame = CFrame.new(v179.Position, u161.Position);
                                                            v.Transparency = 0;
                                                        end;

                                                        task.wait(0.05);
                                                        Shared.repfire({
                                                            Effect = "Whiteout",
                                                            Wait = 0.05
                                                        });

                                                        for _, v in pairs(u17) do
                                                            despawn(v[5].CFrame);
                                                            v[3]:Disconnect();
                                                            v[5]:Destroy();
                                                            v[1]:Destroy();
                                                        end;

                                                        for _, v in pairs(u175) do
                                                            local CFrame_new_ret5 = CFrame.new(v.Position, u161.Position);
                                                            local v180 = CFrame_new_ret5 + CFrame_new_ret5.lookVector * 200;
                                                            ts:Create(v, TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                CFrame = v180
                                                            }):Play();
                                                        end;

                                                        task.delay(2.0999999999999996, function() -- Line: 1767
                                                            shared.sfx({
                                                                SoundId = "rbxassetid://13929947782",
                                                                Volume = 10,
                                                                Parent = workspace
                                                            }):Play();
                                                        end);
                                                        task.delay(2.55, function() -- Line: 1775
                                                            -- upvalues: finish (ref), u125 (ref), ts (ref), Atmosphere (ref), SunRays (ref), Clouds (ref), u155 (ref), u175 (ref)
                                                            finish();
                                                            task.delay(0, function() -- Line: 1778
                                                                -- upvalues: u125 (ref), ts (ref), Atmosphere (ref), SunRays (ref), Clouds (ref), u155 (ref), u175 (ref)
                                                                if u125 then
                                                                    u125:Destroy();
                                                                end;

                                                                if workspace.Map:FindFirstChild("Summer") then
                                                                    ts:Create(Atmosphere, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Haze = 0,
                                                                        Density = 0.213
                                                                    }):Play();
                                                                    ts:Create(SunRays, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Intensity = 0.082,
                                                                        Spread = 1
                                                                    }):Play();
                                                                    ts:Create(Clouds, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Density = 0.293
                                                                    }):Play();
                                                                    ts:Create(u155, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        SunAngularSize = 21
                                                                    }):Play();
                                                                else
                                                                    ts:Create(Atmosphere, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Haze = 0,
                                                                        Density = 0.213
                                                                    }):Play();
                                                                    ts:Create(SunRays, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Intensity = 0.082,
                                                                        Spread = 1
                                                                    }):Play();
                                                                    ts:Create(Clouds, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        Density = 0.293
                                                                    }):Play();
                                                                    ts:Create(u155, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                        SunAngularSize = 9
                                                                    }):Play();
                                                                end;

                                                                for _, v in pairs(u175) do
                                                                    v:Destroy();
                                                                end;
                                                            end);
                                                        end);
                                                    end);
                                                    ts:Create(Atmosphere, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                        Color = Color3.fromRGB(2, 2, 2)
                                                    }):Play();

                                                    for i = 1, 2 do
                                                        shared.sfx({
                                                            SoundId = "rbxassetid://13917243897",
                                                            RollOffMaxDistance = 1000,
                                                            Volume = 10,
                                                            RollOffMode = Enum.RollOffMode.LinearSquare,
                                                            Parent = workspace
                                                        }):Play();
                                                        local _ = i;
                                                    end;
                                                end);
                                            end);
                                        end);
                                    end;

                                    for _, descendant in pairs(Parent:GetDescendants()) do
                                        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and Bind.Parent then
                                            descendant.Transparency = 1;
                                        end;
                                    end;

                                    for _, child in pairs(u10:GetChildren()) do
                                        if child:IsA("Attachment") then
                                            child.Position = child.Position / 2;
                                        end;
                                    end;

                                    local Wind = game.ReplicatedStorage.Resources.Omni.Wind;
                                    local v181 = Wind.Shock:Clone();
                                    local u182 = Wind.End_Wind:Clone();
                                    local u183 = Wind.Charge_Shock:Clone();
                                    table.insert(u20, v181);
                                    table.insert(u20, u182);
                                    table.insert(u20, u183);
                                    local _ = u12.Position;
                                    local v184 = (u12.CFrame - u12.CFrame.lookVector * 2500) * CFrame.new(rnum(-95, 95) * 2, rnum(-95, 95) * 2, rnum(-95, 95) * 2);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v185 = rnum(-360, 360);
                                    local math_rad_ret = math.rad(v185);
                                    local v186 = rnum(-360, 360);
                                    local math_rad_ret2 = math.rad(v186);
                                    local v187 = rnum(-360, 360);
                                    local v188 = v184 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v187)));
                                    ts:Create(u12, TweenInfo.new(2.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = Vector3.new(0, 0, 0),
                                        CFrame = v188
                                    }):Play();

                                    for i = 1, 2 do
                                        shared.sfx({
                                            SoundId = "rbxassetid://13894001777",
                                            RollOffMaxDistance = 600,
                                            Volume = 10,
                                            CFrame = u12.CFrame
                                        }):Play();
                                        local _ = i;
                                    end;

                                    task.spawn(function() -- Line: 1884
                                        -- upvalues: u2 (ref), plr (ref), Shared (ref)
                                        if u2.User == plr.Character then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Last = 0.5,
                                                Intensity = 8
                                            });
                                        end;
                                    end);
                                    local Mesh = v181.Mesh;
                                    Mesh.Scale = Mesh.Scale * Vector3.new(3, 1, 1);
                                    v181.Mesh.Offset = Vector3.new(85, 0, 0);
                                    u182.Mesh.Offset = Vector3.new(0, 65, 0);
                                    u183.Mesh.Offset = Vector3.new(55, 0, 0);
                                    v181.CFrame = CFrame.new(u12.Position, Position) * CFrame.Angles(0, -1.5707963267948966, 0);
                                    u182.CFrame = CFrame.new(u12.Position, Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    u183.CFrame = CFrame.new(u12.Position, Position) * CFrame.Angles(0, -1.5707963267948966, 0);
                                    v181.Parent = workspace.Thrown;
                                    u182.Parent = workspace.Thrown;
                                    u183.Parent = workspace.Thrown;
                                    game:GetService("Debris"):AddItem(u183, 11);
                                    game:GetService("Debris"):AddItem(u182, 11);
                                    game:GetService("Debris"):AddItem(v181, 11);
                                    ts:Create(v181.Mesh, TweenInfo.new(0.09999999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Offset = Vector3.new(-90, 0, 0),
                                        Scale = Vector3.new(v181.Mesh.Scale.X * 4, 0, 0)
                                    }):Play();
                                    ts:Create(u182.Mesh, TweenInfo.new(0.09999999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Offset = Vector3.new(0, -0, 0),
                                        Scale = Vector3.new(u182.Mesh.Scale.X * 6, u182.Mesh.Scale.Y * 15, u182.Mesh.Scale.Z * 6)
                                    }):Play();
                                    task.delay(0.09999999999999999, function() -- Line: 1919
                                        -- upvalues: ts (ref), u182 (copy)
                                        ts:Create(u182.Mesh, TweenInfo.new(0.09999999999999999, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Offset = Vector3.new(0, -50, 0),
                                            Scale = Vector3.new(u182.Mesh.Scale.X * 0, u182.Mesh.Scale.Y * 1, u182.Mesh.Scale.Z * 0)
                                        }):Play();
                                    end);
                                    ts:Create(u182, TweenInfo.new(0.3333333333333333, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        CFrame = u182.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                                    }):Play();
                                    ts:Create(u183.Mesh, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Offset = Vector3.new(-0, 0, 0),
                                        Scale = Vector3.new(u183.Mesh.Scale.X * 8, u183.Mesh.Scale.Y * 24, u183.Mesh.Scale.Z * 24)
                                    }):Play();
                                    task.delay(0.08, function() -- Line: 1934
                                        -- upvalues: ts (ref), u183 (copy)
                                        ts:Create(u183.Mesh, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Offset = Vector3.new(-50, 0, 0),
                                            Scale = Vector3.new(u183.Mesh.Scale.X * 1, u183.Mesh.Scale.Y * 0, u183.Mesh.Scale.Z * 0)
                                        }):Play();
                                    end);
                                    table.insert(u20, u121);
                                    u121:Disconnect();

                                    for _, v in pairs({}) do
                                        task.delay(v, function() -- Line: 1945
                                            -- upvalues: u11 (ref), u20 (ref), u24 (ref)
                                            local shared_sfx_ret3, v189 = shared.sfx({
                                                SoundId = "rbxassetid://13892380095",
                                                RollOffMaxDistance = 55000,
                                                PlaybackSpeed = 1,
                                                Volume = 10,
                                                CFrame = u11
                                            });
                                            table.insert(u20, shared_sfx_ret3);
                                            shared_sfx_ret3:Play();
                                            table.insert(u24, v189);
                                        end);
                                    end;

                                    u86(true, true);
                                end));
                                task.delay(5, function() -- Line: 1963
                                    -- upvalues: u124 (copy)
                                    for _, v in pairs(u124) do
                                        v:Disconnect();
                                    end;
                                end);
                                u105 = true;
                            end);
                            task.delay(0.5, function() -- Line: 1969
                                -- upvalues: u117 (ref), u121 (ref), u12 (ref), Position (ref), Parent (ref), u20 (ref)
                                u117:Disconnect();
                                u121 = u12:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 1972
                                    -- upvalues: u12 (ref), Position (ref), Parent (ref)
                                    Parent:PivotTo(CFrame.new(u12.Position, Position) * (CFrame.new(0, 0, -u12.Size.Z / 2 - 3) * CFrame.Angles(-1.5707963267948966, 0, 0)));
                                end);
                                table.insert(u20, u121);
                                u12.Anchored = true;
                                local _ = u12.Position;
                                local _ = u12.CFrame - u12.CFrame.lookVector * 200;
                                local u190 = tick();
                                local u191 = 5;
                                local u192 = nil;
                                u192 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1987
                                    -- upvalues: u190 (copy), u192 (ref), u12 (ref), u191 (ref)
                                    if tick() - u190 > 2.5 then
                                        return u192:Disconnect();
                                    end;

                                    local v193 = u12;
                                    v193.CFrame = v193.CFrame - u12.CFrame.lookVector * u191;
                                    u191 = u191 * 0.9825;
                                end);
                                table.insert(u20, u192);
                                task.delay(2.5, function() -- Line: 1997
                                    -- upvalues: u121 (ref)
                                    return u121:Disconnect();
                                end);
                            end);
                        end;
                    end;

                    local function u196() -- Line: 2005
                        -- upvalues: Bind (copy), plr (ref), u2 (copy), u196 (ref), cs (ref), ts (ref), u20 (copy), u21 (ref), workspace_CurrentCamera (copy)
                        if Bind.Value and (Bind.Value == plr.Character or u2.User == plr.Character) then
                            u196 = function() -- Line: 2007
                            end;

                            if Bind.Value == plr.Character then
                                local shared_sfx_ret2 = shared.sfx({
                                    SoundId = "rbxassetid://14742345676",
                                    TimePosition = 1.5,
                                    Volume = 0,
                                    Parent = plr.PlayerGui
                                });
                                shared_sfx_ret2:Resume();
                                cs:AddTag(shared_sfx_ret2, "UltimateMusic");
                                ts:Create(shared_sfx_ret2, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Volume = 7.75
                                }):Play();
                            end;

                            local u194 = {};

                            for _, child in pairs(game.ReplicatedStorage.Resources.OmniImpact:GetChildren()) do
                                local v195 = child:Clone();
                                v195.Visible = true;
                                v195.Size = UDim2.new(0, 1, 0, 1);
                                v195.Position = UDim2.new(0, 0, 0, 0);
                                v195.Parent = plr.PlayerGui.ShiftLock;
                                table.insert(u194, v195);
                            end;

                            task.delay(10, function() -- Line: 2034
                                -- upvalues: u194 (copy)
                                for _, v in pairs(u194) do
                                    v:Destroy();
                                end;
                            end);

                            for _, v in pairs({ "rbxassetid://10826926896", "rbxassetid://10088333456", "rbxassetid://6867087832", "rbxassetid://10357935135", "rbxassetid://14859461973", "rbxassetid://9413803108", "rbxassetid://10552020089", "rbxassetid://8077816591", "http://www.roblox.com/asset/?id=9160490836", "rbxassetid://243664672" }) do
                                local ImageLabel = Instance.new("ImageLabel");
                                ImageLabel.Size = UDim2.new(0, 1, 0, 1);
                                ImageLabel.Image = v;
                                ImageLabel.Name = "PRELOAD";
                                ImageLabel.ImageTransparency = 0.9;
                                ImageLabel.Parent = plr.PlayerGui.ShiftLock;
                                table.insert(u20, ImageLabel);
                            end;

                            if Bind.Parent then
                                shared.SetCore(false);
                            end;

                            local PrimaryPart = u2.User.PrimaryPart;
                            PrimaryPart:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2067
                                -- upvalues: u2 (ref), PrimaryPart (copy), u21 (ref), u20 (ref), workspace_CurrentCamera (ref)
                                if not (u2.User and PrimaryPart.Parent) then
                                    u21 = true;

                                    for _, v in pairs(u20) do
                                        if typeof(v) == "RBXScriptConnection" and v then
                                            v:Disconnect();
                                        end;
                                    end;

                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                    shared.SetCore(true);
                                end;
                            end);
                            local PrimaryPart2 = Bind.Value.PrimaryPart;
                            PrimaryPart2:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2081
                                -- upvalues: u2 (ref), PrimaryPart2 (copy), u21 (ref), u20 (ref), workspace_CurrentCamera (ref)
                                if not (u2.User and PrimaryPart2.Parent) then
                                    u21 = true;

                                    for _, v in pairs(u20) do
                                        if typeof(v) == "RBXScriptConnection" and v then
                                            v:Disconnect();
                                        end;
                                    end;

                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                    shared.SetCore(true);
                                end;
                            end);
                        end;
                    end;

                    local u197 = nil;
                    u197 = Bind:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 2095
                        -- upvalues: Bind (copy), u196 (ref), u197 (ref)
                        if Bind.Value then
                            u196();

                            return u197:Disconnect();
                        end;
                    end);
                    u196();
                    table.insert(u20, u197);
                    local v198 = v87:GetMarkerReachedSignal("step2"):Connect(function() -- Line: 2104
                        -- upvalues: Bind (copy), plr (ref), u2 (copy)
                        task.wait(0.4);

                        if Bind.Value and Bind.Value ~= plr.Character then
                            local _ = u2.User == plr.Character;
                        end;
                    end);
                    local u199 = nil;
                    u199 = v87:GetMarkerReachedSignal("jump"):Connect(function() -- Line: 2117
                        -- upvalues: jumpup (copy), u199 (ref)
                        jumpup(u199);
                    end);
                    local u200 = nil;
                    u200 = Bind:GetPropertyChangedSignal("Name"):Connect(function() -- Line: 2121
                        -- upvalues: jumpup (copy), u200 (ref)
                        jumpup(u200);
                    end);
                    table.insert(u20, v198);
                    table.insert(u20, u200);
                    table.insert(u20, u199);
                    task.delay(15, function() -- Line: 2129
                        -- upvalues: u199 (ref), u200 (ref)
                        u199:Disconnect();
                        u200:Disconnect();
                    end);
                    local u201 = {};
                    local u202 = {};
                    local Part2 = Instance.new("Part");
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.Transparency = 1;
                    Part2.Size = Vector3.new(455, 5, 455);
                    Part2.CFrame = Root.CFrame * CFrame.new(0, -7.5, 0);
                    Part2.Parent = workspace.Thrown;
                    task.delay(1, function() -- Line: 2144
                        -- upvalues: Bind (copy), Part2 (copy), u202 (copy), incam (ref), ray (ref), legacy (ref), rnum (ref), smartEmit (ref)
                        if Bind.Parent then
                            return Part2:Destroy();
                        end;

                        local u203 = 0;
                        local u204 = {};
                        local u205 = false;
                        local u206 = tick();
                        local u211 = Part2.Touched:Connect(function(p207) -- Line: 2153
                            -- upvalues: u202 (ref), incam (ref), u203 (ref), u205 (ref), u206 (ref), ray (ref), u204 (copy), legacy (ref), rnum (ref), smartEmit (ref)
                            if not u202[p207] then
                                return;
                            end;

                            if not incam(p207.Position) then
                                return;
                            end;

                            u203 = u203 + 1;
                            u205 = true;
                            u202[p207] = false;
                            u206 = tick();
                            local v208, v209 = ray({
                                orig = p207.Position,
                                dir = Vector3.new(0, -p207.Size.magnitude - 20)
                            });

                            if v208 then
                                local Attachment = Instance.new("Attachment");
                                Attachment.Parent = workspace.Terrain;
                                Attachment.WorldPosition = v209;
                                table.insert(u204, Attachment);
                                local v210 = legacy.UpSmoke2:Clone();
                                v210.Color = ColorSequence.new(v208.Color);
                                v210.Enabled = false;
                                v210.Drag = v210.Drag + 2;
                                v210.Speed = NumberRange.new(0, rnum(142.5, 300));
                                shared.resizeparticle(v210, (math.clamp(p207.Size.magnitude / 2.75, 0, 100)));
                                v210.Parent = Attachment;
                                smartEmit(v210, math.random(1, 3));
                                shared.sfx({
                                    SoundId = "rbxassetid://14719101558",
                                    Volume = 3,
                                    CFrame = CFrame.new(v209),
                                    PlaybackSpeed = rnum(0.9, 1.3)
                                }):Play();
                                shared.sfx({
                                    Volume = 3,
                                    SoundId = ({ "rbxassetid://14718398266", "rbxassetid://14718398408", "rbxassetid://14718398537" })[math.random(1, 3)],
                                    PlaybackSpeed = rnum(0.9, 1.3),
                                    CFrame = CFrame.new(v209)
                                }):Play();
                            end;
                        end);
                        task.spawn(function() -- Line: 2199
                            -- upvalues: u205 (ref), u206 (ref), Part2 (ref), u211 (ref)
                            local v212 = tick();

                            repeat
                                task.wait();
                            until u205 and tick() - u206 > 0.5 or tick() - v212 > 10;

                            Part2:Destroy();
                            u211:Disconnect();
                        end);
                        Part2:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2206
                            -- upvalues: Part2 (ref), u204 (copy)
                            if not Part2.Parent then
                                task.wait(5);

                                for _, v in pairs(u204) do
                                    v:Destroy();
                                end;
                            end;
                        end);
                    end);
                    table.insert(u201, Part2);

                    local function sink(p213) -- Line: 2218
                        -- upvalues: Position (copy)
                        if p213.Position.Y < Position.Y then
                            p213:Destroy();
                        end;
                    end;

                    local function settle(p214, p215) -- Line: 2224
                        -- upvalues: u12 (ref), u16 (copy), u20 (copy), Bind (copy), ts (ref), rnum (ref), u22 (copy), sink (copy)
                        if p214 == u12 then
                            return;
                        end;

                        tick();
                        task.wait(1);
                        p215:Destroy();
                        local BodyVelocity = Instance.new("BodyVelocity");
                        table.insert(u16, BodyVelocity);
                        table.insert(u20, BodyVelocity);
                        BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * p214.Size.magnitude * 100000;
                        BodyVelocity.Velocity = p214.Velocity;
                        BodyVelocity.Parent = p214;

                        if Bind.Parent then
                            local TweenInfo_new_ret = TweenInfo.new(rnum(2, 3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                            local v216 = {};
                            local v217 = -p214.Size.magnitude * rnum(3, 4);
                            v216.Velocity = Vector3.new(0, v217, 0);
                            ts:Create(BodyVelocity, TweenInfo_new_ret, v216):Play();
                        else
                            local TweenInfo_new_ret = TweenInfo.new(rnum(2, 4), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                            local v218 = {};
                            local v219 = -p214.Size.magnitude * rnum(3, 6) * 3.5;
                            v218.Velocity = Vector3.new(0, v219, 0);
                            ts:Create(BodyVelocity, TweenInfo_new_ret, v218):Play();
                        end;

                        table.insert(u22, BodyVelocity);
                        task.delay(5, sink, p214);
                    end;

                    local function cr(p220, p221, p222, p223) -- Line: 2253
                        -- upvalues: getavailablepart (ref), u202 (copy), rnum (ref), u20 (copy), u6 (copy), legacy (ref), smartEmit (ref), u201 (copy), Root (copy), Model (copy), u7 (copy), settle (copy)
                        local v224 = getavailablepart() or Instance.new("Part");
                        u202[v224] = v224;
                        v224.Name = "DebrisggbbTf";
                        v224.Anchored = false;
                        v224.CanCollide = false;
                        v224.Transparency = 0;
                        v224.Massless = false;
                        local v225 = rnum(3, 7);
                        local v226 = rnum(3, 7);
                        v224.Size = Vector3.new(v225, v226, rnum(3, 7)) * rnum(2, 2.25);
                        table.insert(u20, v224);

                        if not u6 and math.random(1, 3) == 1 then
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = workspace.Terrain;
                            Attachment.WorldPosition = p223;
                            table.insert(u20, Attachment);
                            local v227 = legacy.UpSmoke2:Clone();
                            v227.Parent = Attachment;
                            v227.Color = ColorSequence.new(p222.Color);
                            v227.SpreadAngle = Vector2.new(-60, 60);
                            v227.Lifetime = NumberRange.new(v227.Lifetime.Min * 1, v227.Lifetime.Max * 3);
                            shared.resizeparticle(v227, rnum(1, 3));
                            v227.Speed = NumberRange.new(0, rnum(500, 2000));
                            shared.resizeparticle(v227, rnum(2, 3));
                            table.insert(u20, v227);
                            smartEmit(v227, 15);
                            table.insert(u201, Attachment);

                            if p221 == 1 then
                                task.delay(15, function() -- Line: 2282
                                    -- upvalues: u201 (ref)
                                    for _, v in pairs(u201) do
                                        v:Destroy();
                                    end;
                                end);
                            end;
                        end;

                        v224.CFrame = v224.CFrame + Root.CFrame.lookVector * v224.Size.X;
                        local CFrame_new = CFrame.new;
                        local v228 = rnum(-3, 3) * 1;
                        local v229 = rnum(-3, 3) * 1;
                        local v230 = CFrame_new(p223 - Vector3.new(v228, p221 / 45 - 0.2, v229));
                        local CFrame_Angles = CFrame.Angles;
                        local v231 = rnum(-360, 360);
                        local math_rad_ret = math.rad(v231);
                        local v232 = rnum(-360, 360);
                        local math_rad_ret2 = math.rad(v232);
                        local v233 = rnum(-360, 360);
                        v224.CFrame = v230 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v233)));

                        if p222 == workspace.Terrain then
                            v224.Material = Enum.Material.Sand;
                            v224.Color = Color3.fromRGB(227, 206, 157);
                        else
                            v224.Material = p222.Material;
                            v224.Color = p222.Color;
                        end;

                        v224.Parent = Model;
                        table.insert(u7, v224);
                        local v234 = Root.CFrame * CFrame.new(
                            0,
                            30.0999298,
                            -40.1572266,
                            0.802054107,
                            0.461602062,
                            -0.378989995,
                            -0.58462131,
                            0.476968586,
                            -0.656291902,
                            -0.122179255,
                            0.747947037,
                            0.652417183
                        );
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(36000000, 36000000, 36000000);
                        local v235 = CFrame.new(v224.Position, (Vector3.new(v234.X, v224.Position.Y, v234.Z))).lookVector * -rnum(50, 75);

                        if math.random(1, 2) == 1 then
                            v235 = CFrame.new(v224.Position, (Vector3.new(v234.X, v224.Position.Y - 15, v234.Z))).lookVector * -rnum(50, 75);
                        end;

                        local v236 = rnum(200, 350);
                        BodyVelocity.Velocity = v235 + Vector3.new(0, v236, 0);
                        BodyVelocity.Parent = v224;
                        game:service("Debris"):AddItem(BodyVelocity, 0.15);
                        table.insert(u20, BodyVelocity);
                        task.spawn(settle, v224, BodyVelocity);

                        if not u6 then
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = v224;
                            local Attachment2 = Instance.new("Attachment");
                            Attachment2.Position = Vector3.new(0, -0.1, 0);
                            Attachment2.Parent = v224;
                            local v237 = legacy.TrailTwo:Clone();
                            v237.Parent = v224;
                            v237.Attachment0 = Attachment;
                            v237.Attachment1 = Attachment2;
                            table.insert(u20, Attachment);
                            table.insert(u20, Attachment2);
                            table.insert(u20, v237);
                        end;

                        shared.addshake(rnum(1, 2));

                        return v224;
                    end;

                    for i = 1, u6 and 14 or 25 do
                        local v238 = incam((Root.CFrame * CFrame.new(rnum(i * -1 - i * 2, i * 1 + i * 2), 0, rnum(i * -1, i * 1)) + Root.CFrame.lookVector * (i * 5)).p) and 5 or 3;
                        local v239 = i;

                        for i2 = 1, rnum(v238 + 0, v238 + 1 + 0, true) do
                            local v240, v241 = ray({
                                dir = Vector3.new(0, -10, 0),
                                orig = (Root.CFrame * CFrame.new(rnum(v239 * -1 - v239 * 2, v239 * 1 + v239 * 2), 0, rnum(v239 * -1, v239 * 1)) + Root.CFrame.lookVector * (v239 * 5)).p
                            });
                            local v242;

                            if v240 then
                                cr(deb, i2, v240, v241);
                                v242 = i2;
                            else
                                v242 = i2;
                            end;
                        end;

                        task.wait();
                    end;

                    local v243 = {};

                    for _, v in pairs(u7) do
                        if v.Parent then
                            table.insert(v243, v);
                        end;
                    end;

                    return CONTINUE;
                end;
            end
        };
    end)(), (function(...) -- Line: 2378
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local _meshFxNumber = Shared._meshFxNumber;
        local _meshFxRange = Shared._meshFxRange;
        local _meshFxIntRange = Shared._meshFxIntRange;
        local _meshFxColor = Shared._meshFxColor;
        local uis__1063 = Shared.uis__1063;
        local mobile__1064 = Shared.mobile__1064;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local sfx = Shared.sfx;
        local surfaceRotation = Shared.surfaceRotation;
        local ray = Shared.ray;
        local bezier = Shared.bezier;
        local loop = Shared.loop;
        local v820 = {
            SetCore = function(p244, p245, p246, p247) -- Line: 2407, Name: SetCore
                -- upvalues: CONTINUE (copy)
                return CONTINUE;
            end,

            TableFlipTime = function(p248, p249, p250, p251) -- Line: 2416, Name: TableFlipTime
                -- upvalues: plr (copy), cs (copy), rnum (copy), legacy (copy), getavailablepart (copy), smartEmit (copy), mobile__1064 (copy), incam (copy), ray (copy), CONTINUE (copy)
                local u252 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local Root = p248.Root;
                shared.addshake(4);
                task.spawn(function() -- Line: 2423
                    local v253 = tick();
                    local v254 = 4;

                    repeat
                        task.wait();
                        shared.addshake(v254);
                        v254 = v254 * 0.99;
                    until tick() - v253 > 4;
                end);
                local u255 = {};
                local u256 = {};
                local u257 = {};

                for _, v in pairs(cs:GetTagged("tableflip" .. p248.Code)) do
                    v.CanCollide = false;
                    v.Anchored = false;
                    table.insert(u255, v);
                    u256[v] = true;
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(36000000, 36000000, 36000000);
                    local v258 = rnum(100, 350);
                    BodyVelocity.Velocity = Vector3.new(0, v258, 0);
                    BodyVelocity.Parent = v;
                    game:service("Debris"):AddItem(BodyVelocity, 0.15);

                    if not u252 then
                        local Attachment = Instance.new("Attachment");
                        Attachment.Parent = v;
                        local Attachment2 = Instance.new("Attachment");
                        Attachment2.Position = Vector3.new(0, -0.1, 0);
                        Attachment2.Parent = v;
                        local v259 = legacy.TrailTwo:Clone();
                        v259.Parent = v;
                        v259.Attachment0 = Attachment;
                        v259.Attachment1 = Attachment2;
                    end;
                end;

                local v260;

                if Root.Parent == plr.Character then
                    v260 = false;
                else
                    v260 = (workspace.CurrentCamera.CFrame.Position - Root.Position).Magnitude > 1000;
                end;

                local function v278(p261, p262, p263, p264) -- Line: 2460
                    -- upvalues: getavailablepart (ref), u256 (copy), rnum (ref), u252 (copy), legacy (ref), smartEmit (ref), u255 (copy), Root (copy), u257 (copy)
                    local v265 = getavailablepart() or Instance.new("Part");
                    v265.Name = "DebrisggbbTf";
                    v265.Anchored = false;
                    v265.CanCollide = false;
                    v265.Transparency = 0;
                    v265.Massless = false;
                    u256[v265] = true;
                    local v266 = 3 + rnum(-2, 3);
                    local v267 = 3 + rnum(-2, 3);
                    local v268 = 3 + rnum(-4, 5);
                    v265.Size = Vector3.new(v266, v267, v268) * 2;

                    if p261 then
                        v265.Size = v265.Size * rnum(1, 2);
                    end;

                    if not u252 and math.random(1, 3) == 1 then
                        local Attachment = Instance.new("Attachment");
                        Attachment.Parent = workspace.Terrain;
                        Attachment.WorldPosition = p264;
                        local v269 = legacy.UpSmoke:Clone();
                        v269.Parent = Attachment;
                        v269.Color = ColorSequence.new(p263.Color);
                        v269.Lifetime = NumberRange.new(v269.Lifetime.Min * 1, v269.Lifetime.Max * 3);
                        shared.resizeparticle(v269, rnum(1, 2));
                        v269.Speed = NumberRange.new(0, rnum(333, 800));
                        shared.resizeparticle(v269, rnum(1.6, 2.6));
                        smartEmit(v269, 15);
                        table.insert(u255, Attachment);

                        if p262 == 1 then
                            task.delay(15, function() -- Line: 2488
                                -- upvalues: u255 (ref)
                                for _, v in pairs(u255) do
                                    v:Destroy();
                                end;
                            end);
                        end;
                    end;

                    local CFrame_new = CFrame.new;
                    local v270 = rnum(-3, 3) * 1;
                    local v271 = rnum(-3, 3) * 1;
                    local v272 = CFrame_new(p264 - Vector3.new(v270, p262 / 45 - 0.2, v271));
                    local CFrame_Angles = CFrame.Angles;
                    local v273 = rnum(-360, 360);
                    local math_rad_ret = math.rad(v273);
                    local v274 = rnum(-360, 360);
                    local math_rad_ret2 = math.rad(v274);
                    local v275 = rnum(-360, 360);
                    v265.CFrame = v272 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v275)));

                    if p263 == workspace.Terrain then
                        v265.Material = Enum.Material.Sand;
                        v265.Color = Color3.fromRGB(227, 206, 157);
                    else
                        v265.Material = p263.Material;
                        v265.Color = p263.Color;
                    end;

                    v265.Parent = workspace.Thrown;

                    if (v265.Position - Root.Position).magnitude <= 50 then
                        v265.Size = v265.Size * rnum(0.4, 0.7);
                    end;

                    table.insert(u257, v265);
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(36000000, 36000000, 36000000);
                    local v276 = rnum(100, 350);
                    BodyVelocity.Velocity = Vector3.new(0, v276, 0);
                    BodyVelocity.Parent = v265;
                    game:service("Debris"):AddItem(BodyVelocity, 0.15);

                    if not u252 then
                        local Attachment = Instance.new("Attachment");
                        Attachment.Parent = v265;
                        local Attachment2 = Instance.new("Attachment");
                        Attachment2.Position = Vector3.new(0, -0.1, 0);
                        Attachment2.Parent = v265;
                        local v277 = legacy.TrailTwo:Clone();
                        v277.Parent = v265;
                        v277.Attachment0 = Attachment;
                        v277.Attachment1 = Attachment2;
                    end;

                    shared.addshake(rnum(1, 2));

                    return v265;
                end;

                for i = 1, v260 and 0 or (u252 and 35 or 60) do
                    local v279 = i / 8;
                    local v280;

                    if mobile__1064 then
                        v280 = 8;
                        v279 = 0;
                    else
                        v280 = 5;
                    end;

                    local v281 = not incam((Root.CFrame * CFrame.new(rnum(i * -3 - i * 2, i * 3 + i * 2), 0, rnum(i * -1, i * 1)) + Root.CFrame.lookVector * (i * 5)).p) and 3 or v280;
                    local v282 = i;

                    for i2 = 1, rnum(v281 + v279, v281 + 1 + v279, true) do
                        local v283, v284 = ray({
                            dir = Vector3.new(0, -10, 0),
                            orig = (Root.CFrame * CFrame.new(rnum(v282 * -3 - v282 * 2, v282 * 3 + v282 * 2), 0, rnum(v282 * -1, v282 * 1)) + Root.CFrame.lookVector * (v282 * 5)).p
                        });
                        local v285;

                        if v283 then
                            v278(deb, i2, v283, v284);
                            v285 = i2;
                        else
                            v285 = i2;
                        end;
                    end;

                    task.wait();
                end;

                task.delay(8, function() -- Line: 2559
                    -- upvalues: u257 (copy)
                    for _, v in pairs(u257) do
                        v:Destroy();
                    end;
                end);

                return CONTINUE;
            end,

            TableFlip = function(u286, p287, p288, p289) -- Line: 2569, Name: TableFlip
                -- upvalues: plr (copy), ts (copy), Shared (copy), rnum (copy), cs (copy), legacy (copy), smartEmit (copy), ray (copy), CONTINUE (copy)
                local u290 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local Root = u286.Root;
                local u291 = {};

                if u290 then
                    task.delay(8, function() -- Line: 2576
                        -- upvalues: u291 (copy), ts (ref)
                        for _, v in pairs(u291) do
                            ts:Create(v, TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;

                        task.wait(1.6);

                        for _, v in pairs(u291) do
                            v:Destroy();
                        end;
                    end);
                else
                    task.delay(10, function() -- Line: 2588
                        -- upvalues: u291 (copy), Shared (ref), rnum (ref)
                        for _, v in pairs(u291) do
                            Shared.RideTween(v, TweenInfo.new(rnum(2, 8), Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                CFrame = v.CFrame - Vector3.new(0, v.Size.Y, 0)
                            });
                        end;

                        wait(8);

                        for _, v in pairs(u291) do
                            v:Destroy();
                        end;
                    end);
                end;

                task.spawn(function() -- Line: 2601
                    task.wait(0.2);
                    local v292 = tick();
                    local v293 = 4;

                    repeat
                        task.wait();
                        shared.addshake(v293);
                        v293 = v293 * 0.9725;
                    until tick() - v292 > 3.5;
                end);

                local function smokeoff(p294) -- Line: 2611
                    p294.Enabled = false;
                end;

                local function rise(p295) -- Line: 2615
                    -- upvalues: Shared (ref), rnum (ref)
                    Shared.RideTween(p295, TweenInfo.new(rnum(0.2, 0.4), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Position = p295.Position + Vector3.new(0, p295.Size.Y / 2, 0)
                    });
                end;

                local function u312(p296, p297, p298, p299, p300) -- Line: 2621
                    -- upvalues: cs (ref), u286 (copy), u290 (copy), rnum (ref), u291 (copy), legacy (ref), smartEmit (ref), smokeoff (copy), rise (copy)
                    local Part = Instance.new("Part");
                    Part.Name = "Debris2g";
                    cs:AddTag(Part, "tableflip" .. u286.Code);
                    Part.Anchored = true;
                    Part.CanCollide = not u290;
                    Part.Transparency = 0;
                    local v301 = 3 + rnum(-1, 1);
                    local v302 = 3 + rnum(-1, 1);
                    local v303 = 3 + rnum(-1, 1);
                    Part.Size = (Vector3.new(v301, v302, v303) - Vector3.new(1, 1, 1) * p297 / 20) * (p297 == 1 and 1.1 or 1);
                    table.insert(u291, Part);
                    local v304 = legacy.SmokeOne:Clone();
                    v304.Color = ColorSequence.new(p298.Color);

                    if u290 then
                        v304.Rate = 6;
                        v304.Lifetime = NumberRange.new(0.8, 1.4);
                    end;

                    v304.Parent = Part;

                    if p296 then
                        Part.Size = Part.Size * rnum(1, 2);
                        shared.resizeparticle(v304, u290 and 1.5 or 2);
                        shared.addshake(0.5);
                        local v305 = legacy.UpSmoke:Clone();
                        v305.Parent = Part;
                        v305.Color = ColorSequence.new(p298.Color);
                        v305.Speed = NumberRange.new(0, rnum(95, 200));
                        shared.resizeparticle(v305, rnum(1.2, 1.6));
                        smartEmit(v305, u290 and 10 or 22);
                    end;

                    task.delay(u290 and 0.55 or 1, smokeoff, v304);
                    local CFrame_new = CFrame.new;
                    local v306 = rnum(-3, 3) * p300;
                    local v307 = rnum(-3, 3) * p300;
                    local v308 = CFrame_new(p299 - Vector3.new(v306, p297 / 45 - 0.2, v307));
                    local CFrame_Angles = CFrame.Angles;
                    local v309 = rnum(-360, 360);
                    local math_rad_ret = math.rad(v309);
                    local v310 = rnum(-360, 360);
                    local math_rad_ret2 = math.rad(v310);
                    local v311 = rnum(-360, 360);
                    Part.CFrame = v308 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v311)));

                    if p298 == workspace.Terrain then
                        Part.Material = Enum.Material.Sand;
                        Part.Color = Color3.fromRGB(227, 206, 157);
                    else
                        Part.Material = p298.Material;
                        Part.Color = p298.Color;
                    end;

                    Part.Position = Part.Position - Vector3.new(0, Part.Size.Y / 2, 0);
                    Part.Parent = workspace.Thrown;
                    task.delay(rnum(0, 0.35) * (p296 and 3 or 1), rise, Part);

                    return Part;
                end;

                shared.addshake(7);

                for i, v in pairs({ Vector3.new(-3, -1, -4), Vector3.new(0, -1, -5), Vector3.new(3, -1, -4) }) do
                    task.spawn(function() -- Line: 2675
                        -- upvalues: u290 (copy), rnum (ref), plr (ref), Root (copy), v (copy), Shared (ref), i (copy), ts (ref), ray (ref), u312 (copy)
                        local v313 = u290 and rnum(20, 28) or rnum(30, 45);

                        if plr:GetAttribute("S_PotatoMode") == true then
                            local math_floor_ret = math.floor(v313 * 0.5);
                            v313 = math.max(1, math_floor_ret);
                        end;

                        local v314 = 0;
                        local Part = Instance.new("Part");
                        Part.Transparency = 1;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.Position = Root.Position + v;
                        Part.Parent = workspace.Thrown;
                        Shared.RideTween(Part, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            CFrame = Root.CFrame * CFrame.new(v * Vector3.new(50 * (1 + i / v313), 1, 50 * (1 + i / v313)))
                        });
                        local u315 = nil;

                        if i == 1 then
                            u315 = shared.sfx({
                                SoundId = "rbxassetid://11365235856",
                                Volume = 15,
                                RollOffMaxDistance = 2000,
                                Parent = Part
                            });
                        elseif i == 2 then
                            u315 = shared.sfx({
                                SoundId = "rbxassetid://11365247503",
                                Volume = 15,
                                PlaybackSpeed = 1.3,
                                RollOffMaxDistance = 2000,
                                Parent = Part
                            });
                        elseif i == 3 then
                            u315 = shared.sfx({
                                SoundId = "rbxassetid://11365448933",
                                Volume = 10,
                                RollOffMaxDistance = 2000,
                                Parent = Part
                            });
                        end;

                        u315:Play();
                        task.delay(1, function() -- Line: 2716
                            -- upvalues: ts (ref), u315 (ref), Part (copy)
                            ts:Create(u315, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                Volume = 0
                            }):Play();
                            task.delay(5, function() -- Line: 2720
                                -- upvalues: Part (ref)
                                Part:Destroy();
                            end);
                        end);

                        for i2 = 1, v313 do
                            local v316;

                            if math.random(1, 2) == 1 and (i2 > 10 and (not u290 or v314 < 6)) then
                                v316 = true;

                                if u290 then
                                    v314 = v314 + 1;
                                end;
                            else
                                v316 = false;
                            end;

                            local v317, v318 = ray({
                                dir = Vector3.new(0, -10, 0),
                                orig = (Root.CFrame * (not v316 and CFrame.new() or CFrame.new(rnum(-30, 30), 0, rnum(-30, 30))) * CFrame.new(v * Vector3.new(i2 * (1 + i2 / v313), 1, i2 * (1 + i2 / v313)))).p
                            });
                            local v319;

                            if v317 then
                                u312(v316, i2, v317, v318, i2 == 1 and 0 or 1);
                                task.wait(u290 and 0.045 or 0.03);
                                v319 = i2;
                            else
                                v319 = i2;
                            end;
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            TableCamera = function(p320, p321, p322, p323) -- Line: 2755, Name: TableCamera
                -- upvalues: cs (copy), ts (copy), CONTINUE (copy)
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://14841861836",
                    Volume = 0,
                    Parent = workspace.Camera
                });
                cs:AddTag(shared_sfx_ret, "UltimateMusic");
                shared_sfx_ret:Resume();
                ts:Create(shared_sfx_ret, TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Volume = 2
                }):Play();
                task.delay(5, function() -- Line: 2769
                    -- upvalues: ts (ref), shared_sfx_ret (copy)
                    ts:Create(shared_sfx_ret, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Volume = 4
                    }):Play();
                end);
                task.delay(11, function() -- Line: 2775
                    -- upvalues: ts (ref), shared_sfx_ret (copy)
                    ts:Create(shared_sfx_ret, TweenInfo.new(8, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Volume = 0
                    }):Play();
                    task.delay(8, function() -- Line: 2780
                        -- upvalues: shared_sfx_ret (ref)
                        shared_sfx_ret:Destroy();
                    end);
                end);

                return CONTINUE;
            end,

            DeathPunch = function(p324, p325, p326, p327) -- Line: 2789, Name: DeathPunch
                -- upvalues: ts (copy), cs (copy), loop (copy), plr (copy), CONTINUE (copy)
                local shared_sfx_ret = shared.sfx({
                    SoundId = "",
                    Volume = 9,
                    Parent = workspace
                });
                ts:Create(shared_sfx_ret, TweenInfo.new(6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 3
                }):Play();
                cs:AddTag(shared_sfx_ret, "UltimateMusic");
                shared_sfx_ret:Resume();
                shared.SetCore(false, 3);
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local caller = p324.caller;
                local CFrame_new_ret = CFrame.new(
                    3.15377903,
                    2.39878464,
                    -4.55020094,
                    -0.905365765,
                    -0.06841214,
                    0.419085562,
                    -0,
                    0.986936748,
                    0.161108986,
                    -0.424632668,
                    0.145862564,
                    -0.893538713
                );
                local Root = p324.Root;
                local u328 = CFrame_new_ret;
                local u329 = 1;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u330 = nil;
                local u331 = nil;

                local function dpFrameOf() -- Line: 2817
                    -- upvalues: Destruction (copy), Root (copy)
                    if not (Destruction.RidePart and Root.Parent) then
                        return nil;
                    end;

                    local _, v332 = Destruction.RidePart(Root.Position);

                    return v332;
                end;

                local u333 = nil;
                u333 = loop(function() -- Line: 2824
                    -- upvalues: plr (ref), Root (copy), caller (copy), u331 (ref), u333 (ref), workspace_CurrentCamera (copy), u328 (ref), CFrame_new_ret (copy), u329 (ref), Destruction (copy), u330 (ref)
                    local Death = plr.PlayerGui:FindFirstChild("Death");

                    if Death and Death:GetAttribute("Wow") or not (Root.Parent and (Root.Parent.Parent and caller.Parent)) then
                        u331 = true;

                        if Root.Parent and (Root.Parent.Parent and caller.Parent) then
                            u333();
                        else
                            u333();
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

                            if Death then
                                Death:Destroy();

                                return;
                            end;
                        end;

                        return;
                    end;

                    u328 = CFrame_new_ret + CFrame_new_ret.lookVector * u329;
                    u329 = u329 + 0.009;
                    u329 = math.clamp(u329, 0, 10);
                    local v334 = tick() * 3.141592653589793 / 2;
                    local v335 = math.sin(v334) * 0.08;

                    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    end;

                    local v336 = Root.CFrame * u328 * CFrame.new(v335, -v335 * 0.5, v335 / 2.5) * CFrame.Angles(math.rad(-v335 * 7), math.rad(v335 * 6), (math.rad(-v335 * 3)));
                    local v337;

                    if Destruction.RidePart and Root.Parent then
                        local v338;
                        v338, v337 = Destruction.RidePart(Root.Position);
                    else
                        v337 = nil;
                    end;

                    if v337 then
                        u330 = (u330 or v337:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v337:ToObjectSpace(v336), 0.1);
                        workspace_CurrentCamera.CFrame = v337 * u330;

                        return;
                    end;

                    u330 = nil;
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v336, 0.1);
                end, 75);
                local u339 = nil;
                u339 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2859
                    -- upvalues: u331 (ref), workspace_CurrentCamera (copy), u339 (ref), Destruction (copy), Root (copy), u330 (ref)
                    if u331 or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                        u339:Disconnect();

                        return;
                    end;

                    local v340;

                    if Destruction.RidePart and Root.Parent then
                        local v341;
                        v341, v340 = Destruction.RidePart(Root.Position);
                    else
                        v340 = nil;
                    end;

                    if v340 and u330 then
                        workspace_CurrentCamera.CFrame = v340 * u330;
                    end;
                end);
                task.delay(8.303, function() -- Line: 2876
                    shared.SetCore(true);
                end);

                return CONTINUE;
            end,

            SpeedUp = function(p342, p343, p344, p345) -- Line: 2887, Name: SpeedUp
                -- upvalues: plr (copy), CONTINUE (copy)
                if not p342[plr.Name] then
                    for _, v in pairs(p342.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://11343318134" then
                            v:AdjustSpeed(0.1);
                            local v346 = tick();
                            local u347 = v;

                            repeat
                                task.wait();
                                u347:AdjustSpeed(0.1);
                            until tick() - v346 > 0.62;

                            u347:AdjustSpeed(2);
                            task.delay(0.21500000000000002, function() -- Line: 2901
                                -- upvalues: u347 (copy)
                                u347:AdjustSpeed(0.6);
                            end);
                        end;
                    end;

                    return CONTINUE;
                end;
            end,

            Menacing = function(p348, p349, p350, p351) -- Line: 2912, Name: Menacing
                -- upvalues: rnum (copy), legacy (copy), ts (copy), CONTINUE (copy)
                local u352 = {};

                for i = 1, p348.Time do
                    local v353 = rnum(0.9, 1.1);
                    local u354 = legacy.Menacing:Clone();
                    u354.Enabled = true;
                    u354.Size = UDim2.new(v353, 0, v353, 0);
                    local v355 = rnum(-4, 4);
                    local v356 = rnum(0, 4);
                    u354.StudsOffsetWorldSpace = Vector3.new(v355, v356, rnum(-4, 4));
                    u354.Parent = p350.HumanoidRootPart;
                    table.insert(u352, u354);
                    task.delay(i, function() -- Line: 2924
                        -- upvalues: u354 (copy), u352 (copy), ts (ref)
                        if u354.Parent then
                            table.remove(u352, table.find(u352, u354));
                            ts:Create(u354, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                                StudsOffsetWorldSpace = u354.StudsOffsetWorldSpace - Vector3.new(0, 10, 0)
                            }):Play();
                            ts:Create(u354.ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                ImageTransparency = 1
                            }):Play();
                            game.Debris:AddItem(u354, 1);
                        end;
                    end);
                    local _ = i;
                end;

                local v357 = {};

                while wait() do
                    for _, v in pairs(u352) do
                        if not v357[v] then
                            v357[v] = v.StudsOffsetWorldSpace;
                        end;

                        local v358 = v357[v];
                        local v359 = rnum(-0.04, 0.04);
                        local v360 = rnum(-0.04, 0.04);
                        v.StudsOffsetWorldSpace = v358 + Vector3.new(v359, v360, rnum(-0.04, 0.04));
                    end;

                    if not (p348.Folder and p348.Folder.Parent) then
                        for _, v in pairs(u352) do
                            local v361 = rnum(2, 3);
                            ts:Create(v, TweenInfo.new(v361, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                                StudsOffsetWorldSpace = v357[v] - Vector3.new(0, 10, 0)
                            }):Play();
                            ts:Create(v.ImageLabel, TweenInfo.new(v361, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                ImageTransparency = 1
                            }):Play();
                        end;

                        task.delay(3, function() -- Line: 2956
                            -- upvalues: u352 (copy)
                            for _, v in pairs(u352) do
                                v:Destroy();
                            end;
                        end);
                        break;
                    end;
                end;

                return CONTINUE;
            end,

            DeathCounter = function(u362, p363, p364, p365) -- Line: 2968, Name: DeathCounter
                -- upvalues: plr (copy), CONTINUE (copy), ts (copy), Shared (copy), rnum (copy), ray (copy), getavailablepart (copy), legacy (copy)
                local DeathCounter = game.ReplicatedStorage.Resources.DeathCounter;
                local u366 = {
                    Main = "rbxassetid://102520150276189",
                    Punch = "rbxassetid://120589894223204",
                    Fakeout = "rbxassetid://83701161711352"
                };

                if u362.Preload then
                    if not DeathCounter:GetAttribute("Loaded") then
                        DeathCounter:SetAttribute("Loaded", true);
                        local ContentProvider = game:GetService("ContentProvider");
                        task.spawn(pcall, ContentProvider.PreloadAsync, ContentProvider, { DeathCounter });

                        for _, v in pairs(u366) do
                            local Sound = Instance.new("Sound");
                            Sound.Name = "DeathCounterSfxPark";
                            Sound.SoundId = v;
                            Sound.Volume = 0;
                            Sound.Parent = workspace.Terrain;
                        end;
                    end;

                    local v367 = u362.User and u362.User.PrimaryPart;

                    if v367 and (u362.User ~= plr.Character and (v367.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 150) then
                        return CONTINUE;
                    end;

                    local v368 = DeathCounter.WarmCut:Clone();
                    v368.CFrame = workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -5);
                    v368.Parent = workspace.Thrown;

                    for _, child in ipairs(v368:GetChildren()) do
                        child:Emit(1);
                    end;

                    task.delay(8, v368.Destroy, v368);

                    if u362.User then
                        task.spawn(require(game.ReplicatedStorage.Resources.APIUtils).getLimbColors, u362.User);
                    end;

                    return CONTINUE;
                end;

                local User = u362.User;
                local Hit = u362.Hit;
                local Bind = u362.Bind;
                local u369;

                if User then
                    u369 = User:FindFirstChildOfClass("Humanoid");
                else
                    u369 = User;
                end;

                local u370;

                if Hit then
                    u370 = Hit:FindFirstChildOfClass("Humanoid");
                else
                    u370 = Hit;
                end;

                if not (Bind and (u369 and u370)) then
                    return CONTINUE;
                end;

                local Anims = DeathCounter.Anims;
                local RunService = game:GetService("RunService");

                local function clock() -- Line: 3014
                    -- upvalues: u362 (copy)
                    return workspace:GetServerTimeNow() - u362.Start;
                end;

                local Attribute = DeathCounter:GetAttribute("TitleTime");
                local u371 = 1.1166666666666667 / Attribute;

                local function scene() -- Line: 3020
                    -- upvalues: u362 (copy), Attribute (copy), u371 (copy)
                    local v372 = workspace:GetServerTimeNow() - u362.Start;

                    if v372 < 3.816666666666667 then
                        return v372;
                    end;

                    if v372 < 3.816666666666667 + Attribute then
                        return 3.816666666666667 + (v372 - 3.816666666666667) * u371;
                    end;

                    return v372 - Attribute + 4.933333333333334 - 3.816666666666667;
                end;

                local function live() -- Line: 3029
                    -- upvalues: Bind (copy), User (copy), Hit (copy), u362 (copy)
                    local v373 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                    return v373;
                end;

                local u374 = nil;
                u374 = RunService.RenderStepped:Connect(function() -- Line: 3033
                    -- upvalues: Bind (copy), User (copy), Hit (copy), u362 (copy), u374 (ref)
                    local v375 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                    if not v375 then
                        return u374:Disconnect();
                    end;

                    local v376 = Bind:GetAttribute("Result") == "Spare";

                    for i, v in pairs({
                        [User] = u362.Base * CFrame.new(0, 0, 4.4961853),
                        [Hit] = v376 and u362.Base * CFrame.Angles(0, 3.141592653589793, 0) or u362.Base
                    }) do
                        local HumanoidRootPart = i:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart and (HumanoidRootPart.Anchored and (i:FindFirstChild("RootAnchor") and ((HumanoidRootPart.Position - v.Position).Magnitude > 0.05 or HumanoidRootPart.CFrame.LookVector:Dot(v.LookVector) < 0.999))) then
                            HumanoidRootPart.CFrame = v;
                        end;
                    end;
                end);
                local u377 = plr.Character == User and true or plr.Character == Hit;

                local function _(p378, p379, p380) -- Line: 3049
                    -- upvalues: u377 (copy), u362 (copy)
                    local shared_sfx = shared.sfx;
                    local v381 = {
                        SoundId = p378,
                        Parent = u377 and workspace or nil
                    };
                    local v382;

                    if u377 then
                        v382 = nil;
                    else
                        v382 = u362.Base or nil;
                    end;

                    v381.CFrame = v382;
                    v381.Volume = p379;
                    v381.RollOffMaxDistance = p380;

                    return shared_sfx(v381);
                end;

                local function hush(u383, p384) -- Line: 3058
                    -- upvalues: ts (ref)
                    local Parent = u383.Parent;

                    if not Parent then
                        return;
                    end;

                    ts:Create(u383, TweenInfo.new(p384, Enum.EasingStyle.Linear), {
                        Volume = 0
                    }):Play();
                    task.delay(p384, function() -- Line: 3064
                        -- upvalues: u383 (copy), Parent (copy)
                        u383:Destroy();

                        if Parent:IsA("Attachment") then
                            Parent:Destroy();
                        end;
                    end);
                end;

                local shared_sfx = shared.sfx;
                local v385 = {
                    RollOffMaxDistance = 300,
                    SoundId = u366.Main,
                    Parent = u377 and workspace or nil
                };
                local v386;

                if u377 then
                    v386 = nil;
                else
                    v386 = u362.Base or nil;
                end;

                v385.CFrame = v386;
                v385.Volume = u377 and 1.5 or 2.5;
                local u387 = shared_sfx(v385);

                if workspace:GetServerTimeNow() - u362.Start > 0.35 then
                    u387.TimePosition = workspace:GetServerTimeNow() - u362.Start;
                end;

                u387:Play();
                local u388 = {};
                Bind:GetAttributeChangedSignal("Result"):Connect(function() -- Line: 3077
                    -- upvalues: Bind (copy), u388 (copy), u362 (copy), Attribute (copy), hush (copy), u387 (copy), u366 (copy), u377 (copy)
                    if Bind:GetAttribute("Result") == "Spare" and not u388.Spare then
                        u388.Spare = true;

                        if workspace:GetServerTimeNow() - u362.Start < 7.933333333333334 + Attribute - 1.1166666666666667 - 0.15 then
                            hush(u387, 0.25);
                        end;

                        local shared_sfx2 = shared.sfx;
                        local v389 = {
                            RollOffMaxDistance = 300,
                            SoundId = u366.Fakeout,
                            Parent = u377 and workspace or nil
                        };
                        local v390;

                        if u377 then
                            v390 = nil;
                        else
                            v390 = u362.Base or nil;
                        end;

                        v389.CFrame = v390;
                        v389.Volume = u377 and 2 or 3;
                        shared_sfx2(v389):Play();
                    end;
                end);
                Bind:GetAttributeChangedSignal("Punch"):Connect(function() -- Line: 3086
                    -- upvalues: u388 (copy), u366 (copy), u377 (copy), u362 (copy)
                    if not u388.Punch then
                        u388.Punch = true;
                        local shared_sfx2 = shared.sfx;
                        local v391 = {
                            RollOffMaxDistance = 1500,
                            SoundId = u366.Punch,
                            Parent = u377 and workspace or nil
                        };
                        local v392;

                        if u377 then
                            v392 = nil;
                        else
                            v392 = u362.Base or nil;
                        end;

                        v391.CFrame = v392;
                        v391.Volume = u377 and 2 or 3;
                        shared_sfx2(v391):Play();
                    end;
                end);
                task.spawn(function() -- Line: 3092
                    -- upvalues: Bind (copy), User (copy), Hit (copy), u362 (copy), hush (copy), u387 (copy), u369 (copy), u370 (copy), Anims (copy)
                    while true do
                        task.wait(0.2);
                        local v393 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                        if not v393 then
                            if not Bind:GetAttribute("Result") then
                                hush(u387, 0.3);
                            end;

                            task.wait(0.5);

                            for _, v in ipairs({ u369, u370 }) do
                                local v394 = v.Parent and not v.Parent:FindFirstChild("RootAnchor") and v:FindFirstChildOfClass("Animator");

                                for _, v2 in ipairs(v394 and v394:GetPlayingAnimationTracks() or {}) do
                                    local v395 = v2;

                                    for _, child in ipairs(Anims:GetChildren()) do
                                        if v395.Animation and v395.Animation.AnimationId == child.AnimationId then
                                            v395:Stop(0.2);
                                        end;
                                    end;
                                end;
                            end;

                            return;
                        end;
                    end;
                end);

                local function decode(p396) -- Line: 3112
                    local Vector3_new_ret = Vector3.new(p396[4], p396[5], p396[6]);
                    local CFrame_new_ret = CFrame.new(p396[1], p396[2], p396[3]);

                    if Vector3_new_ret.Magnitude > 0.0001 then
                        CFrame_new_ret = CFrame_new_ret * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret;
                    end;

                    return CFrame_new_ret;
                end;

                local u397 = {};

                local function frame(p398, p399) -- Line: 3118
                    -- upvalues: u397 (copy), u369 (copy), u362 (copy), Attribute (copy), u371 (copy)
                    local v400 = u397[p398];

                    if not v400 then
                        for _, v in ipairs(u369:GetPlayingAnimationTracks()) do
                            if v.Animation and v.Animation.AnimationId == p398.AnimationId then
                                u397[p398] = v;
                                v400 = v;
                                break;
                            end;
                        end;
                    end;

                    if v400 and (v400.IsPlaying and v400.Length > 0) then
                        return v400.TimePosition * 60;
                    end;

                    local v401 = p399 and workspace:GetServerTimeNow() - u362.Start - p399;

                    if not v401 then
                        v401 = workspace:GetServerTimeNow() - u362.Start;

                        if v401 >= 3.816666666666667 then
                            if v401 < 3.816666666666667 + Attribute then
                                v401 = 3.816666666666667 + (v401 - 3.816666666666667) * u371;
                            else
                                v401 = v401 - Attribute + 4.933333333333334 - 3.816666666666667;
                            end;
                        end;
                    end;

                    return v401 * 60;
                end;

                local VoidEmitter = game.ReplicatedStorage.Resources.Zombie.CutThroughFX.VoidEmitter;

                local function warmSpare() -- Line: 3135
                    -- upvalues: Bind (copy), DeathCounter (copy), VoidEmitter (copy)
                    if Bind:GetAttribute("Spare") and not DeathCounter:GetAttribute("SpareLoaded") then
                        DeathCounter:SetAttribute("SpareLoaded", true);
                        task.spawn(pcall, function() -- Line: 3138
                            -- upvalues: VoidEmitter (ref), DeathCounter (ref)
                            require(VoidEmitter).preload(DeathCounter.Spare);
                        end);
                    end;
                end;

                Bind:GetAttributeChangedSignal("Spare"):Connect(warmSpare);
                warmSpare();
                local u402 = { { 6, "Punch" }, { 9, "Burst" }, { 61, "Wind" }, { 69, "Gust" }, { 69, "Smoke" }, { 74, "Shake" }, { 108, "Rip" } };
                local u403 = nil;

                local function openSpare(p404) -- Line: 3148
                    -- upvalues: DeathCounter (copy), u403 (ref), u362 (copy)
                    local v405 = DeathCounter.Spare:Clone();
                    task.delay(10, v405.Destroy, v405);
                    u403 = {
                        Cue = 1,
                        Fx = v405,
                        Origin = u362.Base * CFrame.new(0, 0, 4.4961853),
                        Flash = v405.Flash,
                        Blur = v405.Blur
                    };
                    v405:PivotTo(u403.Origin);

                    if u362.Air then
                        v405.Burst:Destroy();
                        v405.Smoke.ground:Destroy();
                    end;

                    if p404 then
                        u403.Flash.Parent = workspace.CurrentCamera;
                        u403.Blur.Parent = workspace.CurrentCamera;
                    end;

                    v405.Parent = workspace.Thrown;
                end;

                local function closeSpare() -- Line: 3169
                    -- upvalues: u403 (ref)
                    if u403 then
                        for _, child in ipairs(u403.Fx.Mesh:GetChildren()) do
                            child.Transparency = 1;
                        end;

                        u403.Flash:Destroy();
                        u403.Blur:Destroy();
                        u403 = nil;
                    end;
                end;

                local function gust(p406) -- Line: 3179
                    -- upvalues: ts (ref)
                    local TweenInfo_new_ret = TweenInfo.new(1.65, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0.35);
                    local u407 = {};

                    for _, child in ipairs(p406.Gust:GetChildren()) do
                        for _, child2 in ipairs(child:GetChildren()) do
                            if child2:IsA("Attachment") and child2:FindFirstChildOfClass("Beam") then
                                table.insert(u407, child2.WorldPosition);
                                ts:Create(child2, TweenInfo_new_ret, {
                                    Position = child2.Position - Vector3.new(0, 5, 0)
                                }):Play();
                            end;
                        end;
                    end;

                    local v409 = workspace.DescendantAdded:Connect(function(p408) -- Line: 3190
                        -- upvalues: u407 (copy), ts (ref), TweenInfo_new_ret (copy)
                        if p408:IsA("Beam") and p408.Attachment0 then
                            for _, v in ipairs(u407) do
                                if (p408.Attachment0.WorldPosition - v).Magnitude < 0.05 then
                                    ts:Create(p408, TweenInfo_new_ret, {
                                        Width0 = 0
                                    }):Play();

                                    return;
                                end;
                            end;
                        end;
                    end);
                    task.delay(0.3, v409.Disconnect, v409);
                end;

                local function hurl(p410) -- Line: 3202
                    -- upvalues: u403 (ref), DeathCounter (copy), plr (ref), Shared (ref), rnum (ref), ray (ref), getavailablepart (ref), Bind (copy), User (copy), Hit (copy), u362 (copy)
                    local Origin = u403.Origin;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v411 = require(DeathCounter.Frames).Spare[75];
                    local Vector3_new_ret = Vector3.new(v411[4], v411[5], v411[6]);
                    local CFrame_new_ret = CFrame.new(v411[1], v411[2], v411[3]);

                    if Vector3_new_ret.Magnitude > 0.0001 then
                        CFrame_new_ret = CFrame_new_ret * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret;
                    end;

                    local u412 = Origin * CFrame_new_ret;
                    local u413 = p410 and math.clamp(workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y, 1.3, 4.2) or 1.8;
                    local v414 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                    local u415 = Shared.takeLooseRocks(v414 and 39 or (Shared.mobile__1064 and 65 or 130), Origin.Position, 4, p410);
                    local u416 = 1;
                    local u417 = 1;

                    local function drift(p418, p419) -- Line: 3210
                        -- upvalues: rnum (ref), u416 (ref)
                        return rnum(p418, p419) * (u416 * 0.8 + 0.6);
                    end;

                    local function toss(p420, p421, p422, p423, p424) -- Line: 3213
                        -- upvalues: u416 (ref), ray (ref), Origin (copy), getavailablepart (ref), rnum (ref), u417 (ref), Shared (ref)
                        local v425 = p421 * (u416 * 0.4 + 1);
                        local v426, v427 = ray({
                            dir = Vector3.new(0, -25, 0),
                            orig = Vector3.new(p420.X, Origin.Y + 2, p420.Z)
                        });

                        if not v426 then
                            return;
                        end;

                        if p423 then
                            p422 = p422 + Vector3.new(0, (p423 - v427.Y) / p424 + workspace.Gravity * p424 / 2, 0);
                        end;

                        if v426 == workspace.Terrain then
                            v426 = false;
                        end;

                        local u428 = getavailablepart() or Instance.new("Part");
                        u428.Anchored = false;
                        u428.CanCollide = false;
                        u428.CanTouch = false;
                        u428.CanQuery = false;
                        u428.Transparency = 0;
                        u428.Color = v426 and v426.Color or Color3.fromRGB(227, 206, 157);
                        u428.Material = v426 and v426.Material or Enum.Material.Sand;
                        local v429 = rnum(0.6, 1);
                        local v430 = rnum(0.6, 1);
                        u428.Size = Vector3.new(v429, v430, rnum(0.6, 1)) * v425;
                        u428.CFrame = CFrame.new(p420.X, v427.Y - v425 / 2, p420.Z) * CFrame.Angles(rnum(-3, 3), rnum(-3, 3), rnum(-3, 3));
                        u428.Parent = workspace.Thrown;
                        u428.AssemblyLinearVelocity = p422;
                        local v431 = rnum(-1, 1);
                        local v432 = rnum(-1, 1);
                        u428.AssemblyAngularVelocity = Vector3.new(v431, v432, rnum(-1, 1)) * (u417 * 22 + 8);
                        task.delay(2.6, function() -- Line: 3239
                            -- upvalues: u428 (copy), Shared (ref)
                            if u428.Parent then
                                u428.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                u428.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                u428.Anchored = true;
                                u428.CanTouch = true;
                                u428.CanQuery = true;
                                u428.CFrame = CFrame.new(100000000, 100000000, 100000000);
                                Shared.returnToCache(u428);
                            end;
                        end);
                    end;

                    local function swarm(p433, p434, p435, p436) -- Line: 3251
                        -- upvalues: rnum (ref), u417 (ref), u412 (copy), u413 (copy), Origin (copy), toss (copy)
                        local v437 = rnum(0.16, 0.42) * (1 - u417 * 0.75);
                        local v438 = p434 * 0.21;
                        local Position = (u412 * CFrame.new(((p433 * 0.618 + 0.5) % 1 * 2 - 1) * v438 * u413, rnum(-0.6, 0.9) * v438, -p434)).Position;
                        local v439 = Origin.LookVector * p436 + Origin.RightVector * rnum(-10, 10);
                        toss(Position - v439 * v437, p435, v439, Position.Y, v437);
                    end;

                    local function chunk(p440, p441) -- Line: 3259
                        -- upvalues: rnum (ref), Origin (copy), toss (copy), u416 (ref), u417 (ref)
                        local v442 = p440 % 3 - 1;
                        local v443 = rnum(v442 == 0 and 22 or 14, 50 + 130 * p441);
                        local v444 = v442 == 0 and rnum(-0.15, 0.15) * v443 or v442 * (6 + v443 * rnum(0.25, 0.5));
                        local Position = (Origin * CFrame.new(v444, 0, -v443)).Position;
                        local v445 = rnum(4, 7) + v443 / 20;
                        local v446 = Origin.LookVector * (rnum(25, 85) * (u416 * 0.8 + 0.6) + u417 * rnum(680, 960)) + Origin.RightVector * (v442 * rnum(8, 40) + rnum(-6, 6));
                        local v447 = rnum(70, 120) + u416 * rnum(40, 80);
                        toss(Position, v445, v446 + Vector3.new(0, v447, 0));
                    end;

                    task.spawn(function() -- Line: 3266
                        -- upvalues: u415 (copy), Bind (ref), User (ref), Hit (ref), u362 (ref), u416 (ref), u417 (ref), chunk (copy), swarm (copy), rnum (ref)
                        local os_clock_ret = os.clock();
                        local v448 = 0;

                        while v448 < u415 do
                            local v449 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                            if not v449 then
                                break;
                            end;

                            local v450 = (os.clock() - os_clock_ret) / 1.2;
                            local math_min_ret = math.min(v450, 1);
                            u416 = (1 - math_min_ret * 0.83) ^ 3;
                            u417 = math.clamp((0.4 - math_min_ret * 1.2) / 0.28, 0, 1) ^ 2;

                            for i = v448 + 1, math.ceil(u415 * (1 - (1 - math_min_ret) ^ 1.8 * 0.85)) do
                                v448 = v448 + 1;
                                local v451 = v448 % 6;
                                local v452;

                                if v451 < 2 then
                                    chunk(v448 // 6 * 2 + v451, math_min_ret);
                                    v452 = i;
                                elseif v451 < 3 then
                                    swarm(v448 // 6, rnum(4, 7), rnum(0.4, 0.8), rnum(40, 95) * (u416 * 0.8 + 0.6) + u417 * rnum(450, 640));
                                    v452 = i;
                                else
                                    local v453 = 15 + 58 * rnum(0, 1) ^ 1.5;
                                    swarm(v448, v453, v453 * rnum(0.07, 0.15), rnum(55, 135) * (u416 * 0.8 + 0.6) + u417 * rnum(860, 1200));
                                    v452 = i;
                                end;
                            end;

                            task.wait();
                        end;
                    end);
                    task.spawn(Shared.repfire, {
                        Effect = "Debris Line",
                        Times = 8,
                        Spread = 3,
                        Serious = true,
                        SuperSerious = true,
                        CFrame = Origin,
                        Seed = math.floor(u362.Start * 1000) % 2000000000
                    });
                end;

                local function quake() -- Line: 3297
                    -- upvalues: plr (ref), u362 (copy), Hit (copy), User (copy)
                    local Character = plr.Character;
                    local v454;

                    if Character then
                        v454 = Character.PrimaryPart;
                    else
                        v454 = Character;
                    end;

                    if v454 then
                        v454 = (v454.Position - u362.Base.Position).Magnitude;
                    end;

                    if v454 and v454 <= 60 then
                        shared.addshake(Character == Hit and 16 or (Character == User and 10 or 10 * (1 - v454 / 60)));
                    end;
                end;

                local function playSpare(p455, p456) -- Line: 3305
                    -- upvalues: u403 (ref), openSpare (copy), u402 (copy), plr (ref), u362 (copy), Hit (copy), User (copy), gust (copy), hurl (copy), VoidEmitter (copy), DeathCounter (copy)
                    if not u403 then
                        openSpare(p456);
                    end;

                    local Fx = u403.Fx;

                    if not Fx.Parent then
                        return;
                    end;

                    while u402[u403.Cue] and u402[u403.Cue][1] <= p455 do
                        local u457 = u402[u403.Cue][2];
                        local v458 = u403;
                        v458.Cue = v458.Cue + 1;

                        if u457 == "Shake" then
                            local Character = plr.Character;
                            local v459;

                            if Character then
                                v459 = Character.PrimaryPart;
                            else
                                v459 = Character;
                            end;

                            if v459 then
                                v459 = (v459.Position - u362.Base.Position).Magnitude;
                            end;

                            if v459 and v459 <= 60 then
                                shared.addshake(Character == Hit and 16 or (Character == User and 10 or 10 * (1 - v459 / 60)));
                            end;
                        elseif Fx:FindFirstChild(u457) then
                            if u457 == "Gust" then
                                gust(Fx);

                                if not u362.Air then
                                    hurl(p456);
                                end;
                            end;

                            local success, result = pcall(function() -- Line: 3325
                                -- upvalues: VoidEmitter (ref), Fx (copy), u457 (copy)
                                require(VoidEmitter).emit(Fx[u457]);
                            end);

                            if not success then
                                warn("Death Counter effect failed:", result);
                            end;
                        end;
                    end;

                    for i, v in pairs(require(DeathCounter.Frames).SpareMesh) do
                        local v460 = Fx.Mesh[i];
                        local v461 = v[math.floor(p455) - 68];

                        if type(v461) == "table" then
                            local Origin = u403.Origin;
                            local Vector3_new_ret = Vector3.new(v461[4], v461[5], v461[6]);
                            local CFrame_new_ret = CFrame.new(v461[1], v461[2], v461[3]);

                            if Vector3_new_ret.Magnitude > 0.0001 then
                                CFrame_new_ret = CFrame_new_ret * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret;
                            end;

                            v460.CFrame = Origin * CFrame_new_ret;
                            v460.Size = Vector3.new(v461[7], v461[8], v461[9]);
                            v460.Transparency = v461[10];
                        else
                            v460.Transparency = 1;
                        end;
                    end;

                    u403.Flash.Brightness = p455 < 74 and 0 or (p455 < 76 and 0.35 * (p455 - 74) or math.max(0.7 * (100 - p455) / 24, 0));
                    local v462;

                    if p455 >= 75 then
                        v462 = p455 < 131;
                    else
                        v462 = false;
                    end;

                    u403.Blur.Enabled = v462;
                    u403.Blur.Size = math.clamp((131 - p455) / 56, 0, 1) * 24;
                end;

                local function watchSpare() -- Line: 3347
                    -- upvalues: plr (ref), u362 (copy), RunService (copy), frame (copy), Anims (copy), Bind (copy), User (copy), Hit (copy), closeSpare (copy), playSpare (copy)
                    if plr:GetAttribute("S_PotatoMode") or (workspace.CurrentCamera.CFrame.Position - u362.Base.Position).Magnitude > 600 then
                        return;
                    end;

                    local u463 = workspace:GetServerTimeNow() - u362.Start;
                    local u464 = nil;
                    u464 = RunService.RenderStepped:Connect(function() -- Line: 3352
                        -- upvalues: frame (ref), Anims (ref), u463 (copy), Bind (ref), User (ref), Hit (ref), u362 (ref), u464 (ref), closeSpare (ref), playSpare (ref)
                        local v465 = frame(Anims.SpareUser, u463);
                        local v466 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                        if not v466 or v465 >= 145 then
                            u464:Disconnect();

                            return closeSpare();
                        end;

                        playSpare(v465, false);
                    end);
                end;

                local Character = plr.Character;

                if Character ~= User and Character ~= Hit then
                    local u467 = {};

                    for i, v in pairs({
                        [u369] = Anims.OutUser,
                        [u370] = Anims.OutVictim
                    }) do
                        local v468 = i:FindFirstChildOfClass("Animator");

                        if v468 then
                            local v469 = v468:LoadAnimation(v);
                            v469:Play(0, 1000);
                            u467[i] = v469;
                        end;
                    end;

                    local u470 = nil;
                    u470 = RunService.Heartbeat:Connect(function() -- Line: 3373
                        -- upvalues: u362 (copy), Attribute (copy), u371 (copy), Bind (copy), User (copy), Hit (copy), u467 (copy), u370 (copy), u470 (ref), watchSpare (copy)
                        local v471 = workspace:GetServerTimeNow() - u362.Start;

                        if v471 >= 3.816666666666667 then
                            if v471 < 3.816666666666667 + Attribute then
                                v471 = 3.816666666666667 + (v471 - 3.816666666666667) * u371;
                            else
                                v471 = v471 - Attribute + 4.933333333333334 - 3.816666666666667;
                            end;
                        end;

                        local v472 = v471 > 3.816666666666667 and v471 < 4.933333333333334 and (u371 or 1) or 1;
                        local v473 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;
                        local v474 = not v473 or (Bind:GetAttribute("Result") == "Spare" and true or v471 > 9.2);

                        for i, v in pairs(u467) do
                            if v474 or i == u370 and v471 > 8.066666666666666 then
                                v:Stop(v474 and v471 > 8.5 and 0.2 or 0);
                                v:Destroy();
                                u467[i] = nil;
                            else
                                if math.abs(v.Speed - v472) > 0.01 then
                                    v:AdjustSpeed(v472);
                                end;

                                if v.Length > 0 and math.abs(v.TimePosition - v471) > 0.1 then
                                    v.TimePosition = v471;
                                end;
                            end;
                        end;

                        if v474 then
                            u470:Disconnect();
                            local v475 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                            if v475 and Bind:GetAttribute("Result") == "Spare" then
                                watchSpare();
                            end;
                        end;
                    end);

                    return CONTINUE;
                end;

                local v476 = {};

                for _, child in ipairs(Anims:GetChildren()) do
                    v476[child.AnimationId] = true;
                end;

                if Character == User then
                    u370 = u369 or u370;
                end;

                for _, v in ipairs(u370:GetPlayingAnimationTracks()) do
                    if v.Priority.Value >= 2 and (v.Priority ~= Enum.AnimationPriority.Core and not (v.Animation and v476[v.Animation.AnimationId])) then
                        v:Stop(0);
                    end;
                end;

                local Frames = require(DeathCounter.Frames);
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local CFrame_new_ret = CFrame.new(3000, 0, 20350);
                local u477 = u362.Base * CFrame.new(0, 0, 4.4961853);

                local function sample(p478, p479) -- Line: 3416
                    local math_clamp_ret = math.clamp(p479, 0, #p478 - 1);
                    local math_floor_ret = math.floor(math_clamp_ret);
                    local v480 = p478[math_floor_ret + 1];
                    local Vector3_new_ret = Vector3.new(v480[4], v480[5], v480[6]);
                    local CFrame_new_ret2 = CFrame.new(v480[1], v480[2], v480[3]);

                    if Vector3_new_ret.Magnitude > 0.0001 then
                        CFrame_new_ret2 = CFrame_new_ret2 * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret2;
                    end;

                    local v481 = p478[math_floor_ret + 2];

                    if v481 then
                        local v482 = p478[math_floor_ret + 2];
                        local Vector3_new_ret2 = Vector3.new(v482[4], v482[5], v482[6]);
                        v481 = CFrame.new(v482[1], v482[2], v482[3]);

                        if Vector3_new_ret2.Magnitude > 0.0001 then
                            v481 = v481 * CFrame.fromAxisAngle(Vector3_new_ret2.Unit, Vector3_new_ret2.Magnitude) or v481;
                        end;
                    end;

                    if v481 and ((CFrame_new_ret2.Position - v481.Position).Magnitude < 1 and CFrame_new_ret2.LookVector:Dot(v481.LookVector) > 0.98) then
                        return CFrame_new_ret2:Lerp(v481, math_clamp_ret - math_floor_ret);
                    end;

                    return CFrame_new_ret2;
                end;

                local function value(p483, p484) -- Line: 3426
                    local math_floor_ret = math.floor(p484);

                    return p483[math.clamp(math_floor_ret, 0, #p483 - 1) + 1];
                end;

                local function strip(p485) -- Line: 3431
                    for _, descendant in ipairs(p485:GetDescendants()) do
                        local v486 = descendant;

                        for _, v in ipairs(descendant:GetTags()) do
                            v486:RemoveTag(v);
                        end;
                    end;

                    for _, v in ipairs(p485:GetTags()) do
                        p485:RemoveTag(v);
                    end;

                    for _, descendant in ipairs(p485:GetDescendants()) do
                        if descendant:IsA("BaseScript") or (descendant:IsA("ForceField") or (descendant:IsA("Highlight") or (descendant:IsA("BillboardGui") or (descendant:IsA("Sound") or descendant:IsA("BodyMover"))))) then
                            descendant:Destroy();
                        end;
                    end;
                end;

                local function copy(p487) -- Line: 3446
                    -- upvalues: strip (copy)
                    p487.Archivable = true;
                    local v488 = p487:Clone();
                    strip(v488);
                    local v489 = v488:FindFirstChildOfClass("Humanoid");
                    v489.BreakJointsOnDeath = false;
                    v489.RequiresNeck = false;
                    v489.EvaluateStateMachine = false;
                    v489.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    v489.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;

                    return v488;
                end;

                local u490 = nil;

                local function wear(p491, p492) -- Line: 3460
                    -- upvalues: u490 (ref)
                    local v493 = {};

                    for _, child in ipairs(p491:GetChildren()) do
                        local v494 = p492:FindFirstChild(child.Name);

                        if v494 then
                            for _, child2 in ipairs(child:GetChildren()) do
                                table.insert(u490.Own, child2);
                                table.insert(v493, child2);
                                child2.Parent = v494;
                            end;
                        end;
                    end;

                    return v493;
                end;

                local function fire(p495) -- Line: 3474
                    for _, v in ipairs(p495) do
                        shared.vfx.emit(v);
                    end;
                end;

                local function openCut() -- Line: 3479
                    -- upvalues: DeathCounter (copy), u490 (ref), u362 (copy), User (copy), workspace_CurrentCamera (copy), plr (ref), wear (copy), Hit (copy)
                    local v496 = DeathCounter.Cut:Clone();
                    u490 = {
                        Age = 0,
                        Fx = v496,
                        Own = {
                            v496,
                            v496.Focus,
                            v496.Blur,
                            v496.Vignette
                        },
                        Eyes = {},
                        Glow = {}
                    };
                    v496:PivotTo(u362.Base);
                    local Children = v496.Smear:GetChildren();

                    local function paint(p497) -- Line: 3490
                        -- upvalues: Children (copy)
                        for _, v in ipairs(Children) do
                            v.Color = p497[v.Name];
                        end;
                    end;

                    local v498 = {
                        Head = User.Head.Color,
                        Body = User.Torso.Color,
                        Leg = User["Left Leg"].Color
                    };

                    for _, v in ipairs(Children) do
                        v.Color = v498[v.Name];
                    end;

                    task.spawn(function() -- Line: 3500
                        -- upvalues: User (ref), Children (copy)
                        local LimbColors = require(game.ReplicatedStorage.Resources.APIUtils).getLimbColors(User);

                        for _, v in ipairs(Children) do
                            v.Color = LimbColors[v.Name];
                        end;
                    end);
                    v496.Focus.Parent = workspace_CurrentCamera;
                    v496.Blur.Parent = workspace_CurrentCamera;
                    v496.Vignette.Parent = plr.PlayerGui;
                    v496.Parent = workspace.Thrown;
                    u490.Shade = wear(v496.Shade, User);
                    u490.Close = wear(v496.Close, User);
                    u490.CloseVictim = wear(v496.CloseVictim, Hit);
                end;

                local function closeCut() -- Line: 3511
                    -- upvalues: u490 (ref)
                    if not u490 then
                        return;
                    end;

                    for _, v in ipairs(u490.Own) do
                        v:Destroy();
                    end;

                    for _, v in ipairs(u490.Eyes) do
                        v.LocalTransparencyModifier = 0;
                    end;

                    for _, v in ipairs(u490.Glow) do
                        v.Enabled = true;
                    end;

                    u490 = nil;
                end;

                local function playCut(p499) -- Line: 3527
                    -- upvalues: u490 (ref), Frames (copy), u362 (copy), User (copy), fire (copy)
                    local Fx = u490.Fx;

                    for i, v in pairs(Frames.Smear) do
                        local v500 = Fx.Smear[i];
                        local v501 = v[math.floor(p499) + 1];
                        v500.Transparency = v501 and 0 or 1;

                        if v501 then
                            local Base = u362.Base;
                            local Vector3_new_ret = Vector3.new(v501[4], v501[5], v501[6]);
                            local CFrame_new_ret2 = CFrame.new(v501[1], v501[2], v501[3]);

                            if Vector3_new_ret.Magnitude > 0.0001 then
                                CFrame_new_ret2 = CFrame_new_ret2 * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret2;
                            end;

                            v500.CFrame = Base * CFrame_new_ret2;
                            v500.Size = Vector3.new(v500.Size.X, v501[7], v500.Size.Z);
                        end;
                    end;

                    local v502 = 1 - math.clamp((p499 - 132) / 97, 0, 1);
                    local v503 = u490.Own[2];
                    local v504 = u490.Own[3];
                    v503.FarIntensity = v502;
                    v503.NearIntensity = v502 * 0.237;
                    v503.FocusDistance = v502 * 16.94;
                    v504.Size = p499 < 16 and 0 or (p499 < 50 and 15 * (50 - p499) / 34 or (p499 < 157 and 0 or (p499 < 170 and 12 * (p499 - 157) / 13 or math.max(12 * (200 - p499) / 30, 0))));

                    for _, child in ipairs(User:GetChildren()) do
                        if child:IsA("Highlight") and child.Enabled then
                            child.Enabled = false;
                            table.insert(u490.Glow, child);
                        end;
                    end;

                    if #u490.Eyes < 2 then
                        for _, child in ipairs(workspace.Thrown:GetChildren()) do
                            local v505;

                            if child.Name == "Eye" then
                                v505 = child:FindFirstChildOfClass("Weld");
                            else
                                v505 = false;
                            end;

                            if v505 and (v505.Part0 == User:FindFirstChild("Head") and not table.find(u490.Eyes, child)) then
                                child.LocalTransparencyModifier = 1;
                                table.insert(u490.Eyes, child);
                            end;
                        end;
                    end;

                    local v506 = u490;
                    v506.Age = v506.Age + 1;

                    if p499 >= 10 and (p499 < 87 and (u490.Age > 3 and not u490.Shaded)) then
                        u490.Shaded = true;
                        fire(u490.Shade);
                    end;

                    if p499 >= 12 and not u490.Wind then
                        u490.Wind = true;
                        shared.vfx.emit(Fx.Wind);
                    end;

                    if p499 >= 87 and not u490.Closed then
                        u490.Closed = true;

                        for _, v in ipairs(u490.Shade) do
                            v:Destroy();
                        end;

                        fire(u490.Close);
                        fire(u490.CloseVictim);
                    end;
                end;

                local u507 = nil;
                local u508 = nil;
                local u509 = nil;
                local u510 = nil;
                local u511 = nil;
                local u512 = nil;
                local u513 = nil;
                local u514 = nil;
                local u515 = {};

                local function buildHead() -- Line: 3582
                    -- upvalues: User (copy), strip (copy), u507 (ref), u508 (ref)
                    local v516 = User;
                    v516.Archivable = true;
                    local v517 = v516:Clone();
                    strip(v517);
                    local v518 = v517:FindFirstChildOfClass("Humanoid");
                    v518.BreakJointsOnDeath = false;
                    v518.RequiresNeck = false;
                    v518.EvaluateStateMachine = false;
                    v518.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    v518.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
                    require(game.ReplicatedStorage.Emotes.EmoteHelpers).stripCosmetics(v517);
                    local FakeHead = v517:FindFirstChild("FakeHead");

                    for _, v in ipairs(FakeHead and FakeHead:GetChildren() or {}) do
                        if v:IsA("Accessory") then
                            v.Parent = v517;
                        end;
                    end;

                    for _, child in ipairs(v517:GetChildren()) do
                        if child:IsA("Model") or child:IsA("BasePart") and child.Name ~= "Head" or child:IsA("Accessory") and (child:FindFirstChild("Handle") and not child.Handle:FindFirstChild("HairAttachment")) then
                            child:Destroy();
                        end;
                    end;

                    local Head = v517.Head;
                    local face = Head:FindFirstChild("face");

                    if face then
                        face:Destroy();
                    end;

                    for _, descendant in ipairs(v517:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or (descendant:IsA("Beam") or descendant:IsA("Trail"))) then
                            descendant:Destroy();
                        end;
                    end;

                    shared.resizemodel(v517, 11.82);

                    for _, child in ipairs(v517:GetChildren()) do
                        if child:IsA("Accessory") then
                            local Model = Instance.new("Model");
                            Model.Name = child.Name;

                            for _, child2 in ipairs(child:GetChildren()) do
                                child2.Parent = Model;
                            end;

                            Model.Parent = v517;
                            child:Destroy();
                        end;
                    end;

                    v517.PrimaryPart = Head;
                    Head.Anchored = true;

                    for _, child in ipairs(u507.Eyes:GetChildren()) do
                        child.Parent = Head;
                    end;

                    v517.Parent = u507;
                    u508 = Head;
                end;

                local function buildVictim() -- Line: 3626
                    -- upvalues: Hit (copy), strip (copy), Frames (copy), u515 (copy), u507 (ref), u509 (ref)
                    local v519 = Hit;
                    v519.Archivable = true;
                    local v520 = v519:Clone();
                    strip(v520);
                    local v521 = v520:FindFirstChildOfClass("Humanoid");
                    v521.BreakJointsOnDeath = false;
                    v521.RequiresNeck = false;
                    v521.EvaluateStateMachine = false;
                    v521.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    v521.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
                    local HumanoidRootPart = v520.HumanoidRootPart;

                    for _, descendant in ipairs(v520:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = descendant == HumanoidRootPart;
                            descendant.CanCollide = false;
                        elseif descendant:IsA("Motor6D") and (descendant.Part1 and (descendant.Part1.Parent == v520 and (Frames.Victim[descendant.Part1.Name] and descendant.Part1.Name ~= "Torso"))) then
                            local v522 = {};
                            local C0 = descendant.C0;
                            local v523 = Frames.Victim[descendant.Part1.Name][1];
                            local Vector3_new_ret = Vector3.new(v523[4], v523[5], v523[6]);
                            local CFrame_new_ret2 = CFrame.new(v523[1], v523[2], v523[3]);

                            if Vector3_new_ret.Magnitude > 0.0001 then
                                CFrame_new_ret2 = CFrame_new_ret2 * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret2;
                            end;

                            local v524 = Frames.Victim[descendant.Part1.Name][2];
                            local Vector3_new_ret2 = Vector3.new(v524[4], v524[5], v524[6]);
                            local CFrame_new_ret3 = CFrame.new(v524[1], v524[2], v524[3]);

                            if Vector3_new_ret2.Magnitude > 0.0001 then
                                CFrame_new_ret3 = CFrame_new_ret3 * CFrame.fromAxisAngle(Vector3_new_ret2.Unit, Vector3_new_ret2.Magnitude) or CFrame_new_ret3;
                            end;

                            v522[1], v522[2], v522[3] = C0, CFrame_new_ret2, CFrame_new_ret3;
                            u515[descendant] = v522;
                        end;
                    end;

                    v520.Parent = u507;
                    u509 = HumanoidRootPart;
                end;

                local function closeTitle() -- Line: 3641
                    -- upvalues: u511 (ref), u512 (ref)
                    if u511 then
                        u511:Destroy();
                        u511 = nil;
                    end;

                    if u512 then
                        u512:Destroy();
                        u512 = nil;
                    end;
                end;

                local function push(p525) -- Line: 3651
                    -- upvalues: u507 (ref)
                    for _, descendant in ipairs(u507:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                            descendant.ZOffset = descendant.ZOffset + p525;
                        end;
                    end;
                end;

                local function closeRoom() -- Line: 3658
                    -- upvalues: u511 (ref), u512 (ref), closeCut (copy), u507 (ref), u510 (ref), u513 (ref), u514 (ref)
                    if u511 then
                        u511:Destroy();
                        u511 = nil;
                    end;

                    if u512 then
                        u512:Destroy();
                        u512 = nil;
                    end;

                    closeCut();

                    if u507 then
                        u507:Destroy();
                        u507 = nil;
                    end;

                    if u510 then
                        u510:Destroy();
                        u513:Destroy();
                        u514:Destroy();
                        u510 = nil;
                    end;
                end;

                local function place(p526) -- Line: 3672
                    -- upvalues: u507 (ref), CFrame_new_ret (copy), sample (copy), Frames (copy), u508 (ref), u509 (ref), u515 (copy)
                    u507.DeathPunch.CFrame = CFrame_new_ret * sample(Frames.Fist, p526);

                    if u508 then
                        u508.CFrame = CFrame_new_ret * sample(Frames.Head, p526);
                    end;

                    if u509 then
                        local math_clamp_ret = math.clamp(p526 / 180, 0, 1);
                        local v527 = Frames.Victim.Torso[1];
                        local Vector3_new_ret = Vector3.new(v527[4], v527[5], v527[6]);
                        local CFrame_new_ret2 = CFrame.new(v527[1], v527[2], v527[3]);

                        if Vector3_new_ret.Magnitude > 0.0001 then
                            CFrame_new_ret2 = CFrame_new_ret2 * CFrame.fromAxisAngle(Vector3_new_ret.Unit, Vector3_new_ret.Magnitude) or CFrame_new_ret2;
                        end;

                        local v528 = Frames.Victim.Torso[2];
                        local Vector3_new_ret2 = Vector3.new(v528[4], v528[5], v528[6]);
                        local CFrame_new_ret3 = CFrame.new(v528[1], v528[2], v528[3]);

                        if Vector3_new_ret2.Magnitude > 0.0001 then
                            CFrame_new_ret3 = CFrame_new_ret3 * CFrame.fromAxisAngle(Vector3_new_ret2.Unit, Vector3_new_ret2.Magnitude) or CFrame_new_ret3;
                        end;

                        u509.CFrame = CFrame_new_ret * CFrame_new_ret2:Lerp(CFrame_new_ret3, math_clamp_ret);

                        for i, v in pairs(u515) do
                            i.C0 = v[1] * v[2]:Lerp(v[3], math_clamp_ret);
                        end;
                    end;
                end;

                local function buildRoom() -- Line: 3685
                    -- upvalues: u507 (ref), DeathCounter (copy), CFrame_new_ret (copy), push (copy), buildHead (copy), buildVictim (copy), place (copy)
                    u507 = DeathCounter.Room:Clone();
                    u507:PivotTo(CFrame_new_ret);
                    push(-140);
                    u507.Parent = workspace.Thrown;

                    for _, v in ipairs({ buildHead, buildVictim }) do
                        local success, result = pcall(v);

                        if not success then
                            warn(result);
                        end;
                    end;

                    place(0);
                end;

                local function showTitle() -- Line: 3698
                    -- upvalues: DeathCounter (copy), u511 (ref), CFrame_new_ret (copy), sample (copy), Frames (copy)
                    local v529 = DeathCounter.Title:Clone();
                    u511 = v529;
                    v529.CFrame = CFrame_new_ret * sample(Frames.Room, 0) * v529:GetAttribute("View"):Inverse();
                    v529.Parent = workspace.Thrown;

                    for _, descendant in ipairs(v529:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.delay(descendant:GetAttribute("EmitDelay"), descendant.Emit, descendant, 1);
                        end;
                    end;
                end;

                local function showRoom(p530) -- Line: 3709
                    -- upvalues: u510 (ref), u511 (ref), u512 (ref), push (copy), legacy (ref), plr (ref), u513 (ref), DeathCounter (copy), workspace_CurrentCamera (copy), u514 (ref), place (copy), CFrame_new_ret (copy), sample (copy), Frames (copy)
                    if p530 >= 0 and not u510 then
                        if u511 then
                            u511:Destroy();
                            u511 = nil;
                        end;

                        if u512 then
                            u512:Destroy();
                            u512 = nil;
                        end;

                        push(140);
                        u510 = legacy.HeavyVi:Clone();
                        u510.Parent = plr.PlayerGui;
                        u513 = DeathCounter.Grade:Clone();
                        u513.Parent = workspace_CurrentCamera;
                        u514 = DeathCounter.Glow:Clone();
                        u514.Parent = workspace_CurrentCamera;
                    end;

                    if u510 then
                        u513.Brightness = math.clamp(p530 / 180, 0, 1) * -0.2;
                    end;

                    place(p530);
                    workspace_CurrentCamera.CFrame = CFrame_new_ret * sample(Frames.Room, p530);
                    local v531;

                    if u511 then
                        v531 = 40;
                    else
                        local RoomFov = Frames.RoomFov;
                        local math_floor_ret = math.floor(p530);
                        v531 = RoomFov[math.clamp(math_floor_ret, 0, #RoomFov - 1) + 1];
                    end;

                    workspace_CurrentCamera.FieldOfView = v531;
                end;

                shared.SetCore(false, 3);
                local u532 = false;
                local u533 = nil;

                local function u536(p534) -- Line: 3732
                    -- upvalues: RunService (copy), u511 (ref), u512 (ref), closeCut (copy), u507 (ref), u510 (ref), u513 (ref), u514 (ref), closeSpare (copy), workspace_CurrentCamera (copy), plr (ref)
                    RunService:UnbindFromRenderStep("DeathCounter");

                    if u511 then
                        u511:Destroy();
                        u511 = nil;
                    end;

                    if u512 then
                        u512:Destroy();
                        u512 = nil;
                    end;

                    closeCut();

                    if u507 then
                        u507:Destroy();
                        u507 = nil;
                    end;

                    if u510 then
                        u510:Destroy();
                        u513:Destroy();
                        u514:Destroy();
                        u510 = nil;
                    end;

                    closeSpare();
                    workspace_CurrentCamera.FieldOfView = plr:GetAttribute("S_FOV") or 70;
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                    local v535 = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid");

                    if v535 then
                        workspace_CurrentCamera.CameraSubject = v535;
                    end;

                    if p534 then
                        workspace_CurrentCamera.CFrame = p534;
                    end;

                    shared.SetCore(true);
                end;

                RunService:UnbindFromRenderStep("DeathCounter");
                RunService:BindToRenderStep("DeathCounter", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 3749
                    -- upvalues: Bind (copy), User (copy), Hit (copy), u362 (copy), plr (ref), Character (copy), u536 (copy), workspace_CurrentCamera (copy), u477 (copy), u533 (ref), u511 (ref), u512 (ref), closeCut (copy), u507 (ref), u510 (ref), u513 (ref), u514 (ref), frame (copy), Anims (copy), sample (copy), Frames (copy), playSpare (copy), buildRoom (copy), u532 (ref), showTitle (copy), showRoom (copy), u490 (ref), openCut (copy), playCut (copy), DeathCounter (copy)
                    local v537 = Bind.Parent and (User.Parent and Hit.Parent) and workspace:GetServerTimeNow() - u362.Start < 15;

                    if not v537 or plr.Character ~= Character then
                        return u536();
                    end;

                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    local Attribute2 = Bind:GetAttribute("Result");

                    if Attribute2 == "Kill" then
                        return u536(Character == User and u477 * CFrame.new(
                            1.2280345,
                            6.04459286,
                            11.6758347,
                            0.994513273,
                            -0.0359407216,
                            0.0982427597,
                            0,
                            0.939127922,
                            0.343567461,
                            -0.1046106,
                            -0.341682404,
                            0.93397516
                        ) or nil);
                    end;

                    if Attribute2 ~= "Spare" then
                        local v538 = frame(Anims.CutUser);

                        if v538 >= 200 and not u507 then
                            buildRoom();
                        end;

                        if v538 >= 229 then
                            if not u532 then
                                u532 = true;
                                closeCut();
                                showTitle();
                            end;

                            return showRoom(v538 - 296);
                        end;

                        workspace_CurrentCamera.CFrame = u362.Base * sample(Frames.Cut, v538);
                        local CutFov = Frames.CutFov;
                        local math_floor_ret = math.floor(v538);
                        workspace_CurrentCamera.FieldOfView = CutFov[math.clamp(math_floor_ret, 0, #CutFov - 1) + 1];

                        if not u490 then
                            openCut();
                        end;

                        playCut(v538);

                        if not u512 then
                            u512 = DeathCounter.Warm:Clone();
                            u512.Parent = workspace.Thrown;

                            for _, child in ipairs(u512:GetChildren()) do
                                child:Emit(1);
                            end;
                        end;

                        u512.CFrame = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -5);

                        return;
                    end;

                    u533 = u533 or workspace:GetServerTimeNow() - u362.Start;

                    if u511 then
                        u511:Destroy();
                        u511 = nil;
                    end;

                    if u512 then
                        u512:Destroy();
                        u512 = nil;
                    end;

                    closeCut();

                    if u507 then
                        u507:Destroy();
                        u507 = nil;
                    end;

                    if u510 then
                        u510:Destroy();
                        u513:Destroy();
                        u514:Destroy();
                        u510 = nil;
                    end;

                    local v539 = frame(Anims.SpareUser, u533);

                    if v539 >= 145 then
                        return u536((Character == User and u477 or u362.Base * CFrame.Angles(0, 3.141592653589793, 0)) * CFrame.new(0, 3, 11.7));
                    end;

                    workspace_CurrentCamera.CFrame = u477 * sample(Frames.Spare, v539);
                    local SpareFov = Frames.SpareFov;
                    local math_floor_ret = math.floor(v539);
                    workspace_CurrentCamera.FieldOfView = SpareFov[math.clamp(math_floor_ret, 0, #SpareFov - 1) + 1];
                    playSpare(v539, true);
                end);

                return CONTINUE;
            end,

            DeathScreen2 = function(u540, p541, u542, p543) -- Line: 3801, Name: DeathScreen2
                -- upvalues: plr (copy), legacy (copy), smartEmit (copy), loop (copy), rnum (copy), ts (copy), CONTINUE (copy)
                local Death = plr.PlayerGui:FindFirstChild("Death");

                if Death then
                    u540.User.Archivable = true;
                    shared.SetCore(false);
                    local u544 = workspace.Cutscenes["Death Cutscene"];
                    local u545 = shared.shadoffset or u544.Fist.CFrame:ToObjectSpace(u544.Shadow.CFrame);

                    if not shared.shadoffset then
                        shared.shadoffset = u545;
                    end;

                    local v546 = u540.User:Clone();
                    require(game.ReplicatedStorage.Emotes.EmoteHelpers).stripCosmetics(v546);

                    for _, child in pairs(v546:GetChildren()) do
                        if child:IsA("BasePart") and child.Name ~= "Head" or (child:IsA("Script") or (child:IsA("LocalScript") or child:IsA("Highlight"))) then
                            child:Destroy();
                        elseif child:IsA("Accessory") and (child:FindFirstChild("Handle") and not child.Handle:FindFirstChild("HairAttachment")) then
                            child:Destroy();
                        end;
                    end;

                    local Head = v546.Head;
                    local _ = legacy.Eye.Size;
                    local u547 = {};
                    local u548 = {};

                    for i = 1, 2 do
                        local v549 = legacy.Eye:Clone();
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = Head;
                        Weld.Part1 = v549;
                        Weld.C0 = CFrame.new((i == 2 and -1 or 1) * 0.32, 0.15, -0.525);
                        Weld.Parent = v549;
                        v549.Anchored = false;
                        v549.CanCollide = false;
                        v549.Parent = Head;
                        v549.Name = "Eye";
                        table.insert(u547, v549);
                        local _ = i;
                    end;

                    shared.resizemodel(Head.Parent, 8);
                    local Size = u547[1].Size;
                    Head.Parent.PrimaryPart = Head;
                    Head.Parent:SetPrimaryPartCFrame(u544.HeadCFrame.CFrame);
                    Head.Anchored = true;
                    local Highlight = Instance.new("Highlight");
                    Highlight.FillColor = Color3.new(0, 0, 0);
                    Highlight.FillTransparency = 0.4;
                    Highlight.OutlineTransparency = 1;
                    Highlight.DepthMode = "Occluded";
                    Highlight.Parent = Head.Parent;
                    local face = Head:FindFirstChild("face");

                    if face then
                        face:Destroy();
                    end;

                    Head.Parent.Parent = workspace.Thrown;

                    for _, descendant in pairs(Head.Parent:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant.Name ~= "Eye" then
                            descendant.Transparency = 1;
                        end;
                    end;

                    for _, v in pairs(u547) do
                        v.Parent = workspace.Thrown;
                    end;

                    local u550 = legacy.HeavyVi:Clone();
                    u550.Parent = plr.PlayerGui;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    workspace_CurrentCamera.CFrame = u544.Camm.CFrame;
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://11343856021",
                        Volume = 5,
                        Parent = workspace
                    });
                    shared_sfx_ret:Play();
                    local u551 = u544.Fist:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 3884
                        -- upvalues: u544 (copy), u545 (copy)
                        u544.Shadow.CFrame = u544.Fist.CFrame * u545;
                    end);
                    task.delay(1.1, function() -- Line: 3888
                        -- upvalues: smartEmit (ref), u544 (copy)
                        smartEmit(u544.Fist.Attachment.Effect, 5);
                    end);
                    local Fist = u544.Fist;
                    local CFrame2 = Fist.CFrame;
                    local v552 = Fist.CFrame + Fist.CFrame.lookVector * 15;
                    local u553 = {};
                    local u554 = 0;
                    local u555 = 500;

                    for _, child in pairs(u544:GetChildren()) do
                        if child.Name == "Beam" or child.Name == "CamOp" then
                            table.insert(u553, child);
                        end;
                    end;

                    local CFrame3 = Fist.CFrame;
                    local u556 = {};

                    for _, v in pairs(u553) do
                        u556[v] = { CFrame3 * v552:toObjectSpace(v.CFrame), v.CFrame };
                        v.CFrame = u556[v][1];
                    end;

                    tick();
                    local u567 = loop(function() -- Line: 3913
                        -- upvalues: Fist (copy), CFrame2 (copy), rnum (ref), u554 (ref), u555 (ref), u553 (copy), u556 (copy), workspace_CurrentCamera (copy), u544 (copy), u547 (copy), u548 (copy), Size (ref)
                        local CFrame4 = Fist.CFrame;
                        local v557 = CFrame2 * CFrame.new(rnum(-0.21, 0.21), rnum(-0.21, 0.21), rnum(-0.21, 0.21));
                        local CFrame_Angles = CFrame.Angles;
                        local v558 = rnum(-3, 3);
                        local math_rad_ret = math.rad(v558);
                        local v559 = rnum(-3, 3);
                        local math_rad_ret2 = math.rad(v559);
                        local v560 = rnum(-3, 3);
                        Fist.CFrame = CFrame4:lerp(v557 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v560))) + Fist.CFrame.lookVector * (u554 * 0.03), 0.1);
                        u554 = u554 + u555 * 1;
                        u555 = math.clamp(u555 * 1e-8, 1, 100);

                        for _, v in pairs(u553) do
                            v.CFrame = v.CFrame:lerp(u556[v][2], 0.1);
                        end;

                        local CFrame5 = workspace_CurrentCamera.CFrame;
                        local v561 = u544.Camm.CFrame * CFrame.new(rnum(-0.21, 0.21), rnum(-0.21, 0.21), rnum(-0.21, 0.21));
                        local CFrame_Angles2 = CFrame.Angles;
                        local v562 = rnum(-3, 3);
                        local math_rad_ret3 = math.rad(v562);
                        local v563 = rnum(-3, 3);
                        local math_rad_ret4 = math.rad(v563);
                        local v564 = rnum(-3, 3);
                        workspace_CurrentCamera.CFrame = CFrame5:lerp(v561 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v564))), 0.1);

                        for _, v in pairs(u547) do
                            if not u548[v] then
                                u548[v] = v.CFrame;
                            end;

                            local Weld = v:FindFirstChild("Weld");

                            if Weld then
                                Weld:Destroy();
                                v.Anchored = true;
                            end;

                            local Size2 = v.Size;
                            local v565 = rnum(-1, 1);
                            local v566 = rnum(-0.4, 0.4);
                            v.Size = Size2:lerp(Size + Vector3.new(v565, v566, rnum(-0.7, 0.7)), 0.1);
                            v.CFrame = v.CFrame:lerp(u548[v] * CFrame.new(rnum(-0.15, 0.15), rnum(-0.2, 0.2), rnum(-0.21, 0.212)), 0.1);
                        end;

                        task.wait();
                    end, 60);
                    task.delay(3, function() -- Line: 3943
                        -- upvalues: ts (ref), shared_sfx_ret (copy), u550 (copy), u540 (copy), u542 (copy), workspace_CurrentCamera (copy), u551 (ref), u567 (ref), Fist (copy), CFrame2 (copy), u556 (copy), Head (ref), u547 (copy)
                        ts:Create(shared_sfx_ret, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 0
                        }):Play();
                        u550:Destroy();
                        pcall(function() -- Line: 3948
                            -- upvalues: u540 (ref), u542 (ref), workspace_CurrentCamera (ref)
                            if u540.User == u542 then
                                workspace_CurrentCamera.CFrame = u542.HumanoidRootPart.CFrame * CFrame.new(
                                    1.2280345,
                                    6.04459286,
                                    11.6758347,
                                    0.994513273,
                                    -0.0359407216,
                                    0.0982427597,
                                    -8.45415471e-8,
                                    0.939127922,
                                    0.343567461,
                                    -0.1046106,
                                    -0.341682404,
                                    0.93397516
                                );
                            end;
                        end);
                        u551:Disconnect();
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        u567();
                        Fist.CFrame = CFrame2;

                        for i, v in pairs(u556) do
                            i.CFrame = v[2];
                        end;

                        if Head and Head.Parent then
                            Head.Parent:Destroy();
                        end;

                        for _, v in pairs(u547) do
                            v:Destroy();
                        end;
                    end);
                    Death:Destroy();
                end;

                return CONTINUE;
            end,

            SetProperties = function(p568, p569, p570, p571) -- Line: 3974, Name: SetProperties
                -- upvalues: CONTINUE (copy)
                for i, v in pairs(p568.Properties) do
                    p568.Child[i] = v;
                end;

                return CONTINUE;
            end,

            Whiteout = function(u572, p573, p574, p575) -- Line: 3984, Name: Whiteout
                -- upvalues: legacy (copy), ts (copy), CONTINUE (copy)
                local v576 = legacy.Whiteout:Clone();

                if u572.Inverse then
                    v576.TintColor = Color3.new(0, 0, 0);
                end;

                v576.Parent = game.Lighting;
                local v577 = {};

                if u572.Sphere then
                    for i = 1, 1 do
                        local v578 = game.ReplicatedStorage.Resources.Sphere:Clone();
                        v578.Anchored = true;
                        v578.CanCollide = false;
                        v578.CanQuery = false;
                        v578.CFrame = u572.Sphere.CFrame + u572.Sphere.CFrame.lookVector * 20;
                        v578.Parent = workspace.Thrown;
                        table.insert(v577, v578);
                        ts:Create(v578, TweenInfo.new(u572.Wait or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Size = Vector3.new(40, 40, 487.78),
                            CFrame = v578.CFrame + v578.CFrame.LookVector * 455 / 2
                        }):Play();
                        local _ = i;
                    end;
                elseif u572.SphereTwo then
                    for i = 1, 1 do
                        local v579 = game.ReplicatedStorage.Resources.Sphere:Clone();
                        v579.Anchored = true;
                        v579.CanCollide = false;
                        v579.CanQuery = false;
                        v579.CFrame = u572.SphereTwo.CFrame + u572.SphereTwo.CFrame.lookVector * 20;
                        v579.Size = Vector3.new(40, 40, 487.78);
                        v579.CFrame = v579.CFrame + v579.CFrame.LookVector * 455 / 2;
                        v579.Parent = workspace.Thrown;
                        ts:Create(v579, TweenInfo.new((u572.Wait or 0.2) + 0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = Vector3.new(0, 0, v579.Size.Z)
                        }):Play();
                        table.insert(v577, v579);
                        local _ = i;
                    end;
                end;

                local u580 = { v576 };
                local v581 = {};

                if not u572.JustWhite then
                    for _, v in pairs({ workspace.Thrown, workspace.Live }) do
                        local function c(p582) -- Line: 4030
                            -- upvalues: legacy (ref), u572 (copy), u580 (copy)
                            local v583 = legacy.Highlight:Clone();
                            v583.FillColor = u572.Inverse and Color3.new(1, 1, 1) or Color3.new(0, 0, 0);
                            v583.FillTransparency = 0;
                            v583.Adornee = p582;
                            v583.Parent = p582;
                            v583.Enabled = true;
                            table.insert(u580, v583);
                        end;

                        if v == workspace.Thrown then
                            c(v);
                        else
                            for _, child in pairs(v:GetChildren()) do
                                local v584 = child:FindFirstChildOfClass("Highlight");

                                if v584 then
                                    table.insert(v581, { v584, v584.Parent });
                                    v584.Parent = game.Lighting;
                                end;

                                c(child);
                            end;
                        end;
                    end;

                    for _, v in pairs(v577) do
                        v.Transparency = 0;
                    end;
                end;

                task.wait(u572.Wait or 0.2);

                if u572.JustWhite then
                    v576:Destroy();
                else
                    for _, v in pairs(v577) do
                        v:Destroy();
                    end;

                    for _, v in pairs(v581) do
                        if not pcall(function() -- Line: 4064
                            -- upvalues: v (copy)
                            v[1].Parent = v[2];
                        end) then
                            pcall(game.Destroy, v[1]);
                        end;
                    end;

                    for _, v in pairs(u580) do
                        v.Enabled = false;
                        v:Destroy();
                    end;
                end;

                return CONTINUE;
            end,

            CCERR = function(p585, p586, p587, p588) -- Line: 4082, Name: CCERR
                -- upvalues: legacy (copy), ts (copy), CONTINUE (copy)
                local u589 = legacy.RR:Clone();
                u589.Parent = game.Lighting;
                ts:Create(u589, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TintColor = Color3.fromRGB(255, 175, 175)
                }):Play();
                task.delay(0.5, function() -- Line: 4089
                    -- upvalues: ts (ref), u589 (copy)
                    ts:Create(u589, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        TintColor = Color3.fromRGB(255, 255, 255)
                    }):Play();
                    game:GetService("Debris"):AddItem(u589, 2);
                end);

                return CONTINUE;
            end,

            SphereEffect = function(p590, p591, p592, p593) -- Line: 4100, Name: SphereEffect
                -- upvalues: _meshFxIntRange (copy), _meshFxRange (copy), _meshFxNumber (copy), _meshFxColor (copy), rnum (copy), Shared (copy), ts (copy), CONTINUE (copy)
                local v594 = rawget(p590, "Origin") or rawget(p590, "Part");
                local v595 = rawget(p590, "Part") or rawget(p590, "Origin");

                if typeof(v594) == "Instance" and (v594:IsA("BasePart") and (typeof(v595) == "Instance" and v595:IsA("BasePart"))) then
                    local v596, v597 = _meshFxIntRange(p590, "CountMin", "CountMax", 2, 6, 1, 64);
                    local v598, v599 = _meshFxRange(p590, "LengthMin", "LengthMax", 10, 20, 0.5, 200);
                    local v600 = _meshFxNumber(p590, "SpreadX", 1, 0, 40);
                    local v601 = _meshFxNumber(p590, "SpreadY", 1, 0, 40);
                    local v602 = _meshFxNumber(p590, "Thickness", 0.15, 0.01, 20);
                    local v603 = _meshFxNumber(p590, "StartDepth", 3, 0.01, 80);
                    local v604 = _meshFxNumber(p590, "Transparency", 0.6, 0, 1);
                    local v605, v606 = _meshFxRange(p590, "GrowTimeMin", "GrowTimeMax", 0.1, 0.15, 0.01, 10);
                    local v607, v608 = _meshFxRange(p590, "FadeTimeMin", "FadeTimeMax", 0.2, 0.4, 0.01, 10);
                    local v609 = _meshFxColor(p590, "Color", Color3.new(1, 1, 1));

                    for i = 1, rnum(v596, v597, true) do
                        local Part = Instance.new("Part");
                        local u610 = rnum(v598, v599);
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.Material = Enum.Material.Neon;
                        Part.Color = v609;
                        Part.CanTouch = false;
                        Part.Size = Vector3.new(v602, v602, v603);
                        Part.CanQuery = false;
                        Part.Transparency = v604;
                        local SpecialMesh = Instance.new("SpecialMesh");
                        SpecialMesh.MeshType = "Sphere";
                        SpecialMesh.Parent = Part;
                        Part.CFrame = CFrame.new((v595.CFrame * CFrame.new(rnum(-v600, v600), rnum(-v601, v601), 0)).p, v594.CFrame.p);
                        Part.Parent = workspace.Thrown;
                        local v611 = rnum(v605, v606);
                        local u612 = rnum(v607, v608);
                        local u613 = require(game.ReplicatedStorage.Destruction).RidePart(Part.Position);

                        local function spikeTween(p614, p615) -- Line: 4152
                            -- upvalues: u613 (copy), Shared (ref), Part (copy), ts (ref)
                            if u613 then
                                return Shared.RideTween(Part, p614, p615);
                            end;

                            local v616 = ts:Create(Part, p614, p615);
                            v616:Play();

                            return v616;
                        end;

                        local TweenInfo_new_ret = TweenInfo.new(v611, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        local v617 = {};
                        local math_max_ret = math.max(v602, u610 - 2);
                        v617.Size = Vector3.new(v602, v602, math_max_ret);
                        v617.CFrame = Part.CFrame * CFrame.new(0, 0, u610 / 2);

                        if u613 then
                            Shared.RideTween(Part, TweenInfo_new_ret, v617);
                        else
                            ts:Create(Part, TweenInfo_new_ret, v617):Play();
                        end;

                        task.delay(v611, function() -- Line: 4164
                            -- upvalues: u612 (copy), Part (copy), u610 (copy), u613 (copy), Shared (ref), ts (ref)
                            local TweenInfo_new_ret2 = TweenInfo.new(u612, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                            local v618 = {
                                Size = Vector3.new(0, 0, 0),
                                CFrame = Part.CFrame * CFrame.new(0, 0, u610 / 2)
                            };

                            if u613 then
                                Shared.RideTween(Part, TweenInfo_new_ret2, v618);
                            else
                                ts:Create(Part, TweenInfo_new_ret2, v618):Play();
                            end;

                            wait(u612);
                            Part:Destroy();
                        end);
                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            ShoveFinish = function(p619, p620, p621, p622) -- Line: 4179, Name: ShoveFinish
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Char = p619.Char;
                local v623 = game.ReplicatedStorage.Resources.ShovePart:Clone();
                v623.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(-1.5707963267948966, 0, 0);
                v623.Parent = game.Workspace.Thrown;

                for _, child in pairs(v623.Attachment:GetChildren()) do
                    smartEmit(child, child:GetAttribute("EmitCount"));
                end;

                game.Debris:AddItem(v623, 6);

                return CONTINUE;
            end,

            BloodEffect = function(u624, p625, p626, p627) -- Line: 4194, Name: BloodEffect
                -- upvalues: uis__1063 (copy), plr (copy), ts (copy), rnum (copy), ray (copy), surfaceRotation (copy), sfx (copy), CONTINUE (copy)
                if not rawget(u624, "Legacy") or (uis__1063.GamepadEnabled or (game:GetService("GuiService"):IsTenFootInterface() or plr:GetAttribute("S_HideBlood"))) then
                    return;
                end;

                local v628 = rawget(u624, "Head");
                local v629 = rawget(u624, "Position") or u624.Part.Position;
                local v630 = u624.Part and u624.Part.Parent;

                if v630 then
                    local HumanoidRootPart = v630:FindFirstChild("HumanoidRootPart");

                    if HumanoidRootPart and game:GetService("CollectionService"):HasTag(HumanoidRootPart, "Divines") then
                        u624.Times = 0;
                    end;
                end;

                if not v628 or v628.Parent then
                    local u631 = {};
                    local u632 = false;
                    task.delay(2, function() -- Line: 4226
                        -- upvalues: u632 (ref), u631 (copy), ts (ref)
                        u632 = true;

                        for _, v in pairs(u631) do
                            ts:Create(v, TweenInfo.new(math.random(), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = Vector3.new(0, 0, 0),
                                Transparency = 1
                            }):Play();
                            game:service("Debris"):AddItem(v, 1);
                            task.wait();
                        end;
                    end);
                    local v633 = rawget(u624, "Times") / 2;

                    for i = 1, math.max(v633, 1) do
                        local v634 = rawget(u624, "Part");

                        if v634 then
                            v629 = v634.Position;
                        end;

                        local u635 = game.ReplicatedStorage.Resources.BloodParticle:Clone();
                        u635.CanTouch = true;
                        u635.Position = v629;
                        u635.Parent = workspace.Thrown;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(5000, 5000, 5000);
                        local v636 = rawget(u624, "Spread") or 1;
                        local v637 = rnum(-65, 65) * v636;
                        local v638 = rnum(2, 55) * v636;
                        local v639 = rnum(-65, 65) * v636;
                        BodyVelocity.Velocity = Vector3.new(v637, v638, v639);

                        if v628 then
                            u635.Position = (v628.CFrame * CFrame.new(0, -0.3, 0)).p;
                            BodyVelocity.Velocity = v628.CFrame.lookVector * rnum(10, 15);
                            local Velocity = BodyVelocity.Velocity;
                            local v640 = rnum(-5, 5);
                            local v641 = rnum(-2, 2);
                            BodyVelocity.Velocity = Velocity + Vector3.new(v640, v641, rnum(-5, 5));
                        end;

                        local u642 = nil;

                        if rawget(u624, "Flick") and (v634 and v634.Parent) then
                            local CFrame2 = v634.CFrame;
                            local Size = v634.Size;
                            local LookVector = CFrame2.LookVector;
                            local Z = Size.Z;

                            if Z < Size.X then
                                LookVector = CFrame2.RightVector;
                                Z = Size.X;
                            end;

                            if Z < Size.Y then
                                LookVector = CFrame2.UpVector;
                                Z = Size.Y;
                            end;

                            local v643 = rawget(u624, "Grip");

                            if v643 and (CFrame2.Position + LookVector * Z / 2 - v643.Position).Magnitude < (CFrame2.Position - LookVector * Z / 2 - v643.Position).Magnitude then
                                LookVector = -LookVector;
                            end;

                            local v644 = rnum(0.35, 1);
                            local v645 = CFrame2.Position + LookVector * (Z * (v644 - 0.5));
                            local v646 = rawget(u624, "Root");

                            if v646 then
                                LookVector = v645 - v646.Position or LookVector;
                            end;

                            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

                            if Vector3_new_ret.Magnitude < 0.1 and v646 then
                                Vector3_new_ret = Vector3.new(v646.CFrame.LookVector.X, 0, v646.CFrame.LookVector.Z);
                            end;

                            u642 = (Vector3_new_ret.Magnitude < 0.1 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit;
                            BodyVelocity:Destroy();
                            u635.Position = v645;
                            local v647 = u642 * (10 + 26 * v644) * rnum(0.85, 1.15) + u642:Cross(Vector3.new(0, 1, 0)) * rnum(-3, 3);
                            local v648 = rnum(4, 12);
                            u635.AssemblyLinearVelocity = v647 - Vector3.new(0, v648, 0);
                        else
                            BodyVelocity.Parent = u635;
                            game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        end;

                        local u649 = nil;
                        u649 = u635.Touched:connect(function(p650) -- Line: 4294
                            -- upvalues: u632 (ref), u635 (copy), ray (ref), surfaceRotation (ref), rnum (ref), u642 (ref), u631 (copy), ts (ref), u624 (copy), sfx (ref), u649 (ref)
                            if u632 then
                                return;
                            end;

                            local Position = u635.Position;

                            if not (p650:IsDescendantOf(workspace.Thrown) or (p650:IsA("SpawnLocation") or (p650:IsDescendantOf(workspace.Live) or (not p650.CanCollide or p650.Transparency >= 1)))) then
                                local u651, v652, _, v653 = ray({
                                    dir = Vector3.new(0, -3, 0),
                                    orig = Position + Vector3.new(0, 3, 0),
                                    Whitelist = { p650 }
                                });

                                if v653 then
                                    game:GetService("Debris"):AddItem(u635, 0.6);
                                    delay(0.4, function() -- Line: 4310
                                        -- upvalues: u635 (ref)
                                        u635.Trail.Enabled = false;
                                    end);
                                    local Part = Instance.new("Part");
                                    Part.CFrame = CFrame.new(v652);
                                    local v654 = surfaceRotation(Part.CFrame.UpVector, v653, Vector3.new(0, 1, 0));
                                    local v655 = rnum(0.6, 1.25);
                                    local Vector3_new_ret = Vector3.new(0, v655, rnum(0.6, 1.25));
                                    Part.CFrame = Part.CFrame * (v654 * CFrame.new(0, 0.05, 0) * CFrame.Angles(0, 0, 1.5707963267948966));

                                    if u642 then
                                        local v656 = u642 - v653 * u642:Dot(v653);

                                        if v656.Magnitude > 0.1 then
                                            Part.CFrame = CFrame.fromMatrix(v652 + v653 * 0.05, v653, v656.Unit:Cross(v653));
                                            local v657 = rnum(0.2, 0.4);
                                            Vector3_new_ret = Vector3.new(0, v657, rnum(0.6, 1.3));
                                        end;
                                    end;

                                    Part.Name = "Blood";
                                    table.insert(u631, Part);
                                    Part.Anchored = true;
                                    Part.CanCollide = false;
                                    Part.CanTouch = false;
                                    Part.CanQuery = false;
                                    Part.Color = Color3.fromRGB(94 + rnum(-7, 7), 0, 0);
                                    Part.Shape = Enum.PartType.Cylinder;
                                    Part.Material = Enum.Material.SmoothPlastic;
                                    Part.Transparency = 0;
                                    Part.Size = Vector3_new_ret;
                                    Part.Parent = workspace.Thrown;
                                    ts:Create(Part, TweenInfo.new(rnum(0.05, 0.09), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = Part.Size * (u624.Size or 1.5)
                                    }):Play();

                                    if not u651.Anchored then
                                        Part.Anchored = false;
                                        local Weld = Instance.new("Weld");
                                        Weld.Part0 = Part;
                                        Weld.Part1 = u651;
                                        Weld.C0 = Part.CFrame:inverse();
                                        Weld.C1 = u651.CFrame:inverse();
                                        Weld.Parent = Part;
                                    end;

                                    if u651.Name == "Explosive" or (u651:GetAttribute("Type") or u651.Name == "Glass") then
                                        u651:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 4354
                                            -- upvalues: u651 (copy), Part (copy)
                                            if not u651.Parent or u651.Parent == game.Lighting.Deleted then
                                                Part:Destroy();
                                            end;
                                        end);
                                    end;

                                    sfx({
                                        Volume = 0.45,
                                        SoundId = ({ "rbxassetid://7331126485", "rbxassetid://7331126446", "rbxassetid://7331126384" })[math.random(1, 3)],
                                        Parent = Part
                                    }):Play();
                                end;

                                return u649:disconnect();
                            end;
                        end);

                        if not u624.nocd then
                            if rawget(u624, "Debounce") then
                                wait((rawget(u624, "Debounce")));
                            else
                                task.wait();
                            end;
                        end;

                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            VelocityUp = function(p658, p659, p660, p661) -- Line: 4389, Name: VelocityUp
                -- upvalues: plr (copy), CONTINUE (copy)
                local HumanoidRootPart = plr.Character.HumanoidRootPart;
                local VUP = HumanoidRootPart:FindFirstChild("VUP");

                if VUP then
                    VUP:Destroy();
                end;

                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "VUP";
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * 15 + Vector3.new(0, 45, 0);
                BodyVelocity.Parent = HumanoidRootPart;
                game:service("Debris"):AddItem(BodyVelocity, p658.Time or 0.15);

                return CONTINUE;
            end,

            WaveyVelocity = function(p662, p663, p664, p665) -- Line: 4410, Name: WaveyVelocity
                -- upvalues: plr (copy), Shared (copy), CONTINUE (copy)
                local Character = plr.Character;
                local HumanoidRootPart = Character.HumanoidRootPart;
                local v666 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

                if v666 then
                    v666:Destroy();
                end;

                local BodyVelocity = Instance.new("BodyVelocity");
                local u667 = 84;
                local u668 = 150;
                BodyVelocity.Name = "VUP";
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Parent = HumanoidRootPart;
                Character.Humanoid.HipHeight = 0.5;
                local u669 = 0.92;
                tick();
                local u670 = nil;
                u670 = shared.loop(function() -- Line: 4432
                    -- upvalues: Character (copy), Shared (ref), HumanoidRootPart (copy), BodyVelocity (copy), u670 (ref), u667 (ref), u668 (ref), u669 (ref)
                    if Character:FindFirstChild("Skatahh") then
                        Shared.repfire({
                            Effect = "Ground Crater",
                            Seed = math.random(1, 2000000000),
                            start = HumanoidRootPart.Position + Vector3.new(0, 0.5, 0),
                            ["end"] = Vector3.new(0, -11, 0),
                            nosound = false
                        });
                        BodyVelocity:Destroy();
                        local BodyVelocity2 = Instance.new("BodyVelocity");
                        BodyVelocity2.Name = "moveme";
                        BodyVelocity2.MaxForce = Vector3.new(100000, 0, 100000);
                        BodyVelocity2:SetAttribute("Speed", 125);
                        BodyVelocity2:SetAttribute("End", 1);
                        BodyVelocity2:SetAttribute("Fallout", 0.98);
                        BodyVelocity2.Parent = HumanoidRootPart;
                        task.delay(1.483, function() -- Line: 4449
                            -- upvalues: BodyVelocity2 (copy)
                            BodyVelocity2:SetAttribute("Fallout", 0.6);
                        end);

                        return u670();
                    end;

                    if not (BodyVelocity.Parent and (HumanoidRootPart.Parent and Character.Parent)) then
                        return u670();
                    end;

                    BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * u667 + Vector3.new(0, u668, 0);

                    if u669 == 0.92 then
                        u668 = u668 * u669;
                    else
                        u668 = u668 - 3;
                    end;

                    if u668 <= 5 and u668 > 0 then
                        u669 = 1.1;
                        u668 = u668 * -1;
                    end;

                    u667 = u667 * 0.98;
                end, 60);

                return CONTINUE;
            end,

            VelocityForward = function(p671, p672, p673, p674) -- Line: 4473, Name: VelocityForward
                -- upvalues: plr (copy), ray (copy)
                local Character = plr.Character;
                local HumanoidRootPart = Character.HumanoidRootPart;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "VelForwardBv";
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * (p671.Distance or 55);

                if p671.StunCheck then
                    BodyVelocity:SetAttribute("StunCheck", true);
                end;

                if p671.RagdollCheck then
                    BodyVelocity:SetAttribute("RagdollCheck", true);
                end;

                if p671.Up then
                    BodyVelocity.Velocity = BodyVelocity.Velocity + Vector3.new(0, p671.Up, 0);
                end;

                if p671.HeadFirst then
                    BodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000);
                end;

                if p671.Jetdive then
                    task.spawn(function() -- Line: 4498
                        -- upvalues: ray (ref), HumanoidRootPart (copy), Character (copy), BodyVelocity (copy)
                        local v675 = tick();

                        repeat
                            task.wait();
                        until ray({
                            dir = Vector3.new(0, -7, 0),
                            orig = HumanoidRootPart.Position
                        }) or tick() - v675 > 5;

                        local u676 = require(Character.CharacterHandler:FindFirstChild("AnimationPlayer") or Character.CharacterHandler:WaitForChild("AnimationPlayer"));

                        local function v678(p677) -- Line: 4509
                            -- upvalues: u676 (copy), Character (ref)
                            return u676.playAnimation(game.FindFirstChild(Character, "Humanoid"), p677);
                        end;

                        BodyVelocity:Destroy();
                        v678(12684185971):Play();
                    end);
                end;

                BodyVelocity.Parent = p671.Alternate or HumanoidRootPart;
                game:service("Debris"):AddItem(BodyVelocity, p671.Time or 0.15);

                if p671.Land then
                    task.spawn(function() -- Line: 4522
                        -- upvalues: Character (copy), HumanoidRootPart (copy), BodyVelocity (copy)
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { Character, workspace.Live, workspace.Thrown };
                        RaycastParams_new_ret.RespectCanCollide = true;
                        local v679 = Character:FindFirstChildOfClass("Humanoid");
                        local v680 = HumanoidRootPart.Size.Y / 2 + (v679 and (v679.HipHeight or 0) or 0) + (v679 and v679.RigType ~= Enum.HumanoidRigType.R6 and 0 or 2);
                        local os_clock_ret = os.clock();
                        local v681 = 0.016666666666666666;

                        while BodyVelocity.Parent and (HumanoidRootPart.Parent and os.clock() - os_clock_ret < 1) do
                            local v682 = v680 + math.abs(BodyVelocity.Velocity.Y) * v681 * 1.2 + 0.25;
                            local v683 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -v682, 0), RaycastParams_new_ret);

                            if v683 then
                                BodyVelocity:Destroy();
                                HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Vector3.new(0, v683.Position.Y + v680 - HumanoidRootPart.Position.Y, 0);
                                local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
                                HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);

                                return;
                            end;

                            v681 = game:GetService("RunService").Heartbeat:Wait();
                        end;
                    end);
                end;

                return BodyVelocity;
            end,

            VelocityAerial = function(p684, p685, p686, p687) -- Line: 4551, Name: VelocityAerial
                -- upvalues: plr (copy), CONTINUE (copy)
                local HumanoidRootPart = plr.Character.HumanoidRootPart;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "VelForwardBv";
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * -(p684.Distance or 55) + Vector3.new(0, 65, 0);
                BodyVelocity.Parent = p684.Alternate or HumanoidRootPart;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = p684.Distance;
                game:GetService("TweenService"):Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 25
                }):Play();
                game.Debris:AddItem(NumberValue, 1);
                task.spawn(function() -- Line: 4568
                    -- upvalues: BodyVelocity (copy), HumanoidRootPart (copy), NumberValue (copy)
                    local v688 = tick();

                    while tick() - v688 < 0.45 and BodyVelocity.Parent do
                        BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * -NumberValue.Value + Vector3.new(0, 45, 0);
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
                game:service("Debris"):AddItem(BodyVelocity, p684.Time or 0.35);

                return CONTINUE;
            end,

            StayVelocity = function(p689, p690, p691, p692) -- Line: 4582, Name: StayVelocity
                -- upvalues: plr (copy)
                local Character = plr.Character;
                local HumanoidRootPart = Character.HumanoidRootPart;
                local _ = Character.Humanoid;
                local _ = p689.anim;

                for _, child in pairs(HumanoidRootPart:GetChildren()) do
                    if child.Name == "VelForwardBv" then
                        child:Destroy();
                    end;
                end;

                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.Name = "VelForwardBv";
                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector;
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { Character };
                local u693 = p689.MaxDistance or 50;
                BodyVelocity.Parent = p689.Alternate or HumanoidRootPart;

                local function ConstrictPosition(p694, p695, p696) -- Line: 4656
                    local magnitude = (p695 - p694).magnitude;

                    if p696 < magnitude then
                        p694 = p694:Lerp(p695, 1 - p696 / magnitude);
                    end;

                    return p694;
                end;

                local v701 = (function() -- Line: 4607, Name: EvaluateTarget
                    -- upvalues: Character (copy), HumanoidRootPart (copy), u693 (copy)
                    local v697 = {};

                    for _, child in pairs(game.Workspace.Live:GetChildren()) do
                        local Humanoid = child:FindFirstChild("Humanoid");
                        local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart");

                        if child ~= Character and (Humanoid and (HumanoidRootPart2 and (Humanoid.Health > 0 and (HumanoidRootPart.Position - HumanoidRootPart2.Position).Magnitude <= u693))) then
                            table.insert(v697, child);
                        end;
                    end;

                    local v698 = nil;
                    local v699 = nil;

                    for _, v in pairs(v697) do
                        v:FindFirstChild("Humanoid");
                        local HumanoidRootPart2 = v:FindFirstChild("HumanoidRootPart");
                        local v700 = HumanoidRootPart.CFrame.lookVector:Dot((HumanoidRootPart2.Position - HumanoidRootPart.Position).Unit);
                        local Attribute = v:GetAttribute("Blocking");
                        (Character.Head.Position - v.Head.Position).Unit:Dot(v.Head.CFrame.lookVector);

                        if not (Attribute or (v:FindFirstChildOfClass("ForceField") or v700 < 0.75)) then
                            if v698 then
                                if v699 < v700 then
                                    v699 = v700;
                                    v698 = v;
                                end;
                            else
                                v699 = v700;
                                v698 = v;
                            end;
                        end;
                    end;

                    return v698;
                end)();
                local v702;

                if v701 then
                    v702 = v701.PrimaryPart.Position;
                else
                    local v703 = game.Workspace:Raycast(HumanoidRootPart.Position, game.Workspace.CurrentCamera.CFrame.lookVector * u693 * 2, RaycastParams_new_ret);

                    if v703 then
                        v702 = v703.Position;
                        local Position = HumanoidRootPart.Position;
                        local magnitude = (Position - v702).magnitude;

                        if u693 < magnitude then
                            v702 = v702:Lerp(Position, 1 - u693 / magnitude);
                        end;
                    else
                        v702 = HumanoidRootPart.CFrame * CFrame.new(0, 0, -u693).Position;
                    end;
                end;

                local v704 = game.Workspace:Raycast(v702, Vector3.new(0, -1000, 0), RaycastParams_new_ret);

                if v704 then
                    v702 = v704.Position;
                end;

                local u705 = v702 + Vector3.new(0, HumanoidRootPart.Size.Y * 1.5, 0);
                plr.Character.Communicate:FireServer({
                    Goal = "MonsterPosConfirm",
                    Pos = u705
                });
                HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, u705);
                task.delay(p689.Time or 0.3, function() -- Line: 4704
                    -- upvalues: HumanoidRootPart (copy), Character (copy), u705 (ref)
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 0;
                    game.Debris:AddItem(NumberValue, 1);
                    game:GetService("TweenService"):Create(NumberValue, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                        Value = 1
                    }):Play();
                    local v706 = tick();

                    while tick() - v706 < 0.2 do
                        local v707, v708, v709 = HumanoidRootPart.CFrame:ToOrientation();
                        Character:PivotTo(HumanoidRootPart.CFrame:lerp(CFrame.new(u705) * CFrame.Angles(v707, v708, v709), NumberValue.Value));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
                game:service("Debris"):AddItem(BodyVelocity, p689.Time or 0.25);

                return BodyVelocity;
            end,

            PunchBarrage = function(u710, p711, p712, p713) -- Line: 4726, Name: PunchBarrage
                -- upvalues: sfx (copy), legacy (copy), bezier (copy), ts (copy), rnum (copy), loop (copy), incam (copy), ray (copy), CONTINUE (copy)
                local Character = u710.Character;
                local Bind = u710.Bind;
                local HumanoidRootPart = Character.HumanoidRootPart;
                local u714 = { Character["Left Arm"], Character["Right Arm"] };
                local u715 = {};

                for _, v in pairs(u714) do
                    local v716 = v:Clone();
                    v716.Transparency = 0;
                    v.Transparency = 1;
                    local Model = Instance.new("Model");
                    local v717 = (Character:FindFirstChildOfClass("Shirt") or Instance.new("Shirt")):Clone();
                    Instance.new("Humanoid", Model);
                    v716:ClearAllChildren();
                    Model.PrimaryPart = v716;
                    v717.Parent = Model;
                    v716.Anchored = true;
                    v716.CanCollide = false;
                    v716.Parent = Model;

                    if u710.Cyborg then
                        local v718 = Character:FindFirstChild("Left ArmL") or Character:FindFirstChild("Right ArmR");

                        if v718 then
                            v718 = v718:GetAttribute("Skin");
                        end;

                        local v719 = v718 and game.ReplicatedStorage.Resources:FindFirstChild("WeaponSkins") and game.ReplicatedStorage.Resources.WeaponSkins:FindFirstChild(v718);
                        local v720 = (v719 and v719:FindFirstChild("CyborgArms") or game.ReplicatedStorage.Resources.CyborgArms):Clone();
                        v720.Name = "Cyborgarm";
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v716;
                        Weld.Part1 = v720.Outer;
                        Weld.Parent = v720;
                        v720.Parent = Model;
                        v716.Transparency = 1;
                    end;

                    local v721 = not u710.Cyborg and game:GetService("CollectionService"):HasTag(Character, "HalloweenSkeleton") and workspace.Thrown:FindFirstChild("Skeleton_" .. Character.Name);

                    if v721 then
                        v721 = v721:FindFirstChild(v.Name);
                    end;

                    if v721 then
                        local v722 = v721:Clone();
                        v722.Anchored = false;
                        v722.CanCollide = false;
                        v722.CanQuery = false;
                        v722.CanTouch = false;
                        v722.Massless = true;
                        v722.Transparency = 0;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v716;
                        Weld.Part1 = v722;
                        Weld.C0 = v.CFrame:ToObjectSpace(v721.CFrame);
                        Weld.Parent = v722;
                        v722.Parent = Model;
                        v716.Transparency = 1;
                    end;

                    table.insert(u715, Model);
                end;

                local u723 = sfx({
                    SoundId = u710.Cyborg and "rbxassetid://12543824789" or (u710.Hunter and "rbxassetid://12460280435" or "rbxassetid://10471953199"),
                    Parent = HumanoidRootPart,
                    PlaybackSpeed = u710.Cyborg and 3.5 or 1,
                    Volume = u710.Cyborg and 3 or 2
                });
                u723:Play();
                local u724 = 0;
                local u725 = {};
                local u726 = false;
                local u727 = false;
                local RidePart = require(game.ReplicatedStorage.Destruction).RidePart;
                local TweenInfo_new_ret = TweenInfo.new(0.01, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);

                local function a(p728, p729, p730, p731) -- Line: 4804
                    -- upvalues: u710 (copy), legacy (ref)
                    if u710.Cyborg then
                        return;
                    end;

                    local Attachment = Instance.new("Attachment");
                    Attachment.Position = p731;
                    Attachment.Name = "WindTrail";
                    Attachment.Parent = p728;
                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.Position = p731 - Vector3.new(0, u710.Hunter and -0.75 or 0.2, 0);
                    Attachment2.Name = "WindTrail";
                    Attachment2.Parent = p728;
                    table.insert(p729, Attachment);
                    table.insert(p729, Attachment2);
                    local v732 = legacy[u710.Hunter and "WaterTrailEnd" or "Trail"]:Clone();
                    v732.Attachment0 = Attachment;
                    v732.Attachment1 = Attachment2;
                    v732.Enabled = true;

                    if u710.Hunter then
                        v732.Lifetime = 0.25;
                    end;

                    v732.Parent = Attachment;
                    table.insert(p730, v732);
                end;

                local function cleartrails(p733, p734) -- Line: 4836
                    for _, v in pairs(p733) do
                        v:Destroy();
                    end;

                    table.clear(p733);
                    table.clear(p734);
                end;

                local function punch(p735, p736, p737, p738, p739, p740, p741, p742, p743, p744, p745, p746) -- Line: 4844
                    -- upvalues: bezier (ref), ts (ref), TweenInfo_new_ret (copy), u727 (ref), rnum (ref), u710 (copy), cleartrails (copy), u725 (copy), u726 (ref)
                    tick();
                    local v747 = true;
                    local v748 = 0;
                    local v749 = 0;
                    local v750 = nil;
                    local v751 = 0;

                    while v747 do
                        v748 = v748 + v749;

                        while v748 >= 0.016666666666666666 do
                            if p735.Parent ~= workspace.Thrown then
                                p735.Parent = workspace.Thrown;
                            end;

                            local v752 = bezier(v751, p739, p740, p741.p);
                            local v753 = bezier(v751 + 1, p739, p740, p741.p);
                            local v754 = CFrame.new(v752, v753) * CFrame.Angles(1.5707963267948966, 0, 0);

                            if p745 then
                                v750 = v754;
                            else
                                ts:Create(p736, TweenInfo_new_ret, {
                                    CFrame = v754
                                }):Play();
                            end;

                            v751 = v751 + p744;

                            if v751 >= 1 then
                                v747 = false;
                            end;

                            v748 = v748 - 0.016666666666666666;

                            if not v747 then
                                break;
                            end;
                        end;

                        if v750 then
                            p736.CFrame = p745.CFrame * p746 * v750;
                        end;

                        v749 = game:GetService("RunService").RenderStepped:wait();
                    end;

                    if not u727 then
                        u727 = true;
                    end;

                    local _ = p736.CFrame;
                    local v755 = game.ReplicatedStorage.Resources.Ring:Clone();
                    v755.Size = Vector3.new(1, 0.9, 1);
                    v755.CFrame = p742;
                    v755.Transparency = 0.4;
                    local CFrame_new_ret = CFrame.new(v755.Position, p743.p);
                    local CFrame_Angles = CFrame.Angles;
                    local v756 = rnum(-360, 360);
                    v755.CFrame = CFrame_new_ret * CFrame_Angles(1.5707963267948966, math.rad(v756), 0);

                    if u710.Hunter then
                        v755.Color = Color3.fromRGB(84, 133, 240);
                        v755.Transparency = 0.5;
                        v755.Size = Vector3.new(1, 0.3, 1);
                    end;

                    if u710.Cyborg then
                        v755.Color = Color3.fromRGB(255, 92, 28);
                        v755.CFrame = v755.CFrame * CFrame.new(0, -0.55, 0);
                    end;

                    if p745 then
                        v755.CFrame = p745.CFrame * p746 * v755.CFrame;
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Part0 = p745;
                        WeldConstraint.Part1 = v755;
                        WeldConstraint.Parent = v755;
                        v755.Anchored = false;
                    end;

                    v755.Parent = workspace.Thrown;
                    ts:Create(v755, TweenInfo.new(0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = Vector3.new(2.2, 0.1, 2.2),
                        Transparency = 1
                    }):Play();
                    game:service("Debris"):AddItem(v755, 0.35);

                    if u710.Hunter then
                        for _, v in pairs(p738) do
                            v.Enabled = false;
                        end;

                        for _, v in pairs(p737) do
                            local WorldCFrame = v.WorldCFrame;
                            v.Parent = p745 or workspace.Terrain;
                            v.WorldCFrame = WorldCFrame;
                        end;

                        task.delay(1, cleartrails, p737, p738);
                    end;

                    if u710.Cyborg then
                        for _, child in pairs(p735:GetChildren()) do
                            if child.Name == "Cyborgarm" then
                                local Attachment = child.Outer.Attachment;
                                table.insert(u725, Attachment);
                                local WorldCFrame = Attachment.WorldCFrame;
                                Attachment.Parent = p745 or workspace.Terrain;
                                Attachment.WorldCFrame = WorldCFrame;

                                for _, child2 in pairs(Attachment:GetChildren()) do
                                    child2.Enabled = false;
                                end;

                                local A0 = child.Outer.A0;
                                table.insert(u725, A0);
                                local WorldCFrame2 = A0.WorldCFrame;
                                A0.Parent = p745 or workspace.Terrain;
                                A0.WorldCFrame = WorldCFrame2;

                                for _, child2 in pairs(A0:GetChildren()) do
                                    if child2:IsA("Trail") then
                                        child2.Enabled = false;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    if u726 then
                        for _, v in pairs(u725) do
                            v:Destroy();
                        end;
                    end;

                    p735:Destroy();
                end;

                local u757 = nil;
                u757 = loop(function() -- Line: 4971
                    -- upvalues: Bind (copy), Character (copy), ts (ref), u723 (copy), u714 (copy), u725 (copy), u726 (ref), u757 (ref), u724 (ref), HumanoidRootPart (copy), incam (ref), u715 (copy), RidePart (copy), u710 (copy), a (copy), rnum (ref), ray (ref), punch (copy)
                    if not (Bind.Parent and Character.Parent) then
                        ts:Create(u723, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 0
                        }):Play();

                        for _, v in pairs(u714) do
                            ts:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 0
                            }):Play();
                        end;

                        for _, v in pairs(u725) do
                            v:Destroy();
                        end;

                        u726 = true;

                        return u757();
                    end;

                    u723.PlaybackSpeed = 1 - (Bind:GetAttribute("Delay") or 0);

                    if tick() - u724 > Bind:GetAttribute("Delay") / 1.25 then
                        local Attribute = Bind:GetAttribute("Times");

                        if not (Attribute and (HumanoidRootPart and HumanoidRootPart.Parent)) then
                            ts:Create(u723, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Volume = 0
                            }):Play();

                            for _, v in pairs(u714) do
                                ts:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Transparency = 0
                                }):Play();
                            end;

                            for _, v in pairs(u725) do
                                v:Destroy();
                            end;

                            u726 = true;

                            return u757();
                        end;

                        if incam(HumanoidRootPart.Position) then
                            for i = 1, Attribute or 2 do
                                local v758 = u715[math.random(1, 2)]:Clone();
                                local PrimaryPart = v758.PrimaryPart;
                                PrimaryPart.CFrame = Character[PrimaryPart.Name].CFrame;
                                local v759, v760 = RidePart(HumanoidRootPart.Position);
                                local v761;

                                if v759 then
                                    v760 = v760:Inverse();
                                    PrimaryPart:SetAttribute("RideOwn", true);
                                    v761 = i;

                                    for _, descendant in v758:GetDescendants() do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.LockedToPart = true;
                                        end;
                                    end;
                                else
                                    v761 = i;
                                end;

                                if u710.Cyborg then
                                    PrimaryPart.CFrame = PrimaryPart.CFrame - Character.PrimaryPart.CFrame.lookVector * 1;
                                end;

                                local v762 = {};
                                local v763 = {};
                                a(PrimaryPart, v762, v763, Vector3.new(0.5, 0.5, 0.5));
                                a(PrimaryPart, v762, v763, Vector3.new(-0.5, 0.5, -0.5));
                                a(PrimaryPart, v762, v763, Vector3.new(-0.5, 0.5, 0.5));
                                a(PrimaryPart, v762, v763, Vector3.new(0.5, 0.5, -0.5));
                                local v764 = 0.1;
                                local Position = PrimaryPart.Position;
                                local v765 = HumanoidRootPart.CFrame * CFrame.new(rnum(-(Attribute + 1), Attribute + 1), rnum(-Attribute, Attribute), 0);
                                local v766 = v765 + HumanoidRootPart.CFrame.lookVector * 7;
                                local v767, v768 = ray({
                                    orig = v765.p,
                                    dir = (v766.p - v765.p).unit * 9,
                                    Ignore = { workspace.Thrown, Character }
                                });

                                if v767 then
                                    v766 = CFrame.new(v768);
                                end;

                                local v769 = Bind:GetAttribute("Boros") and 2 or 1;
                                local v770 = u710.Hunter and 0.5 or v769;

                                if u710.Cyborg then
                                    v770 = 0.3;
                                    v764 = 0.2;
                                end;

                                local p = (CFrame.new((Position + v766.p) / 2, HumanoidRootPart.CFrame.p) * CFrame.new(rnum(-6, 6) * v770, rnum(-4, 4) * v770, 0)).p;

                                if v767 then
                                    p = (CFrame.new((Position + v766.p) / 2, HumanoidRootPart.CFrame.p) * CFrame.new(rnum(-6, 6) * v770, rnum(-4, 4) * v770, 0)).p;
                                    v764 = 0.15;
                                end;

                                task.spawn(punch, v758, PrimaryPart, v762, v763, Position, p, v766, v766, v765, v764, v759, v760);
                            end;
                        end;

                        u724 = tick();
                    end;
                end, 85);

                return CONTINUE;
            end,

            RobotCircles = function(p771, p772, p773, p774) -- Line: 5085, Name: RobotCircles
                -- upvalues: ts (copy), CONTINUE (copy)
                local Character = p771.Character;
                local v775 = game.ReplicatedStorage.Resources["Robot Ultimate"];
                local u776 = {};
                local u777 = false;

                local function fo() -- Line: 5093
                    -- upvalues: Character (copy), u777 (ref), u776 (copy), ts (ref)
                    for _, child in pairs(Character:GetChildren()) do
                        if child.Name == "AbsoluteImmortal" and child:GetAttribute("clashframes") then
                            u777 = true;

                            for _, v in pairs(u776) do
                                ts:Create(v, TweenInfo.new(0.15000000000000002, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Transparency = 1
                                }):Play();
                            end;

                            return true;
                        end;
                    end;
                end;

                for _, v in pairs({ "Left Arm", "Right Arm" }) do
                    local v778 = Character:FindFirstChild(v);

                    if fo() then
                        return;
                    end;

                    local u779 = v775.Ring:Clone();
                    u779.Transparency = 1;
                    u779.Anchored = false;
                    u779.CanCollide = false;
                    u779.CanTouch = false;
                    u779.CanQuery = false;
                    u779.Massless = true;
                    u779.Parent = workspace.Thrown;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v778;
                    Weld.Part1 = u779;
                    Weld.Parent = u779;
                    Weld.C0 = CFrame.new(
                        0.0352630615,
                        0.0264587402,
                        -0.0339279175,
                        0.965558112,
                        -0.0318809822,
                        -0.258226991,
                        0.0586528443,
                        0.993589401,
                        0.0966441631,
                        0.253490448,
                        -0.108461298,
                        0.961238205
                    );
                    ts:Create(u779, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 0.4
                    }):Play();
                    task.delay(0.7000000000000001, function() -- Line: 5136
                        -- upvalues: u779 (copy)
                        u779:Destroy();
                    end);
                    task.delay(0.3, function() -- Line: 5139
                        -- upvalues: u777 (ref), ts (ref), Weld (copy), u779 (copy)
                        if u777 then
                            return;
                        end;

                        ts:Create(Weld, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            C0 = Weld.C0 * CFrame.new(0, -1, 0)
                        }):Play();
                        task.delay(0.25, function() -- Line: 5144
                            -- upvalues: u777 (ref), ts (ref), u779 (ref)
                            if u777 then
                                return;
                            end;

                            ts:Create(u779, TweenInfo.new(0.15000000000000002, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end);
                    end);
                end;

                return CONTINUE;
            end,

            TweenRoot = function(u780, p781, p782, p783) -- Line: 5158, Name: TweenRoot
                -- upvalues: ts (copy), Shared (copy), plr (copy), CONTINUE (copy)
                u780.Root:SetAttribute("TweenId", math.random(1, 2000000000));
                local Attribute = u780.Root:GetAttribute("TweenId");
                local u784 = u780.Given or Instance.new("CFrameValue");
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u785, u786;

                if u780.NoRide then
                    u785 = nil;
                    u786 = nil;
                else
                    u785, u786 = Destruction.RideOf(u780.Root);
                end;

                local u787 = u785 and u786:Inverse();

                if not u780.Given then
                    u784.Value = u780.StartCFrame or u780.Root.CFrame;
                    ts:Create(u784, TweenInfo.new(u780.Time, u780.TweenStyle or Enum.EasingStyle.Quad, u780.Style or Enum.EasingDirection.In), {
                        Value = u780.CFrame
                    }):Play();
                end;

                local Root = u780.Root;
                local u788 = nil;
                local Parent = Root.Parent;

                local function upd(p789) -- Line: 5180
                    -- upvalues: u780 (copy), Attribute (copy), Parent (copy), u788 (ref), u784 (copy), u785 (ref), Destruction (copy), u786 (ref), u787 (ref), upd (copy), Root (copy)
                    if u780.Root.Parent:FindFirstChild("zombiereviveforcefully") or (u780.Root:GetAttribute("TweenId") ~= Attribute or (not Parent or (Parent:GetAttribute("BreakJointed") or Parent:FindFirstChild("StopTween")))) then
                        return u788:Disconnect();
                    end;

                    if u780.bind and not u780.bind.Parent then
                        return u788:Disconnect();
                    end;

                    local Value = u784.Value;
                    local CFrame2 = u780.CFrame;

                    if not (u785 or (not u780.Exit or (u780.Frozen or u780.NoRide))) then
                        local v790, v791 = Destruction.RidePart(Value.Position);

                        if v790 and v791 then
                            local v792 = v791:Inverse();
                            u785 = v790;
                            u786 = v791;
                            u787 = v792;

                            if u788 then
                                u788:Disconnect();
                            end;

                            u788 = Destruction.RideStep(Parent, upd);
                        end;
                    end;

                    if u785 then
                        local v793 = u780.Frozen or (Destruction.RideFrame(u785) or u786) * u787;
                        Value = v793 * Value;

                        if CFrame2 then
                            CFrame2 = v793 * CFrame2;
                        end;

                        if u780.Exit and not (u780.Frozen or Destruction.RidePart(Value.Position)) then
                            u780.Frozen = v793;

                            if Destruction.RideRelease then
                                Destruction.RideRelease(Parent, u780.Time + 1);
                            end;

                            local v794;

                            if typeof(u780.CFrame) == "CFrame" then
                                v794 = (v793 * u780.CFrame).Position;
                            else
                                v794 = false;
                            end;

                            if v794 then
                                v794 = v794 - Value.Position;
                            end;

                            if v794 and v794.Magnitude > 0.5 then
                                local v795 = { Parent };

                                for _, v in { "Live", "Thrown" } do
                                    local v796 = workspace:FindFirstChild(v);

                                    if v796 then
                                        table.insert(v795, v796);
                                    end;
                                end;

                                if Destruction.Passable then
                                    Destruction.Passable(v795);
                                end;

                                local RaycastParams_new_ret = RaycastParams.new();
                                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                RaycastParams_new_ret.FilterDescendantsInstances = v795;
                                RaycastParams_new_ret.RespectCanCollide = true;
                                local v797 = workspace:Raycast(Value.Position, v794, RaycastParams_new_ret);

                                if v797 then
                                    u780.Stop = v797.Position - v794.Unit * 3;
                                    u780.StopDir = v794.Unit;
                                end;
                            end;
                        end;

                        if u780.Stop and (Value.Position - u780.Stop):Dot(u780.StopDir) > 0 then
                            Value = Value - Value.Position + u780.Stop;
                        end;
                    end;

                    if u780.LookAtPart then
                        local Unit = (u780.LookAtPart.Position * Vector3.new(1, 0, 1) - Value.Position * Vector3.new(1, 0, 1)).Unit;

                        if Unit.X == Unit.X then
                            Root.CFrame = CFrame.new(Value.Position, Value.Position + Unit * 5);
                        end;
                    elseif u780.LookAt then
                        local Unit = (CFrame2.Position * Vector3.new(1, 0, 1) - Value.Position * Vector3.new(1, 0, 1)).Unit;

                        if Unit.X == Unit.X then
                            Root.CFrame = CFrame.new(Value.Position, Value.Position + Unit * 5);
                        end;
                    else
                        if not u780.KeepRotation then
                            local v798 = { Root.CFrame:GetComponents() };
                            local Y = Value.Y;
                            local Z = Value.Z;
                            v798[1] = Value.X;
                            v798[2] = Y;
                            v798[3] = Z;
                            Value = CFrame.new(unpack(v798));
                        end;

                        if u780.Model then
                            Parent:PivotTo(Value);

                            return;
                        end;

                        Root.CFrame = Value;
                    end;
                end;

                if (u785 or u780.NoRide) and Parent then
                    u788 = Destruction.RideStep(Parent, upd);
                else
                    u788 = game:GetService("RunService").Heartbeat:Connect(upd);
                end;

                if u780.Break then
                    task.delay(u780.Time - 0.035, function() -- Line: 5277
                        -- upvalues: Shared (ref), u780 (copy)
                        Shared.repfire({
                            Effect = "BreakJoints",
                            Name = u780.Root.Parent.Name,
                            Hit = u780.Root.Parent,
                            Break = u780.Break
                        });
                    end);
                end;

                local u799 = false;

                if u780.Camerashake and (plr.Character and (plr.Character.PrimaryPart and (plr.Character.PrimaryPart.Position - Root.Position).Magnitude <= 100)) then
                    local Camerashake = u780.Camerashake;
                    local u800 = tick();
                    task.spawn(function() -- Line: 5291
                        -- upvalues: Camerashake (copy), u799 (ref), u800 (copy), u780 (copy), Shared (ref)
                        while task.wait(Camerashake.Interval) and (not u799 and tick() - u800 < u780.Time) do
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = Camerashake.Intensity
                            });
                        end;
                    end);
                end;

                task.delay(u780.Time, function() -- Line: 5299
                    -- upvalues: u799 (ref), u788 (ref), u784 (copy)
                    u799 = true;
                    u788:Disconnect();
                    u784:Destroy();
                end);

                return CONTINUE;
            end,

            BreakJoints = function(p801, p802, p803, p804) -- Line: 5309, Name: BreakJoints
                -- upvalues: plr (copy), rnum (copy), ray (copy), CONTINUE (copy)
                local Name = p801.Name;
                local Hit = p801.Hit;
                local v805 = game.ReplicatedStorage.Clones:FindFirstChild(Name) or workspace.Thrown:FindFirstChild(Name);

                if not (v805 and (Name ~= plr.Name and (Hit.Parent and Hit.Parent.Parent))) then
                    return;
                end;

                local v806 = game:GetService("Players"):FindFirstChild(Name);

                if not (v806 and (v806:GetAttribute("Character") == "Zombie" and Hit:GetAttribute("hasntbrokenyet") ~= false)) then
                    local u807;

                    if plr.Character == Hit then
                        u807 = Hit;
                    else
                        u807 = v805:Clone();
                        task.delay(3.25, function() -- Line: 5329
                            -- upvalues: u807 (ref)
                            u807:Destroy();
                        end);
                        u807.Humanoid.Health = 0;
                        u807:SetPrimaryPartCFrame(Hit.Torso.CFrame);
                        local AtmosCleaveFinisherSFX = Hit:FindFirstChild("AtmosCleaveFinisherSFX", true);

                        if AtmosCleaveFinisherSFX then
                            AtmosCleaveFinisherSFX.Parent = u807.Torso;
                        end;

                        local u808 = {};

                        for _, descendant in pairs(Hit:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                if descendant.Transparency < 1 then
                                    table.insert(u808, descendant);
                                end;

                                descendant.Transparency = 1;
                                descendant.CanCollide = false;
                                descendant.CollisionGroup = "nocol";

                                if descendant.Name == "Head" then
                                    task.spawn(function() -- Line: 5353
                                        -- upvalues: u807 (ref), descendant (copy), Hit (copy), u808 (copy)
                                        local v809 = tick();
                                        local Head = u807.Head;

                                        while task.wait() do
                                            if tick() - v809 >= 5 then
                                                task.delay(3, function() -- Line: 5360
                                                    -- upvalues: Hit (ref), u808 (ref)
                                                    if Hit.Parent then
                                                        local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(Hit);

                                                        if PlayerFromCharacter and (PlayerFromCharacter:GetAttribute("DiedTime") or 0) >= 2 then
                                                            return;
                                                        end;

                                                        for _, v in pairs(u808) do
                                                            v.Transparency = 0;
                                                        end;
                                                    end;
                                                end);

                                                return;
                                            end;

                                            descendant.CFrame = Head.CFrame;
                                        end;
                                    end);
                                end;
                            end;
                        end;

                        u807.Parent = workspace.Thrown;
                        local u810 = u807;

                        for _, descendant in pairs(u810:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = false;
                                task.delay(0.03, function() -- Line: 5388
                                    -- upvalues: descendant (copy), u810 (ref)
                                    if descendant.Name:find("Leg") or descendant.Name:find("Arm") then
                                        local Part = Instance.new("Part");
                                        Part.Anchored = false;
                                        Part.Size = descendant.Size * 0.7;
                                        Part.CFrame = descendant.CFrame;
                                        Part.Transparency = 1;
                                        Part.Name = "coll";
                                        Part.CollisionGroup = "nocol";
                                        descendant.CollisionGroup = "playercol";
                                        local Weld = Instance.new("Weld");
                                        Weld.Part0 = descendant;
                                        Weld.Name = "notit";
                                        Weld.Part1 = Part;
                                        Weld.Parent = descendant;
                                        Part.Parent = u810;
                                    end;
                                end);

                                if descendant.Transparency < 1 then
                                    descendant.CanCollide = true;
                                end;
                            end;
                        end;

                        for _, descendant in pairs(u810:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") then
                                descendant:Destroy();
                            end;
                        end;

                        u810:BreakJoints();

                        for _, descendant in pairs(u810:GetDescendants()) do
                            if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                descendant:Destroy();
                            end;
                        end;
                    end;

                    for _, child in pairs(u807:GetChildren()) do
                        if child:IsA("Part") and child.Name ~= "coll" then
                            local u811 = child.Name:find("Head") or child.Name:find("Leg") or (child.Name:find("Arm") or child.Name == "Torso");

                            if u811 then
                                child.CanCollide = true;
                                child.CollisionGroup = "playercol";
                            end;

                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                            BodyVelocity.Velocity = CFrame.new(child.Position, p801.Break).LookVector * rnum(50, 95) * (p801.Speed or 1);
                            BodyVelocity.Velocity = BodyVelocity.Velocity * Vector3.new(1, 0, 1);
                            local Velocity = BodyVelocity.Velocity;
                            local v812 = p801.Add or rnum(35, 50);
                            BodyVelocity.Velocity = Velocity + Vector3.new(0, v812, 0);

                            if child.Name == "Head" and p801.KeepHead then
                                BodyVelocity.Velocity = Vector3.new();
                            end;

                            if not (child.Name:find("Leg") and p801.KeepLegs) then
                                BodyVelocity.Parent = child;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            end;

                            task.delay(p801.Wait or 0.4, function() -- Line: 5450
                                -- upvalues: u811 (copy), ray (ref), child (copy)
                                if u811 then
                                    local v813 = tick();

                                    repeat
                                        task.wait();
                                    until tick() - v813 > 5 or ray({
                                        dir = Vector3.new(0, -2, 0),
                                        orig = child.Position
                                    });

                                    if tick() - v813 > 5 then
                                        return;
                                    end;

                                    child.Velocity = Vector3.new();

                                    if child.Name == "Head" then
                                        shared.sfx({
                                            SoundId = "rbxassetid://9114483465",
                                            Volume = 2,
                                            Parent = child
                                        }):Play();
                                    end;

                                    shared.sfx({
                                        Volume = 0.4,
                                        SoundId = ({ "rbxassetid://9113542856", "rbxassetid://9113540448", "rbxassetid://9113540448" })[math.random(1, 3)],
                                        Parent = child
                                    }):Resume();
                                    shared.sfx({
                                        Volume = 0.45,
                                        SoundId = ({ "rbxassetid://11714811219", "rbxassetid://11714811286", "rbxassetid://11714811320" })[math.random(1, 3)],
                                        Parent = child
                                    }):Play();
                                end;
                            end);
                        end;
                    end;

                    return CONTINUE;
                end;
            end,

            Backhand = function(p814, p815, p816, p817) -- Line: 5489, Name: Backhand
                -- upvalues: Shared (copy), CONTINUE (copy)
                local u818 = game.ReplicatedStorage.Resources.Ring:Clone();
                task.delay(p814.Time or 0.3, function() -- Line: 5492
                    -- upvalues: u818 (copy)
                    u818:Destroy();
                end);

                if p814.Look then
                    p814.CFrame = p814.Look.CFrame;
                    p814.Origin = p814.Look.CFrame + p814.Look.CFrame.lookVector;

                    if p814.Forward then
                        p814.CFrame = p814.CFrame + p814.Look.CFrame.lookVector * p814.Forward;
                    end;
                end;

                if p814.Color then
                    u818.Color = p814.Color;
                end;

                u818.Transparency = p814.Transparency or 0;
                u818.Size = Vector3.new(p814.Size or 2.589, p814.Initial or 0.896, p814.Size or 2.589);
                u818.CFrame = CFrame.new(p814.CFrame.p, p814.Part and p814.Part.CFrame.p or p814.Origin.p) * CFrame.Angles(1.5707963267948966, 0, 0);
                u818.Parent = workspace.Thrown;

                if not p814.Add or p814.Add ~= p814.Add then
                    p814.Add = 1;
                end;

                p814.Add = math.clamp(p814.Add, 0, 400);
                local v819 = {
                    Transparency = 1,
                    Size = Vector3.new(9.874 * p814.Add, p814.NoScaleY and (u818.Size.Y or 0.1) or 0.1, 9.874 * p814.Add)
                };
                local Down = p814.Down;

                if Down and Down == Down then
                    local Position = u818.Position;
                    local math_clamp_ret = math.clamp(Down.X, -300, 300);
                    local math_clamp_ret2 = math.clamp(Down.Y, -300, 300);
                    local math_clamp_ret3 = math.clamp(Down.Z, -300, 300);
                    v819.Position = Position + Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
                end;

                Shared.RideTween(u818, TweenInfo.new(p814.Time or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v819);

                return CONTINUE;
            end
        };
        local u821 = 0;
        local u822 = 0;
        local u823 = nil;
        local u824 = nil;
        local u825 = nil;

        local function u830(p826, p827) -- Line: 5533
            -- upvalues: plr (copy), u822 (ref), u823 (ref), u821 (ref), u824 (ref), u825 (ref)
            if plr:GetAttribute("S_RemoveCameraShake") and not p827 then
                return;
            end;

            if plr:GetAttribute("S_ReducedCamshake") and not p827 then
                p826 = p826 / 2;
            end;

            if not p827 then
                p826 = p826 * (plr:GetAttribute("S_ShakeScale") or 1);
            end;

            local v828 = math.random(1, 2) == 1 and -1 or 1;
            u822 = u822 + math.clamp(p826, 0, 25) * 38 * v828;

            if u823 then
                return;
            end;

            u823 = game:GetService("RunService").RenderStepped:Connect(function(p829) -- Line: 5556
                -- upvalues: u822 (ref), u821 (ref), u824 (ref), u825 (ref), u823 (ref)
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local math_min_ret = math.min(p829, 0.03333333333333333);
                u822 = u822 + (u821 * -600 - u822 * 18) * math_min_ret;
                u821 = u821 + u822 * math_min_ret;
                local CFrame2 = workspace_CurrentCamera.CFrame;

                if u824 and ((CFrame2.Position - u824.Position).Magnitude < 0.001 and (CFrame2.LookVector:Dot(u824.LookVector) > 0.9999 and CFrame2.UpVector:Dot(u824.UpVector) > 0.9999)) then
                    CFrame2 = CFrame2 * u825:Inverse();
                end;

                if math.abs(u821) >= 0.02 or math.abs(u822) >= 0.5 then
                    u825 = CFrame.Angles(0, 0, (math.rad(u821)));
                    workspace_CurrentCamera.CFrame = CFrame2 * u825;
                    u824 = workspace_CurrentCamera.CFrame;

                    return;
                end;

                u821 = 0;
                u822 = 0;
                u824 = nil;
                u825 = nil;
                workspace_CurrentCamera.CFrame = CFrame2;
                u823:Disconnect();
                u823 = nil;
            end);
        end;

        shared.addtilt = u830;

        function v820.Camshake(u831, p832, p833, p834) -- Line: 5585
            -- upvalues: incam (copy), u830 (copy), CONTINUE (copy)
            if u831.OnScreenOnly and (u831.RealPart and not incam(u831.RealPart.PrimaryPart.Position)) then
                return;
            end;

            if u831.Last and typeof(u831.Last) ~= "number" then
                u831.Last = nil;
            end;

            local u835;

            if typeof(u831.Tilt) == "number" and u831.Tilt > 0 then
                u835 = u831.Tilt;
            else
                u835 = false;
            end;

            if typeof(u831.Hold) == "number" then
                task.spawn(function() -- Line: 5621
                    -- upvalues: u831 (copy), u835 (ref), u830 (ref)
                    local v836 = tick();
                    local v837 = 0;

                    while true do
                        local shared_addshake = shared.addshake;

                        if shared_addshake then
                            shared_addshake(u831.Intensity);
                        end;

                        if u835 and v837 % 8 == 0 then
                            u830(u835);
                        end;

                        v837 = v837 + 1;
                        task.wait(0.016666666666666666);

                        if tick() - v836 >= u831.Hold then
                            return;
                        end;
                    end;
                end);

                return;
            end;

            if not u831.Last then
                if not u831.LastOnly then
                    shared.addshake(u831.Intensity, u831.IgnoreReduced, u831.Fast);
                end;

                if u835 then
                    u830(u835, u831.IgnoreReduced);
                end;

                return CONTINUE;
            end;

            task.spawn(function() -- Line: 5640
                -- upvalues: u831 (copy), u835 (ref), u830 (ref)
                for i = 1, u831.Last / 0.03 do
                    local shared_addshake = shared.addshake;

                    if shared_addshake then
                        shared_addshake(u831.Intensity);
                    end;

                    if u835 and i % 4 == 1 then
                        u830(u835);
                        u835 = u835 * 0.66;
                    end;

                    local v838 = u831;
                    v838.Intensity = v838.Intensity * 0.9;
                    task.wait(0.03);
                    local _ = i;
                end;
            end);
        end;

        function v820.BodyGyro(u839, p840, p841, p842) -- Line: 5667
            -- upvalues: uis__1063 (copy), CONTINUE (copy)
            local char = u839.char;
            local Bind = u839.Bind;
            local PrimaryPart = char.PrimaryPart;
            local v843 = PrimaryPart:FindFirstChildOfClass("BodyGyro");

            if v843 then
                v843:Destroy();
            end;

            local BodyGyro = Instance.new("BodyGyro");
            BodyGyro.Name = "BODYGYRO";
            BodyGyro.D = u839.Dampening or 250;
            BodyGyro.MaxTorque = Vector3.new(1, 1, 1) * (1 / 0);
            local u844;

            if u839.Server then
                u844 = nil;
            else
                u844 = Instance.new("BodyVelocity");
                u844.MaxForce = Vector3.new(40000000, 40000000, 40000000);

                if u839.NoY then
                    u844.MaxForce = u844.MaxForce * Vector3.new(1, 0, 1);
                end;

                u844.Velocity = Vector3.new();
                u844.Parent = char.Torso;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local Y = workspace_CurrentCamera.CFrame.LookVector.Y;
            local Mouse = game.Players.LocalPlayer:GetMouse();
            local math_atan2_ret = math.atan2(-PrimaryPart.CFrame.LookVector.X, -PrimaryPart.CFrame.LookVector.Z);
            local math_clamp_ret = math.clamp(PrimaryPart.CFrame.LookVector.Y, -1, 1);
            local math_asin_ret = math.asin(math_clamp_ret);
            local u845 = false;
            local u846 = 0;
            local u847 = tick();

            if u839.Trackmouse then
                game.Players.LocalPlayer:SetAttribute("TrackSession", u847);
            end;

            local u848 = 0;
            local u849 = 0;
            local u850 = 0;
            local u851 = 0;
            local u852;

            if u839.Trackmouse then
                u852 = uis__1063.InputChanged:Connect(function(p853, p854) -- Line: 5708
                    -- upvalues: u850 (ref), u851 (ref), u848 (ref), u849 (ref)
                    if p854 then
                        return;
                    end;

                    if p853.UserInputType ~= Enum.UserInputType.Touch then
                        if p853.KeyCode == Enum.KeyCode.Thumbstick2 then
                            u848 = p853.Position.X;
                            u849 = p853.Position.Y;
                        end;

                        return;
                    end;

                    u850 = u850 + p853.Delta.X;
                    u851 = u851 + p853.Delta.Y;
                end);
            else
                u852 = nil;
            end;

            BodyGyro.CFrame = CFrame.new(PrimaryPart.Position, PrimaryPart.Position + PrimaryPart.CFrame.LookVector);
            local u855 = nil;
            u855 = game:GetService("RunService").Stepped:Connect(function(p856, p857) -- Line: 5724
                -- upvalues: PrimaryPart (copy), Bind (copy), BodyGyro (copy), u844 (ref), u839 (copy), uis__1063 (ref), u852 (ref), u855 (ref), u847 (copy), u845 (ref), u846 (ref), workspace_CurrentCamera (copy), math_atan2_ret (ref), math_asin_ret (ref), u848 (ref), u849 (ref), u850 (ref), u851 (ref), Mouse (copy), Y (ref)
                if not (PrimaryPart.Parent and (Bind.Parent and not (Bind and (Bind.Parent and Bind:GetAttribute("finished"))))) then
                    BodyGyro:Destroy();

                    if u844 then
                        u844:Destroy();
                    end;

                    if u839.Trackmouse then
                        uis__1063.MouseBehavior = Enum.MouseBehavior.Default;
                    end;

                    if u852 then
                        u852:Disconnect();
                    end;

                    return u855:Disconnect();
                end;

                if u839.Trackmouse then
                    if game.Players.LocalPlayer:GetAttribute("TrackSession") ~= u847 then
                        uis__1063.MouseBehavior = Enum.MouseBehavior.Default;

                        if u852 then
                            u852:Disconnect();
                        end;

                        return u855:Disconnect();
                    end;

                    local v858 = uis__1063:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or true;

                    if v858 ~= u845 and tick() - u846 >= 0.2 then
                        u845 = v858;
                        u846 = tick();
                        Bind:SetAttribute("Aiming", u845);

                        if u845 then
                            local LookVector = workspace_CurrentCamera.CFrame.LookVector;
                            math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
                            local math_clamp_ret2 = math.clamp(LookVector.Y, -1, 1);
                            local math_asin_ret2 = math.asin(math_clamp_ret2);
                            math_asin_ret = math.clamp(math_asin_ret2, -1.53588974175501, 0.7853981633974483);
                            Bind:SetAttribute("AimYaw", math_atan2_ret);
                            Bind:SetAttribute("AimPitch", math_asin_ret);
                        else
                            uis__1063.MouseBehavior = Enum.MouseBehavior.Default;
                        end;
                    end;

                    if u845 then
                        uis__1063.MouseBehavior = Enum.MouseBehavior.LockCenter;
                        local MouseDelta = uis__1063:GetMouseDelta();
                        local v859 = MouseDelta.X * 0.01;
                        local v860 = MouseDelta.Y * 0.01;

                        if MouseDelta.Magnitude > 150 then
                            v859 = 0;
                            v860 = 0;
                        end;

                        local v861 = math.abs(u848) > 0.2 and u848 or 0;
                        local v862 = math.abs(u849) > 0.2 and u849 or 0;
                        local v863 = v859 + v861 * p857 * 2.6 + u850 * 0.01;
                        local v864 = v860 - v862 * p857 * 2.6 + u851 * 0.01;
                        u850 = 0;
                        u851 = 0;
                        local math_clamp_ret2 = math.clamp(v863, -0.12, 0.12);
                        local math_clamp_ret3 = math.clamp(v864, -0.12, 0.12);
                        math_atan2_ret = math_atan2_ret - math_clamp_ret2;
                        math_asin_ret = math.clamp(math_asin_ret - math_clamp_ret3, -1.53588974175501, 0.7853981633974483);
                        Bind:SetAttribute("AimYaw", math_atan2_ret);
                        Bind:SetAttribute("AimPitch", math_asin_ret);
                        local v865 = CFrame.new(PrimaryPart.Position) * CFrame.Angles(0, math_atan2_ret, 0) * CFrame.Angles(math_asin_ret, 0, 0);
                        BodyGyro.CFrame = BodyGyro.CFrame:Lerp(v865, (math.clamp(p857 * 14, 0, 1)));

                        return;
                    end;
                end;

                if Bind:GetAttribute("noshiftlockneeded") then
                    local Position = Mouse.Hit.Position;
                    local Vector3_new_ret = Vector3.new(Position.X - PrimaryPart.Position.X, 0, Position.Z - PrimaryPart.Position.Z);

                    if Vector3_new_ret.Magnitude > 0.05 then
                        local CFrame_new_ret = CFrame.new(PrimaryPart.Position, PrimaryPart.Position + Vector3_new_ret);
                        BodyGyro.CFrame = BodyGyro.CFrame:Lerp(CFrame_new_ret, (math.clamp(p857 * 35, 0, 1)));
                    end;

                    return;
                end;

                local NoLookY = u839.NoLookY;

                if u839.AngleCheck then
                    local math_asin_ret2 = math.asin(workspace.CurrentCamera.CFrame.lookVector.Y);
                    NoLookY = math.deg(math_asin_ret2) >= -70 and true or NoLookY;
                end;

                local Y2 = workspace_CurrentCamera.CFrame.LookVector.Y;
                local LookVector = workspace_CurrentCamera.CFrame.LookVector;
                local v866;

                if NoLookY then
                    v866 = Y or Y2;
                else
                    v866 = Y2;
                end;

                local CFrame_new_ret = CFrame.new(PrimaryPart.Position, PrimaryPart.Position + Vector3.new(LookVector.X, v866, LookVector.Z));

                if not NoLookY then
                    Y = Y2;
                end;

                BodyGyro.CFrame = CFrame_new_ret;
            end);
            BodyGyro.Parent = PrimaryPart;

            return CONTINUE;
        end;

        return v820;
    end)(), (function(...) -- Line: 5831
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local afterimagecache = Shared.afterimagecache;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local uis__1063 = Shared.uis__1063;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local sfx = Shared.sfx;
        local ray = Shared.ray;
        local v990 = {
            GammaPerspective = function(p867, p868, p869, p870) -- Line: 5852, Name: GammaPerspective
                -- upvalues: uis__1063 (copy), CONTINUE (copy)
                local char = p867.char;
                local Bind = p867.Bind;
                local PrimaryPart = char.PrimaryPart;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if char == game.Players.LocalPlayer.Character and PrimaryPart then
                    shared.SetCore(false, 3);
                    local RunService = game:GetService("RunService");
                    local TweenService = game:GetService("TweenService");
                    local u871 = tick();
                    game.Players.LocalPlayer:SetAttribute("PerspSession", u871);
                    local u872 = false;
                    local u873 = nil;
                    local u874 = 0;
                    local u875 = nil;
                    local u876 = nil;
                    local u877 = nil;
                    local u878 = nil;
                    local u879 = nil;
                    local u880 = 0;
                    local u881 = p867.intime or 0.5;
                    local u907 = (function(u882, u883, u884, u885, u886) -- Line: 5877, Name: createGammaHighlightTracker
                        local u887 = {};
                        local u888 = {};
                        local u889 = {};
                        local u890 = false;

                        local function dropHighlight(p891) -- Line: 5885
                            -- upvalues: u888 (copy), u885 (copy), u886 (copy)
                            local v892 = u888[p891];

                            if not v892 then
                                return;
                            end;

                            u888[p891] = nil;

                            if not v892.Parent then
                                v892:Destroy();

                                return;
                            end;

                            u885:Create(v892, TweenInfo.new(0.25), {
                                OutlineTransparency = 1
                            }):Play();
                            u886:AddItem(v892, 0.3);
                        end;

                        local function addTarget(u893) -- Line: 5907
                            -- upvalues: u890 (ref), u883 (copy), u887 (copy), u882 (copy)
                            if u890 or (u893 == u883 or (u887[u893] or u893.Parent ~= u882)) then
                                return;
                            end;

                            local u894 = {
                                humanoid = u893:FindFirstChildOfClass("Humanoid")
                            };
                            u887[u893] = u894;
                            u894.added = u893.ChildAdded:Connect(function(p895) -- Line: 5911
                                -- upvalues: u890 (ref), u887 (ref), u893 (copy), u894 (copy)
                                if not (u890 or (u887[u893] ~= u894 or not p895:IsA("Humanoid"))) then
                                    u894.humanoid = u893:FindFirstChildOfClass("Humanoid");
                                end;
                            end);
                            u894.removed = u893.ChildRemoved:Connect(function(p896) -- Line: 5916
                                -- upvalues: u890 (ref), u887 (ref), u893 (copy), u894 (copy)
                                if not (u890 or (u887[u893] ~= u894 or p896 ~= u894.humanoid)) then
                                    u894.humanoid = u893:FindFirstChildOfClass("Humanoid");
                                end;
                            end);
                        end;

                        u889[1] = u882.ChildAdded:Connect(addTarget);
                        u889[2] = u882.ChildRemoved:Connect(function(p897) -- Line: 5897, Name: removeTarget
                            -- upvalues: u887 (copy), dropHighlight (copy)
                            local v898 = u887[p897];

                            if v898 then
                                u887[p897] = nil;
                                v898.added:Disconnect();
                                v898.removed:Disconnect();
                            end;

                            dropHighlight(p897);
                        end);
                        local u899 = (-1 / 0);

                        for _, child in ipairs(u882:GetChildren()) do
                            addTarget(child);
                        end;

                        return {
                            update = function(p900) -- Line: 5930, Name: update
                                -- upvalues: u890 (ref), u899 (ref), u884 (copy), u887 (copy), u882 (copy), u888 (copy), u885 (copy), dropHighlight (copy)
                                if u890 or p900 < u899 then
                                    return;
                                end;

                                u899 = p900 + 0.05;
                                local CFrame2 = u884.CFrame;
                                local LookVector = CFrame2.LookVector;

                                for i, v in pairs(u887) do
                                    local humanoid = v.humanoid;
                                    local v901;

                                    if humanoid then
                                        v901 = i.PrimaryPart;
                                    else
                                        v901 = humanoid;
                                    end;

                                    local v902;

                                    if i.Parent == u882 and (humanoid and (humanoid.Parent == i and v901)) then
                                        local Position = v901.Position;
                                        local v903 = Position - CFrame2.Position;
                                        local v904 = v903:Dot(LookVector);
                                        local Magnitude = (v903 - LookVector * v904).Magnitude;
                                        local v905;
                                        v905, v902 = u884:WorldToViewportPoint(Position);

                                        if v904 > 0 then
                                            if v902 then
                                                v902 = Magnitude <= 150;
                                            end;
                                        else
                                            v902 = false;
                                        end;
                                    else
                                        v902 = false;
                                    end;

                                    if v902 then
                                        if not u888[i] then
                                            local Highlight = Instance.new("Highlight");
                                            Highlight.FillTransparency = 1;
                                            Highlight.OutlineTransparency = 1;
                                            Highlight.OutlineColor = Color3.new(1, 1, 1);
                                            Highlight.Parent = i;
                                            u888[i] = Highlight;
                                            u885:Create(Highlight, TweenInfo.new(0.25), {
                                                OutlineTransparency = 0.3
                                            }):Play();
                                        end;
                                    else
                                        dropHighlight(i);
                                    end;
                                end;
                            end,

                            destroy = function() -- Line: 5962, Name: destroy
                                -- upvalues: u890 (ref), u889 (copy), u887 (copy), dropHighlight (copy)
                                if u890 then
                                    return;
                                end;

                                u890 = true;

                                for _, v in ipairs(u889) do
                                    v:Disconnect();
                                end;

                                table.clear(u889);

                                for i in pairs(u887) do
                                    local v906 = u887[i];

                                    if v906 then
                                        u887[i] = nil;
                                        v906.added:Disconnect();
                                        v906.removed:Disconnect();
                                    end;

                                    dropHighlight(i);
                                end;
                            end
                        };
                    end)(workspace.Live, char, workspace_CurrentCamera, TweenService, game.Debris);

                    local function drophls() -- Line: 5972
                        -- upvalues: u907 (copy)
                        u907.destroy();
                    end;

                    local u908 = false;
                    local u909 = false;
                    local u910 = nil;
                    local u911 = nil;
                    local u912 = false;
                    Bind.Destroying:Once(function() -- Line: 5981
                        -- upvalues: u912 (ref), u907 (copy)
                        u912 = true;
                        u907.destroy();
                    end);

                    local function release(p913, p914) -- Line: 5986
                        -- upvalues: u911 (ref), u907 (copy), u908 (ref), Bind (copy), workspace_CurrentCamera (copy)
                        if u911 then
                            u911:Disconnect();
                        end;

                        u907.destroy();

                        if u908 then
                            return;
                        end;

                        u908 = true;
                        shared.SetCore(true);
                        Bind:SetAttribute("fov", true);
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        local LocalPlayer = game.Players.LocalPlayer;
                        local v915 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
                        LocalPlayer.CameraMinZoomDistance = 0.5;
                        LocalPlayer.CameraMaxZoomDistance = 128;

                        if v915 then
                            workspace_CurrentCamera.CameraSubject = v915;
                        end;

                        workspace_CurrentCamera.CFrame = p913;
                        shared.smoothout(p913, 0.85);
                    end;

                    local os_clock_ret = os.clock();

                    local function finalcleanup() -- Line: 6014
                        -- upvalues: u911 (ref), u907 (copy), uis__1063 (ref), u871 (copy), workspace_CurrentCamera (copy)
                        if u911 then
                            u911:Disconnect();
                        end;

                        u907.destroy();
                        local LocalPlayer = game.Players.LocalPlayer;
                        LocalPlayer.CameraMinZoomDistance = 0.5;
                        LocalPlayer.CameraMaxZoomDistance = 128;
                        uis__1063.MouseBehavior = Enum.MouseBehavior.Default;
                        shared.SetCore(true);

                        if LocalPlayer:GetAttribute("PerspSession") == u871 then
                            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            end;

                            local v916 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

                            if v916 then
                                workspace_CurrentCamera.CameraSubject = v916;
                            end;
                        end;
                    end;

                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u917 = nil;
                    local u918 = nil;
                    u911 = RunService.RenderStepped:Connect(function(p919) -- Line: 6034
                        -- upvalues: u908 (ref), u907 (copy), u911 (ref), u871 (copy), char (copy), PrimaryPart (copy), Bind (copy), os_clock_ret (copy), workspace_CurrentCamera (copy), release (copy), finalcleanup (copy), u872 (ref), u873 (ref), u874 (ref), u879 (ref), u880 (ref), u878 (ref), u910 (ref), u877 (ref), u876 (ref), u875 (ref), u909 (ref), Destruction (copy), u917 (ref), u918 (ref), u881 (copy), TweenService (copy)
                        if u908 then
                            u907.destroy();

                            return u911:Disconnect();
                        end;

                        if game.Players.LocalPlayer:GetAttribute("PerspSession") ~= u871 then
                            u907.destroy();

                            return u911:Disconnect();
                        end;

                        if not (char.Parent and (PrimaryPart.Parent and (Bind.Parent or Bind:GetAttribute("finished")))) or os.clock() - os_clock_ret > 15 then
                            u907.destroy();

                            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                                release(workspace_CurrentCamera.CFrame, 0.3);
                            else
                                workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                            end;

                            finalcleanup();
                            task.delay(0.5, finalcleanup);

                            return u911:Disconnect();
                        end;

                        local v920 = shared.shakes or { 0, 0, 0 };
                        local Vector3_new_ret = Vector3.new(v920[1], v920[2], v920[3]);
                        local v921 = Bind:GetAttribute("finished") == true;
                        local v922 = not v921;

                        if v922 and not u872 then
                            u873 = workspace_CurrentCamera.CFrame;
                            u874 = Bind:GetAttribute("AimYaw") or 0;
                            u879 = workspace_CurrentCamera.CFrame;
                            u880 = os.clock();
                        end;

                        if not v922 and u872 then
                            u878 = tick();
                            u910 = workspace_CurrentCamera.CFrame;
                            local RightVector = PrimaryPart.CFrame.RightVector;
                            local math_atan2_ret = math.atan2(-RightVector.Z, RightVector.X);
                            local Position = PrimaryPart.Position;
                            local v923 = CFrame.new(Position) * CFrame.Angles(0, math_atan2_ret, 0);
                            local v924 = v923 * CFrame.new(0, 5, 19.9);
                            u877 = Position;
                            u876 = CFrame.new(-Position) * CFrame.new(v924.Position, (v923 * CFrame.new(0, 2, -10)).Position);
                            u875 = CFrame.new(Position) * u876;
                            Bind:SetAttribute("fov", true);

                            if not u909 then
                                u909 = true;
                                game:GetService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                                }):Play();
                            end;
                        end;

                        u872 = v922;

                        if not v922 then
                            u907.destroy();
                            local _ = u878 and tick() - u878;

                            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                                release(workspace_CurrentCamera.CFrame, v921 and 0.2 or 0.45);

                                return u911:Disconnect();
                            end;

                            if not u908 then
                                workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                            end;

                            if not v921 then
                                return u911:Disconnect();
                            end;

                            finalcleanup();
                            task.delay(0.5, finalcleanup);

                            return u911:Disconnect();
                        end;

                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            u908 = false;
                        end;

                        u907.update(os.clock());
                        local v925 = tick() * 3.141592653589793 / 2;
                        local v926 = math.sin(v925) * 0.08;
                        local Attribute = Bind:GetAttribute("AimYaw");
                        local Attribute2 = Bind:GetAttribute("AimPitch");
                        local CFrame_new_ret = CFrame.new(75, 25, 45);
                        local v927;

                        if Attribute then
                            local math_clamp_ret = math.clamp(Attribute2, -1.53588974175501, 0.7853981633974483);

                            if math_clamp_ret < -1.0471975511965976 then
                                math_clamp_ret = (math_clamp_ret - -1.0471975511965976) * 0.55 + -1.0471975511965976;
                            end;

                            local v928 = CFrame.new(PrimaryPart.Position) * CFrame.Angles(0, Attribute, 0) * CFrame.Angles(math_clamp_ret, 0, 0);
                            v927 = CFrame.new((v928 * CFrame_new_ret).Position, (v928 * CFrame.new(0, 0, -100)).Position);
                        else
                            local v929 = PrimaryPart.CFrame * CFrame.new(75, 25, 45);
                            v927 = CFrame.new(v929.Position, (PrimaryPart.CFrame * CFrame.new(0, 0, -100)).Position);
                        end;

                        local v930 = (v927 + Vector3_new_ret) * CFrame.new(v926, -v926 * 0.5, v926 / 2.5) * CFrame.Angles(math.rad(-v926 * 7), math.rad(v926 * 6), (math.rad(-v926 * 3)));
                        local v931, v932 = Destruction.RideOf(char);

                        if v931 and (v932 and (u917 and u918 == v931)) then
                            local v933 = v932 * u917:Inverse();
                            workspace_CurrentCamera.CFrame = v933 * workspace_CurrentCamera.CFrame;

                            if u879 then
                                u879 = v933 * u879;
                            end;
                        end;

                        u917 = v932;
                        u918 = v931;
                        local v934 = u879 and (os.clock() - u880) / u881 or 1;

                        if v934 < 1 then
                            workspace_CurrentCamera.CFrame = u879:Lerp(v930, TweenService:GetValue(v934, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));

                            return;
                        end;

                        u879 = nil;
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v930, 1 - 1e-6 ^ p919);
                    end);
                    task.delay(8, function() -- Line: 6154
                        -- upvalues: u907 (copy), u911 (ref)
                        u907.destroy();

                        if u911 then
                            return u911:Disconnect();
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            GANG = function(p935, p936, p937, p938) -- Line: 6165, Name: GANG
                -- upvalues: cs (copy), smartEmit (copy), CONTINUE (copy)
                local Bind = p935.Bind;
                local Character = p935.Character;

                if not (Bind and Character) then
                    return;
                end;

                for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                    v:Destroy();
                end;

                if Character.PrimaryPart and not shared.cull.work(Character.PrimaryPart.Position, 15) then
                    return;
                end;

                local u939 = nil;

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://119293848229043" then
                        u939 = v;
                    end;
                end;

                Bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6182
                    -- upvalues: Bind (copy), cs (ref), Character (copy)
                    if not Bind.Parent then
                        for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                            v:Destroy();
                        end;
                    end;
                end);
                local v940 = {};
                local u941 = { { 103058593633799, 125122089170724 }, { 75987230609753, 127265473683798 }, { 119259283521830, 128940750797900 }, { 75023953624557, 115311552658195 } };
                local v942 = {
                    { 0.183, CFrame.new(
                            -3.38009501,
                            -0.430010557,
                            1.1599164,
                            -0.740216553,
                            -0.245717272,
                            0.625861347,
                            -0.195656955,
                            0.969266415,
                            0.149133697,
                            -0.643271148,
                            -0.0120628998,
                            -0.765543401
                        ) },
                    { 0.233, CFrame.new(
                            -2.11859083,
                            -0.390961647,
                            3.53757024,
                            0.696935952,
                            -0.109111339,
                            0.708784163,
                            0.00450794399,
                            0.989004493,
                            0.147816345,
                            -0.717119217,
                            -0.0998233706,
                            0.689764738
                        ) },
                    { 0.3, CFrame.new(
                            2.32012391,
                            -1.22000265,
                            0.590006113,
                            0.662522554,
                            0.390505761,
                            -0.639194012,
                            -0.200231463,
                            0.914625525,
                            0.351237118,
                            0.721783221,
                            -0.104715742,
                            0.684151649
                        ) },
                    { 0.433, CFrame.new(
                            3.70009518,
                            -0.0999920368,
                            3.38000727,
                            0.919495702,
                            0.0257941708,
                            -0.392252505,
                            0.0116501078,
                            0.995618403,
                            0.0927804783,
                            0.392927021,
                            -0.0898810476,
                            0.915166378
                        ) }
                };

                if u939 then
                    task.delay(1.667 - u939.TimePosition, function() -- Line: 6206
                        -- upvalues: u939 (ref), Bind (copy), Character (copy), smartEmit (ref)
                        if not (u939.IsPlaying and Bind.Parent) then
                            return;
                        end;

                        local v943 = Character.PrimaryPart.CFrame * CFrame.new(-0.0909999982, -2.5, 7.35599995, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                        local v944 = game.ReplicatedStorage.Resources.FSExpl:Clone();
                        game:GetService("Debris"):AddItem(v944, 10);
                        v944:PivotTo(v943);
                        v944.Parent = workspace.Thrown;

                        for _, descendant in pairs(v944:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end);
                end;

                for i, v in pairs(p935.Friends) do
                    local u945 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();

                    if not u945 then
                        break;
                    end;

                    if not (Bind.Parent and Character.Parent) then
                        u945:Destroy();
                        break;
                    end;

                    local success, result = pcall(game.Players.GetHumanoidDescriptionFromUserId, game.Players, v);

                    if not (Bind.Parent and Character.Parent) then
                        u945:Destroy();
                        break;
                    end;

                    if success then
                        table.insert(v940, u945);
                        cs:AddTag(u945, "bffsclone" .. Character.Name);
                        u945:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                        u945.Parent = workspace.Thrown;
                        Character:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6242
                            -- upvalues: u945 (copy)
                            if u945 and u945.Parent then
                                u945:Destroy();
                            end;
                        end);
                        u945.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                        task.spawn(function() -- Line: 6246
                            -- upvalues: u945 (copy), result (copy)
                            for _, descendant in pairs(u945:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                    descendant.CollisionGroup = "untouchable";
                                    descendant.Massless = true;
                                end;
                            end;

                            local v947 = u945.DescendantAdded:Connect(function(p946) -- Line: 6257
                                if p946:IsA("BasePart") then
                                    p946.CanCollide = false;
                                    p946.CanTouch = false;
                                    p946.CanQuery = false;
                                    p946.CollisionGroup = "untouchable";
                                    p946.Massless = true;
                                end;
                            end);
                            u945.Humanoid:ApplyDescription(result);
                            v947:Disconnect();

                            for _, descendant in pairs(u945:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                    descendant.CollisionGroup = "untouchable";
                                    descendant.Massless = true;
                                end;
                            end;
                        end);
                        u945.Humanoid.PlatformStand = true;
                        u945.PrimaryPart.Anchored = false;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = Character.PrimaryPart;
                        Weld.Part1 = u945.PrimaryPart;
                        Weld.Parent = u945;

                        local function panim(p948) -- Line: 6286
                            -- upvalues: u945 (copy)
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = "rbxassetid://" .. p948;

                            return u945.Humanoid:LoadAnimation(Animation);
                        end;

                        local v949 = u941[i][1];
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. v949;
                        local v950 = u945.Humanoid:LoadAnimation(Animation);
                        v950:Play(0);
                        v950.Stopped:Connect(function() -- Line: 6294
                            -- upvalues: u941 (copy), i (copy), u945 (copy)
                            local v951 = u941[i][2];
                            local Animation2 = Instance.new("Animation");
                            Animation2.AnimationId = "rbxassetid://" .. v951;
                            u945.Humanoid:LoadAnimation(Animation2):Play(0);
                        end);

                        if u939 then
                            v950.TimePosition = u939.TimePosition;
                        end;

                        local u952 = v942[i];

                        if u952 and v950.TimePosition <= u952[1] then
                            task.delay(u952[1] - v950.TimePosition, function() -- Line: 6302
                                -- upvalues: Character (copy), u952 (copy), smartEmit (ref)
                                local v953 = game.ReplicatedStorage.Resources.FSb:Clone();
                                v953.CFrame = Character.PrimaryPart.CFrame * u952[2];
                                v953.Parent = workspace.Thrown;
                                game:GetService("Debris"):AddItem(v953, 4);

                                for _, descendant in pairs(v953:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                    end;
                                end;
                            end);
                        end;

                        if not Bind.Parent then
                            game:GetService("Debris"):AddItem(u945, 0);
                        end;
                    else
                        u945:Destroy();
                    end;
                end;

                while task.wait(0.1) do
                    if not (Bind.Parent and Character.Parent) then
                        for _, v in pairs(v940) do
                            v:Destroy();
                        end;

                        break;
                    end;
                end;

                return CONTINUE;
            end,

            BFFS = function(p954, p955, p956, p957) -- Line: 6335, Name: BFFS
                -- upvalues: cs (copy), smartEmit (copy), CONTINUE (copy)
                if p954.Headlocked ~= true then
                    local Bind = p954.Bind;
                    local Character = p954.Character;

                    for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                        v:Destroy();
                    end;

                    if not Character.PrimaryPart or shared.cull.work(Character.PrimaryPart.Position, 15) then
                        local v958 = nil;

                        for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == "rbxassetid://105494624349321" then
                                v958 = v;
                            end;
                        end;

                        Bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6465
                            -- upvalues: Bind (copy), cs (ref), Character (copy)
                            if not Bind.Parent then
                                for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                                    v:Destroy();
                                end;
                            end;
                        end);

                        for i, v in pairs(p954.Friends) do
                            local u959 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();

                            if not u959 then
                                return;
                            end;

                            if not Bind.Parent then
                                return;
                            end;

                            local HumanoidDescriptionFromUserId = game.Players:GetHumanoidDescriptionFromUserId(v);
                            u959:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                            u959.Parent = workspace.Thrown;
                            u959.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                            u959.Humanoid:ApplyDescription(HumanoidDescriptionFromUserId);
                            u959.Humanoid.PlatformStand = true;
                            Character:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6490
                                -- upvalues: u959 (copy)
                                if u959 and u959.Parent then
                                    u959:Destroy();
                                end;
                            end);
                            local v960 = i;

                            for _, descendant in pairs(u959:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanCollide = false;
                                    descendant.CanTouch = false;
                                    descendant.CanQuery = false;
                                    descendant.CollisionGroup = "untouchable";
                                    descendant.Massless = true;
                                    descendant.Anchored = false;
                                end;
                            end;

                            local Weld = Instance.new("Weld");
                            Weld.Part0 = Character.PrimaryPart;
                            Weld.Part1 = u959.PrimaryPart;
                            Weld.C0 = CFrame.new(v960 <= 2 and (-5 * v960 or 5) or 5, 0, 0);
                            Weld.Parent = Character;
                            cs:AddTag(Weld, "bffsclone" .. Character.Name);
                            cs:AddTag(u959, "bffsclone" .. Character.Name);

                            if not Character.Parent then
                                u959:Destroy();

                                return;
                            end;

                            local function _(p961) -- Line: 6513
                                -- upvalues: u959 (copy)
                                local Animation = Instance.new("Animation");
                                Animation.AnimationId = "rbxassetid://" .. p961;

                                return u959.Humanoid:LoadAnimation(Animation);
                            end;

                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = "rbxassetid://" .. (v960 == 1 and 119301025754681 or (v960 == 2 and 99231735386609 or (v960 == 3 and 84954101671798 or false)));
                            local v962 = u959.Humanoid:LoadAnimation(Animation);
                            v962:Play();

                            if v958 then
                                v962.TimePosition = v958.TimePosition;
                            end;

                            if Bind.Parent then
                                local v963 = game.ReplicatedStorage.Emotes.CloneGlow:Clone();
                                v963.Parent = u959.PrimaryPart;
                                smartEmit(v963, 5);
                            else
                                game:GetService("Debris"):AddItem(u959, 0);
                            end;
                        end;

                        return CONTINUE;
                    end;

                    return;
                end;

                local Bind = p954.Bind;
                local Character = p954.Character;

                if not (Bind and Character) then
                    return;
                end;

                local u964 = "headlockedclone" .. Character.Name;

                for _, v in pairs(cs:GetTagged(u964)) do
                    v:Destroy();
                end;

                if Character.PrimaryPart and not shared.cull.work(Character.PrimaryPart.Position, 15) then
                    return;
                end;

                local v965 = nil;

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://88412899233562" then
                        v965 = v;
                    end;
                end;

                Bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6354
                    -- upvalues: Bind (copy), cs (ref), u964 (copy)
                    if not Bind.Parent then
                        for _, v in pairs(cs:GetTagged(u964)) do
                            v:Destroy();
                        end;
                    end;
                end);

                for i, v in pairs(p954.Friends) do
                    local u966 = game.ReplicatedStorage.Emotes.HeadLocked.TemplateL:Clone();

                    if not Bind.Parent then
                        u966:Destroy();

                        return;
                    end;

                    local v967 = nil;
                    local v968;

                    if v > 0 then
                        local v969;
                        v969, v968 = pcall(game.Players.GetHumanoidDescriptionFromUserIdAsync, game.Players, v);

                        if not v969 then
                            v968 = v967;
                        end;
                    else
                        v968 = v967;
                    end;

                    if not (Bind.Parent and Character.Parent) then
                        u966:Destroy();

                        return;
                    end;

                    u966:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                    u966.Parent = workspace.Thrown;
                    cs:AddTag(u966, u964);
                    u966.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

                    if v968 and not pcall(u966.Humanoid.ApplyDescriptionResetAsync, u966.Humanoid, v968) then
                        u966:Destroy();
                    else
                        if not (Bind.Parent and (Character.Parent and u966.Parent)) then
                            u966:Destroy();

                            return;
                        end;

                        u966.Humanoid.PlatformStand = true;
                        Character:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 6387
                            -- upvalues: u966 (copy)
                            if u966 and u966.Parent then
                                u966:Destroy();
                            end;
                        end);
                        local v970 = i;

                        for _, descendant in pairs(u966:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                                descendant.CanTouch = false;
                                descendant.CanQuery = false;
                                descendant.CollisionGroup = "untouchable";
                                descendant.Massless = true;
                                descendant.Anchored = false;
                            end;
                        end;

                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. (v970 == 1 and 86607460737014 or 130714911900187);
                        local ContentProvider = game:GetService("ContentProvider");
                        local u971 = true;

                        if pcall(ContentProvider.PreloadAsync, ContentProvider, { u966, Animation, game.ReplicatedStorage.Emotes.CloneGlow }, function(p972, p973) -- Line: 6405
                            -- upvalues: u971 (ref)
                            if p973 ~= Enum.AssetFetchStatus.Success then
                                u971 = false;
                            end;
                        end) and u971 then
                            if not (Bind.Parent and u966.Parent) then
                                Animation:Destroy();
                                u966:Destroy();

                                return;
                            end;

                            local v974 = u966.Humanoid:LoadAnimation(Animation);
                            Animation:Destroy();
                            v974.Looped = true;
                            v974:Play(0);

                            if v965 then
                                v974.TimePosition = v965.TimePosition;
                            end;

                            local os_clock_ret = os.clock();

                            repeat
                                game:GetService("RunService").Heartbeat:Wait();
                            until v974.Length > 0 or not (Bind.Parent and (u966.Parent and os.clock() - os_clock_ret <= 10));

                            if v974.Length == 0 or not (Bind.Parent and u966.Parent) then
                                v974:Stop(0);
                                u966:Destroy();

                                return;
                            end;

                            for _, v2 in ipairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                                if v2.Animation.AnimationId == "rbxassetid://88412899233562" then
                                    v965 = v2;
                                    break;
                                end;
                            end;

                            if v965 then
                                v974.TimePosition = v965.TimePosition % v974.Length;
                            end;

                            local CFrame_new_ret = CFrame.new(v970 == 1 and -3 or 3, 0, 1.625);
                            u966:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame_new_ret);
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = Character.PrimaryPart;
                            Weld.Part1 = u966.PrimaryPart;
                            Weld.C0 = CFrame_new_ret;
                            Weld.Parent = Character;
                            cs:AddTag(Weld, u964);

                            if Bind.Parent then
                                local v975 = game.ReplicatedStorage.Emotes.CloneGlow:Clone();
                                v975.Parent = u966.PrimaryPart;
                                smartEmit(v975, 5);
                            else
                                game:GetService("Debris"):AddItem(u966, 0);
                                Weld:Destroy();
                            end;
                        else
                            Animation:Destroy();
                            u966:Destroy();
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            FightC = function(p976, p977, p978, p979) -- Line: 6541, Name: FightC
                -- upvalues: cs (copy), incam (copy), CONTINUE (copy)
                local Bind = p976.Bind;
                local Character = p976.Character;
                local u980 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();

                if not u980 then
                    return;
                end;

                if not Bind.Parent then
                    return;
                end;

                for _, v in pairs(cs:GetTagged("fightclubclone")) do
                    v:Destroy();
                end;

                local shared_friends = shared.friends;
                local v981 = #shared_friends <= 0 and 1001242712 or shared_friends[math.random(#shared_friends)];
                local HumanoidDescriptionFromUserId = game.Players:GetHumanoidDescriptionFromUserId(v981);
                u980:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                u980.Parent = workspace.Thrown;
                u980.PrimaryPart.Anchored = true;
                u980.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                u980.Humanoid:ApplyDescription(HumanoidDescriptionFromUserId);
                cs:AddTag(u980, "fightclubclone");
                local v982 = game.ReplicatedStorage.Emotes.ColaFight:Clone();
                v982:SetAttribute("EmoteProperty", true);
                local Handle = v982.Handle;
                Handle:SetAttribute("EmoteProperty", true);
                v982.Name = "Handle";
                Handle.Part0 = u980["Left Arm"];
                Handle.Part1 = v982;
                Handle.Parent = u980["Left Arm"];
                v982.Parent = u980;

                for _, descendant in pairs(u980:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CollisionGroup = "nocol";
                    end;
                end;

                local function _(p983) -- Line: 6584
                    -- upvalues: u980 (copy)
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://" .. p983;

                    return u980.Humanoid:LoadAnimation(Animation);
                end;

                local u984 = {};
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. 15503608726;
                local v985 = u980.Humanoid:LoadAnimation(Animation);
                v985:Play();
                shared.sfx({
                    SoundId = "rbxassetid://15503520906",
                    Volume = 1.5,
                    Parent = u980.PrimaryPart
                }):Play();
                table.insert(u984, v985.Stopped:Connect(function() -- Line: 6599
                    -- upvalues: u980 (copy), u984 (copy)
                    local Animation2 = Instance.new("Animation");
                    Animation2.AnimationId = "rbxassetid://" .. 15503612559;
                    local v986 = u980.Humanoid:LoadAnimation(Animation2);
                    v986:Play();
                    shared.sfx({
                        SoundId = "rbxassetid://15503520591",
                        Volume = 1.5,
                        Parent = u980.PrimaryPart
                    }):Play();
                    local v987 = v986.DidLoop:Connect(function() -- Line: 6609
                        -- upvalues: u980 (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://15503520591",
                            Volume = 1.5,
                            Parent = u980.PrimaryPart
                        }):Play();
                    end);
                    table.insert(u984, v987);
                end));
                local v988;

                if p976.Music then
                    p976.Music.Position = Vector3.new(3, 0, 0);
                    v988 = -5;
                else
                    v988 = -5;
                end;

                while task.wait() do
                    if not (u980.Parent and (u980.PrimaryPart and (u980.PrimaryPart.Parent and (Bind.Parent and (Bind and Character.Parent))))) then
                        for _, v in pairs(u984) do
                            v:Disconnect();
                        end;

                        task.spawn(function() -- Line: 6629
                            -- upvalues: u980 (copy), Character (copy), incam (ref)
                            local v989 = tick();

                            repeat
                                task.wait();
                            until not (u980 and (u980.PrimaryPart and (u980.Parent and (Character.Parent and (incam(u980.PrimaryPart.Position) and tick() - v989 <= 30)))));

                            u980:Destroy();
                        end);
                        break;
                    end;

                    u980:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(6, v988, 0));
                    v988 = v988 * 0.925;
                end;

                return CONTINUE;
            end
        };
        local u991 = setmetatable({}, {
            __mode = "k"
        });
        Shared.ghosts = Shared.ghosts or setmetatable({}, {
            __mode = "k"
        });

        function v990.MoveEditAfterimage(u992, p993, p994, p995) -- Line: 6651
            -- upvalues: u991 (copy), ts (copy), Shared (copy), incam (copy), CONTINUE (copy)
            local Bind = u992.Bind;
            local Character = u992.Character;
            local v996;

            if type(shared) == "table" then
                v996 = rawget(shared, "__AfterimageBaseTemplateCache");

                if type(v996) ~= "table" then
                    v996 = setmetatable({}, {
                        __mode = "k"
                    });
                    shared.__AfterimageBaseTemplateCache = v996;
                end;
            else
                v996 = nil;
            end;

            local function isValidBaseTemplate(p997: userdata?) -- Line: 6667
                local v998;

                if typeof(p997) == "Instance" then
                    v998 = p997:IsA("Model");

                    if v998 then
                        if p997.PrimaryPart == nil then
                            v998 = false;
                        else
                            v998 = p997:FindFirstChildOfClass("Humanoid") ~= nil;
                        end;
                    end;
                else
                    v998 = false;
                end;

                return v998;
            end;

            local function buildBaseTemplate(u999: userdata?) -- Line: 6674
                local v1000 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();

                if not v1000 then
                    return nil;
                end;

                v1000:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                v1000.Parent = workspace.Thrown;

                if v1000.PrimaryPart then
                    v1000.PrimaryPart.Anchored = true;
                end;

                local u1001 = v1000:FindFirstChildOfClass("Humanoid");

                if u1001 then
                    u1001.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

                    if u999 then
                        u999 = u999:FindFirstChildOfClass("Humanoid");
                    end;

                    if u999 then
                        local success, result = pcall(function() -- Line: 6691
                            -- upvalues: u999 (copy)
                            return u999:GetAppliedDescription();
                        end);

                        if success and result then
                            local _, _ = pcall(function() -- Line: 6695
                                -- upvalues: u1001 (copy), result (copy)
                                u1001:ApplyDescription(result);
                            end);
                        end;
                    end;
                end;

                v1000.Parent = nil;

                return v1000;
            end;

            local v1002;

            if v996 then
                v1002 = v996[Character] or nil;
            else
                v1002 = nil;
            end;

            local v1003;

            if typeof(v1002) == "Instance" then
                v1003 = v1002:IsA("Model");

                if v1003 then
                    if v1002.PrimaryPart == nil then
                        v1003 = false;
                    else
                        v1003 = v1002:FindFirstChildOfClass("Humanoid") ~= nil;
                    end;
                end;
            else
                v1003 = false;
            end;

            if not v1003 then
                v1002 = buildBaseTemplate(Character);

                if not v1002 then
                    return;
                end;

                if v996 then
                    v996[Character] = v1002;
                end;
            end;

            local u1004 = v1002:Clone();

            if not u1004 then
                return;
            end;

            local function getAfterimageLimb(p1005: userdata, p1006: string) -- Line: 6752
                if not (p1005 and p1006) then
                    return nil;
                end;

                local v1007 = {
                    Torso = { "Torso" },
                    ["Left Arm"] = { "Left Arm", "LeftArm" },
                    ["Right Arm"] = { "Right Arm", "RightArm" },
                    ["Left Leg"] = { "Left Leg", "LeftLeg" },
                    ["Right Leg"] = { "Right Leg", "RightLeg" }
                };
                local v1008 = v1007[p1006] or v1007[p1006:gsub("^%l", string.upper)];
                local v1009 = {
                    p1006,
                    p1006:gsub("^%l", string.upper),
                    p1006:gsub("%s+", ""),
                    p1006:gsub("%s+", ""):gsub("^%l", string.upper)
                };

                if v1008 then
                    for _, v in ipairs(v1008) do
                        table.insert(v1009, v);
                    end;
                end;

                local v1010 = {};

                for _, v in ipairs(v1009) do
                    if type(v) == "string" then
                        local v1011 = v:gsub("^%s+", ""):gsub("%s+$", "");

                        if v1011 ~= "" and not v1010[v1011] then
                            v1010[v1011] = true;
                            local v1012 = p1005:FindFirstChild(v1011, true);

                            if v1012 and v1012:IsA("BasePart") then
                                return v1012;
                            end;
                        end;
                    end;
                end;

                return nil;
            end;

            local function isAfterimageDescendant(p1013: userdata, p1014: userdata) -- Line: 6794
                while p1013 do
                    if p1013 == p1014 then
                        return true;
                    end;

                    p1013 = p1013.Parent;
                end;

                return false;
            end;

            local function applyAfterimageLimbFilter(p1015, p1016) -- Line: 6804
                -- upvalues: getAfterimageLimb (copy)
                if not (p1015 and p1016) then
                    return;
                end;

                local v1017 = getAfterimageLimb(p1015, p1016);

                if not v1017 then
                    return;
                end;

                for _, descendant in ipairs(p1015:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        local v1018 = descendant;
                        local v1019 = v1018;
                        local v1020 = v1018;
                        v1018 = v1019;
                        v1020 = v1019;
                        local v1021;

                        while true do
                            if not v1019 then
                                v1021 = false;
                                break;
                            end;

                            if v1019 == v1017 then
                                v1021 = true;
                                break;
                            end;

                            v1019 = v1019.Parent;
                        end;

                        v1018.Transparency = v1021 and 0 or 1;
                    elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                        local Parent = descendant.Parent;
                        local v1022;

                        while true do
                            if not Parent then
                                v1022 = false;
                                break;
                            end;

                            if Parent == v1017 then
                                v1022 = true;
                                break;
                            end;

                            Parent = Parent.Parent;
                        end;

                        descendant.Transparency = v1022 and 0 or 1;
                    end;
                end;
            end;

            u1004:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
            u1004.Parent = workspace.Thrown;
            u1004.PrimaryPart.Anchored = true;
            u1004.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            local u1023 = u992.RGB == true;
            local v1024 = u992.UseCharacterAppearance == true;
            local u1025 = u992.DisableAccessories == true;
            local u1028 = (function(p1026) -- Line: 6725, Name: normalizeAfterimageLimb
                if type(p1026) ~= "string" then
                    return nil;
                end;

                local v1027 = p1026:gsub("^%s+", ""):gsub("%s+$", "");

                if v1027 == "" then
                    return nil;
                end;

                local string_lower_ret = string.lower(v1027:gsub("%s+", ""));

                if string_lower_ret == "all" then
                    return nil;
                end;

                return ({
                    humanoidrootpart = "HumanoidRootPart",
                    head = "Head",
                    torso = "Torso",
                    rightleg = "Right Leg",
                    leftleg = "Left Leg",
                    rightarm = "Right Arm",
                    leftarm = "Left Arm"
                })[string_lower_ret];
            end)(u992.LimbOnly);
            local Color3_new_ret = Color3.new(0, 0, 0);

            local function stripCloneAccessoriesAndClothes(p1029) -- Line: 6831
                for _, descendant in ipairs(p1029:GetDescendants()) do
                    if descendant:IsA("Accessory") or (descendant:IsA("Clothing") or descendant:IsA("ShirtGraphic")) then
                        descendant:Destroy();
                    end;
                end;
            end;

            local function stripHeadFaceDecals(p1030) -- Line: 6838
                local Head = p1030:FindFirstChild("Head", true);

                if not Head then
                    return;
                end;

                for _, descendant in ipairs(Head:GetDescendants()) do
                    if descendant:IsA("Decal") or descendant:IsA("Texture") then
                        descendant:Destroy();
                    end;
                end;
            end;

            local function applyDefaultBlackLook(p1031) -- Line: 6849
                -- upvalues: Color3_new_ret (copy)
                for _, descendant in ipairs(p1031:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Color = Color3_new_ret;
                        descendant.CastShadow = false;
                    elseif descendant:IsA("FileMesh") or descendant:IsA("SpecialMesh") then
                        descendant.VertexColor = Vector3.new(0, 0, 0);
                    end;
                end;
            end;

            if u1025 then
                stripCloneAccessoriesAndClothes(u1004);
            end;

            if typeof(u992.Stand) ~= "table" or (u1023 or not v1024) then
                stripHeadFaceDecals(u1004);
            end;

            if not (u1023 or v1024) then
                applyDefaultBlackLook(u1004);
            end;

            applyAfterimageLimbFilter(u1004, u1028);

            for _, descendant in pairs(u1004:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CollisionGroup = "untouchable";
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;

                    if descendant.Name == "HumanoidRootPart" then
                        descendant.Transparency = 1;
                    end;
                end;
            end;

            local u1032 = {};
            local u1033 = false;
            local Color3_fromRGB_ret = Color3.fromRGB(105, 255, 5);

            if u1023 and typeof(u992.StartColor) == "Vector3" then
                local Color3_fromRGB = Color3.fromRGB;
                local math_floor_ret = math.floor(u992.StartColor.X);
                local math_clamp_ret = math.clamp(math_floor_ret, 0, 255);
                local math_floor_ret2 = math.floor(u992.StartColor.Y);
                local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 255);
                local math_floor_ret3 = math.floor(u992.StartColor.Z);
                Color3_fromRGB_ret = Color3_fromRGB(math_clamp_ret, math_clamp_ret2, (math.clamp(math_floor_ret3, 0, 255)));
            end;

            local u1034;

            if u1023 and u992.CycleColors == true then
                u1034 = task.spawn(function() -- Line: 6898
                    -- upvalues: u992 (copy), u1033 (ref), Color3_fromRGB_ret (ref)
                    local v1035 = type(u992.CycleSpeed) == "number" and u992.CycleSpeed or 0.7;
                    local v1036 = 0;

                    while not u1033 do
                        Color3_fromRGB_ret = Color3.fromHSV(v1036 % 1, 1, 1);
                        v1036 = v1036 + 0.08;
                        task.wait(v1035);
                    end;
                end);
            else
                u1034 = nil;
            end;

            local Stand = u992.Stand;

            if typeof(Stand) ~= "table" then
                local u1037 = false;
                local u1038 = false;
                local u1039 = false;
                local u1040 = false;
                local u1041 = false;
                local u1042 = false;
                local u1043 = false;
                local u1044 = false;
                local u1045 = false;
                local u1046 = 0;

                local function getStackStartIndex() -- Line: 7186
                    -- upvalues: u992 (copy), u1044 (ref)
                    local v1047 = tonumber(u992.StackStartIndex);

                    if type(v1047) ~= "number" then
                        return 1;
                    end;

                    local math_floor_ret = math.floor(v1047 + 0.5);

                    if math_floor_ret >= 1 then
                        return math_floor_ret;
                    end;

                    if not u1044 then
                        u1044 = true;
                    end;

                    return 1;
                end;

                local function normalizeStackDirection(p1048) -- Line: 7202
                    -- upvalues: u1039 (ref)
                    if type(p1048) ~= "string" then
                        return "Off";
                    end;

                    local v1049 = ({
                        off = "Off",
                        left = "Left",
                        right = "Right",
                        forward = "Forward",
                        back = "Back",
                        up = "Up"
                    })[string.lower(p1048:gsub("%s+", ""))];

                    if v1049 then
                        return v1049;
                    end;

                    if not u1039 then
                        u1039 = true;
                    end;

                    return "Off";
                end;

                local function getStackSettings() -- Line: 7226
                    -- upvalues: normalizeStackDirection (copy), u992 (copy), u1037 (ref), u1038 (ref), u1040 (ref), u1041 (ref)
                    local v1050 = normalizeStackDirection(u992.StackDirection);
                    local v1051 = tonumber(u992.StackAmount);
                    local v1052 = tonumber(u992.StackSpacing);
                    local v1053 = tonumber(u992.StackSpeed);
                    local v1054 = tonumber(u992.Interval);
                    local math_floor_ret = math.floor(((v1051 == nil or v1051 ~= v1051) and 1 or v1051) + 0.5);

                    if math_floor_ret < 1 then
                        if u1037 then
                            math_floor_ret = 1;
                        else
                            u1037 = true;
                            math_floor_ret = 1;
                        end;
                    elseif math_floor_ret > 120 then
                        if u1037 then
                            math_floor_ret = 120;
                        else
                            u1037 = true;
                            math_floor_ret = 120;
                        end;
                    end;

                    local v1055 = (v1052 == nil or v1052 ~= v1052) and 2.5 or v1052;

                    if v1055 < 0 then
                        if u1038 then
                            v1055 = 0;
                        else
                            u1038 = true;
                            v1055 = 0;
                        end;
                    elseif v1055 > 60 then
                        if u1038 then
                            v1055 = 60;
                        else
                            u1038 = true;
                            v1055 = 60;
                        end;
                    end;

                    local v1056 = v1053 == nil and 1 or v1053;

                    if v1056 < 0.1 then
                        if u1040 then
                            v1056 = 0.1;
                        else
                            u1040 = true;
                            v1056 = 0.1;
                        end;
                    elseif v1056 > 8 then
                        if u1040 then
                            v1056 = 8;
                        else
                            u1040 = true;
                            v1056 = 8;
                        end;
                    end;

                    local v1057 = v1054 == nil and 0.08 or v1054;
                    local v1058 = v1057 < 0.02 and 0.02 or v1057;

                    if v1050 ~= "Off" then
                        local v1059 = v1058 / v1056;
                        v1058 = v1059 < 0.02 and 0.02 or v1059;

                        if 1 / v1058 > 45 and not u1041 then
                            u1041 = true;
                        end;
                    end;

                    return v1050, v1050 == "Off" and 1 or math_floor_ret, v1055, v1056, v1058;
                end;

                local function getStackStepVector(p1060: string, p1061) -- Line: 7301
                    if p1060 == "Left" then
                        return -p1061.RightVector;
                    end;

                    if p1060 == "Right" then
                        return p1061.RightVector;
                    end;

                    if p1060 == "Forward" then
                        return p1061.LookVector;
                    end;

                    return p1060 ~= "Back" and (p1060 == "Up" and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 0)) or -p1061.LookVector;
                end;

                local function spawnAfterimageAt(p1062) -- Line: 7316
                    -- upvalues: Shared (ref), Character (copy), u1004 (copy), u1025 (copy), stripCloneAccessoriesAndClothes (copy), stripHeadFaceDecals (copy), u1023 (copy), applyDefaultBlackLook (copy), u1028 (copy), getAfterimageLimb (copy), u992 (copy), Color3_fromRGB_ret (ref), u1032 (copy), u1045 (ref), ts (ref), Bind (copy)
                    local v1063 = Shared.ghosts[Character];

                    if not v1063 then
                        v1063 = {};
                        Shared.ghosts[Character] = v1063;
                    end;

                    for i = #v1063, 1, -1 do
                        local v1064;

                        if v1063[i].Parent then
                            v1064 = i;
                        else
                            table.remove(v1063, i);
                            v1064 = i;
                        end;
                    end;

                    if #v1063 >= 120 then
                        return;
                    end;

                    local u1065 = u1004:Clone();
                    u1065:SetPrimaryPartCFrame(p1062);
                    u1065.Parent = workspace.Thrown;
                    table.insert(v1063, u1065);

                    if u1025 then
                        stripCloneAccessoriesAndClothes(u1065);
                    end;

                    stripHeadFaceDecals(u1065);

                    if not u1023 then
                        applyDefaultBlackLook(u1065);
                    end;

                    local v1066;

                    if u1028 then
                        v1066 = getAfterimageLimb(u1065, u1028) or nil;
                    else
                        v1066 = nil;
                    end;

                    if u1023 then
                        local Highlight = Instance.new("Highlight");
                        Highlight.Adornee = v1066 or u1065;
                        Highlight.Parent = u1065;
                        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                        Highlight.OutlineTransparency = 1;
                        Highlight.FillTransparency = type(u992.HighlightFillTransparency) == "number" and (u992.HighlightFillTransparency or 0.5) or 0.5;
                        Highlight.FillColor = Color3_fromRGB_ret;

                        if u992.NeonParts ~= false then
                            for _, descendant in ipairs(u1065:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.Material = Enum.Material.Neon;
                                    descendant.Color = Color3_fromRGB_ret;
                                    descendant.CastShadow = false;
                                elseif descendant:IsA("FileMesh") or descendant:IsA("SpecialMesh") then
                                    descendant.VertexColor = Vector3.new(Color3_fromRGB_ret.R, Color3_fromRGB_ret.G, Color3_fromRGB_ret.B);
                                end;
                            end;
                        end;

                        task.defer(function() -- Line: 7365
                            -- upvalues: Highlight (copy), Color3_fromRGB_ret (ref)
                            if Highlight and Highlight.Parent then
                                Highlight.FillColor = Color3_fromRGB_ret;
                            end;
                        end);
                    end;

                    u1065:SetPrimaryPartCFrame(p1062);
                    table.insert(u1032, u1065);
                    local v1067 = tonumber(u992.FadeStart);
                    local v1068 = (type(v1067) ~= "number" or v1067 ~= v1067) and 0.35 or v1067;
                    local math_clamp_ret = math.clamp(v1068, 0, 10);
                    local v1069 = tonumber(u992.FadeTime);
                    local v1070 = (type(v1069) ~= "number" or v1069 ~= v1069) and 1 or v1069;
                    local math_clamp_ret2 = math.clamp(v1070, 0, 10);
                    u1065:SetAttribute("__AfterimageDestroyAt", os.clock() + math_clamp_ret + math_clamp_ret2 + 0.02);
                    local u1071 = false;
                    local u1072 = false;

                    local function forceTransparent(p1073: userdata) -- Line: 7391
                        if p1073:IsA("BasePart") then
                            p1073.Transparency = 1;

                            return;
                        end;

                        if p1073:IsA("Decal") or p1073:IsA("Texture") then
                            p1073.Transparency = 1;
                        end;
                    end;

                    local u1075 = u1065.DescendantAdded:Connect(function(p1074) -- Line: 7398
                        -- upvalues: u1072 (ref), u1045 (ref)
                        if u1072 then
                            if p1074:IsA("BasePart") then
                                p1074.Transparency = 1;
                            elseif p1074:IsA("Decal") or p1074:IsA("Texture") then
                                p1074.Transparency = 1;
                            end;

                            if not u1045 then
                                u1045 = true;
                            end;
                        end;
                    end);

                    local function scheduleFadeOut() -- Line: 7407
                        -- upvalues: u1071 (ref), math_clamp_ret (ref), u1065 (copy), u1075 (ref), u1072 (ref), u1023 (ref), ts (ref), math_clamp_ret2 (ref)
                        if u1071 then
                            return;
                        end;

                        u1071 = true;
                        task.delay(math_clamp_ret, function() -- Line: 7412
                            -- upvalues: u1065 (ref), u1075 (ref), u1072 (ref), u1023 (ref), ts (ref), math_clamp_ret2 (ref)
                            if not (u1065 and u1065.Parent) then
                                if u1075 then
                                    u1075:Disconnect();
                                    u1075 = nil;
                                end;

                                return;
                            end;

                            u1072 = true;
                            local v1076 = u1023 and u1065:FindFirstChildWhichIsA("Highlight", true);

                            if v1076 then
                                ts:Create(v1076, TweenInfo.new(math_clamp_ret2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    FillTransparency = 1,
                                    OutlineTransparency = 1
                                }):Play();
                            end;

                            for _, descendant in pairs(u1065:GetDescendants()) do
                                if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                                    ts:Create(descendant, TweenInfo.new(math_clamp_ret2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;

                            task.delay(math_clamp_ret2, function() -- Line: 7439
                                -- upvalues: u1075 (ref), u1065 (ref)
                                if u1075 then
                                    u1075:Disconnect();
                                    u1075 = nil;
                                end;

                                if u1065 and u1065.Parent then
                                    u1065:Destroy();
                                end;
                            end);
                        end);
                    end;

                    if not u1071 then
                        u1071 = true;
                        task.delay(math_clamp_ret, function() -- Line: 7412
                            -- upvalues: u1065 (copy), u1075 (ref), u1072 (ref), u1023 (ref), ts (ref), math_clamp_ret2 (ref)
                            if not (u1065 and u1065.Parent) then
                                if u1075 then
                                    u1075:Disconnect();
                                    u1075 = nil;
                                end;

                                return;
                            end;

                            u1072 = true;
                            local v1077 = u1023 and u1065:FindFirstChildWhichIsA("Highlight", true);

                            if v1077 then
                                ts:Create(v1077, TweenInfo.new(math_clamp_ret2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    FillTransparency = 1,
                                    OutlineTransparency = 1
                                }):Play();
                            end;

                            for _, descendant in pairs(u1065:GetDescendants()) do
                                if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                                    ts:Create(descendant, TweenInfo.new(math_clamp_ret2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;

                            task.delay(math_clamp_ret2, function() -- Line: 7439
                                -- upvalues: u1075 (ref), u1065 (ref)
                                if u1075 then
                                    u1075:Disconnect();
                                    u1075 = nil;
                                end;

                                if u1065 and u1065.Parent then
                                    u1065:Destroy();
                                end;
                            end);
                        end);
                    end;

                    local v1078 = nil;

                    local function normalizeAnimationId(p1079) -- Line: 7457
                        if type(p1079) == "number" then
                            local math_floor_ret = math.floor(p1079);
                            p1079 = tostring(math_floor_ret);
                        end;

                        if type(p1079) ~= "string" then
                            return nil;
                        end;

                        local v1080 = p1079:gsub("^%s+", ""):gsub("%s+$", "");

                        if v1080 == "" or v1080 == "0" then
                            return nil;
                        end;

                        local v1081 = v1080:match("rbxassetid://(%d+)") or (v1080:match("[?&]id=(%d+)") or v1080:match("(%d+)"));

                        if v1081 and v1081 ~= "" then
                            return "rbxassetid://" .. v1081;
                        end;

                        return nil;
                    end;

                    local function readPoseSnapshotOverride() -- Line: 7493
                        -- upvalues: u992 (ref), Bind (ref)
                        local v1082 = u992.UsePoseSnapshot == true;

                        if Bind and Bind.GetAttribute then
                            local Attribute = Bind:GetAttribute("__AfterimageUsePoseSnapshot");

                            if Attribute ~= nil then
                                v1082 = Attribute == true;
                            end;
                        end;

                        return v1082;
                    end;

                    local function snapshotPoseFromSource(p1083: userdata, p1084: userdata) -- Line: 7503
                        if not (p1083 and p1084) then
                            return 0;
                        end;

                        local v1085 = {};

                        for _, descendant in ipairs(p1083:GetDescendants()) do
                            if descendant:IsA("Motor6D") and (descendant.Part1 and descendant.Name ~= "PropConnection") then
                                v1085[descendant.Part1.Name] = descendant.Transform;
                            end;
                        end;

                        local v1086 = 0;

                        for _, descendant in ipairs(p1084:GetDescendants()) do
                            if descendant:IsA("Motor6D") and (descendant.Part1 and descendant.Name ~= "PropConnection") then
                                local v1087 = v1085[descendant.Part1.Name];

                                if typeof(v1087) == "CFrame" then
                                    descendant.Transform = v1087;
                                    v1086 = v1086 + 1;
                                end;
                            end;
                        end;

                        return v1086;
                    end;

                    local v1091, u1092 = (function() -- Line: 7476, Name: readOverrideFromPayloadOrBind
                        -- upvalues: normalizeAnimationId (copy), u992 (ref), Bind (ref)
                        local v1088 = normalizeAnimationId(u992.AnimationId);
                        local v1089 = tonumber(u992.AnimationTimePosition);
                        local v1090;

                        if Bind and Bind.GetAttribute then
                            v1090 = normalizeAnimationId(Bind:GetAttribute("__AfterimageAnimId"));

                            if v1090 then
                                v1089 = tonumber(Bind:GetAttribute("__AfterimageAnimT"));
                            else
                                v1090 = v1088;
                            end;
                        else
                            v1090 = v1088;
                        end;

                        if type(v1089) ~= "number" or v1089 < 0 then
                            v1089 = nil;
                        end;

                        return v1090, v1089;
                    end)();
                    local v1093 = u992.UsePoseSnapshot == true;

                    if Bind and Bind.GetAttribute then
                        local Attribute = Bind:GetAttribute("__AfterimageUsePoseSnapshot");

                        if Attribute ~= nil then
                            v1093 = Attribute == true;
                        end;
                    end;

                    if v1093 and snapshotPoseFromSource(Character, u1065) <= 0 then
                        v1093 = false;
                    end;

                    if v1093 or not v1091 then
                        if not v1093 then
                            for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                                local v1094 = v.Animation and v.Animation.AnimationId;

                                if v1094 == "rbxassetid://14374357351" or v1094 == "rbxassetid://12273188754" then
                                    local Animation = Instance.new("Animation");
                                    Animation.AnimationId = v1094;
                                    v1078 = u1065.Humanoid.Animator:LoadAnimation(Animation);
                                    v1078:Play(0);
                                    v1078.TimePosition = v.TimePosition;
                                    v1078:AdjustSpeed(0.01);
                                    break;
                                end;
                            end;

                            if not v1078 then
                                local v1095 = -1;
                                local v1096 = -1;
                                local v1097 = -1;
                                local v1098 = nil;

                                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                                    local v1099 = v.Animation and v.Animation.AnimationId;

                                    if type(v1099) == "string" and (v1099 ~= "" and (v1099 ~= "rbxassetid://14516273501" and v1099 ~= "rbxassetid://7807831448")) then
                                        local v1100 = typeof(v.Priority) == "EnumItem" and (v.Priority.Value or 0) or 0;
                                        local v1101 = v.WeightCurrent or 0;
                                        local v1102 = v.TimePosition or 0;

                                        if (v1095 < v1100 or v1100 == v1095 and v1096 < v1101) and true or (v1100 == v1095 and (v1101 == v1096 and v1097 < v1102) and true or false) then
                                            v1098 = v;
                                            v1097 = v1102;
                                            v1096 = v1101;
                                            v1095 = v1100;
                                        end;
                                    end;
                                end;

                                if v1098 then
                                    local Animation = Instance.new("Animation");
                                    Animation.AnimationId = v1098.Animation.AnimationId;
                                    v1078 = u1065.Humanoid.Animator:LoadAnimation(Animation);
                                    v1078:Play(0);
                                    v1078.TimePosition = v1098.TimePosition;
                                    v1078:AdjustSpeed(0.01);
                                end;
                            end;

                            if not v1078 then
                                task.spawn(function() -- Line: 7607
                                    -- upvalues: u1065 (copy), Character (ref)
                                    local v1103 = os.clock() + 0.1;

                                    while os.clock() < v1103 do
                                        task.wait();

                                        if not (u1065 and u1065.Parent) then
                                            return;
                                        end;

                                        local v1104 = Character and Character.Parent and Character:FindFirstChildOfClass("Humanoid");

                                        if not v1104 then
                                            return;
                                        end;

                                        local v1105 = -1;
                                        local v1106 = -1;
                                        local v1107 = -1;
                                        local v1108 = nil;

                                        for _, v in pairs(v1104:GetPlayingAnimationTracks()) do
                                            local v1109 = v.Animation and v.Animation.AnimationId;

                                            if type(v1109) == "string" and (v1109 ~= "" and v1109 ~= "rbxassetid://14516273501") then
                                                local v1110 = typeof(v.Priority) == "EnumItem" and (v.Priority.Value or 0) or 0;
                                                local v1111 = v.WeightCurrent or 0;
                                                local v1112 = v.TimePosition or 0;

                                                if (v1105 < v1110 or v1110 == v1105 and v1106 < v1111) and true or (v1110 == v1105 and (v1111 == v1106 and v1107 < v1112) and true or false) then
                                                    v1108 = v;
                                                    v1107 = v1112;
                                                    v1106 = v1111;
                                                    v1105 = v1110;
                                                end;
                                            end;
                                        end;

                                        local v1113 = u1065:FindFirstChildOfClass("Humanoid");

                                        if v1113 then
                                            v1113 = v1113:FindFirstChildOfClass("Animator");
                                        end;

                                        if v1108 and v1113 then
                                            local Animation = Instance.new("Animation");
                                            Animation.AnimationId = v1108.Animation.AnimationId;
                                            local v1114 = v1113:LoadAnimation(Animation);
                                            v1114:Play(0);
                                            v1114.TimePosition = v1108.TimePosition;
                                            v1114:AdjustSpeed(0.01);

                                            return;
                                        end;
                                    end;
                                end);
                            end;
                        end;
                    else
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = v1091;
                        local u1115 = u1065.Humanoid.Animator:LoadAnimation(Animation);
                        u1115:Play(0);

                        if u1092 then
                            pcall(function() -- Line: 7542
                                -- upvalues: u1115 (ref), u1092 (copy)
                                u1115.TimePosition = u1092;
                            end);
                        end;

                        u1115:AdjustSpeed(0.01);
                    end;
                end;

                tick();

                local function getListenerIndexFromBindName(p1116: string) -- Line: 7659
                    if type(p1116) ~= "string" then
                        return 0;
                    end;

                    local v1117 = tonumber(p1116:match("_(%d+)$"));

                    return (type(v1117) ~= "number" or v1117 < 1) and 0 or v1117;
                end;

                local function start() -- Line: 7670
                    -- upvalues: u1033 (ref), Character (copy), u1042 (ref), incam (ref), getStackSettings (copy), Bind (copy), u992 (copy), u1044 (ref), u1046 (ref), spawnAfterimageAt (copy)
                    if u1033 then
                        return;
                    end;

                    local v1118 = Character and Character.PrimaryPart;

                    if not v1118 then
                        if not u1042 then
                            u1042 = true;
                        end;

                        return;
                    end;

                    if not incam(v1118.Position) then
                        return;
                    end;

                    local CFrame2 = v1118.CFrame;
                    local v1119, v1120, v1121 = getStackSettings();
                    local v1122;

                    if v1119 == "Left" then
                        v1122 = -CFrame2.RightVector;
                    elseif v1119 == "Right" then
                        v1122 = CFrame2.RightVector;
                    elseif v1119 == "Forward" then
                        v1122 = CFrame2.LookVector;
                    elseif v1119 == "Back" then
                        v1122 = -CFrame2.LookVector;
                    else
                        v1122 = v1119 == "Up" and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 0);
                    end;

                    local v1123 = CFrame2 - CFrame2.Position;
                    local v1124 = Bind and Bind.Name or "";
                    local v1125;

                    if type(v1124) == "string" then
                        local v1126 = tonumber(v1124:match("_(%d+)$"));
                        v1125 = (type(v1126) ~= "number" or v1126 < 1) and 0 or v1126;
                    else
                        v1125 = 0;
                    end;

                    if v1125 < 1 then
                        local v1127 = tonumber(u992.StackStartIndex);

                        if type(v1127) == "number" then
                            v1125 = math.floor(v1127 + 0.5);

                            if v1125 < 1 then
                                if u1044 then
                                    v1125 = 1;
                                else
                                    u1044 = true;
                                    v1125 = 1;
                                end;
                            end;
                        else
                            v1125 = 1;
                        end;
                    end;

                    if v1125 <= u1046 then
                        return;
                    end;

                    if v1119 == "Off" then
                        spawnAfterimageAt(CFrame2);
                        u1046 = v1125;

                        return;
                    end;

                    if v1120 < v1125 then
                        return;
                    end;

                    spawnAfterimageAt(CFrame.new(CFrame2.Position + v1122 * (v1125 * v1121)) * v1123);
                    u1046 = v1125;
                end;

                local v1128 = tonumber(u992.Duration) or 3;
                local u1129 = Bind:GetPropertyChangedSignal("Name"):Connect(start);
                task.defer(start);
                task.delay(math.clamp(v1128 ~= v1128 and 3 or v1128, 0.05, 30), function() -- Line: 7721
                    -- upvalues: u1033 (ref), u1034 (ref), u1129 (ref), u1004 (copy), u1032 (copy), u1043 (ref), u992 (copy)
                    u1033 = true;

                    if u1034 then
                        pcall(task.cancel, u1034);
                    end;

                    u1129:Disconnect();

                    if u1004 and u1004.Parent then
                        u1004:Destroy();
                    end;

                    local os_clock_ret = os.clock();

                    for _, v in pairs(u1032) do
                        if v and v.Parent then
                            local v1130 = tonumber(v:GetAttribute("__AfterimageDestroyAt"));

                            if type(v1130) == "number" and os_clock_ret < v1130 then
                                local math_max_ret = math.max(0.05, v1130 - os_clock_ret + 0.05);
                                game.Debris:AddItem(v, math_max_ret);

                                if not u1043 then
                                    u1043 = true;
                                end;
                            elseif u992.SlowDestroy then
                                game.Debris:AddItem(v, 0.5);
                            else
                                v:Destroy();
                            end;
                        end;
                    end;

                    table.clear(u1032);
                end);

                return CONTINUE;
            end;

            local PrimaryPart = u1004.PrimaryPart;

            if typeof(Bind) ~= "Instance" or (typeof(Character) ~= "Instance" or not (Character.PrimaryPart and PrimaryPart)) then
                if u1034 then
                    pcall(task.cancel, u1034);
                end;

                u1004:Destroy();

                return;
            end;

            local function _(p1131, p1132, p1133, p1134) -- Line: 6921
                if typeof(p1131) == "number" and p1131 == p1131 then
                    return math.clamp(p1131, p1133, p1134);
                end;

                return p1132;
            end;

            local function _(p1135, p1136) -- Line: 6927
                if typeof(p1135) ~= "Vector3" or (p1135.X ~= p1135.X or (p1135.Y ~= p1135.Y or p1135.Z ~= p1135.Z)) then
                    return Vector3.new(0, 0, 0);
                end;

                local math_clamp_ret = math.clamp(p1135.X, -p1136, p1136);
                local math_clamp_ret2 = math.clamp(p1135.Y, -p1136, p1136);
                local math_clamp_ret3 = math.clamp(p1135.Z, -p1136, p1136);

                return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
            end;

            local RunService = game:GetService("RunService");
            local u1137 = typeof(p995) == "number" and p995 or tick();
            local u1138;

            if Stand.Hold == true then
                u1138 = (1 / 0);
            else
                local Duration = u992.Duration;
                u1138 = (typeof(Duration) ~= "number" or Duration ~= Duration) and 3 or math.clamp(Duration, 0.05, 120);
            end;

            local FadeTime = u992.FadeTime;
            local u1139 = (typeof(FadeTime) ~= "number" or FadeTime ~= FadeTime) and 0.7 or math.clamp(FadeTime, 0, 10);
            local Speed = Stand.Speed;
            local u1140 = (typeof(Speed) ~= "number" or Speed ~= Speed) and 1 or math.clamp(Speed, 0, 8);
            local Start = Stand.Start;
            local u1141 = (typeof(Start) ~= "number" or Start ~= Start) and 0 or math.clamp(Start, 0, 3600);
            local Transparency = Stand.Transparency;
            local v1142 = (typeof(Transparency) ~= "number" or Transparency ~= Transparency) and 0 or math.clamp(Transparency, 0, 0.95);
            local u1143 = Stand.Loop == true;
            local u1144 = Stand.Freeze == true and true or u1140 <= 0;
            local u1145 = Stand.Follow ~= false;
            local Rot = Stand.Rot;
            local v1146;

            if typeof(Rot) == "Vector3" and (Rot.X == Rot.X and (Rot.Y == Rot.Y and Rot.Z == Rot.Z)) then
                local math_clamp_ret = math.clamp(Rot.X, -36000, 36000);
                local math_clamp_ret2 = math.clamp(Rot.Y, -36000, 36000);
                local math_clamp_ret3 = math.clamp(Rot.Z, -36000, 36000);
                v1146 = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
            else
                v1146 = Vector3.new(0, 0, 0);
            end;

            local CFrame_new = CFrame.new;
            local Offset = Stand.Offset;
            local v1147;

            if typeof(Offset) == "Vector3" and (Offset.X == Offset.X and (Offset.Y == Offset.Y and Offset.Z == Offset.Z)) then
                local math_clamp_ret = math.clamp(Offset.X, -200, 200);
                local math_clamp_ret2 = math.clamp(Offset.Y, -200, 200);
                local math_clamp_ret3 = math.clamp(Offset.Z, -200, 200);
                v1147 = Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
            else
                v1147 = Vector3.new(0, 0, 0);
            end;

            local u1148 = CFrame_new(v1147) * CFrame.fromOrientation(math.rad(v1146.X), math.rad(v1146.Y), (math.rad(v1146.Z)));
            local CFrame2 = Character.PrimaryPart.CFrame;
            PrimaryPart.CFrame = CFrame2 * u1148;
            local u1149;

            if u1023 then
                u1149 = Instance.new("Highlight");
                local v1150;

                if u1028 then
                    v1150 = getAfterimageLimb(u1004, u1028) or u1004;
                else
                    v1150 = u1004;
                end;

                u1149.Adornee = v1150;
                u1149.DepthMode = Enum.HighlightDepthMode.Occluded;
                u1149.OutlineTransparency = 1;
                local HighlightFillTransparency = u992.HighlightFillTransparency;
                u1149.FillTransparency = (typeof(HighlightFillTransparency) ~= "number" or HighlightFillTransparency ~= HighlightFillTransparency) and 0.5 or math.clamp(HighlightFillTransparency, 0, 1);
                u1149.FillColor = Color3_fromRGB_ret;
                u1149.Parent = u1004;
            else
                u1149 = nil;
            end;

            local u1151;

            if u1023 then
                u1151 = u992.NeonParts ~= false;
            else
                u1151 = u1023;
            end;

            local u1152 = {};
            local u1153 = {};

            for _, descendant in pairs(u1004:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    if u1151 then
                        descendant.Material = Enum.Material.Neon;
                        descendant.Color = Color3_fromRGB_ret;
                        descendant.CastShadow = false;
                    end;

                    if descendant.Transparency < 1 then
                        descendant.Transparency = v1142;
                        table.insert(u1152, descendant);
                        table.insert(u1153, descendant);
                    end;
                elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                    if descendant.Transparency < 1 then
                        descendant.Transparency = math.max(descendant.Transparency, v1142);
                        table.insert(u1153, descendant);
                    end;
                elseif u1151 and (descendant:IsA("FileMesh") or descendant:IsA("SpecialMesh")) then
                    descendant.VertexColor = Vector3.new(Color3_fromRGB_ret.R, Color3_fromRGB_ret.G, Color3_fromRGB_ret.B);
                end;
            end;

            local u1154 = nil;
            local u1155 = nil;
            local u1156 = nil;
            local u1157 = nil;
            local u1158;

            if typeof(Stand.Pose) == "string" then
                u1158 = Stand.Pose;
            else
                u1158 = false;
            end;

            local function _() -- Line: 6987
                -- upvalues: u1144 (copy), u1141 (ref), u1137 (copy), u1140 (copy)
                if u1144 then
                    return u1141;
                end;

                return u1141 + (tick() - u1137) * u1140;
            end;

            local function u1161() -- Line: 6993
                -- upvalues: u1154 (ref), u1144 (copy), u1141 (ref), u1137 (copy), u1140 (copy), u1143 (copy), u1156 (ref)
                local Length = u1154.Length;
                local v1159;

                if u1144 then
                    v1159 = u1141;
                else
                    v1159 = u1141 + (tick() - u1137) * u1140;
                end;

                local v1160 = u1144;

                if u1143 then
                    v1159 = v1159 % Length;
                elseif Length - 0.03 <= v1159 then
                    v1159 = math.max(Length - 0.03, 0);
                    v1160 = true;
                end;

                if not u1154.IsPlaying then
                    u1154:Play(0);
                end;

                u1154.TimePosition = v1159;
                u1154:AdjustSpeed(v1160 and 0 or u1140);
                u1156 = v1160;
            end;

            if not (u1158 or (typeof(Stand.Id) ~= "string" or (#Stand.Id > 40 or not Stand.Id:match("^rbxassetid://%d+$")))) then
                local v1162 = u1004:FindFirstChildOfClass("Humanoid");
                local v1163 = v1162 and v1162:FindFirstChildOfClass("Animator");

                if v1163 then
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = Stand.Id;
                    Animation.Parent = u1004;
                    u1154 = v1163:LoadAnimation(Animation);
                    u1154:Play(0);
                    u1154:AdjustSpeed(u1144 and 0 or u1140);
                end;
            end;

            local u1164 = u991[Character];

            if not u1164 then
                u1164 = {};
                u991[Character] = u1164;
            end;

            local u1165 = nil;
            local u1166 = nil;
            local u1167 = false;
            local u1168 = false;
            local u1169 = Color3_fromRGB_ret;

            local function u1171(p1170) -- Line: 7032
                -- upvalues: u1149 (ref), ts (ref), u1153 (copy)
                local TweenInfo_new_ret = TweenInfo.new(p1170, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                if u1149 then
                    ts:Create(u1149, TweenInfo_new_ret, {
                        FillTransparency = 1
                    }):Play();
                end;

                for _, v in pairs(u1153) do
                    ts:Create(v, TweenInfo_new_ret, {
                        Transparency = 1
                    }):Play();
                end;
            end;

            local function u1173() -- Line: 7042
                -- upvalues: u1033 (ref), u1034 (ref), u1165 (ref), u1166 (ref), u1164 (ref), u1173 (ref), u991 (ref), Character (copy), u1157 (ref), u1004 (copy)
                if u1033 then
                    return;
                end;

                u1033 = true;

                if u1034 then
                    pcall(task.cancel, u1034);
                end;

                if u1165 then
                    u1165:Disconnect();
                end;

                if u1166 then
                    u1166:Disconnect();
                end;

                local table_find_ret = table.find(u1164, u1173);

                if table_find_ret then
                    table.remove(u1164, table_find_ret);
                end;

                if #u1164 == 0 and u991[Character] == u1164 then
                    u991[Character] = nil;
                end;

                local v1172 = u1157 and shared.MoveEditorStopCustomAnimOnTarget;

                if v1172 then
                    v1172(u1004);
                end;

                u1004:Destroy();
            end;

            u1165 = RunService.RenderStepped:Connect(function(p1174) -- Line: 7072
                -- upvalues: u1137 (copy), u1167 (ref), Bind (copy), Stand (copy), u1173 (ref), u1138 (ref), u1139 (ref), u1004 (copy), u1168 (ref), u1171 (copy), u1145 (copy), Character (copy), CFrame2 (ref), PrimaryPart (copy), u1148 (copy), u1023 (copy), u1169 (ref), Color3_fromRGB_ret (ref), u1149 (ref), u1151 (copy), u1152 (copy), u1158 (ref), u1140 (copy), u1143 (copy), u1144 (copy), u1141 (ref), u1157 (ref), u1154 (ref), u1155 (ref), u1161 (copy), u1156 (ref)
                local v1175 = tick() - u1137;

                if not (u1167 or Bind:IsDescendantOf(game)) then
                    u1167 = true;

                    if Stand.Preview == true then
                        u1173();

                        return;
                    end;

                    u1138 = v1175 + 0.15;
                    u1139 = 0.15;
                end;

                if u1138 <= v1175 or not u1004.Parent then
                    u1173();

                    return;
                end;

                if not u1168 and u1138 - u1139 <= v1175 then
                    u1168 = true;
                    u1171((math.max(u1138 - v1175, 0.03)));
                end;

                if u1145 then
                    local PrimaryPart2 = Character.PrimaryPart;

                    if PrimaryPart2 then
                        CFrame2 = PrimaryPart2.CFrame;
                    end;

                    PrimaryPart.CFrame = CFrame2 * u1148;
                end;

                if u1023 and (not u1168 and u1169 ~= Color3_fromRGB_ret) then
                    u1169 = Color3_fromRGB_ret;
                    u1149.FillColor = u1169;

                    if u1151 then
                        for _, v in pairs(u1152) do
                            v.Color = u1169;
                        end;
                    end;
                end;

                if u1158 then
                    local shared_MoveEditorPlayCustomAnimOnTarget = shared.MoveEditorPlayCustomAnimOnTarget;

                    if shared_MoveEditorPlayCustomAnimOnTarget then
                        local v1176 = {
                            Pose = u1158,
                            PoseDur = Stand.PoseDur,
                            Speed = u1140,
                            Loop = u1143
                        };
                        local v1177;

                        if u1144 then
                            v1177 = u1141;
                        else
                            v1177 = u1141 + (tick() - u1137) * u1140;
                        end;

                        v1176.At = v1177;
                        v1176.Freeze = u1144;
                        local success, result = pcall(shared_MoveEditorPlayCustomAnimOnTarget, u1004, v1176);

                        if not success or result ~= nil then
                            u1157 = success and result;
                            u1158 = nil;
                        end;
                    end;

                    return;
                end;

                if not u1154 then
                    return;
                end;

                local Length = u1154.Length;

                if Length <= 0 then
                    return;
                end;

                if u1155 then
                    if u1156 then
                        return;
                    end;

                    if u1143 then
                        if not u1154.IsPlaying then
                            u1154:Play(0);
                            u1154:AdjustSpeed(u1140);

                            return;
                        end;
                    elseif not u1154.IsPlaying or u1154.TimePosition >= Length - math.max(0.06, p1174 * 3 * u1140) then
                        u1156 = true;

                        if not u1154.IsPlaying then
                            u1154:Play(0);
                        end;

                        u1154.TimePosition = math.max(Length - 0.03, 0);
                        u1154:AdjustSpeed(0);
                    end;

                    return;
                end;

                u1155 = true;
                u1154.Looped = u1143;
                u1161();
            end);

            if Stand.Freeze == true then
                local Attribute = Bind:GetAttribute("StandT");
                local v1178 = u1141;

                if typeof(Attribute) == "number" and Attribute == Attribute then
                    v1178 = math.clamp(Attribute, 0, 3600);
                end;

                u1141 = v1178;
                u1166 = Bind:GetAttributeChangedSignal("StandT"):Connect(function() -- Line: 7155
                    -- upvalues: u1141 (ref), Bind (copy), u1157 (ref), u1004 (copy), u1154 (ref), u1155 (ref), u1161 (copy)
                    local Attribute2 = Bind:GetAttribute("StandT");
                    local v1179 = u1141;

                    if typeof(Attribute2) == "number" and Attribute2 == Attribute2 then
                        v1179 = math.clamp(Attribute2, 0, 3600);
                    end;

                    u1141 = v1179;

                    if u1157 then
                        local shared_MoveEditorSeekCustomAnimOnTarget = shared.MoveEditorSeekCustomAnimOnTarget;

                        if shared_MoveEditorSeekCustomAnimOnTarget then
                            shared_MoveEditorSeekCustomAnimOnTarget(u1004, u1141);
                        end;
                    elseif u1154 and u1155 then
                        u1161();
                    end;
                end);
            end;

            if #u1164 >= 3 then
                u1164[1]();
            end;

            table.insert(u1164, u1173);
        end;

        function v990.FlowingWaterAfterimage(u1180, p1181, p1182, p1183) -- Line: 7753
            -- upvalues: incam (copy), smartEmit (copy), CONTINUE (copy)
            local Character = u1180.Character;

            if Character and (Character.PrimaryPart and incam(Character.PrimaryPart.Position)) then
                if u1180.Delay and (u1180.Delay ~= nil and u1180.Delay ~= game.Players.LocalPlayer.Character) then
                    local v1184 = tick();

                    repeat
                        task.wait();
                    until tick() - v1184 >= 0.5 or u1180.Delay.PrimaryPart.Velocity.Magnitude >= 8;

                    if not u1180.Bind.Parent then
                        return;
                    end;
                end;

                local Bind = u1180.Bind;
                local Character2 = u1180.Character;
                local u1185 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();
                u1185:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                u1185.Parent = workspace.Thrown;
                u1185.PrimaryPart.Anchored = true;
                u1185.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                u1185.Humanoid:ApplyDescription(Character2.Humanoid:GetAppliedDescription());

                for _, descendant in pairs(u1185:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CollisionGroup = "untouchable";
                        descendant.Massless = true;
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = false;
                    end;
                end;

                local u1186 = { u1185 };
                local u1187 = false;

                local function fadeeeme(p1188) -- Line: 7795
                    -- upvalues: u1180 (copy), smartEmit (ref), incam (ref)
                    if u1180.useaura then
                        local v1189 = game.ReplicatedStorage.Resources.lofaelolool:Clone();
                        game.Debris:AddItem(v1189, 4);
                        v1189.Parent = workspace.Thrown;
                        v1189.CFrame = p1188.PrimaryPart.CFrame * CFrame.new(0, -2.74, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
                        local Random_new_ret = Random.new();

                        local function randMul() -- Line: 7804
                            -- upvalues: Random_new_ret (copy)
                            return Random_new_ret:NextNumber(0.5, 1.5);
                        end;

                        for i, descendant in pairs(v1189:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.SpreadAngle = Vector2.new(descendant.SpreadAngle.X * Random_new_ret:NextNumber(0.5, 1.5), descendant.SpreadAngle.Y * Random_new_ret:NextNumber(0.5, 1.5));
                                descendant.Brightness = i == 1 and Random_new_ret:NextNumber(0.15, 1.5) or Random_new_ret:NextNumber(2, 6);
                                local v1190 = math.random(1, 2) == 1 and -Random_new_ret:NextNumber(0.15, 0.5) or Random_new_ret:NextNumber(0.15, 0.5);
                                descendant.Lifetime = NumberRange.new(math.max(0, descendant.Lifetime.Min + v1190), (math.max(0, descendant.Lifetime.Max + v1190)));
                                local v1191 = descendant:GetAttribute("EmitCount") * Random_new_ret:NextNumber(0.5, 1.5);
                                local math_round_ret = math.round(v1191);
                                smartEmit(descendant, (math.max(1, math_round_ret)));
                            end;
                        end;
                    end;

                    local v1192 = 0;
                    local v1193 = {};

                    for _, descendant in ipairs(p1188:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            if descendant.Name == "HumanoidRootPart" then
                                descendant.Transparency = 1;
                            else
                                v1192 = v1192 + 1;
                                v1193[v1192] = descendant;
                            end;
                        end;
                    end;

                    local v1194 = (u1180.FadeTime or 1) * 0.75;
                    local v1195;

                    if u1180.SecondFadeTime then
                        v1195 = math.random(2, 4);
                        v1194 = v1194 * Random.new():NextNumber(1, 0.9);
                    else
                        v1195 = 6;
                    end;

                    local v1196 = v1194 / v1195;

                    for i = 1, v1195 - 1 do
                        task.wait(v1196);
                        local v1197 = i / v1195;

                        if p1188.PrimaryPart and not incam(p1188.PrimaryPart.Position) then
                            p1188:Destroy();

                            return;
                        end;

                        local _ = i;

                        for i2 = 1, v1192 do
                            v1193[i2].LocalTransparencyModifier = v1197;
                            local _ = i2;
                        end;
                    end;

                    p1188:Destroy();
                end;

                tick();

                local function v1200() -- Line: 7864
                    -- upvalues: u1187 (ref), incam (ref), Character2 (copy), u1185 (copy), u1180 (copy), u1186 (copy), fadeeeme (copy)
                    if u1187 then
                        return;
                    end;

                    if not incam(Character2.PrimaryPart.Position) then
                        return;
                    end;

                    local u1198 = u1185:Clone();

                    if u1180.useaura then
                        require(game.ReplicatedStorage.Emotes.VFX.VfxMods.HunterVariant).auraevent(u1198);
                    end;

                    task.delay(4, function() -- Line: 7877
                        -- upvalues: u1198 (copy)
                        if u1198 and u1198.Parent then
                            u1198:Destroy();
                        end;
                    end);
                    local CFrame2 = Character2.PrimaryPart.CFrame;

                    if u1180.followoffset then
                        local cameraoffsetadjustment = Character2:FindFirstChild("cameraoffsetadjustment");

                        if cameraoffsetadjustment then
                            CFrame2 = CFrame2 * CFrame.new(cameraoffsetadjustment.Value * 1.15);
                        end;
                    end;

                    u1198:SetPrimaryPartCFrame(CFrame2);
                    u1198.Parent = workspace.Thrown;
                    u1198:SetPrimaryPartCFrame(CFrame2);
                    table.insert(u1186, u1198);

                    for _, v in pairs(Character2.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://14374357351" or (v.Animation.AnimationId == "rbxassetid://12273188754" or u1180.newanim and v.Animation.AnimationId == "rbxassetid://" .. u1180.newanim) then
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = v.Animation.AnimationId;
                            local v1199 = u1198.Humanoid.Animator:LoadAnimation(Animation);
                            v1199:Play(0);
                            v1199.TimePosition = v.TimePosition;
                            v1199:AdjustSpeed(0.01);
                        end;
                    end;

                    task.delay(u1180.FadeStart, function() -- Line: 7908
                        -- upvalues: u1180 (ref), u1198 (copy), incam (ref), fadeeeme (ref)
                        if u1180.fadeondestroy then
                            return;
                        end;

                        if u1180.fadeondestroy or (not u1198.PrimaryPart or incam(u1198.PrimaryPart.Position)) then
                            if not u1180.fadeondestroy then
                                fadeeeme(u1198);
                            end;

                            return;
                        end;

                        u1198:Destroy();
                    end);
                end;

                local u1201 = Bind:GetPropertyChangedSignal("Name"):Connect(v1200);

                if u1180.fadeondestroy then
                    Bind.Destroying:Once(function() -- Line: 7932
                        -- upvalues: u1186 (copy), fadeeeme (copy)
                        for _, v in pairs(u1186) do
                            task.spawn(function() -- Line: 7934
                                -- upvalues: fadeeeme (ref), v (copy)
                                fadeeeme(v);
                            end);
                        end;
                    end);
                end;

                task.delay(3, function() -- Line: 7941
                    -- upvalues: u1187 (ref), u1201 (ref), u1186 (copy)
                    u1187 = true;
                    u1201:Disconnect();

                    for _, v in pairs(u1186) do
                        v:Destroy();
                    end;

                    table.clear(u1186);
                end);

                return CONTINUE;
            end;
        end;

        function v990.Afterimage(u1202, p1203, p1204, p1205) -- Line: 7954
            -- upvalues: incam (copy), ts (copy), afterimagecache (copy), CONTINUE (copy)
            local Name = u1202.Name;
            local v1206 = game.ReplicatedStorage.Clones:FindFirstChild(Name);

            if not v1206 then
                return;
            end;

            local v1207;

            if typeof(u1202.CFrames) == "Instance" then
                v1207 = u1202.CFrames.HumanoidRootPart.CFrame;
            else
                v1207 = u1202.CFrames.HumanoidRootPart;
            end;

            if not incam(v1207.Position) then
                return;
            end;

            if not u1202.Black then
                local u1208;

                if u1202.Reuse then
                    if afterimagecache[Name] and #afterimagecache[Name] > 0 then
                        u1208 = afterimagecache[Name][1];
                        table.remove(afterimagecache[Name], 1);
                    else
                        u1208 = v1206:Clone();
                    end;
                else
                    u1208 = v1206:Clone();
                end;

                task.delay(u1202.FadeStart or 0.55, function() -- Line: 8030
                    -- upvalues: u1208 (ref), u1202 (copy), ts (ref), afterimagecache (ref), Name (copy)
                    local u1209 = {};

                    for _, descendant in pairs(u1208:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            u1209[#u1209 + 1] = descendant;
                        end;
                    end;

                    local v1210 = u1202.FadeTime or 1;
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 0;
                    game.Debris:AddItem(NumberValue, v1210 + 1);
                    local u1211 = 0;
                    local u1212 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 8046
                        -- upvalues: u1211 (ref), NumberValue (copy), u1209 (copy)
                        if math.random(1, 4) == 4 then
                            return;
                        end;

                        local os_clock_ret = os.clock();

                        if os_clock_ret - u1211 < 0.08 then
                            return;
                        end;

                        u1211 = os_clock_ret;
                        local Value = NumberValue.Value;

                        for i = 1, #u1209 do
                            u1209[i].LocalTransparencyModifier = Value;
                            local _ = i;
                        end;
                    end);
                    task.delay(v1210 + 0.1, function() -- Line: 8057
                        -- upvalues: u1212 (ref)
                        if u1212 then
                            u1212:Disconnect();
                        end;
                    end);
                    ts:Create(NumberValue, TweenInfo.new(v1210, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 1
                    }):Play();
                    task.delay(v1210 + 0.02, function() -- Line: 8063
                        -- upvalues: u1202 (ref), afterimagecache (ref), Name (ref), u1208 (ref)
                        if not u1202.Recycle then
                            u1208:Destroy();

                            return;
                        end;

                        if not afterimagecache[Name] then
                            afterimagecache[Name] = {};
                        end;

                        u1208:SetPrimaryPartCFrame(CFrame.new(100000000, 100000000, 100000000));

                        for _, descendant in pairs(u1208:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.LocalTransparencyModifier = 0;
                                local Attribute = descendant:GetAttribute("OGTransparency");

                                if Attribute then
                                    descendant.Transparency = Attribute;
                                end;
                            end;
                        end;

                        table.insert(afterimagecache[Name], u1208);
                    end);
                end);

                if typeof(u1202.CFrames) == "Instance" then
                    local v1213 = {};

                    for _, child in pairs(u1202.CFrames:GetChildren()) do
                        if child:IsA("BasePart") then
                            v1213[child.Name] = child.CFrame;
                        end;
                    end;

                    u1202.CFrames = v1213;
                end;

                for i, v in pairs(u1202.CFrames) do
                    local v1214 = u1208:FindFirstChild(i);

                    if v1214 then
                        v1214.CFrame = v;
                    end;
                end;

                u1208.Parent = workspace.Thrown;

                return CONTINUE;
            end;

            local u1215 = game.ReplicatedStorage.Resources.Afterimage:Clone();

            for _, v in pairs({ "Left Arm", "Torso", "Right Arm", "Head", "Left Leg", "Right Leg" }) do
                local v1216 = u1202.CFrames:FindFirstChild(v);

                if v1216 then
                    u1215[v].Transparency = 0.5;
                    u1215[v].CFrame = v1216.CFrame;
                end;
            end;

            u1215.Parent = workspace.Thrown;
            task.delay(u1202.FadeStart or 0.55, function() -- Line: 7981
                -- upvalues: u1215 (copy), u1202 (copy), ts (ref)
                local u1217 = {};

                for _, child in pairs(u1215:GetChildren()) do
                    if child:IsA("BasePart") then
                        u1217[#u1217 + 1] = child;
                    end;
                end;

                local v1218 = u1202.FadeTime or 1;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0.5;
                game.Debris:AddItem(NumberValue, v1218 + 1);
                local u1219 = 0;
                local u1220 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 7997
                    -- upvalues: u1219 (ref), NumberValue (copy), u1217 (copy)
                    if math.random(1, 4) == 4 then
                        return;
                    end;

                    local os_clock_ret = os.clock();

                    if os_clock_ret - u1219 < 0.08 then
                        return;
                    end;

                    u1219 = os_clock_ret;
                    local Value = NumberValue.Value;

                    for i = 1, #u1217 do
                        u1217[i].LocalTransparencyModifier = Value;
                        local _ = i;
                    end;
                end);
                task.delay(v1218 + 0.1, function() -- Line: 8008
                    -- upvalues: u1220 (ref)
                    if u1220 then
                        u1220:Disconnect();
                    end;
                end);
                ts:Create(NumberValue, TweenInfo.new(v1218, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                task.delay(v1218 + 0.02, function() -- Line: 8014
                    -- upvalues: u1215 (ref)
                    u1215:Destroy();
                end);
            end);
        end;

        function v990.DebrisLine(u1221, p1222, p1223, p1224) -- Line: 8105
            -- upvalues: rnum (copy), sfx (copy), Shared (copy), legacy (copy), smartEmit (copy), getavailablepart (copy), ray (copy), ts (copy), CONTINUE (copy)
            local v1225;

            if u1221 then
                if u1221.__MoveEditorPreview == true then
                    v1225 = workspace:GetAttribute("CustomMovesEnabled") == true;
                else
                    v1225 = false;
                end;
            else
                v1225 = u1221;
            end;

            local v1226, v1227, v1228;

            if v1225 then
                local function _getMoveEditorPreviewStore() -- Line: 8113
                    if type(shared) ~= "table" then
                        return nil;
                    end;

                    local v1229 = rawget(shared, "__MoveEditorDebrisLinePreviewStore");

                    if type(v1229) ~= "table" then
                        v1229 = {};
                        rawset(shared, "__MoveEditorDebrisLinePreviewStore", v1229);
                    end;

                    return v1229;
                end;

                local function _clearPreviewInstance(u1230) -- Line: 8125
                    if typeof(u1230) ~= "Instance" then
                        return;
                    end;

                    pcall(function() -- Line: 8129
                        -- upvalues: u1230 (copy)
                        u1230.Parent = nil;
                    end);
                    task.delay(12, function() -- Line: 8132
                        -- upvalues: u1230 (copy)
                        if u1230 and u1230.Parent == nil then
                            pcall(function() -- Line: 8134
                                -- upvalues: u1230 (ref)
                                u1230:Destroy();
                            end);
                        end;
                    end);
                end;

                local function _destroyPreviewInstances(p1231) -- Line: 8141
                    -- upvalues: _clearPreviewInstance (copy)
                    if type(p1231) ~= "table" then
                        return;
                    end;

                    for _, v in ipairs(p1231) do
                        _clearPreviewInstance(v);
                    end;
                end;

                if type(shared) == "table" and rawget(shared, "__MoveEditorDebrisLinePreviewWarned") ~= true then
                    rawset(shared, "__MoveEditorDebrisLinePreviewWarned", true);
                end;

                v1226 = tostring(u1221.__MoveEditorPreviewKey or "default");

                if type(shared) == "table" then
                    v1227 = rawget(shared, "__MoveEditorDebrisLinePreviewStore");

                    if type(v1227) ~= "table" then
                        v1227 = {};
                        rawset(shared, "__MoveEditorDebrisLinePreviewStore", v1227);
                    end;
                else
                    v1227 = nil;
                end;

                if v1227 and type(v1227[v1226]) == "table" then
                    local instances = v1227[v1226].instances;

                    if type(instances) == "table" then
                        for _, v in ipairs(instances) do
                            _clearPreviewInstance(v);
                        end;
                    end;

                    v1227[v1226] = nil;
                end;

                if u1221.__MoveEditorPreviewClear == true then
                    return;
                end;

                v1228 = {};
            else
                v1226 = nil;
                v1227 = nil;
                v1228 = nil;
            end;

            local v1232 = u1221.Part and u1221.Part.CFrame or u1221.CFrame;
            local v1233 = {};
            local v1234 = {};
            local v1235;

            if u1221 then
                if u1221.UseCustomMoveOverrides == true then
                    v1235 = workspace:GetAttribute("CustomMovesEnabled") == true;
                else
                    v1235 = false;
                end;
            else
                v1235 = u1221;
            end;

            local u1236, v1237, u1238;

            if v1235 then
                u1236 = u1221.DisableSFX == true and true or u1221.DisableSfx == true;
                v1237 = u1221.DisableCenterRocks == true;

                if u1221.NoParticles == true then
                    u1238 = true;
                else
                    u1238 = false;
                end;
            else
                v1237 = false;
                u1236 = false;
                u1238 = false;
            end;

            local v1239 = v1232 + v1232.lookVector * 1.793;
            local v1240 = u1221.SuperSerious and (tonumber(u1221.Scale) or 1) or 1;
            local v1241 = u1221.SuperSerious and (3.5 * v1240 or 1) or 1;
            local Destruction = require(game.ReplicatedStorage.Destruction);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, workspace.Live };

            local function dlCarHit(p1242) -- Line: 8185
                -- upvalues: RaycastParams_new_ret (copy)
                local v1243 = workspace:Raycast(p1242, Vector3.new(0, -12, 0), RaycastParams_new_ret);
                local v1244;

                if v1243 then
                    v1244 = v1243.Instance:FindFirstAncestorWhichIsA("Model");
                else
                    v1244 = v1243;
                end;

                while v1244 and v1244:GetAttribute("CarS") == nil do
                    v1244 = v1244:FindFirstAncestorWhichIsA("Model");
                end;

                return v1244 and v1243 and v1243 or nil, v1244;
            end;

            local _, v1245 = dlCarHit(v1239.Position);
            local v1246;

            if v1245 then
                v1246 = Destruction.RideKeep(v1239) or v1239;
            else
                v1246 = v1239;
            end;

            local function dlOnCar(p1247, p1248) -- Line: 8195
                -- upvalues: dlCarHit (copy)
                local v1249 = nil;

                for _, v in { Vector3.new(0, 0, 0), Vector3.new(0.4, 0, 0.4), Vector3.new(-0.4, 0, 0.4), Vector3.new(0.4, 0, -0.4), Vector3.new(-0.4, 0, -0.4) } do
                    local v1250 = dlCarHit(p1247.Position + Vector3.new(v.X * p1248.X, 0, v.Z * p1248.Z));

                    if not v1250 then
                        return nil;
                    end;

                    v1249 = v1249 or v1250;
                end;

                return v1249;
            end;

            local v1251 = u1221.Seed or math.random(1, 2000000000);
            local Random_new_ret = Random.new(v1251);
            local u1252 = rnum;

            local function v1256(p1253, p1254, p1255) -- Line: 8210
                -- upvalues: u1252 (copy), Random_new_ret (copy)
                return u1252(p1253, p1254, p1255, Random_new_ret);
            end;

            local Part = Instance.new("Part");

            if v1228 then
                table.insert(v1228, Part);
            end;

            Part.Anchored = true;
            Part.Transparency = 1;
            Part.CanCollide = false;
            Part.CFrame = v1239;
            Part.Parent = workspace.Thrown;

            if not (u1221.NoParticles or u1236) then
                for i = 1, 2 do
                    sfx({
                        SoundId = "rbxassetid://7556019578",
                        Volume = 4,
                        RollOffMaxDistance = 455,
                        Parent = Part
                    }):Play();
                    local _ = i;
                end;
            end;

            Shared.RideTween(Part, TweenInfo.new(0.75, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                CFrame = v1232 + v1239.lookVector * 75
            });
            game:GetService("Debris"):AddItem(Part, 6);

            for i = 1, math.min(u1221.Times or 0, 80) + 20 do
                local v1257 = Destruction.RideGet(v1246);
                local v1258 = i;

                for i2 = 1, 2 do
                    local v1259 = u1221.Spread or 2.25;

                    if i2 == 2 then
                        v1259 = v1259 * -1;
                    end;

                    local v1260;

                    if i2 == 1 and v1258 % 2 == 1 then
                        local Attachment = Instance.new("Attachment");

                        if v1228 then
                            table.insert(v1228, Attachment);
                        end;

                        Attachment.Parent = workspace.Terrain;
                        Attachment.WorldCFrame = v1257 + v1257.lookVector * (v1258 * 3.6 * v1240);
                        Attachment.WorldCFrame = CFrame.new(Attachment.WorldCFrame.p, v1257.p);
                        local u1261 = legacy.Push:Clone();

                        if v1228 then
                            table.insert(v1228, u1261);
                        end;

                        u1261.Parent = Attachment;
                        game:GetService("Debris"):AddItem(Attachment, 4);
                        local v1262 = u1221.SuperSerious and 55 or 5;
                        v1260 = i2;
                        local v1263 = {};

                        for _, v in pairs(u1261.Size.Keypoints) do
                            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                            local Time = v.Time;
                            local v1264 = v.Value * math.clamp(v1258 / 4, 0.35, v1262) * v1240;
                            table.insert(v1263, NumberSequenceKeypoint_new(Time, v1264, v.Envelope));
                        end;

                        u1261.Size = NumberSequence.new(v1263);
                        task.delay(0, function() -- Line: 8269
                            -- upvalues: u1221 (copy), u1252 (copy), Random_new_ret (copy), smartEmit (ref), u1261 (copy)
                            if not u1221.NoParticles then
                                smartEmit(u1261, (u1252(2, 3, true, Random_new_ret)));
                            end;
                        end);
                    else
                        v1260 = i2;
                    end;

                    local u1265 = getavailablepart() or Instance.new("Part");

                    if v1228 then
                        table.insert(v1228, u1265);
                    end;

                    table.insert(v1234, u1265);
                    u1265.Name = "Debris";
                    u1265.Anchored = true;
                    u1265.CanCollide = true;
                    u1265.Transparency = 1;
                    local v1266 = u1252(0.75, 1, nil, Random_new_ret);
                    local v1267 = u1252(0.75, 1, nil, Random_new_ret);
                    u1265.Size = Vector3.new(v1266, v1267, v1256(0.75, 1)) * (v1258 / u1252(2, 3, nil, Random_new_ret));
                    local v1268 = u1252(3.75, 4.25, nil, Random_new_ret);

                    if u1221.SuperSerious then
                        v1268 = v1268 * v1241;
                    end;

                    u1265.CFrame = v1257 + v1257.lookVector * (v1258 * v1268);
                    local v1269 = u1252(3, 4, nil, Random_new_ret);

                    if u1221.SuperSerious then
                        u1265.Size = u1265.Size * (8 * v1240);
                        v1269 = 1 / v1240;
                    end;

                    u1265.CFrame = u1265.CFrame * CFrame.new(v1259 * (v1258 / v1269), 0, 0);

                    if v1260 == 1 then
                        u1265:SetAttribute("Multi", 1);
                    else
                        u1265:SetAttribute("Multi", -1);
                    end;

                    local v1270, v1271 = ray({
                        dir = Vector3.new(0, -12, 0),
                        orig = u1265.Position
                    });

                    if v1245 then
                        local v1272 = dlOnCar(u1265.CFrame, u1265.Size);

                        if v1272 then
                            v1270 = v1272.Instance;
                            v1271 = v1272.Position;
                        else
                            v1270 = nil;
                        end;
                    end;

                    if v1270 then
                        local _ = v1270.Material == Enum.Material.Sand;
                        v1270 = (v1270 == workspace.Terrain and true or Shared.waterPlaneTop(v1271) ~= nil) and {
                            Transparency = 0,
                            Material = Enum.Material.Sand,
                            Color = Color3.fromRGB(227, 206, 157)
                        } or v1270;
                    end;

                    if v1270 then
                        if u1221.Serious then
                            local u1273 = getavailablepart() or Instance.new("Part");

                            if v1228 then
                                table.insert(v1228, u1273);
                            end;

                            table.insert(v1234, u1273);
                            u1273.Name = "DebrisGg";
                            u1273.Anchored = true;
                            u1273.CanCollide = true;
                            u1273.Transparency = 1;
                            u1273.Size = Vector3.new(11.9034, 7.3015003, 16.72545) * (v1258 / 20);
                            local v1274 = u1252(3.75, 4.25, nil, Random_new_ret);

                            if u1221.SuperSerious then
                                u1273.Size = u1273.Size * (8 * v1240);
                                v1274 = v1274 * v1241;
                            end;

                            local v1275 = u1252(1, 2, nil, Random_new_ret);

                            if u1221.SuperSerious then
                                v1275 = 0.35 / v1240;
                            end;

                            local CFrame_Angles = CFrame.Angles;
                            local v1276 = u1252(-12, 12, true, Random_new_ret);
                            local math_rad_ret = math.rad(v1276);
                            local v1277 = u1252(-14, 14, true, Random_new_ret);
                            local math_rad_ret2 = math.rad(v1277);
                            local v1278 = (v1260 == 2 and -1 or 1) * u1252(25, 75, nil, Random_new_ret);
                            u1273.CFrame = v1257 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1278))) + v1257.lookVector * (v1258 * v1274);
                            u1273.CFrame = u1273.CFrame * CFrame.new(v1259 * (v1258 / v1275), 0, 0);
                            local v1279 = not v1245 and true or dlOnCar(u1273.CFrame, u1273.Size);
                            u1273.Material = v1270.Material;
                            u1273.Color = v1270.Color;
                            u1273.Position = Vector3.new(u1273.Position.X, v1271.Y - u1273.Size.Y / 3, u1273.Position.Z);
                            local CFrame2 = u1273.CFrame;
                            u1273.CFrame = u1273.CFrame - Vector3.new(0, 5, 0);
                            u1273.Transparency = v1279 and 0 or 1;

                            if not v1279 then
                                u1273.CanCollide = false;
                                u1273.CanQuery = false;
                            end;

                            u1273.Parent = workspace.Thrown;
                            Shared.RideTween(u1273, TweenInfo.new(0.125, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                CFrame = CFrame2
                            });
                            delay(u1252(6, 7, nil, Random_new_ret), function() -- Line: 8389
                                -- upvalues: Shared (ref), u1273 (copy), u1252 (copy), Random_new_ret (copy)
                                local v1280 = 5.5;
                                local RideTween = Shared.RideTween;
                                local TweenInfo_new_ret = TweenInfo.new(v1280, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                                local v1281 = {};
                                local v1282 = u1273.CFrame - Vector3.new(0, u1273.Size.Y, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local v1283 = u1252(-15, 15, nil, Random_new_ret);
                                local math_rad_ret3 = math.rad(v1283);
                                local v1284 = u1252(-15, 15, nil, Random_new_ret);
                                local math_rad_ret4 = math.rad(v1284);
                                local v1285 = u1252(-15, 15, nil, Random_new_ret);
                                v1281.CFrame = v1282 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v1285)));
                                RideTween(u1273, TweenInfo_new_ret, v1281);
                                delay(v1280, function() -- Line: 8397
                                    -- upvalues: u1273 (ref)
                                    u1273:Destroy();
                                end);
                            end);
                        end;

                        if not (v1260 ~= 1 and not u1221.Serious or (u1221.SuperSerious and not u1221.Rocks or v1237)) then
                            for i3 = 1, 1 do
                                local u1286 = getavailablepart() or Instance.new("Part");

                                if v1228 then
                                    table.insert(v1228, u1286);
                                end;

                                u1286.Name = "Debris";
                                table.insert(v1234, u1286);
                                u1286.Anchored = false;
                                u1286.CanCollide = false;
                                u1286.Transparency = 0;
                                local v1287 = u1252(0.75, 1, nil, Random_new_ret);
                                local v1288 = u1252(0.75, 1, nil, Random_new_ret);
                                u1286.Size = Vector3.new(v1287, v1288, v1256(0.75, 1)) * (v1258 / u1252(5, 7, nil, Random_new_ret)) * (u1221.SuperSerious and (4 * v1240 or 1) or 1);
                                u1286.CFrame = v1257 + v1257.lookVector * (v1258 * u1252(3.75, 4.25, nil, Random_new_ret) * v1241);
                                u1286.Position = Vector3.new(u1286.Position.X, v1271.Y, u1286.Position.Z);
                                local CFrame2 = u1286.CFrame;
                                local CFrame3 = u1286.CFrame;
                                local CFrame_new_ret = CFrame.new(u1252(v1259, -v1259, nil, Random_new_ret), 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v1289 = u1252(-360, 360, true, Random_new_ret);
                                local math_rad_ret = math.rad(v1289);
                                local v1290 = u1252(-360, 360, true, Random_new_ret);
                                local math_rad_ret2 = math.rad(v1290);
                                local v1291 = u1252(-360, 360, true, Random_new_ret);
                                u1286.CFrame = CFrame3 * (CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1291))));
                                u1265:SetAttribute("Original", CFrame2.p);
                                u1286.CollisionGroup = "nocol";
                                u1286.Color = v1270.Color;
                                u1286.Material = v1270.Material;
                                u1286.Parent = workspace.Thrown;
                                table.insert(v1233, { u1286, CFrame2 });
                                game:service("Debris"):AddItem(u1286, 10);
                                local BodyVelocity = Instance.new("BodyVelocity");

                                if v1228 then
                                    table.insert(v1228, BodyVelocity);
                                end;

                                local v1292;

                                if u1221.Serious then
                                    v1292 = 3;

                                    if math.random(1, 3) == 1 then
                                        u1286.CanCollide = true;

                                        if v1258 < 15 then
                                            task.delay(0.85, function() -- Line: 8436
                                                -- upvalues: u1286 (copy), ray (ref), sfx (ref)
                                                repeat
                                                    task.wait();
                                                until not u1286.Parent or ray({
                                                    dir = Vector3.new(0, -3, 0),
                                                    orig = u1286.Position
                                                });

                                                if ray({
                                                    dir = Vector3.new(0, -3, 0),
                                                    orig = u1286.Position
                                                }) then
                                                    sfx({
                                                        Volume = 2,
                                                        PlaybackSpeed = 1.3,
                                                        RollOffMaxDistance = 455,
                                                        SoundId = ({ "rbxassetid://3848076724", "rbxassetid://3848078820" })[math.random(1, 2)],
                                                        Parent = u1286
                                                    }):Play();
                                                end;
                                            end);
                                        end;

                                        task.delay(0.3, function() -- Line: 8463
                                            -- upvalues: u1236 (ref), sfx (ref), Part (copy)
                                            if not u1236 then
                                                sfx({
                                                    SoundId = "rbxassetid://7556019578",
                                                    Volume = 4,
                                                    RollOffMaxDistance = 455,
                                                    Parent = Part
                                                }):Play();
                                            end;
                                        end);
                                        task.delay(5 + math.random(), function() -- Line: 8474
                                            -- upvalues: ts (ref), u1286 (copy)
                                            ts:Create(u1286, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                                Transparency = 1
                                            }):Play();
                                        end);
                                    end;
                                else
                                    v1292 = 1;
                                end;

                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                local v1293 = u1252(-9, 9, nil, Random_new_ret) * v1292;
                                local v1294 = u1252(10, 55, nil, Random_new_ret) * v1292;
                                local v1295 = u1252(-9, 9, nil, Random_new_ret) * v1292;
                                BodyVelocity.Velocity = Vector3.new(v1293, v1294, v1295);
                                BodyVelocity.Parent = u1286;
                                game:service("Debris"):AddItem(BodyVelocity, 0.15);
                                local _ = i3;
                            end;
                        end;

                        u1265.Material = v1270.Material;
                        u1265.Color = v1270.Color;
                        u1265.Position = Vector3.new(u1265.Position.X, v1271.Y, u1265.Position.Z);
                        local CFrame2 = u1265.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v1296 = u1252(-360, 360, nil, Random_new_ret);
                        local math_rad_ret = math.rad(v1296);
                        local v1297 = u1252(-360, 360, nil, Random_new_ret);
                        local math_rad_ret2 = math.rad(v1297);
                        local v1298 = u1252(-360, 360, nil, Random_new_ret);
                        u1265.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1298)));
                        local CFrame3 = u1265.CFrame;
                        u1265.CFrame = u1265.CFrame - Vector3.new(0, 5, 0);
                        u1265.Transparency = 0;
                        u1265.Parent = workspace.Thrown;
                        Shared.RideTween(u1265, TweenInfo.new(0.125, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            CFrame = CFrame3
                        });
                        local u1299 = legacy.Smoke:Clone();

                        if v1228 then
                            table.insert(v1228, u1299);
                        end;

                        local v1300 = {};

                        for _, v in pairs(u1299.Size.Keypoints) do
                            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                            local Time = v.Time;
                            local v1301 = v.Value * math.clamp(v1258 / 5, 1, 5);
                            table.insert(v1300, NumberSequenceKeypoint_new(Time, v1301, v.Envelope));
                        end;

                        u1299.ZOffset = u1299.ZOffset + 1;
                        u1299.Color = ColorSequence.new(v1270.Color);
                        u1299.Size = NumberSequence.new(v1300);
                        u1299.Parent = u1265;
                        task.delay(0.01, function() -- Line: 8512
                            -- upvalues: u1238 (ref), smartEmit (ref), u1299 (copy)
                            if u1238 then
                                return;
                            end;

                            smartEmit(u1299, 2);
                        end);
                        delay(u1252(6, 7, nil, Random_new_ret), function() -- Line: 8519
                            -- upvalues: u1221 (copy), Shared (ref), u1265 (copy), u1252 (copy), Random_new_ret (copy)
                            local v1302 = u1221.Serious and 5.5 or 1;
                            local RideTween = Shared.RideTween;
                            local TweenInfo_new_ret = TweenInfo.new(v1302, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                            local v1303 = {};
                            local v1304 = u1265.CFrame - Vector3.new(0, u1265.Size.Y, 0);
                            local CFrame_Angles2 = CFrame.Angles;
                            local v1305 = u1252(-65, 65, nil, Random_new_ret);
                            local math_rad_ret3 = math.rad(v1305);
                            local v1306 = u1252(-65, 65, nil, Random_new_ret);
                            local math_rad_ret4 = math.rad(v1306);
                            local v1307 = u1252(-65, 65, nil, Random_new_ret);
                            v1303.CFrame = v1304 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v1307)));
                            RideTween(u1265, TweenInfo_new_ret, v1303);
                            delay(v1302, function() -- Line: 8529
                                -- upvalues: u1265 (ref)
                                u1265:Destroy();
                            end);
                        end);
                    else
                        u1265:Destroy();
                    end;
                end;

                if not u1221.SuperSerious or v1258 % 2 == 0 then
                    task.wait();
                end;
            end;

            if v1225 and (v1227 and v1228) then
                v1227[v1226] = {
                    instances = v1228,
                    createdAt = os.clock()
                };
            end;

            return CONTINUE;
        end;

        return v990;
    end)() }) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;