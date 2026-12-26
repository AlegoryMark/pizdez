-- ModuleScript: Shadow box
-- Path: ReplicatedStorage/Emotes/Defs/Shadow box

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local u1 = { 0.4, 1.6 };
local u2 = {
    Point = {
        Up = 140707450778810,
        Down = 90038626407184,
        Left = 92833033109011,
        Right = 83348006502477
    },
    Look = {
        Up = 102561541149032,
        Down = 117964608116755,
        Left = 113497264155507,
        Right = 120686352297992
    }
};
local u3 = { "Up", "Right", "Down", "Left" };
local u4 = {
    Up = 0,
    Right = 90,
    Down = 180,
    Left = 270
};

local function split(p5) -- Line: 23
    return (p5 == nil or p5 == "") and {} or string.split(p5, ",");
end;

local function randomDirection(p6) -- Line: 27
    -- upvalues: u3 (copy)
    local v7 = {};

    for _, v in u3 do
        if not table.find(p6, v) then
            table.insert(v7, v);
        end;
    end;

    return v7[math.random(1, #v7)];
end;

local u8 = setmetatable({}, {
    __mode = "k"
});

local function playReveal(p9, p10, p11, p12, p13) -- Line: 38
    -- upvalues: u2 (copy), u8 (copy)
    local v14 = u2[p10][p11];
    local v15 = p9:FindFirstChildOfClass("Humanoid");

    if not (v14 and v15) then
        return;
    end;

    local v16 = u8[p9] or {};
    u8[p9] = v16;

    for i in v16 do
        i:Stop(0);
    end;

    local v17 = require(p9.CharacterHandler.AnimationPlayer).playAnimation(v15, v14);
    v16[v17] = true;
    v17.Looped = false;
    v17.Priority = Enum.AnimationPriority.Action3;
    v17:Play(p13 or 0.05, 1, p12 or 1);
end;

local function removeJoinButtons(p18, p19, u20) -- Line: 56
    -- upvalues: Debris (copy), CollectionService (copy)
    local v21 = p18.Name .. "syncui";

    local function remove(p22) -- Line: 58
        -- upvalues: u20 (copy), Debris (ref)
        if u20 and p22.Parent ~= u20 then
            return;
        end;

        p22.Enabled = false;
        Debris:AddItem(p22, 0);
    end;

    for _, v in CollectionService:GetTagged(v21) do
        if not u20 or v.Parent == u20 then
            v.Enabled = false;
            Debris:AddItem(v, 0);
        end;
    end;

    local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal(v21);
    table.insert(p19, InstanceAddedSignal:Connect(remove));
end;

local u23 = setmetatable({}, {
    __mode = "k"
});

local function startPair(u24, u25, p26) -- Line: 72
    -- upvalues: u23 (copy), removeJoinButtons (copy), u2 (copy), u4 (copy), Players (copy), u1 (copy), randomDirection (copy), playReveal (copy)
    if u23[p26] then
        return;
    end;

    u23[p26] = true;
    removeJoinButtons(u24, p26);
    removeJoinButtons(u25, p26);
    local u27 = {
        A = u24,
        B = u25
    };
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
    Accessory:SetAttribute("EmoteProperty", true);

    for i, v in u27 do
        local ObjectValue = Instance.new("ObjectValue");
        ObjectValue.Name = i;
        ObjectValue.Value = v;
        ObjectValue.Parent = Accessory;
    end;

    local RemoteEvent = Instance.new("RemoteEvent");
    RemoteEvent.Name = "Choose";
    RemoteEvent.Parent = Accessory;
    Accessory:SetAttribute("Phase", "Starting");
    Accessory:SetAttribute("Attacker", "A");
    Accessory:SetAttribute("BrokenA", "");
    Accessory:SetAttribute("BrokenB", "");
    Accessory:SetAttribute("Exchange", 0);
    table.insert(p26, Accessory);
    Accessory.Parent = u24;

    for _, v in u27 do
        local v28 = v:FindFirstChildOfClass("Humanoid");

        if v28 then
            local v29 = v;

            for _, v2 in u2 do
                for _, v3 in v2 do
                    local u30 = require(v29.CharacterHandler.AnimationPlayer).playAnimation(v28, v3);
                    u30.Looped = false;
                    u30.Priority = Enum.AnimationPriority.Action3;
                    u30:Play(0, 0.001, 0);
                    task.delay(0.2, function() -- Line: 110
                        -- upvalues: u30 (copy)
                        if u30.IsPlaying and u30.Speed == 0 then
                            u30:Stop(0);
                        end;
                    end);
                end;
            end;
        end;
    end;

    local function taken() -- Line: 120
        -- upvalues: Accessory (copy)
        local Attribute = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");

        return (Attribute == nil or Attribute == "") and {} or string.split(Attribute, ",");
    end;

    local u31 = {};

    local function pick(p32, p33) -- Line: 124
        -- upvalues: Accessory (copy), u31 (copy)
        if Accessory:GetAttribute("Phase") == "Choosing" and not u31[p32] then
            local table_find = table.find;
            local Attribute = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");

            if not table_find((Attribute == nil or Attribute == "") and {} or string.split(Attribute, ","), p33) then
                u31[p32] = p33;
                Accessory:SetAttribute("Ready" .. p32, true);
            end;
        end;
    end;

    RemoteEvent.OnServerEvent:Connect(function(p34, p35) -- Line: 131
        -- upvalues: u24 (copy), u25 (copy), u4 (ref), Accessory (copy), u31 (copy)
        local v36 = p34.Character == u24 and "A" or (p34.Character == u25 and "B" or false);

        if v36 and (u4[p35] and (Accessory:GetAttribute("Phase") == "Choosing" and not u31[v36])) then
            local table_find = table.find;
            local Attribute = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");

            if table_find((Attribute == nil or Attribute == "") and {} or string.split(Attribute, ","), p35) then
                return;
            end;

            u31[v36] = p35;
            Accessory:SetAttribute("Ready" .. v36, true);
        end;
    end);
    game.ReplicatedStorage.Replication:FireAllClients({
        Type = "ReplicateEmoteVfx",
        vfxName = "Shadow box",
        AnimSent = 122770541695138,
        Character = u24,
        RealBind = Accessory
    });

    local function alive() -- Line: 146
        -- upvalues: Accessory (copy)
        return Accessory.Parent ~= nil;
    end;

    task.spawn(function() -- Line: 149
        -- upvalues: Accessory (copy), u31 (copy), u27 (copy), Players (ref), u1 (ref), randomDirection (ref), playReveal (ref)
        task.wait(1.2);
        local v37 = 0;

        while Accessory.Parent ~= nil do
            table.clear(u31);
            Accessory:SetAttribute("ReadyA", false);
            Accessory:SetAttribute("ReadyB", false);
            local v38 = workspace:GetServerTimeNow() + 4.5;
            Accessory:SetAttribute("Deadline", v38);
            Accessory:SetAttribute("Phase", "Choosing");
            local Attribute = Accessory:GetAttribute("Exchange");

            for i, v in u27 do
                if not Players:GetPlayerFromCharacter(v) then
                    task.delay(u1[1] + math.random() * (u1[2] - u1[1]), function() -- Line: 162
                        -- upvalues: Accessory (ref), Attribute (copy), i (copy), randomDirection (ref), u31 (ref)
                        if Accessory.Parent ~= nil and Accessory:GetAttribute("Exchange") == Attribute then
                            local v39 = i;
                            local Attribute2 = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");
                            local v40 = randomDirection((Attribute2 == nil or Attribute2 == "") and {} or string.split(Attribute2, ","));

                            if Accessory:GetAttribute("Phase") == "Choosing" and not u31[v39] then
                                local table_find = table.find;
                                local Attribute3 = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");

                                if table_find((Attribute3 == nil or Attribute3 == "") and {} or string.split(Attribute3, ","), v40) then
                                    return;
                                end;

                                u31[v39] = v40;
                                Accessory:SetAttribute("Ready" .. v39, true);
                            end;
                        end;
                    end);
                end;
            end;

            repeat
                task.wait();
            until Accessory.Parent == nil or u31.A and u31.B or v38 <= workspace:GetServerTimeNow();

            if Accessory.Parent == nil then
                return;
            end;

            for _, v in { "A", "B" } do
                local v41 = u31[v];

                if not v41 then
                    local Attribute2 = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");
                    v41 = randomDirection((Attribute2 == nil or Attribute2 == "") and {} or string.split(Attribute2, ","));
                end;

                u31[v] = v41;
            end;

            local Attribute2 = Accessory:GetAttribute("Attacker");
            local u42 = Attribute2 == "A" and "B" or "A";
            local v43 = u31.A == u31.B;
            local Attribute3 = Accessory:GetAttribute(Accessory:GetAttribute("Attacker") == "A" and "BrokenB" or "BrokenA");
            local v44 = (Attribute3 == nil or Attribute3 == "") and {} or string.split(Attribute3, ",");
            Accessory:SetAttribute("Replay", table.concat(v44, ","));
            Accessory:SetAttribute("PickA", u31.A);
            Accessory:SetAttribute("PickB", u31.B);
            Accessory:SetAttribute("Result", v43 and "Hit" or "Miss");
            Accessory:SetAttribute("Phase", v43 and v37 + 1 >= 3 and "Finale" or "Reveal");
            Accessory:SetAttribute("Exchange", Attribute + 1);

            for i, v in v44 do
                task.delay((i - 1) * 0.34, function() -- Line: 191
                    -- upvalues: Accessory (ref), playReveal (ref), u27 (ref), Attribute2 (copy), v (copy), u42 (copy)
                    if Accessory.Parent == nil then
                        return;
                    end;

                    playReveal(u27[Attribute2], "Point", v, 2, 0);
                    playReveal(u27[u42], "Look", v, 2, 0);
                end);
            end;

            task.wait(#v44 * 0.34);

            if Accessory.Parent == nil then
                return;
            end;

            local v45 = #v44 > 0 and 0 or 0.05;
            playReveal(u27[Attribute2], "Point", u31[Attribute2], 1, v45);
            playReveal(u27[u42], "Look", u31[u42], 1, v45);
            task.wait(0.25);

            if Accessory.Parent == nil then
                return;
            end;

            if v43 then
                v37 = v37 + 1;
                local Attribute4 = Accessory:GetAttribute("Broken" .. u42);
                Accessory:SetAttribute("Broken" .. u42, Attribute4 == "" and u31[u42] or Attribute4 .. "," .. u31[u42]);

                if v37 >= 3 then
                    Accessory:SetAttribute("Winner", Attribute2);
                    Accessory:SetAttribute("Phase", "Over");
                    task.wait(3);

                    if Accessory.Parent ~= nil then
                        for _, v in u27 do
                            shared.cfolder({
                                Name = "CancelEmote",
                                Parent = v
                            }, 0.1);
                        end;
                    end;

                    return;
                end;
            end;

            task.wait(0.65);

            if Accessory.Parent == nil then
                return;
            end;

            if not v43 then
                Accessory:SetAttribute("Broken" .. u42, "");
                Accessory:SetAttribute("Attacker", u42);
                v37 = 0;
            end;
        end;
    end);
end;

return function(p46, u47, p48, p49, p50, p51, p52) -- Line: 240
    -- upvalues: Players (copy), removeJoinButtons (copy), startPair (copy)
    return {
        Animation = 122770541695138,
        PointUpAnimation = 140707450778810,
        PointDownAnimation = 90038626407184,
        PointLeftAnimation = 92833033109011,
        PointRightAnimation = 83348006502477,
        LookUpAnimation = 102561541149032,
        LookDownAnimation = 117964608116755,
        LookLeftAnimation = 113497264155507,
        LookRightAnimation = 120686352297992,
        Looped = true,
        Ease = 0,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        Infinite = true,
        Tag = "ShadowBox",

        Startup = function(p53, p54) -- Line: 243, Name: Startup
            -- upvalues: Players (ref), u47 (copy), removeJoinButtons (ref)
            p54.Priority = Enum.AnimationPriority.Action;
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(u47);

            if PlayerFromCharacter then
                PlayerFromCharacter = PlayerFromCharacter:FindFirstChildOfClass("PlayerGui");
            end;

            if PlayerFromCharacter then
                removeJoinButtons(u47, p53, PlayerFromCharacter);
            end;
        end,

        Dual = {
            Freeze = false,
            DoBoth = false,
            AllowDead = false,
            NoRotate = (1 / 0),
            Dist = 8,

            Callback = function(p55, p56, p57) -- Line: 258, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p56, p55, p57);
            end
        }
    };
end;