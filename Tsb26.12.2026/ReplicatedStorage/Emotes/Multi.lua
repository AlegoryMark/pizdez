-- ModuleScript: Multi
-- Path: ReplicatedStorage/Emotes/Multi

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local TweenService = game:GetService("TweenService");
local ActionCheck = require(game.ReplicatedStorage.ActionCheck);
local v1 = game:GetService("RunService"):IsServer() and game:GetService("ServerStorage"):FindFirstChild("FROMRELPICATEDSTORAGE");

if v1 then
    v1 = v1:FindFirstChild("Emotes");
end;

local u2 = v1;
local u3 = {};
local u4 = {};

local function u7(p5, p6) -- Line: 10
    -- upvalues: TweenService (copy)
    if p5 and p5.Parent then
        TweenService:Create(p5, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = p6
        }):Play();
    end;
end;

local function _(p8, p9) -- Line: 18
    for i, v in pairs(p8.taken) do
        if v == p9 then
            return i;
        end;
    end;
end;

local function u16(p10, p11) -- Line: 26
    local PrimaryPart = p10.host.PrimaryPart;

    if not (PrimaryPart and p11.PrimaryPart) then
        return;
    end;

    if not p10.ordered then
        local v12 = nil;
        local v13 = nil;

        for i = 2, #p10.roles do
            local v14;

            if p10.taken[i] then
                v14 = i;
            else
                local Magnitude = ((PrimaryPart.CFrame * (p10.roles[i].Offset or CFrame.new())).Position - p11.PrimaryPart.Position).Magnitude;

                if v12 and Magnitude >= v12 then
                    v14 = i;
                else
                    v13 = i;
                    v12 = Magnitude;
                    v14 = v13;
                    local v15 = v13;
                    v13 = v14;
                    v15 = v14;
                end;
            end;
        end;

        return v13;
    end;

    for i = 2, #p10.roles do
        if not p10.taken[i] then
            return i;
        end;

        local _ = i;
    end;
end;

local function u25(p17, p18, p19, p20) -- Line: 54
    -- upvalues: u2 (ref)
    local v21 = u2 and u2:FindFirstChild("MultiProps") or script.Parent:FindFirstChild("MultiProps");

    if v21 then
        v21 = v21:FindFirstChild(p17.emotename);
    end;

    if v21 then
        v21 = v21:FindFirstChild(p18.Name);
    end;

    if not v21 then
        return;
    end;

    local v22 = v21:Clone();
    v22:SetAttribute("EmoteProperty", true);
    table.insert(p20, v22);
    local v23 = v22:FindFirstChildOfClass("Motor6D");

    if v23 then
        local v24 = p19:FindFirstChild(v23:GetAttribute("Part0") or "Right Arm");
        v23:SetAttribute("EmoteProperty", true);
        table.insert(p20, v23);
        v23.Part0 = v24;
        v23.Parent = v24;
    end;

    v22.Parent = p19;
end;

local function u33(p26, p27, p28) -- Line: 77
    -- upvalues: CollectionService (copy), u7 (copy)
    local v29 = p26.roles[p27];
    local v30 = p26.taken[p27];
    local v31 = p26.song and v29.Music and v29.Music[p26.song];

    if v31 and v30 then
        local v32 = p26.sfx({
            SoundId = v31,
            Volume = p28 > 0 and 0 or (v29.Volume or 1),
            Parent = v30:FindFirstChild("Torso") or v30.PrimaryPart
        });
        v32:SetAttribute("SongStart", p26.songStart);
        v32:SetAttribute("EmoteMusicFade", true);
        CollectionService:AddTag(v32, "EmoteMusic");
        CollectionService:AddTag(v32, "EmoteStem");

        if p28 > 0 then
            v32.TimePosition = p28;
            u7(v32, v29.Volume or 1);
        end;

        p26.stems[p27] = v32;
        v32:Play();

        return v32;
    end;
end;

local function _(p34, p35) -- Line: 103
    -- upvalues: u7 (copy)
    local v36 = p34.stems[p35];
    p34.stems[p35] = nil;

    if v36 then
        u7(v36, 0);
        game:GetService("Debris"):AddItem(v36, 0.65);
    end;
end;

local function _(p37, p38) -- Line: 112
    -- upvalues: u7 (copy)
    p37.taken[p38] = nil;
    p37.markers[p38] = nil;
    local v39 = p37.stems[p38];
    p37.stems[p38] = nil;

    if v39 then
        u7(v39, 0);
        game:GetService("Debris"):AddItem(v39, 0.65);
    end;
end;

local function u41(p40) -- Line: 118
    -- upvalues: u4 (copy), u7 (copy)
    if p40.ended then
        return;
    end;

    p40.ended = true;

    if u4[p40.host] == p40 then
        u4[p40.host] = nil;
    end;

    for _, v in pairs(p40.prompts) do
        v:Destroy();
    end;

    table.clear(p40.prompts);

    for i, v in pairs(p40.taken) do
        if i > 1 and v.Parent then
            shared.cfolder({
                Name = "CancelEmote",
                Parent = v
            }, 0.1);
        end;
    end;

    for _, v in pairs(p40.stems) do
        u7(v, 0);
        game:GetService("Debris"):AddItem(v, 0.65);
    end;
end;

local function u48(u42, u43) -- Line: 149
    -- upvalues: u33 (copy), u48 (ref)
    if u42.ended then
        return;
    end;

    for _, v in pairs(u42.stems) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    u42.stems = {};
    u42.song = u43;
    u42.songStart = workspace:GetServerTimeNow();
    local u44 = {};
    u42.songToken = u44;
    local u45 = {};

    for i in pairs(u42.taken) do
        local v46 = u33(u42, i, 0);

        if v46 then
            table.insert(u45, v46);
        end;
    end;

    local u47 = {};

    for _, v in ipairs(u45) do
        v.Ended:Once(function() -- Line: 176
            -- upvalues: u47 (copy), v (copy), u42 (copy), u44 (copy), u45 (copy), u48 (ref), u43 (copy)
            u47[v] = true;

            if u42.ended or u42.songToken ~= u44 then
                return;
            end;

            for _, v2 in ipairs(u45) do
                if not u47[v2] and (v2.Parent and (v2.IsPlaying and v2.TimeLength > 0)) then
                    return;
                end;
            end;

            u48(u42, u43 % u42.songs + 1);
        end);
    end;
end;

local function u52(p49, p50) -- Line: 191
    -- upvalues: u16 (copy), ActionCheck (copy)
    local Character = p50.Character;
    local host = p49.host;

    if p49.ended or not (Character and (Character ~= host and (Character.PrimaryPart and (host.PrimaryPart and not Character:GetAttribute("InMech"))))) then
        return;
    end;

    local v51 = nil;

    for i, v in pairs(p49.taken) do
        if v == Character then
            v51 = i;
            break;
        end;
    end;

    if v51 or not u16(p49, Character) then
        return;
    end;

    if not (Character:FindFirstChild("DoingEmote") or ActionCheck:Check(Character, { "Emote" })) then
        return;
    end;

    if tick() - (Character:GetAttribute("LastDamage") or 0) < 1 then
        return;
    end;

    if (Character.PrimaryPart.Position - (p49.front and p49.front.WorldPosition or host.PrimaryPart.Position)).Magnitude > p49.reach then
        return;
    end;

    p49.emotes:Play(Character, p49.emotename, nil, host);
end;

local function u56(u53, u54) -- Line: 213
    -- upvalues: u2 (ref), CollectionService (copy), u52 (copy)
    local v55 = (u2 and u2:FindFirstChild("Sync") or script.Parent:FindFirstChild("Sync")):Clone();
    CollectionService:AddTag(v55, u53.host.Name .. "syncui");
    v55.PlayerToHideFrom = u53.player;
    v55:SetAttribute("EmoteProperty", true);
    v55.Adornee = u53.front or (u53.host:FindFirstChild("Left Arm") or u53.host.PrimaryPart);
    CollectionService:AddTag(v55, "EmoteSync");
    v55.Parent = u54.PlayerGui;
    v55.Frame.Button.MouseButton1Click:Connect(function() -- Line: 222
        -- upvalues: u52 (ref), u53 (copy), u54 (copy)
        u52(u53, u54);
    end);
    u53.prompts[u54] = v55;

    return v55;
end;

local function u71(p57) -- Line: 230
    -- upvalues: u41 (copy), u7 (copy), u56 (copy)
    local host = p57.host;

    if not (host.Parent and p57.marker.Parent) then
        return u41(p57);
    end;

    for i, v in pairs(p57.taken) do
        if i > 1 then
            local v58 = p57.markers[i];

            if v.Parent and (v58 and v58.Parent) then
                if p57.range and (host.PrimaryPart and (v.PrimaryPart and (v.PrimaryPart.Position - host.PrimaryPart.Position).Magnitude > p57.range)) then
                    p57.taken[i] = nil;
                    p57.markers[i] = nil;
                    local v59 = p57.stems[i];
                    p57.stems[i] = nil;

                    if v59 then
                        u7(v59, 0);
                        game:GetService("Debris"):AddItem(v59, 0.65);
                    end;

                    shared.cfolder({
                        Name = "CancelEmote",
                        Parent = v
                    }, 0.1);
                end;
            else
                p57.taken[i] = nil;
                p57.markers[i] = nil;
                local v60 = p57.stems[i];
                p57.stems[i] = nil;

                if v60 then
                    u7(v60, 0);
                    game:GetService("Debris"):AddItem(v60, 0.65);
                end;
            end;
        end;
    end;

    local v61 = 0;

    for _, _ in pairs(p57.taken) do
        v61 = v61 + 1;
    end;

    local v62 = #p57.roles;

    if p57.front then
        local v63 = p57.frontOf(p57.taken);

        if p57.front.Position ~= v63 then
            p57.front.Position = v63;
        end;
    end;

    local v64 = p57.label and p57.label(v61) or "JOIN IN (" .. v61 .. "/" .. v62 .. ")";

    if p57.changed and p57.count ~= v61 then
        p57.count = v61;
        p57.changed(v61);
    end;

    for i, v in pairs(p57.prompts) do
        if not (i.Parent and v.Parent) then
            v:Destroy();
            p57.prompts[i] = nil;
        end;
    end;

    for _, v in pairs(game.Players:GetPlayers()) do
        local v65, v66, v67;
        local v68 = 0;

        while true do
            if v68 == 0 then
                v68 = -1;
                v65 = v.Character;
                v66 = p57.prompts[v];

                if v61 < v62 and (v65 and v65 ~= host) then
                    v68 = 2;
                    continue;
                end;

                v67 = v;
                v68 = 1;
                continue;
            elseif v68 == 1 then
                v68 = -1;

                if v66 then
                    v66:Destroy();
                    p57.prompts[v67] = nil;
                end;

                v68 = 3;
                continue;
            elseif v68 == 2 then
                v68 = -1;
                v67 = v;
                local v69 = nil;

                for i, v2 in pairs(p57.taken) do
                    if v2 == v65 then
                        v69 = i;
                        break;
                    end;
                end;

                if v69 or not v67:FindFirstChild("PlayerGui") then
                    v68 = 1;
                    continue;
                end;

                local v70 = v66 or u56(p57, v67);

                if v70.Frame.TextButton.Text ~= v64 then
                    v70.Frame.TextButton.Text = v64;
                end;

                v68 = 3;
                continue;
            elseif v68 == 3 then
                v68 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end;

local function u82(p72) -- Line: 290
    -- upvalues: u4 (copy), u25 (copy), CollectionService (copy), u7 (copy), u3 (copy), u33 (copy), u71 (copy)
    local char = p72.char;
    local user = p72.user;
    local cleanup = p72.cleanup;
    local u73 = u4[user];
    local MultiRole = p72.ems.MultiRole;

    if not (u73 and (not u73.ended and (MultiRole and (not u73.taken[MultiRole] and (user.PrimaryPart and char.PrimaryPart))))) then
        shared.cfolder({
            Name = "CancelEmote",
            Parent = char
        }, 0.1);

        return;
    end;

    local v74 = u73.roles[MultiRole];
    u73.taken[MultiRole] = char;
    local v75 = p72.plr and u73.prompts[p72.plr];

    if v75 then
        v75:Destroy();
        u73.prompts[p72.plr] = nil;
    end;

    u25(u73, v74, char, cleanup);
    local v77 = (function(p76) -- Line: 313
        -- upvalues: CollectionService (ref), user (copy), char (copy), cleanup (copy)
        p76:SetAttribute("EmoteProperty", true);
        CollectionService:AddTag(p76, "RemoveOnLeave" .. user.Name);
        CollectionService:AddTag(p76, "RemoveOnLeave" .. char.Name);
        CollectionService:AddTag(p76, "emotestun" .. user.Name);
        table.insert(cleanup, p76);

        return p76;
    end)(shared.cfolder({
        Name = "MultiEmote"
    }));
    v77.Parent = char;
    u73.markers[MultiRole] = v77;
    v77.Destroying:Once(function() -- Line: 327
        -- upvalues: u73 (copy), MultiRole (copy), char (copy), u7 (ref)
        if u73.taken[MultiRole] == char then
            local v78 = u73;
            local v79 = MultiRole;
            v78.taken[v79] = nil;
            v78.markers[v79] = nil;
            local v80 = v78.stems[v79];
            v78.stems[v79] = nil;

            if v80 then
                u7(v80, 0);
                game:GetService("Debris"):AddItem(v80, 0.65);
            end;
        end;
    end);

    if v74.Offset then
        if not (u73.norot and u73.norot.Parent) then
            local shared_cfolder_ret = shared.cfolder({
                Name = "NoRotate"
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            CollectionService:AddTag(shared_cfolder_ret, "RemoveOnLeave" .. user.Name);
            table.insert(u73.cleanup, shared_cfolder_ret);
            shared_cfolder_ret.Parent = user;
            u73.norot = shared_cfolder_ret;
        end;

        u3.Seat(char, user, user.PrimaryPart, v74.Offset, cleanup);
    end;

    if u73.songStart then
        local v81 = workspace:GetServerTimeNow() - u73.songStart;
        u33(u73, MultiRole, (math.max(v81, 0.01)));
    end;

    u71(u73);
end;

function u3.Seat(u83, u84, p85, p86, u87) -- Line: 354
    -- upvalues: CollectionService (copy)
    local function v89(p88) -- Line: 355
        -- upvalues: CollectionService (ref), u84 (copy), u83 (copy), u87 (copy)
        p88:SetAttribute("EmoteProperty", true);
        CollectionService:AddTag(p88, "RemoveOnLeave" .. u84.Name);
        CollectionService:AddTag(p88, "RemoveOnLeave" .. u83.Name);
        CollectionService:AddTag(p88, "emotestun" .. u84.Name);
        table.insert(u87, p88);

        return p88;
    end;

    v89(shared.cfolder({
        Name = "NoRotate"
    })).Parent = u83;
    local u90 = v89(shared.cfolder({
        Name = "RootAnchor"
    }));
    u90.Parent = u83;
    local u91 = {};
    local u93 = u83.DescendantAdded:Connect(function(p92) -- Line: 374
        -- upvalues: u91 (copy)
        if p92:IsA("BasePart") then
            p92.CollisionGroup = "nocol";
            table.insert(u91, p92);
        end;
    end);

    for _, descendant in pairs(u83:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CollisionGroup = "nocol";
            table.insert(u91, descendant);
        end;
    end;

    u90:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 384
        -- upvalues: u90 (copy), u93 (copy), u91 (copy)
        if not u90.Parent then
            u93:Disconnect();

            for _, v in pairs(u91) do
                v.CollisionGroup = "playercol";
            end;
        end;
    end);
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Smooth Grab",
        CanBypass = true,
        NoLook = true,
        Hit = u83,
        StartOffset = u83.PrimaryPart.CFrame,
        From = p85,
        Offset = p86,
        Anchor = u90
    });

    return u90;
end;

function u3.Listen() -- Line: 406
    -- upvalues: CollectionService (copy)
    local function v96(u94) -- Line: 407
        task.spawn(function() -- Line: 408
            -- upvalues: u94 (copy)
            while u94.Parent do
                local Attribute = u94:GetAttribute("SongStart");

                if Attribute and (u94.IsLoaded and (u94.IsPlaying and u94.PlaybackSpeed > 0)) then
                    local v95 = workspace:GetServerTimeNow() - Attribute;

                    if v95 >= 0 and (v95 < u94.TimeLength and math.abs(u94.TimePosition - v95) > 0.1) then
                        u94.TimePosition = v95;
                    end;
                end;

                task.wait(0.25);
            end;
        end);
    end;

    for _, v in pairs(CollectionService:GetTagged("EmoteStem")) do
        task.spawn(function() -- Line: 408
            -- upvalues: v (copy)
            while v.Parent do
                local Attribute = v:GetAttribute("SongStart");

                if Attribute and (v.IsLoaded and (v.IsPlaying and v.PlaybackSpeed > 0)) then
                    local v97 = workspace:GetServerTimeNow() - Attribute;

                    if v97 >= 0 and (v97 < v.TimeLength and math.abs(v.TimePosition - v97) > 0.1) then
                        v.TimePosition = v97;
                    end;
                end;

                task.wait(0.25);
            end;
        end);
    end;

    CollectionService:GetInstanceAddedSignal("EmoteStem"):Connect(v96);
end;

function u3.Prepare(p98, p99, p100, p101) -- Line: 428
    -- upvalues: u4 (copy), u16 (copy)
    if not p100 then
        p98.MultiRole = 1;

        return true;
    end;

    local v102 = u4[p100];

    if v102 and (not v102.ended and v102.emotename == p101) then
        local v103 = nil;

        for i, v in pairs(v102.taken) do
            if v == p99 then
                v103 = i;
                break;
            end;
        end;

        if not v103 then
            local v104 = u16(v102, p99);

            if not v104 then
                return false;
            end;

            p98.MultiRole = v104;
            local v105 = p98.Multi.Roles[v104];

            if v105.Animation then
                p98.Animation = v105.Animation;
            end;

            return true;
        end;
    end;

    return false;
end;

local function u111(p106) -- Line: 452
    -- upvalues: u16 (copy)
    local host = p106.host;
    local v107;

    if host then
        v107 = host.PrimaryPart;
    else
        v107 = host;
    end;

    if p106.ended or not v107 then
        return;
    end;

    for _, child in ipairs(workspace.Live:GetChildren()) do
        local v108 = child:FindFirstChildOfClass("Humanoid");
        local PrimaryPart = child.PrimaryPart;

        if child ~= host and (v108 and (v108.Health > 0 and (child:GetAttribute("StayPutDaze") and not (child:FindFirstChild("DoingEmote") or (not PrimaryPart or (PrimaryPart.Position - v107.Position).Magnitude > 16))))) then
            local v109 = child;
            local v110 = nil;

            for i, v in pairs(p106.taken) do
                if v == v109 then
                    v110 = i;
                    break;
                end;
            end;

            if not v110 and u16(p106, v109) then
                p106.emotes:Play(v109, p106.emotename, nil, host);
            end;
        end;
    end;
end;

function u3.Start(p112) -- Line: 467
    -- upvalues: u82 (copy), u4 (copy), u41 (copy), u25 (copy), u48 (ref), u71 (copy), u111 (copy)
    if p112.user then
        return u82(p112);
    end;

    local char = p112.char;
    local cleanup = p112.cleanup;
    local v113 = u4[char];

    if v113 then
        u41(v113);
    end;

    local Roles = p112.ems.Multi.Roles;
    local v114 = 0;

    for _, v in ipairs(Roles) do
        v114 = math.max(v114, v.Music and #v.Music or 0);
    end;

    local u115 = {
        host = char,
        player = p112.plr,
        emotename = p112.emotename,
        emotes = p112.emotes,
        sfx = p112.sfx,
        roles = Roles,
        songs = v114,
        range = p112.ems.Multi.Range,
        reach = p112.ems.Multi.Reach or 25,
        ordered = p112.ems.Multi.Ordered,
        label = p112.ems.Multi.Label,
        changed = p112.ems.Multi.Changed,
        cleanup = cleanup,
        taken = { char },
        markers = {},
        prompts = {},
        stems = {}
    };
    u4[char] = u115;
    u25(u115, Roles[1], char, cleanup);

    if p112.ems.Multi.Front and char.PrimaryPart then
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "JoinSpot";
        Attachment:SetAttribute("EmoteProperty", true);
        Attachment.Position = p112.ems.Multi.Front(u115.taken);
        table.insert(cleanup, Attachment);
        Attachment.Parent = char.PrimaryPart;
        local Front = p112.ems.Multi.Front;
        u115.front = Attachment;
        u115.frontOf = Front;
    end;

    local shared_cfolder_ret = shared.cfolder({
        Name = "MultiEmote"
    });
    shared_cfolder_ret:SetAttribute("EmoteProperty", true);
    table.insert(cleanup, shared_cfolder_ret);
    shared_cfolder_ret.Parent = char;
    u115.marker = shared_cfolder_ret;
    shared_cfolder_ret.Destroying:Once(function() -- Line: 524
        -- upvalues: u41 (ref), u115 (copy)
        u41(u115);
    end);

    if v114 > 0 then
        u48(u115, math.random(1, v114));
    end;

    task.spawn(function() -- Line: 532
        -- upvalues: u115 (copy), u71 (ref), u111 (ref)
        task.wait(0.5);

        while not u115.ended do
            u71(u115);
            u111(u115);
            task.wait(0.25);
        end;
    end);
end;

return u3;