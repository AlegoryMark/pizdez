-- ModuleScript: Knight hood
-- Path: ReplicatedStorage/Emotes/Defs/Knight hood

-- Decompiled with Potassium's decompiler.

game:GetService("RunService");
local u1 = setmetatable({}, {
    __mode = "k"
});

local function own(p2, u3) -- Line: 4
    if typeof(u3) == "Instance" and u3:IsA("AnimationTrack") then
        local Accessory = Instance.new("Accessory");
        Accessory.Destroying:Once(function() -- Line: 7
            -- upvalues: u3 (copy)
            u3:Stop(0.15);
        end);
        table.insert(p2, Accessory);
    elseif typeof(u3) == "Instance" then
        u3:SetAttribute("EmoteProperty", true);
    end;

    table.insert(p2, u3);

    return u3;
end;

local function loadTrack(p4, p5) -- Line: 18
    -- upvalues: own (copy)
    local v6 = p4.play((tonumber(p5.AnimationId:match("%d+"))));
    v6.Priority = Enum.AnimationPriority.Action4;
    own(p4.cleanup, v6);

    return v6;
end;

local function sound(p7, p8, p9) -- Line: 25
    -- upvalues: own (copy)
    local u10 = p7.asset[p8]:Clone();
    u10.Name = "October_" .. p8;
    u10.Looped = p9 or false;
    u10.SoundGroup = game.SoundService:FindFirstChild("Sounds");
    u10.Parent = p7.char:FindFirstChild("Torso") or p7.char.HumanoidRootPart;
    own(p7.cleanup, u10);

    if not p9 then
        u10.Ended:Once(function() -- Line: 33
            -- upvalues: u10 (copy)
            u10:Destroy();
        end);
    end;

    return u10;
end;

local function holdRootJoint(p11) -- Line: 40
    local RootJoint = p11:FindFirstChild("RootJoint");

    if not (RootJoint and (RootJoint:IsA("Motor6D") and (RootJoint.Enabled and (RootJoint.Part0 and RootJoint.Part1)))) then
        return;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "SettleHold";
    local Part1 = RootJoint.Part1;
    Weld.Part0 = RootJoint.Part0;
    Weld.Part1 = Part1;
    local C1 = RootJoint.C1;
    Weld.C0 = RootJoint.C0;
    Weld.C1 = C1;
    local MaxVelocity = RootJoint.MaxVelocity;
    RootJoint.MaxVelocity = 1000;
    Weld.Parent = p11;
    RootJoint.Enabled = false;
    task.delay(0.5, function() -- Line: 53
        -- upvalues: RootJoint (copy), Weld (copy), MaxVelocity (copy)
        if RootJoint.Parent then
            RootJoint.Enabled = true;
        end;

        Weld:Destroy();
        task.wait(0.5);

        if RootJoint.Parent then
            RootJoint.MaxVelocity = MaxVelocity;
        end;
    end);
end;

local function settle(p12) -- Line: 65
    -- upvalues: holdRootJoint (copy)
    local v13;

    if p12 then
        v13 = p12:FindFirstChild("HumanoidRootPart");
    else
        v13 = p12;
    end;

    local v14;

    if p12 then
        v14 = p12:FindFirstChild("Torso");
    else
        v14 = p12;
    end;

    local v15;

    if p12 then
        v15 = p12:FindFirstChildOfClass("Humanoid");
    else
        v15 = p12;
    end;

    if not (v13 and (v14 and (v15 and p12.Parent))) then
        return false;
    end;

    local v16 = v13.CFrame:ToObjectSpace(v14.CFrame);
    local v17 = v14.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v18 = v13.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v19;

    if v17.Magnitude > 0.3 and v18.Magnitude > 0.3 then
        v19 = v17.Unit:Dot(v18.Unit) < 0.9;
    else
        v19 = false;
    end;

    if Vector3.new(v16.X, 0, v16.Z).Magnitude < 0.75 and not v19 then
        return false;
    end;

    local Vector3_new_ret = Vector3.new(v14.Position.X, v13.Position.Y, v14.Position.Z);
    local v20 = v17.Magnitude > 0.3 and v17.Unit or (v18.Magnitude > 0.01 and v18.Unit or Vector3.new(0, 0, -1));
    holdRootJoint(v13);
    v13.CFrame = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v20);
    local v21 = v15:FindFirstChildOfClass("Animator");

    if v21 then
        for _, v in ipairs(v21:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(0);
            end;
        end;
    end;

    return true;
end;

local function settlePair(p22) -- Line: 94
    -- upvalues: settle (copy)
    local v23 = false;

    for _, v in ipairs(p22) do
        local success, result = pcall(settle, v);

        if success and result then
            v23 = true;
        end;
    end;

    if v23 then
        task.wait(0.15);
    end;
end;

local function pairUp(u24, u25) -- Line: 107
    -- upvalues: u1 (copy), settlePair (copy)
    local u26 = u1[u24];
    local u27 = u1[u25];

    if u26 and (u27 and not (u26.paired or u27.paired)) then
        u26.paired = true;
        u27.paired = true;
        local u28 = {};
        local u29 = {};
        local u30 = {};
        local u31 = {
            finished = false
        };

        local function finish() -- Line: 115
            -- upvalues: u31 (copy), settlePair (ref), u24 (copy), u25 (copy), u28 (copy), u26 (copy), u27 (copy), u1 (ref), u29 (copy), u30 (copy)
            if u31.finished then
                return;
            end;

            u31.finished = true;
            settlePair({ u24, u25 });

            for _, v in ipairs(u28) do
                v:Disconnect();
            end;

            for _, v in ipairs({ u26, u27 }) do
                u1[v.char] = nil;
                v.intcheck();
            end;

            for _, v in ipairs(u29) do
                v:Destroy();
            end;

            for i, v in pairs(u30) do
                if i.Parent then
                    i.CollisionGroup = v.group;

                    if v.anchored ~= nil then
                        i.Anchored = v.anchored;
                    end;
                end;
            end;
        end;

        u31.finish = finish;
        u31.connections = u28;

        for _, v in ipairs({ u26, u27 }) do
            local char = v.char;
            local HumanoidRootPart = char.HumanoidRootPart;
            local DoingEmote = char:FindFirstChild("DoingEmote");

            if not DoingEmote then
                finish();

                return;
            end;

            for _, descendant in ipairs(char:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    local v32 = {
                        group = descendant.CollisionGroup
                    };
                    local v33;

                    if descendant == HumanoidRootPart then
                        v33 = descendant.Anchored or nil;
                    else
                        v33 = nil;
                    end;

                    v32.anchored = v33;
                    u30[descendant] = v32;
                    descendant.CollisionGroup = "nocol";
                end;
            end;

            u30[HumanoidRootPart].anchored = HumanoidRootPart.Anchored;
            HumanoidRootPart.Anchored = true;
            table.insert(u29, shared.cfolder({
                Name = "RootAnchor",
                Parent = char
            }));
            table.insert(u28, DoingEmote.Destroying:Connect(finish));
            table.insert(u28, char.Humanoid.Died:Connect(finish));
            table.insert(u28, char.AncestryChanged:Connect(function() -- Line: 161
                -- upvalues: char (copy), finish (copy)
                if not char:IsDescendantOf(workspace) then
                    finish();
                end;
            end));
        end;

        u25.HumanoidRootPart.CFrame = u24.HumanoidRootPart.CFrame * u26.asset:GetAttribute("PartnerOffset");

        return u26, u27, u31;
    end;
end;

local function attach(p34, p35) -- Line: 171
    -- upvalues: own (copy)
    local char = p34.char;
    local asset = p34.asset;
    local v36 = own(p34.cleanup, Instance.new("Accessory"));
    v36.Name = p34.name .. "Props";
    local v37 = asset.Prop:Clone();
    v37.Name = p35;
    local v38 = asset.Joints:GetChildren()[1];
    local Attribute = v38:GetAttribute("SourceLimb");
    local v39 = char[v38:GetAttribute("LimbName")].CFrame * Attribute:Inverse();
    local Descendants = v37:GetDescendants();

    if v37:IsA("BasePart") then
        table.insert(Descendants, v37);
    end;

    local v40;

    if p34.name == "Run ones" then
        v40 = v37:FindFirstChild("Television");
    else
        v40 = false;
    end;

    if v40 then
        p34.hiddenTV = {};
    end;

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.CFrame = v39 * v.CFrame;
            v.Anchored = false;
            v.Massless = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;

            if v40 and v:IsDescendantOf(v40) then
                p34.hiddenTV[v] = v.Transparency;
                v.Transparency = 1;
            end;
        end;
    end;

    v37.Parent = v36;

    for _, child in ipairs(asset.Joints:GetChildren()) do
        local v41 = child:Clone();
        v41.Part0 = char[v41:GetAttribute("LimbName")];
        v41.Part1 = v37:FindFirstChild(v41:GetAttribute("PartName"), true);

        if v37:IsA("BasePart") and v37.Name == v41:GetAttribute("PartName") then
            v41.Part1 = v37;
        end;

        own(p34.cleanup, v41);
        v41.Parent = v41.Part0;
        p34.joints = p34.joints or {};
        table.insert(p34.joints, v41);
    end;

    v36.Parent = char;
    p34.holder = v36;
    p34.prop = v37;

    return v36, v37;
end;

local function startPair(p42, p43) -- Line: 218
    -- upvalues: pairUp (copy), own (copy), sound (copy)
    local v44, v45, v46 = pairUp(p42, p43);

    if not v44 then
        return;
    end;

    v44.track.Priority = Enum.AnimationPriority.Action3;
    v44.track:AdjustSpeed(0);
    v44.track:AdjustWeight(0.001, 0.05);
    local v47 = v44.play((tonumber(v44.asset.Accepted.AnimationId:match("%d+"))));
    v47.Priority = Enum.AnimationPriority.Action4;
    own(v44.cleanup, v47);
    v44.accepted = v47;
    local track = v45.track;
    v44.accepted.Looped = false;
    track.Looped = false;
    v44.accepted:Play(0.05);
    v45.track.TimePosition = 0;
    v45.track:AdjustSpeed(1);
    sound(v44, "LeaderSound"):Play();

    if v44.asset:FindFirstChild("LeaderSound2") then
        sound(v44, "LeaderSound2"):Play();
    end;

    sound(v45, "PartnerSound"):Play();
    table.insert(v46.connections, v44.accepted.Stopped:Connect(v46.finish));
    table.insert(v46.connections, v45.track.Stopped:Connect(v46.finish));
end;

return function(p48, u49, p50, u51, p52, p53, u54) -- Line: 240
    -- upvalues: startPair (copy), u1 (copy), own (copy), attach (copy)
    local script = p48.script;

    return {
        Animation = 124844965997897,
        AnimationTwo = 123701523247892,
        Looped = true,
        Stun = "Freeze",
        HideWeapon = true,
        Infinite = true,
        Tag = "KnightHoodPair",
        Dual = {
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoRotate = (1 / 0),

            Callback = function(p55, p56) -- Line: 256, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p56, p55);
            end
        },

        Startup = function(p57, p58, p59, p60, u61) -- Line: 260, Name: Startup
            -- upvalues: u49 (copy), script (copy), u54 (copy), u1 (ref), own (ref), u51 (copy), attach (ref)
            local v62 = {
                name = "Knight hood",
                char = u49,
                asset = script.VFX.RealAssets.OctoberEmotes["Knight hood"],
                track = p58,
                cleanup = p57,
                intcheck = u61,
                play = u54
            };
            u1[u49] = v62;
            p58.Priority = Enum.AnimationPriority.Action4;
            own(p57, p58);
            own(p57, u49.Humanoid.Died:Once(function() -- Line: 265
                -- upvalues: u61 (copy)
                u61();
            end));
            p58.Looped = not u51;

            if not u51 then
                attach(v62, "Sword");
            end;
        end
    };
end;