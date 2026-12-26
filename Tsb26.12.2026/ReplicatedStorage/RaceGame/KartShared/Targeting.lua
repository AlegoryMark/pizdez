-- ModuleScript: Targeting
-- Path: ReplicatedStorage/RaceGame/KartShared/Targeting

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Course = require(script.Parent:WaitForChild("Course"));
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u3 = {
    DummyTag = "KartDummy",

    rootOf = function(p1) -- Line: 13, Name: rootOf
        return p1.PrimaryPart or p1:FindFirstChild("Root");
    end,

    userIdOf = function(p2) -- Line: 17, Name: userIdOf
        return p2:GetAttribute("OwnerUserId");
    end
};

function u3.riderOf(p4) -- Line: 21
    -- upvalues: u3 (copy), Players (copy)
    local v5 = u3.userIdOf(p4);

    if v5 and not u3.isBot(p4) then
        local PlayerByUserId = Players:GetPlayerByUserId(v5);

        if PlayerByUserId then
            PlayerByUserId = PlayerByUserId.Character;
        end;

        return PlayerByUserId;
    end;

    local v6 = p4:FindFirstChildWhichIsA("Humanoid", true);

    if v6 then
        v6 = v6.Parent;
    end;

    return v6;
end;

function u3.headOf(p7) -- Line: 31
    -- upvalues: u3 (copy)
    local v8 = u3.riderOf(p7);

    if v8 then
        v8 = v8:FindFirstChild("Head");
    end;

    if v8 and v8:IsA("BasePart") then
        return v8;
    end;

    return nil;
end;

local u9 = nil;

function u3.all() -- Line: 42
    -- upvalues: u9 (ref), u3 (copy), CollectionService (copy)
    local v10 = {};

    if not u9 or u9.Parent ~= workspace then
        u9 = workspace:FindFirstChild("Karts");
    end;

    local v11 = u9;

    if v11 then
        for _, child in v11:GetChildren() do
            if child:IsA("Model") and (child:GetAttribute("OwnerUserId") and u3.rootOf(child)) then
                table.insert(v10, child);
            end;
        end;
    end;

    for _, v in CollectionService:GetTagged(u3.DummyTag) do
        if v:IsA("Model") and (v:IsDescendantOf(workspace) and u3.rootOf(v)) then
            table.insert(v10, v);
        end;
    end;

    return v10;
end;

function u3.racers() -- Line: 63
    -- upvalues: u3 (copy)
    local v12 = {};

    for _, v in u3.all() do
        if v:GetAttribute("OwnerUserId") then
            table.insert(v12, v);
        end;
    end;

    return v12;
end;

function u3.isBot(p13) -- Line: 73
    return p13:GetAttribute("Bot") == true;
end;

function u3.inRace(p14) -- Line: 77
    -- upvalues: u3 (copy), Players (copy)
    if u3.isBot(p14) then
        return true;
    end;

    local v15 = u3.userIdOf(p14);

    if v15 then
        v15 = Players:GetPlayerByUserId(v15);
    end;

    local v16;

    if v15 == nil then
        v16 = false;
    else
        v16 = v15:GetAttribute("InRace") == true;
    end;

    return v16;
end;

function u3.apart(p17, p18) -- Line: 86
    -- upvalues: u3 (copy)
    return u3.inRace(p17) ~= u3.inRace(p18);
end;

function u3.anyoneElse(p19) -- Line: 90
    -- upvalues: RaceGame (copy), u3 (copy)
    local RaceStandings = RaceGame:FindFirstChild("RaceStandings");

    if not (RaceStandings and (RaceStandings:GetAttribute("On") and u3.inRace(p19))) then
        for _, v in u3.all() do
            if v ~= p19 and not (u3.apart(p19, v) or u3.hasFinished(v)) then
                return true;
            end;
        end;

        return false;
    end;

    local v20 = u3.userIdOf(p19);

    for _, child in RaceStandings:GetChildren() do
        if child:GetAttribute("UserId") ~= v20 and not child:GetAttribute("Finished") then
            return true;
        end;
    end;

    return false;
end;

function u3.justShifted(p21) -- Line: 109
    -- upvalues: KartConfig (copy)
    local Attribute = p21:GetAttribute("ShiftedAt");
    local v22;

    if Attribute == nil then
        v22 = false;
    else
        v22 = workspace:GetServerTimeNow() - Attribute < KartConfig.KartShiftSettle;
    end;

    return v22;
end;

function u3.isProtected(p23) -- Line: 114
    local Attribute = p23:GetAttribute("ProtectEnd");
    local v24;

    if Attribute == nil then
        v24 = false;
    else
        v24 = workspace:GetServerTimeNow() < Attribute;
    end;

    return v24;
end;

function u3.hasShields(p25) -- Line: 119
    return p25:GetAttribute("ShieldStart") ~= nil;
end;

function u3.hasFinished(p26) -- Line: 123
    return p26:GetAttribute("Finished") ~= nil;
end;

function u3.justLapped(p27) -- Line: 127
    local Attribute = p27:GetAttribute("LapAt");
    local v28;

    if Attribute == nil then
        v28 = false;
    else
        v28 = workspace:GetServerTimeNow() - Attribute < 1.5;
    end;

    return v28;
end;

function u3.nearest(p29, p30, p31) -- Line: 132
    -- upvalues: u3 (copy)
    local v32 = (not p31 or p31 <= 0) and (1 / 0) or p31;
    local v33 = nil;

    for _, v in u3.all() do
        if not (p30 and u3.userIdOf(v) == p30 or (u3.isProtected(v) or u3.hasFinished(v))) then
            local Magnitude = (u3.rootOf(v).Position - p29).Magnitude;

            if Magnitude < v32 then
                v33 = v;
                v32 = Magnitude;
            end;
        end;
    end;

    if v33 then
        return v33, v32;
    end;

    return nil, nil;
end;

function u3.canStrike(p34) -- Line: 151
    -- upvalues: CollectionService (copy), u3 (copy)
    local Attribute = p34:GetAttribute("StarStart");
    local Attribute2 = p34:GetAttribute("StarEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();

    if Attribute and (Attribute2 and (Attribute <= ServerTimeNow and ServerTimeNow < Attribute2)) then
        return false;
    end;

    local v35 = not (p34:GetAttribute("Boulder") or (CollectionService:HasTag(p34, "SledWrecked") or u3.isProtected(p34))) and not u3.hasFinished(p34);

    return v35;
end;

function u3.strikeTarget(p36, p37, p38) -- Line: 163
    -- upvalues: u3 (copy)
    local v39 = (not p38 or p38 <= 0) and (1 / 0) or p38;
    local v40;

    if p36 and workspace:GetAttribute("RaceState") == "Racing" then
        v40 = u3.progress(p36);
    else
        v40 = nil;
    end;

    local v41 = v39;
    local v42 = (1 / 0);
    local v43 = nil;
    local v44 = nil;

    for _, v in u3.all() do
        if v ~= p36 and (u3.canStrike(v) and not (p36 and u3.apart(p36, v))) then
            local Magnitude = (u3.rootOf(v).Position - p37).Magnitude;

            if v39 > Magnitude then
                if Magnitude < v41 then
                    v44 = v;
                else
                    Magnitude = v41;
                end;

                local v45 = v40 and u3.userIdOf(v) and u3.progress(v);

                if v45 and (v40 < v45 and v45 - v40 < v42) then
                    v42 = v45 - v40;
                    v43 = v;
                    v41 = Magnitude;
                else
                    v41 = Magnitude;
                end;
            end;
        end;
    end;

    return v43 or v44;
end;

function u3.progress(p46) -- Line: 187
    -- upvalues: u3 (copy), Course (copy)
    local v47 = u3.rootOf(p46);

    if not v47 or Course.length() <= 0 then
        return nil;
    end;

    local v48 = Course.progressOf(p46, v47.Position);

    if v48 then
        v48 = Course.total(v48, p46:GetAttribute("Lap"), p46:GetAttribute("LapAt"));
    end;

    return v48;
end;

function u3.leader(p49, p50) -- Line: 196
    -- upvalues: Course (copy), u3 (copy)
    local v51 = Course.length() > 0;
    local v52 = (-1 / 0);
    local v53 = nil;

    for _, v in u3.all() do
        if not (v == p49 or (u3.isProtected(v) or (u3.hasFinished(v) or p50 and p50(v))) or p49 and u3.apart(p49, v)) then
            local v54 = v51 and (u3.progress(v) or 0) or 0;

            if not v:GetAttribute("OwnerUserId") then
                v54 = v54 - 1000000;
            end;

            if v52 < v54 then
                v53 = v;
                v52 = v54;
            end;
        end;
    end;

    return v53;
end;

function u3.groundCFrame(p55) -- Line: 216
    -- upvalues: u3 (copy)
    local v56 = u3.rootOf(p55);

    if v56 then
        return CFrame.new(v56.Position - v56.CFrame.UpVector * (v56.Size.Y / 2));
    end;

    return nil;
end;

function u3.standing(p57) -- Line: 225
    -- upvalues: u3 (copy), KartConfig (copy)
    if workspace:GetAttribute("RaceState") ~= "Racing" then
        return nil;
    end;

    local v58 = u3.progress(p57);

    if not v58 then
        return nil;
    end;

    local v59 = u3.hasFinished(p57);
    local v60 = 0;
    local v61 = 0;

    for _, v in u3.racers() do
        local v62;

        if v == p57 then
            v62 = v58;
        else
            v62 = u3.progress(v);
        end;

        if v62 then
            v61 = v61 + 1;

            if v ~= p57 and (u3.hasFinished(v) and not v59 or v58 < v62) then
                v60 = v60 + 1;
            end;
        end;
    end;

    if v61 < math.max(KartConfig.ItemOddsMinRacers, 2) then
        return nil;
    end;

    return v60 / (v61 - 1);
end;

return u3;