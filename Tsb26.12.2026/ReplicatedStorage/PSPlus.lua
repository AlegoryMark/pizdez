-- ModuleScript: PSPlus
-- Path: ReplicatedStorage/PSPlus

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local u1 = {
    settings = {
        Godmode = "Godmode",
        ["Teleport Dash"] = "TeleportDash",
        ["Random Moveset"] = "RandomMoveset",
        ["Dual Moveset"] = "DualMoveset",
        ["Kick On Death"] = "KickOnDeath",
        ["Infinite Awakening"] = "InfiniteAwakening",
        ["Instant Awakening"] = "InstantAwakening",
        ["Finishers Only"] = "FinishersOnly",
        ["No Dash Cooldown"] = "NoDashCooldown",
        ["No Movement"] = "NoMovement",
        ["No Respawn"] = "NoRespawn",
        ["No Cooldown"] = "NoCooldown",
        ["No Fatigue"] = "NoFatigue",
        ["No Awakening"] = "NoAwakening",
        ["No Ragdoll"] = "NoRagdoll",
        ["No Attack"] = "NoAttack",
        ["No Reset"] = "NoReset",
        ["No Stun"] = "NoStun",
        ["No Block"] = "NoBlock",
        ["Attack Speed Multiplier"] = "AttackSpeedMultiplier",
        ["Health Multiplier"] = "HealthMultiplier",
        ["Damage Multiplier"] = "DamageMultiplier",
        ["Regen Multiplier"] = "RegenMultiplier",
        ["Speed Multiplier"] = "SpeedMultiplier"
    }
};
local u2 = {};
local u3 = false;

local function _() -- Line: 36
    -- upvalues: u3 (ref), u2 (copy)
    if u3 then
        return;
    end;

    u3 = true;
    workspace.AttributeChanged:Connect(function(p4) -- Line: 41
        -- upvalues: u2 (ref)
        if string.sub(p4, 1, 3) == "PS_" then
            u2[string.sub(p4, 4)] = nil;
        end;
    end);
end;

local function _() -- Line: 48
    return tonumber(workspace:GetAttribute("VIPServer"));
end;

local function _(p5) -- Line: 52
    -- upvalues: Players (copy)
    if typeof(p5) ~= "Instance" then
        return nil;
    end;

    if p5:IsA("Player") then
        return p5.UserId;
    end;

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5);

    if PlayerFromCharacter then
        PlayerFromCharacter = PlayerFromCharacter.UserId;
    end;

    return PlayerFromCharacter;
end;

local function u11(p6) -- Line: 63
    -- upvalues: u3 (ref), u2 (copy), HttpService (copy)
    if not u3 then
        u3 = true;
        workspace.AttributeChanged:Connect(function(p7) -- Line: 41
            -- upvalues: u2 (ref)
            if string.sub(p7, 1, 3) == "PS_" then
                u2[string.sub(p7, 4)] = nil;
            end;
        end);
    end;

    local v8 = u2[p6];

    if v8 == nil then
        local v9 = false;
        local Attribute = workspace:GetAttribute("PS_" .. p6);

        if typeof(Attribute) == "string" then
            local v10;
            v10, v8 = pcall(HttpService.JSONDecode, HttpService, Attribute);

            if v10 and typeof(v8) == "table" then
                v8.u = v8.u or {};
            else
                v8 = v9;
            end;
        else
            v8 = v9;
        end;

        u2[p6] = v8;
    end;

    if v8 and workspace:GetAttribute(p6) ~= v8.b then
        return nil;
    end;

    return v8 or nil;
end;

function u1.get(p12, p13) -- Line: 84
    -- upvalues: u11 (copy), Players (copy)
    local v14 = u11(p12);

    if not v14 then
        return workspace:GetAttribute(p12);
    end;

    local v15;

    if typeof(p13) == "Instance" then
        if p13:IsA("Player") then
            v15 = p13.UserId;
        else
            v15 = Players:GetPlayerFromCharacter(p13);

            if v15 then
                v15 = v15.UserId;
            end;
        end;
    else
        v15 = nil;
    end;

    if v15 and v14.u[tostring(v15)] ~= nil then
        return v14.u[tostring(v15)];
    end;

    if v14.o == nil or v15 == tonumber(workspace:GetAttribute("VIPServer")) then
        return v14.a;
    end;

    return v14.o;
end;

function u1.on(p16, p17) -- Line: 99
    -- upvalues: u1 (copy)
    return u1.get(p16, p17) == true;
end;

function u1.num(p18, p19) -- Line: 103
    -- upvalues: u1 (copy)
    return tonumber(u1.get(p18, p19)) or 1;
end;

function u1.pick(p20, p21) -- Line: 107
    -- upvalues: Players (copy)
    if typeof(p21) ~= "table" then
        return nil;
    end;

    local k = p21.k;

    if k == "All" or (k == "Others" or k == "Me") then
        return {
            k = k,
            owner = p20.UserId
        };
    end;

    if k == "Ids" and typeof(p21.ids) == "table" then
        local v22 = {};

        for _, v in pairs(p21.ids) do
            if typeof(v) == "number" and (#v22 < 50 and (Players:GetPlayerByUserId(v) and not table.find(v22, v))) then
                table.insert(v22, v);
            end;
        end;

        if #v22 > 0 then
            return {
                k = "Ids",
                ids = v22,
                owner = p20.UserId
            };
        end;
    end;

    return nil;
end;

function u1.legacy(p23, p24) -- Line: 129
    -- upvalues: u1 (copy)
    if not u1.settings[p24] then
        return nil;
    end;

    local v25 = workspace:GetAttribute("EffectAffects") ~= 2;

    return p24 == "No Attack" and v25 and {
        k = "Others",
        owner = p23.UserId
    } or {
        k = v25 and "All" or "Me",
        owner = p23.UserId
    };
end;

function u1.targets(p26, p27, p28) -- Line: 140
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p27);

    if not p26 then
        local Attribute = workspace:GetAttribute("CommandTarget");
        p26 = {
            k = Attribute == 2 and "Others" or (Attribute == 3 and "Me" or "All")
        };
    end;

    if p26.k == "Me" then
        local v29 = {};

        if p28 then
            PlayerFromCharacter = p27 or PlayerFromCharacter;
        end;

        v29[1] = PlayerFromCharacter;

        return v29;
    end;

    local v30 = {};

    if p26.k == "Ids" then
        for _, v in pairs(p26.ids) do
            local PlayerByUserId = Players:GetPlayerByUserId(v);

            if PlayerByUserId and p28 then
                if PlayerByUserId.Character then
                    table.insert(v30, PlayerByUserId.Character);
                end;
            elseif PlayerByUserId then
                table.insert(v30, PlayerByUserId);
            end;
        end;

        return v30;
    end;

    for _, v in pairs(p28 and workspace.Live:GetChildren() or Players:GetPlayers()) do
        if p26.k == "All" or v ~= p27 and v ~= PlayerFromCharacter then
            table.insert(v30, v);
        end;
    end;

    return v30;
end;

local function _(p31) -- Line: 171
    if p31.a == true or p31.o == true then
        return true;
    end;

    for _, v in pairs(p31.u) do
        if v == true then
            return true;
        end;
    end;

    return false;
end;

function u1.set(p32, p33, p34) -- Line: 183
    -- upvalues: u11 (copy), u2 (copy), HttpService (copy)
    local v35 = u11(p32);
    local v36;

    if p33 and p33.k ~= "All" then
        if v35 then
            v36 = {
                a = v35.a,
                o = v35.o,
                u = table.clone(v35.u)
            };
        else
            v36 = {
                a = workspace:GetAttribute(p32),
                u = {}
            };
        end;

        if p33.k == "Others" then
            v36.o = p34;

            for i in pairs(v36.u) do
                if tonumber(i) ~= p33.owner then
                    v36.u[i] = nil;
                end;
            end;
        elseif p33.k == "Me" then
            v36.u[tostring(p33.owner)] = p34;
        elseif p33.k == "Ids" then
            for _, v in pairs(p33.ids) do
                v36.u[tostring(v)] = p34;
            end;
        end;
    else
        v36 = {
            a = p34,
            u = {}
        };
    end;

    if typeof(p34) == "boolean" then
        local v37;

        if v36.a == true or v36.o == true then
            v37 = true;
        else
            v37 = false;

            for _, v in pairs(v36.u) do
                if v == true then
                    v37 = true;
                    break;
                end;
            end;
        end;

        v36.b = v37;
    else
        v36.b = v36.a;
    end;

    u2[p32] = nil;
    workspace:SetAttribute(p32, v36.b);
    workspace:SetAttribute("PS_" .. p32, HttpService:JSONEncode(v36));
end;

function u1.godmode(p38, p39) -- Line: 218
    local CollectionService = game:GetService("CollectionService");
    local v40 = "godmodeff" .. p38.Name;
    local v41 = #CollectionService:GetTagged(v40) > 0;

    if not p39 or v41 then
        if not p39 and v41 then
            for _, v in pairs(CollectionService:GetTagged(v40)) do
                v:Destroy();
            end;
        end;

        return;
    end;

    local ForceField = Instance.new("ForceField");
    ForceField.Visible = true;
    ForceField.Name = "AbsoluteImmortal";
    CollectionService:AddTag(ForceField, v40);
    ForceField.Parent = p38;
end;

return u1;