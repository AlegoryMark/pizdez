-- ModuleScript: Client
-- Path: ReplicatedStorage/TreeDonation/Client

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Lighting = require(script_Parent:WaitForChild("Lighting"));
local Panel = require(script_Parent:WaitForChild("Panel"));
local Goals = Config.Goals;
local u1 = Config.TierGap or 1.9;
local v2 = {};
local u3 = nil;
local u4 = nil;
local u5 = 0;
local u6 = 0;
local u7 = false;

local function reached() -- Line: 17
    -- upvalues: Config (copy), script_Parent (copy), Goals (copy)
    Config.readGoals();
    local v8 = script_Parent:GetAttribute("Total") or 0;
    local v9 = 0;

    for i, v in ipairs(Goals) do
        if v <= v8 then
            v9 = i;
        end;
    end;

    return math.min(v9, 4);
end;

local function detach(p10) -- Line: 27
    -- upvalues: u4 (ref), u6 (ref), u7 (ref), u3 (ref)
    if u4 ~= p10 then
        return;
    end;

    u6 = u6 + 1;
    u7 = false;

    if u3 then
        u3.Stop();
    end;

    u3 = nil;
    u4 = nil;
end;

local function attach(p11) -- Line: 35
    -- upvalues: u4 (ref), u6 (ref), u7 (ref), u3 (ref), Lighting (copy), u5 (ref), reached (copy)
    if not p11:IsDescendantOf(workspace) or u4 == p11 then
        return;
    end;

    if u4 and u4 == u4 then
        u6 = u6 + 1;
        u7 = false;

        if u3 then
            u3.Stop();
        end;

        u3 = nil;
        u4 = nil;
    end;

    u4 = p11;
    local v12 = p11:GetAttribute("Pieces") or 0;
    local v13 = os.clock() + 20;

    while u4 == p11 and (#p11:GetDescendants() < v12 and os.clock() < v13) do
        task.wait(0.2);
    end;

    if u4 ~= p11 then
        return;
    end;

    local success, result = pcall(Lighting.build, p11);

    if not success then
        warn("[Tree] the lights couldn\'t be set up: " .. tostring(result));

        return;
    end;

    if u4 ~= p11 then
        result.Stop();

        return;
    end;

    u3 = result;
    u5 = reached();
    u3.SetTier(u5, true);
end;

local function follow() -- Line: 57
    -- upvalues: u3 (ref), reached (copy), u5 (ref), u6 (ref), u7 (ref), u1 (copy)
    if not u3 then
        return;
    end;

    local v14 = reached();

    if v14 < u5 then
        u6 = u6 + 1;
        u7 = false;
        u5 = v14;
        u3.SetTier(v14, v14 ~= 0);

        return;
    end;

    if u7 or v14 == u5 then
        return;
    end;

    u7 = true;
    local u15 = u6;
    task.spawn(function() -- Line: 70
        -- upvalues: u6 (ref), u15 (copy), u3 (ref), reached (ref), u5 (ref), u1 (ref), u7 (ref)
        while u6 == u15 and (u3 and u5 < reached()) do
            u5 = u5 + 1;
            u3.SetTier(u5);
            task.wait(u1);
        end;

        if u6 == u15 then
            u7 = false;
        end;
    end);
end;

function v2.start() -- Line: 80
    -- upvalues: Panel (copy), script_Parent (copy), follow (copy), CollectionService (copy), Config (copy), attach (copy), detach (copy)
    task.spawn(Panel.start);

    if script_Parent:GetAttribute("Ready") ~= true then
        script_Parent:GetAttributeChangedSignal("Ready"):Wait();
    end;

    script_Parent:GetAttributeChangedSignal("Total"):Connect(follow);
    script_Parent:GetAttributeChangedSignal("Goals"):Connect(follow);
    CollectionService:GetInstanceAddedSignal(Config.TreeTag):Connect(attach);
    CollectionService:GetInstanceRemovedSignal(Config.TreeTag):Connect(detach);

    for _, v in CollectionService:GetTagged(Config.TreeTag) do
        task.spawn(attach, v);
    end;
end;

return v2;