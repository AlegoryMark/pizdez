-- ModuleScript: Deltoids
-- Path: ReplicatedStorage/Emotes/Defs/Deltoids

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local u1 = {
    UserAnimation = 122454605975506,
    FriendAnimation = 115574990969245,
    WalkAnimation = 92869214169590,
    FriendLeaves = 6.74,
    FirstBump = 6.783,
    WalkSpeed = 5.333333333333333,
    Beat = 0.6445,
    FriendOffset = CFrame.new(-0.0419, -0.1803, 0.4128) * CFrame.fromEulerAnglesXYZ(0.06323327879975456, 0, 0),
    FriendFor = {
        [747447782] = 977825575
    },
    Bumps = { 6.783, 7.45, 8.1, 8.833, 9.583, 10.317, 11.05, 11.767 },
    Sounds = {
        Vocals = {
            Id = 84157178582602,
            Volume = 2,
            Fade = 0.1
        },
        Intro = {
            Id = 134497015469658,
            Volume = 1
        },
        Loop = {
            Id = 123813239424837,
            Volume = 1
        }
    },
    Body = {
        Torso = {
            Size = Vector3.new(2, 3, 1),
            Mesh = 32328670,
            Part = Enum.BodyPart.Torso
        },
        ["Right Arm"] = {
            Size = Vector3.new(3, 3, 3),
            Mesh = 32328563,
            Massless = true,
            Part = Enum.BodyPart.RightArm
        },
        ["Left Arm"] = {
            Size = Vector3.new(3, 3, 3),
            Mesh = 32328397,
            Massless = true,
            Part = Enum.BodyPart.LeftArm
        },
        ["Right Leg"] = {
            Size = Vector3.new(1, 2, 1),
            Mesh = 32328627,
            Part = Enum.BodyPart.RightLeg
        },
        ["Left Leg"] = {
            Size = Vector3.new(1, 2, 1),
            Mesh = 32328520,
            Part = Enum.BodyPart.LeftLeg
        }
    },
    Joints = {
        RootJoint = { Vector3.new(0, 0.5, 0), Vector3.new(0, 0, 0) },
        Neck = { Vector3.new(0, 1.5, 0), Vector3.new(0, -0.5, 0) },
        ["Right Shoulder"] = { Vector3.new(2, 0.5, 0), Vector3.new(-0.5, 0.5, 0) },
        ["Left Shoulder"] = { Vector3.new(-2, 0.5, 0), Vector3.new(0.5, 0.5, 0) },
        ["Right Hip"] = { Vector3.new(1, -1.5, 0), Vector3.new(0.5, 1, 0) },
        ["Left Hip"] = { Vector3.new(-1, -1.5, 0), Vector3.new(-0.5, 1, 0) }
    }
};

local function speedAt(p2) -- Line: 39
    -- upvalues: u1 (copy)
    local Bumps = u1.Bumps;

    if p2 < Bumps[1] then
        return 1;
    end;

    for i = 1, #Bumps - 1 do
        if p2 < Bumps[i + 1] then
            return (Bumps[i + 1] - Bumps[i]) / u1.Beat;
        end;

        local _ = i;
    end;

    return 1;
end;

local function bulk(u3, p4) -- Line: 52
    -- upvalues: u1 (copy)
    local u5 = {};
    local u6 = {};
    local u7 = {};
    local u8 = {};

    for _, child in ipairs(u3:GetChildren()) do
        if child:IsA("CharacterMesh") and child.BodyPart ~= Enum.BodyPart.Head then
            table.insert(u5, child);
            child.Parent = nil;
        end;
    end;

    for i, v in pairs(u1.Body) do
        local v9 = u3:FindFirstChild(i);

        if v9 and v9:IsA("BasePart") then
            u6[v9] = { v9.Size, v9.Massless };
            v9.Size = v.Size;

            if v.Massless then
                v9.Massless = true;
            end;

            local CharacterMesh = Instance.new("CharacterMesh");
            CharacterMesh.Name = "Deltoids" .. v.Part.Name;
            CharacterMesh.BodyPart = v.Part;
            CharacterMesh.MeshId = v.Mesh;
            CharacterMesh.Parent = u3;
            table.insert(u7, CharacterMesh);
        end;
    end;

    for _, v in ipairs({ "HumanoidRootPart", "Torso" }) do
        local v10 = u3:FindFirstChild(v);

        for _, v2 in ipairs(v10 and v10:GetChildren() or {}) do
            local v11 = v2:IsA("Motor6D") and u1.Joints[v2.Name];

            if v11 then
                u8[v2] = { v2.C0, v2.C1 };
                v2.C0 = CFrame.new(v11[1]) * v2.C0.Rotation;
                v2.C1 = CFrame.new(v11[2]) * v2.C1.Rotation;
            end;
        end;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "DeltoidsBody";
    Folder:SetAttribute("EmoteProperty", true);
    Folder.Destroying:Once(function() -- Line: 90
        -- upvalues: u3 (copy), u7 (copy), u6 (copy), u8 (copy), u5 (copy)
        if not u3.Parent then
            return;
        end;

        for _, v in ipairs(u7) do
            v:Destroy();
        end;

        for i, v in pairs(u6) do
            i.Size = v[1];
            i.Massless = v[2];
        end;

        for i, v in pairs(u8) do
            i.C0 = v[1];
            i.C1 = v[2];
        end;

        for _, v in ipairs(u5) do
            v.Parent = u3;
        end;
    end);
    table.insert(p4, Folder);
    Folder.Parent = u3;
end;

local function pickFriend(p12, p13) -- Line: 113
    -- upvalues: u1 (copy), Players (copy)
    local v14 = u1.FriendFor[p13.UserId];

    if v14 then
        return v14;
    end;

    local v15 = p12.getFriends(p13) or {};

    if #v15 == 0 then
        local success, result = pcall(Players.GetFriendsAsync, Players, p13.UserId);

        if success then
            repeat
                for _, v in ipairs(result:GetCurrentPage()) do
                    table.insert(v15, v.Id);
                end;
            until result.IsFinished or not pcall(result.AdvanceToNextPageAsync, result);

            if #v15 > 0 then
                p12.friendslistCache[p13] = table.clone(v15);
            end;
        end;
    end;

    if #v15 > 0 then
        return v15[math.random(#v15)];
    end;

    return p13.UserId > 0 and p13.UserId or nil;
end;

return function(u16, u17, u18, u19, p20, p21, u22) -- Line: 141
    -- upvalues: u1 (copy), bulk (copy), CollectionService (copy), RunService (copy), TweenService (copy), speedAt (copy), Players (copy), pickFriend (copy)
    local script = u16.script;

    return {
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        Animation = u1.UserAnimation,
        Idle = u1.WalkAnimation,

        Startup = function(u23, u24, p25, p26, u27) -- Line: 150, Name: Startup
            -- upvalues: script (copy), u17 (copy), bulk (ref), u1 (ref), u16 (copy), u18 (copy), CollectionService (ref), RunService (ref), TweenService (ref), speedAt (ref), u19 (copy), Players (ref), u22 (copy), pickFriend (ref)
            local hideWeapons = require(script.EmoteHelpers).hideWeapons;
            table.insert(u23, hideWeapons(u17));
            u24.Priority = Enum.AnimationPriority.Action4;
            bulk(u17, u23);
            local v28 = {};

            for i, v in ipairs(u1.Bumps) do
                v28[i] = tostring(v);
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("Bumps", table.concat(v28, ","));
            Accessory:SetAttribute("Beat", u1.Beat);
            table.insert(u23, Accessory);
            Accessory.Parent = u17;
            local Folder = Instance.new("Folder");
            Folder.Name = "SBind";
            Folder:SetAttribute("EmoteProperty", true);
            table.insert(u23, Folder);
            Folder.Parent = u17;

            local function sound(p29, p30) -- Line: 173
                -- upvalues: u16 (ref), u17 (ref), u18 (ref), CollectionService (ref), u23 (copy)
                local v31 = u16.ogsfx({
                    SoundId = "rbxassetid://" .. p29.Id,
                    Volume = p29.Volume,
                    Looped = p30,
                    Parent = u17:FindFirstChild("Torso") or u17.PrimaryPart,
                    exclude = u18 and { u18 } or nil
                });
                v31:SetAttribute("EmoteProperty", true);
                CollectionService:AddTag(v31, "EmoteMusic");
                table.insert(u23, v31);
                v31:Play();

                return v31;
            end;

            local u32 = sound(u1.Sounds.Vocals, false);
            sound(u1.Sounds.Intro, false);
            local u33 = false;
            local u34 = nil;
            u34 = RunService.Heartbeat:Connect(function() -- Line: 192
                -- upvalues: Accessory (copy), u34 (ref), u24 (copy), Folder (copy), u1 (ref), u33 (ref), TweenService (ref), u32 (copy), sound (copy), speedAt (ref)
                if not Accessory.Parent then
                    u34:Disconnect();

                    return;
                end;

                local TimePosition = u24.TimePosition;

                if Folder.Parent and u1.FriendLeaves <= TimePosition then
                    Folder:Destroy();
                end;

                if not (u33 or (u1.FirstBump > TimePosition or not Accessory.Parent)) then
                    u33 = true;
                    local Fade = u1.Sounds.Vocals.Fade;
                    TweenService:Create(u32, TweenInfo.new(Fade), {
                        Volume = 0
                    }):Play();
                    task.delay(Fade, function() -- Line: 205
                        -- upvalues: u32 (ref)
                        u32:Destroy();
                    end);
                    sound(u1.Sounds.Loop, true);
                end;

                local v35 = speedAt(TimePosition);

                if u24.IsPlaying and math.abs(u24.Speed - v35) > 0.001 then
                    u24:AdjustSpeed(v35);
                end;

                if u33 and not (Folder.Parent or u24.IsPlaying and u1.Bumps[#u1.Bumps] > TimePosition) then
                    u34:Disconnect();
                end;
            end);
            table.insert(u23, u34);
            table.insert(u23, u24.Stopped:Connect(function() -- Line: 220
                -- upvalues: u27 (copy), Accessory (copy), u17 (ref), CollectionService (ref), u19 (ref), u18 (ref), u23 (copy), Players (ref), u1 (ref), u22 (ref)
                if u27.interrupted or Accessory.Parent ~= u17 then
                    return;
                end;

                Accessory:SetAttribute("Looping", workspace:GetServerTimeNow());

                for _, child in ipairs(u17:GetChildren()) do
                    if child.Name == "Freeze" and child:GetAttribute("EmoteStun") then
                        child:Destroy();
                    end;
                end;

                local shared_cfolder_ret = shared.cfolder({
                    Name = "Slowed"
                });
                shared_cfolder_ret:SetAttribute("DontInterrupt", true);
                shared_cfolder_ret:SetAttribute("NoStop", true);
                shared_cfolder_ret:SetAttribute("EmoteStun", true);
                CollectionService:AddTag(shared_cfolder_ret, "emotestun" .. (u19 or (u18 or u17)).Name);
                shared_cfolder_ret.Parent = u17;
                table.insert(u23, shared_cfolder_ret);
                local HumanoidRootPart = u17:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart and Players:GetPlayerFromCharacter(u17) then
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Name = "moveme";
                    BodyVelocity.MaxForce = Vector3.new(100000, 0, 100000);
                    BodyVelocity.P = 1250;
                    BodyVelocity:SetAttribute("Speed", u1.WalkSpeed);
                    BodyVelocity:SetAttribute("Fallout", 1);
                    BodyVelocity:SetAttribute("End", 0);
                    BodyVelocity:SetAttribute("NoY", true);
                    table.insert(u23, BodyVelocity);
                    BodyVelocity.Parent = HumanoidRootPart;
                end;

                task.defer(function() -- Line: 250
                    -- upvalues: u27 (ref), Accessory (ref), u17 (ref), u22 (ref), u1 (ref)
                    if u27.interrupted or Accessory.Parent ~= u17 then
                        return;
                    end;

                    local v36 = u22(u1.WalkAnimation);
                    v36.Looped = true;
                    v36.Priority = Enum.AnimationPriority.Action4;
                end);
            end));

            if u18 then
                task.spawn(function() -- Line: 261
                    -- upvalues: pickFriend (ref), u16 (ref), u18 (ref), u27 (copy), Folder (copy), u17 (ref), u1 (ref)
                    local v37 = pickFriend(u16, u18);

                    if not (v37 and (not u27.interrupted and Folder.Parent)) then
                        return;
                    end;

                    game.ReplicatedStorage.Replication:FireAllClients({
                        Type = "EmoteFriends",
                        Character = u17,
                        Friends = { v37 },
                        Animation = u1.FriendAnimation,
                        Bind = Folder,
                        WeldOffset = { u1.FriendOffset }
                    });
                end);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Deltoids",
                Character = u17,
                AnimSent = u1.UserAnimation,
                RealBind = Accessory
            });
        end
    };
end;