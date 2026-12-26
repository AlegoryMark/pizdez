-- ModuleScript: King of Curses
-- Path: ReplicatedStorage/Emotes/Defs/King of Curses

-- Decompiled with Potassium's decompiler.

local u1 = { "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

local function revealTargets(p2) -- Line: 14
    local v3 = {};

    for _, v in ipairs(p2) do
        if v.Name == "ArmsSkin" then
            local v4 = v;

            for _, v2 in ipairs({ "Right Arm", "Left Arm" }) do
                local v5 = v4:FindFirstChild(v2);

                if v5 then
                    table.insert(v3, v5);
                end;
            end;

            for _, child in ipairs(v4:GetChildren()) do
                if child:GetAttribute("Shown") then
                    table.insert(v3, child);
                end;
            end;
        elseif v.Name == "Mask" and v:IsA("BasePart") then
            table.insert(v3, v);
        end;
    end;

    return v3;
end;

local function shoulderPieces(p6, p7) -- Line: 36
    for _, child in ipairs(p6:GetChildren()) do
        if child:IsA("CharacterMesh") and (child.BodyPart == Enum.BodyPart.RightArm or child.BodyPart == Enum.BodyPart.LeftArm) then
            child:Clone().Parent = p7;
        end;
    end;

    for _, child in ipairs(p6:GetChildren()) do
        local v8 = child:IsA("Accessory") and child:FindFirstChild("Handle");
        local v9 = v8 and v8:IsA("BasePart") and v8:FindFirstChild("AccessoryWeld");
        local v10 = v9 and v9:IsA("JointInstance") and v9.Part1;

        if v10 then
            if v10.Parent == p6 and (v10.Name == "Right Arm" or v10.Name == "Left Arm") then
                v10 = p7:FindFirstChild(v10.Name);
            else
                v10 = false;
            end;
        end;

        if v10 and v8.Transparency < 1 then
            local v11 = v8:Clone();

            for _, descendant in ipairs(v11:GetDescendants()) do
                if descendant:IsA("JointInstance") or (descendant:IsA("Constraint") or (descendant:IsA("WeldConstraint") or (descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or descendant:IsA("BodyMover"))))) then
                    descendant:Destroy();
                end;
            end;

            v11.Name = "ShoulderPiece";
            v11.Anchored = false;
            v11.CanCollide = false;
            v11.CanQuery = false;
            v11.CanTouch = false;
            v11.Massless = true;
            v11.CFrame = v10.CFrame * v9.C1 * v9.C0:Inverse();
            v11:SetAttribute("Shown", v8.Transparency);
            local Weld = Instance.new("Weld");
            local C0 = v9.C0;
            Weld.C0 = v9.C1;
            Weld.C1 = C0;
            Weld.Part0 = v10;
            Weld.Part1 = v11;
            Weld.Parent = v11;
            v11.Parent = p7;
        end;
    end;
end;

local function graft(p12, p13, u14, u15) -- Line: 67
    -- upvalues: u1 (copy), shoulderPieces (copy), revealTargets (copy)
    local Torso = p13:FindFirstChild("Torso");
    local Head = p13:FindFirstChild("Head");

    if not (Torso and Head) then
        return {};
    end;

    local v16 = p12:Clone();

    for _, descendant in ipairs(v16:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = Torso.CFrame;
        end;
    end;

    local u17 = {};

    local function put(p18, p19) -- Line: 80
        -- upvalues: u14 (copy)
        p18:SetAttribute("EmoteProperty", true);
        p18.Parent = p19;
        table.insert(u14, p18);
    end;

    local function keep(p20, p21) -- Line: 85
        -- upvalues: u15 (copy), u17 (copy)
        p20:SetAttribute("EmoteAura", u15);
        p20.Parent = p21;
        table.insert(u17, p20);
    end;

    for _, child in ipairs(v16.Torso:GetChildren()) do
        if child:IsA("Motor6D") then
            child.Part0 = Torso;
        end;

        child:SetAttribute("EmoteProperty", true);
        child.Parent = Torso;
        table.insert(u14, child);
    end;

    for _, child in ipairs(v16.Head:GetChildren()) do
        child:SetAttribute("EmoteProperty", true);
        child.Parent = Head;
        table.insert(u14, child);
    end;

    for _, v in ipairs(u1) do
        local v22 = p13:FindFirstChild(v);
        local v23 = v16:FindFirstChild(v);

        if v22 and v23 then
            for _, child in ipairs(v23:GetChildren()) do
                child:SetAttribute("KOCFX", true);
                child:SetAttribute("EmoteProperty", true);
                child.Parent = v22;
                table.insert(u14, child);
            end;
        end;
    end;

    local Arms = v16:FindFirstChild("Arms");

    if Arms then
        local v24 = Arms:FindFirstChild("Root") and Arms.Root:FindFirstChildOfClass("Motor6D");

        if v24 then
            v24.Part0 = Torso;
        end;

        local Model = Instance.new("Model");
        Model.Name = "ArmsSkin";
        local Humanoid = Instance.new("Humanoid");
        Humanoid.Name = "ArmsHumanoid";
        Humanoid.RequiresNeck = false;
        Humanoid.BreakJointsOnDeath = false;
        Humanoid.EvaluateStateMachine = false;
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        Humanoid.RigType = Enum.HumanoidRigType.R6;
        Humanoid.Parent = Model;
        local v25 = p13:FindFirstChildOfClass("Shirt");

        if v25 then
            local Shirt = Instance.new("Shirt");
            Shirt.ShirtTemplate = v25.ShirtTemplate;
            Shirt.Color3 = v25.Color3;
            Shirt.Parent = Model;
        end;

        for _, v in ipairs({ "Right Arm", "Left Arm" }) do
            local v26 = Arms:FindFirstChild(v);

            if v26 then
                local v27 = p13:FindFirstChild(v);
                local Part = Instance.new("Part");
                Part.Name = v;
                Part.Size = v26.Size;
                Part.CFrame = v26.CFrame;

                if v27 and v27:IsA("BasePart") then
                    Part.Color = v27.Color;
                    Part.Material = v27.Material;
                else
                    Part.Color = v26.Color;
                end;

                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.Parent = Model;
                local Weld = Instance.new("Weld");
                Weld.Part0 = v26;
                Weld.Part1 = Part;
                Weld.Parent = Part;
                v26.Transparency = 1;
            end;
        end;

        shoulderPieces(p13, Model);
        Arms:SetAttribute("EmoteAura", u15);
        Arms.Parent = p13;
        table.insert(u17, Arms);
        Model:SetAttribute("EmoteAura", u15);
        Model.Parent = p13;
        table.insert(u17, Model);
    end;

    local BellyMask = v16:FindFirstChild("BellyMask");

    if BellyMask then
        local v28 = BellyMask:FindFirstChild("BellyMaskRootPart") and BellyMask.BellyMaskRootPart:FindFirstChildOfClass("Motor6D");

        if v28 then
            v28.Part0 = Torso;
        end;

        local v29 = BellyMask:FindFirstChild("Sukuna Tummy.003");

        if v29 then
            v29.Color = Torso.Color;
        end;

        BellyMask:SetAttribute("EmoteAura", u15);
        BellyMask.Parent = p13;
        table.insert(u17, BellyMask);
    end;

    local Mask = v16:FindFirstChild("Mask");

    if Mask then
        Mask.CFrame = Head.CFrame;
        local v30 = Mask:FindFirstChildOfClass("Motor6D");

        if v30 then
            v30.Part0 = Head;
        end;

        Mask:SetAttribute("EmoteAura", u15);
        Mask.Parent = p13;
        table.insert(u17, Mask);
    end;

    for _, v in ipairs((revealTargets(u17))) do
        v.Transparency = 1;
    end;

    v16:Destroy();

    return u17;
end;

local function landingImpact(p31, p32) -- Line: 193
    local HumanoidRootPart = p31:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Live"), workspace:FindFirstChild("Thrown") };
    local v33 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v34 = v33 and v33.Position or HumanoidRootPart.Position - Vector3.new(0, 3, 0);
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Ground Crater",
        Seed = math.random(1, 2000000000),
        start = v34 + Vector3.new(0, 0.1, 0),
        ["end"] = Vector3.new(0, -14, 0),
        amount = 16,
        size = 3.8,
        sizemult = 2.2,
        dontcollide = p32,
        nosound = true,
        silenttiles = true,
        mute = true
    });
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Ground Crater",
        Seed = math.random(1, 2000000000),
        start = v34 + Vector3.new(0, 0.1, 0),
        ["end"] = Vector3.new(0, -14, 0),
        amount = 10,
        size = 1.8,
        sizemult = 1.4,
        dontcollide = p32,
        nosound = true,
        silenttiles = true,
        mute = true,
        notiles = true
    });
    local Map = workspace:FindFirstChild("Map");

    if not (Map and shared.BreakModel) then
        return;
    end;

    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    OverlapParams_new_ret.FilterDescendantsInstances = { Map };
    local v35 = {};

    for _, v in ipairs(workspace:GetPartBoundsInRadius(v34, 24, OverlapParams_new_ret)) do
        local v36 = nil;
        local v37 = nil;

        if v.Parent and v.Parent.Name == "Bench" then
            v37 = v.Parent;
            v36 = v;
        elseif v:GetAttribute("IsTree") or v.Name == "TreeRoot" then
            v36 = v.Parent and v.Parent.Parent;
            v37 = v36;
        end;

        if v36 and (v37 and not (v35[v37] or v37:GetAttribute("Broken"))) then
            v35[v37] = true;
            shared.BreakModel({
                Effect = "Break Model",
                Original = v36,
                Velocity = math.random(80, 110)
            });
        end;
    end;
end;

local function loadTrack(p38, p39, p40) -- Line: 253
    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. p39;
    local v41 = p38:LoadAnimation(Animation);
    v41.Priority = Enum.AnimationPriority.Action4;
    v41.Looped = p40;

    return v41;
end;

local function loopController(u42, u43, p44) -- Line: 262
    local u45 = nil;

    for _, v in ipairs(p44) do
        if v.Name == "Arms" then
            u45 = v;
        end;
    end;

    local u46 = {};
    local v49 = {
        start = function(p47) -- Line: 271, Name: start
            -- upvalues: u46 (copy), u45 (ref), u43 (copy)
            if u46[p47] or not (u45 and u43) then
                return;
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. p47;
            local v48 = u43:LoadAnimation(Animation);
            v48.Priority = Enum.AnimationPriority.Action4;
            v48.Looped = true;
            v48:Play(0.15);
            u46[p47] = v48;
        end
    };

    local function alive() -- Line: 279
        -- upvalues: u45 (ref), u42 (copy)
        local v50 = u45;

        if v50 then
            if u45.Parent == u42 then
                v50 = u45:GetAttribute("EmoteAura") and u42.Parent;
            else
                v50 = false;
            end;
        end;

        return v50;
    end;

    task.spawn(function() -- Line: 282
        -- upvalues: u45 (ref), u42 (copy), u46 (copy)
        while true do
            local v51 = u45;

            if v51 then
                if u45.Parent == u42 then
                    v51 = u45:GetAttribute("EmoteAura") and u42.Parent;
                else
                    v51 = false;
                end;
            end;

            if not v51 then
                for _, v in pairs(u46) do
                    v:Stop(0.2);
                end;

                return;
            end;

            for _, v in pairs(u46) do
                if not v.IsPlaying then
                    v:Play(0.1);
                end;
            end;

            task.wait(0.5);
        end;
    end);

    return v49;
end;

return function(p52, u53, u54, p55, p56, u57, p58) -- Line: 298
    -- upvalues: graft (copy), loopController (copy), revealTargets (copy), landingImpact (copy)
    local script = p52.script;
    local clean = p52.clean;
    local u59 = nil;
    u59 = {
        Animation = 122324275546649,
        Looped = false,
        Limited = true,
        Preview = 97065440747453,
        AuraEffect = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p60, u61, p62) -- Line: 311, Name: Startup
            -- upvalues: clean (copy), u53 (copy), u57 (copy), graft (ref), script (copy), loopController (ref), revealTargets (ref), u59 (ref), landingImpact (ref), u54 (copy)
            clean(u53, u57);
            u61.Looped = false;
            u61.Priority = Enum.AnimationPriority.Action4;
            local u63 = graft(script.VFX.VfxMods.KingOfCurses.Rig, u53, p60, u57);
            local v64 = u53:FindFirstChildOfClass("Humanoid");

            if v64 then
                v64 = v64:FindFirstChildOfClass("Animator");
            end;

            local u65 = {};
            local u66 = loopController(u53, v64, u63);

            if v64 then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. 101071201412205;
                local v67 = v64:LoadAnimation(Animation);
                v67.Priority = Enum.AnimationPriority.Action4;
                v67.Looped = false;
                u65.arms = v67;
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. 99948302973441;
                local v68 = v64:LoadAnimation(Animation2);
                v68.Priority = Enum.AnimationPriority.Action4;
                v68.Looped = false;
                u65.belly = v68;
                u65.arms:Play(0);
                u65.belly:Play(0);
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u53;
            table.insert(p60, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 122324275546649,
                Character = u53,
                vfxName = u57,
                RealBind = Accessory
            });
            local u69 = false;

            local function reveal() -- Line: 344
                -- upvalues: u69 (ref), revealTargets (ref), u63 (copy)
                u69 = true;

                for _, v in ipairs((revealTargets(u63))) do
                    if v.Parent then
                        v.Transparency = v:GetAttribute("Shown") or 0;
                    end;
                end;
            end;

            function u59.EndState(p70) -- Line: 352
                -- upvalues: u69 (ref), reveal (copy), u66 (copy)
                if u69 or not p70 then
                    return;
                end;

                reveal();
                u66.start(101642242079611);
                u66.start(95707648961267);
            end;

            task.spawn(function() -- Line: 361
                -- upvalues: u61 (copy), u63 (copy), landingImpact (ref), u53 (ref), u54 (ref), u69 (ref), reveal (copy), u65 (copy), u66 (copy)
                local RunService = game:GetService("RunService");
                local v71 = false;
                local v72 = false;

                while u61.IsPlaying do
                    local TimePosition = u61.TimePosition;

                    if not v71 and TimePosition >= 2.433333333333333 then
                        v71 = true;

                        for _, v in ipairs(u63) do
                            if v.Name == "Mask" and (v:IsA("BasePart") and v.Parent) then
                                v.Transparency = 0;
                            end;
                        end;
                    end;

                    if not v72 and TimePosition >= 14.85 then
                        task.spawn(landingImpact, u53, u54);
                        v72 = true;
                    end;

                    if not u69 and TimePosition >= 11.533333333333333 then
                        reveal();
                    end;

                    for _, v in pairs(u65) do
                        if v.IsPlaying and v.Length > 0 then
                            if math.abs(v.Speed - u61.Speed) > 0.001 then
                                v:AdjustSpeed(u61.Speed);
                            end;

                            if TimePosition < v.Length - 0.05 and math.abs(v.TimePosition - TimePosition) > 0.03333333333333333 then
                                v.TimePosition = TimePosition;
                            end;
                        end;
                    end;

                    if u69 and TimePosition > 1 then
                        if u65.arms and not u65.arms.IsPlaying then
                            u66.start(101642242079611);
                        end;

                        if u65.belly and not u65.belly.IsPlaying then
                            u66.start(95707648961267);
                        end;
                    end;

                    RunService.Heartbeat:Wait();
                end;

                for _, v in pairs(u65) do
                    if v.IsPlaying then
                        v:Stop(u69 and 0.15 or 0);
                    end;
                end;

                if not u69 then
                    RunService.Heartbeat:Wait();
                end;

                if not u69 then
                    for _, v in ipairs(u63) do
                        if v.Parent then
                            v:Destroy();
                        end;
                    end;

                    return;
                end;

                u66.start(101642242079611);
                u66.start(95707648961267);
            end);
        end
    };

    return u59;
end;