-- ModuleScript: InkPotion
-- Path: ReplicatedStorage/RaceGame/KartShared/InkPotion

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Targeting = require(script.Parent:WaitForChild("Targeting"));
local u2 = {
    MAX_FLIGHT_TIME = 4
};
local u3 = {
    [Enum.Material.Sand] = true,
    [Enum.Material.Snow] = true,
    [Enum.Material.Ice] = true,
    [Enum.Material.Glacier] = true,
    [Enum.Material.Grass] = true
};
local u4 = {
    Tree = true,
    Rock = true,
    Prop = true,
    Barrier = true,
    Checkpoint = true,
    ["Race gates"] = true
};
local u5 = {};

local function noteHumanoid(u6) -- Line: 25
    -- upvalues: u5 (copy)
    if not u6:IsA("Humanoid") then
        return;
    end;

    local Parent = u6.Parent;

    if not Parent or Parent == workspace then
        return;
    end;

    u5[Parent] = true;
    local u7 = nil;
    u7 = u6.AncestryChanged:Connect(function() -- Line: 35
        -- upvalues: u6 (copy), Parent (copy), u5 (ref), u7 (ref)
        if u6.Parent ~= Parent or not Parent:IsDescendantOf(workspace) then
            u5[Parent] = nil;
            u7:Disconnect();
        end;
    end);
end;

function u2.positionAt(p8, p9, p10) -- Line: 43
    -- upvalues: KartConfig (copy)
    return p8 + p9 * p10 - Vector3.new(0, 0.5 * KartConfig.InkPotionGravity * p10 * p10, 0);
end;

function u2.solidParams() -- Line: 47
    -- upvalues: Players (copy), CollectionService (copy), Targeting (copy), u5 (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.RespectCanCollide = true;
    local v11 = {};
    local Karts = workspace:FindFirstChild("Karts");

    if Karts then
        table.insert(v11, Karts);
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v11, v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
        table.insert(v11, v);
    end;

    for i in u5 do
        if i.Parent then
            table.insert(v11, i);
        else
            u5[i] = nil;
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v11;

    return RaycastParams_new_ret;
end;

function u2.flightParams() -- Line: 75
    -- upvalues: u2 (copy), CollectionService (copy), u1 (copy)
    local v12 = u2.solidParams();
    local Tagged = CollectionService:GetTagged("SmashTree");
    local Map = u1:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("Tree");
    end;

    if Map then
        table.insert(Tagged, Map);
    end;

    v12:AddToFilter(Tagged);

    return v12;
end;

local u13 = setmetatable({}, {
    __mode = "k"
});

local function isGround(p14) -- Line: 88
    -- upvalues: u13 (copy), u1 (copy), u3 (copy), u4 (copy)
    local v15 = u13[p14];

    if v15 ~= nil then
        return v15;
    end;

    local Map = u1:FindFirstChild("Map");
    local v16;

    if Map and p14:IsDescendantOf(Map) then
        local v17 = p14;
        v16 = false;

        while p14.Parent ~= Map do
            v16 = v16 or p14.Name == "Bridge";
            p14 = p14.Parent;
        end;

        if not v16 then
            if u3[v17.Material] == true then
                v16 = not u4[p14.Name];
            else
                v16 = false;
            end;
        end;

        p14 = v17;
    else
        v16 = true;
    end;

    u13[p14] = v16;

    return v16;
end;

function u2.cast(p18, p19, p20, p21) -- Line: 108
    for i = 1, 10 do
        local v22;

        if p21 then
            v22 = workspace:Spherecast(p18, p21, p19, p20);
        else
            v22 = workspace:Raycast(p18, p19, p20);
        end;

        if not v22 or v22.Instance.Transparency < 0.95 then
            return v22;
        end;

        p20:AddToFilter(v22.Instance);
        local _ = i;
    end;

    return nil;
end;

function u2.castGround(p23, p24, p25) -- Line: 119
    -- upvalues: u2 (copy), isGround (copy)
    for i = 1, 10 do
        local v26 = u2.cast(p23, p24, p25);

        if not v26 or isGround(v26.Instance) then
            return v26;
        end;

        p25:AddToFilter(v26.Instance);
        local _ = i;
    end;

    return nil;
end;

function u2.surfaceCFrame(p27, p28) -- Line: 130
    local v29 = p28:Cross(Vector3.new(1, 0, 0));

    if v29.Magnitude < 0.01 then
        v29 = p28:Cross(Vector3.new(0, 0, 1));
    end;

    return CFrame.lookAt(p27, p27 + v29.Unit, p28);
end;

local function holdsPool(p30) -- Line: 138
    -- upvalues: isGround (copy)
    local v31;

    if p30.Normal.Y >= 0.6 then
        v31 = isGround(p30.Instance);
    else
        v31 = false;
    end;

    return v31;
end;

local function footOf(p32, p33, p34, p35, p36) -- Line: 142
    -- upvalues: u2 (copy), isGround (copy), KartConfig (copy)
    local v37 = p32.Position + p32.Normal * 0.5;
    local v38 = 0;

    while true do
        local v39 = u2.cast(v37, Vector3.new(0, -40, 0), p36);

        if v39 then
            local v40;

            if v39.Normal.Y >= 0.6 then
                v40 = isGround(v39.Instance);
            else
                v40 = false;
            end;

            if v40 then
                return u2.surfaceCFrame(v39.Position, v39.Normal);
            end;
        end;

        local Magnitude = (p34 - Vector3.new(0, KartConfig.InkPotionGravity * p35, 0)).Magnitude;
        p35 = p35 - 3 / math.max(Magnitude, 1);
        v38 = v38 + 3;

        if p35 < 0 or v38 > 60 then
            return nil;
        end;

        v37 = u2.positionAt(p33, p34, p35);
    end;
end;

function u2.findLanding(p41, p42, p43, p44) -- Line: 160
    -- upvalues: u2 (copy), isGround (copy), footOf (copy)
    local v45 = p43 or u2.flightParams();
    local v46 = p44 or 0;
    local v47 = u2.positionAt(p41, p42, v46);

    while v46 < u2.MAX_FLIGHT_TIME do
        local v48 = v46 + 0.03333333333333333;
        local v49 = u2.positionAt(p41, p42, v48);
        local v50 = v49 - v47;
        local v51 = u2.cast(v47, v50, v45, 0.5);

        if v51 then
            local v52 = v46 + (v50.Magnitude <= 0 and 0 or math.clamp(v51.Distance / v50.Magnitude, 0, 1)) * 0.03333333333333333;
            local v53;

            if v51.Normal.Y >= 0.6 then
                v53 = isGround(v51.Instance);
            else
                v53 = false;
            end;

            local v54 = {
                time = v52,
                position = v51.Position,
                normal = v51.Normal
            };
            local v55;

            if v53 then
                v55 = u2.surfaceCFrame(v51.Position, v51.Normal);
            else
                v55 = footOf(v51, p41, p42, v52, v45);
            end;

            v54.poolCFrame = v55;
            v54.blocked = not v53;

            return v54;
        end;

        v47 = v49;
        v46 = v48;
    end;

    return nil;
end;

function u2.throwVelocity(u56, p57, p58) -- Line: 194
    -- upvalues: KartConfig (copy), u2 (copy)
    local InkPotionGravity = KartConfig.InkPotionGravity;
    local Near = KartConfig.InkThrowUp.Near;
    local v59 = KartConfig.InkThrowUp.Far - KartConfig.InkThrowUp.Near;
    local math_clamp_ret = math.clamp(p58 / KartConfig.PotionReach.Far, 0, 1);
    local u60 = Near + v59 * math.sqrt(math_clamp_ret);
    local u61 = 0;
    local v62 = u2.flightParams();

    local function level(p63) -- Line: 199
        -- upvalues: u56 (copy)
        return ((p63 - u56) * Vector3.new(1, 0, 1)).Magnitude;
    end;

    local function forwardFor(p64, p65) -- Line: 203
        -- upvalues: u56 (copy), u61 (ref), InkPotionGravity (copy), u60 (copy)
        local math_max_ret = math.max(u60 * u60 + 2 * InkPotionGravity * (u56.Y + u61 * p64 - p65), 0);

        return p64 * InkPotionGravity / (u60 + math.sqrt(math_max_ret));
    end;

    local math_max_ret = math.max(u60 * u60 + 2 * InkPotionGravity * (u56.Y + u61 * p58 - (u56.Y - 4.75)), 0);
    local v66 = p58 * InkPotionGravity / (u60 + math.sqrt(math_max_ret));
    local v67 = v66 * 1.5;
    local v68 = v66;
    local v69 = nil;
    local v70 = nil;
    local v71 = nil;
    local v72 = nil;
    local v73 = false;
    local v74 = 0;
    local v75 = -1;
    local v76 = false;

    for i = 1, 9 do
        local v77 = p57 * v66 + Vector3.new(0, 1, 0) * (u60 + u61 * v66);
        local v78 = u2.findLanding(u56, v77, v62);

        if not v69 then
            v72 = v78;
            v69 = v77;
        end;

        local v79;

        if v78 then
            v79 = ((v78.position - u56) * Vector3.new(1, 0, 1)).Magnitude;
        else
            v79 = v78;
        end;

        local v80 = nil;

        if v78 and (not v78.blocked and v79 <= p58 + 0.5) then
            if v75 < v79 then
                v75 = v79;
                v71 = v78;
            else
                v77 = v70;
            end;

            if p58 - 0.5 <= v79 or v73 then
                v70 = v77;
                break;
            end;

            local v81 = -v78.normal:Dot(p57) / v78.normal.Y;
            local math_min_ret = math.min(v81, 1);

            if u61 + 0.05 < math_min_ret then
                u61 = math_min_ret;
                v66 = v68 * 1.5;
                v70 = v77;
                v80 = v68;
                v74 = 0;
            else
                local math_max_ret2 = math.max(u60 * u60 + 2 * InkPotionGravity * (u56.Y + u61 * p58 - v78.position.Y), 0);
                v80 = p58 * InkPotionGravity / (u60 + math.sqrt(math_max_ret2));
                v70 = v77;
                v74 = v66;
                v66 = v67;
            end;
        elseif v78 and not v78.blocked then
            local math_max_ret2 = math.max(u60 * u60 + 2 * InkPotionGravity * (u56.Y + u61 * p58 - v78.position.Y), 0);
            v80 = p58 * InkPotionGravity / (u60 + math.sqrt(math_max_ret2));
        elseif v78 and (v78.poolCFrame and not v76) then
            local Position = v78.poolCFrame.Position;
            local math_clamp_ret2 = math.clamp(((Position - u56) * Vector3.new(1, 0, 1)).Magnitude - 2, 0, p58);
            local math_max_ret2 = math.max(u60 * u60 + 2 * InkPotionGravity * (u56.Y + u61 * math_clamp_ret2 - Position.Y), 0);
            v80 = math_clamp_ret2 * InkPotionGravity / (u60 + math.sqrt(math_max_ret2));
        end;

        if v80 == nil then
            v73 = false;
        else
            v73 = v78.blocked;

            if v73 then
                if v74 < v80 then
                    v73 = v80 < v66;
                else
                    v73 = false;
                end;
            end;
        end;

        v76 = v76 or v73;

        if v66 - v74 < 0.5 then
            break;
        end;

        local v82;

        if v80 and (v74 < v80 and v80 < v66) then
            v67 = v66;
            v66 = v80;
            v82 = i;
        else
            v67 = v66;
            v66 = (v74 + v66) / 2;
            v82 = i;
        end;
    end;

    if v70 then
        return v70, v71;
    end;

    return v69, v72;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.CollisionGroup = "Karts";
RaycastParams_new_ret.RespectCanCollide = true;
RaycastParams_new_ret.IgnoreWater = true;

local function probeFloor(p83, p84) -- Line: 265
    -- upvalues: Targeting (copy), KartConfig (copy), RaycastParams_new_ret (copy)
    local v85 = Targeting.rootOf(p83);

    if not v85 or p83:GetAttribute("GapFall") then
        return nil;
    end;

    local CFrame2 = v85.CFrame;
    local workspace_Gravity = workspace.Gravity;
    local v86 = (not p84 or workspace_Gravity <= 0) and 0 or KartConfig.HopVelocity ^ 2 / (2 * workspace_Gravity);
    local math_max_ret = math.max(KartConfig.RampGroundRay, KartConfig.GroundRayLength + v86);
    local v87 = workspace:Raycast(CFrame2.Position, -CFrame2.UpVector * math_max_ret, RaycastParams_new_ret);

    if not (v87 and (v87.Normal.Y >= 0.6 and v87.Instance.Name ~= "Void")) then
        return nil;
    end;

    if v87.Distance <= KartConfig.GroundRayLength or v87.Distance <= KartConfig.RampGroundRay and v87.Instance:GetAttribute("BoostRamp") then
        return v87;
    end;

    if p84 and workspace_Gravity > 0 then
        local v88 = v85.AssemblyLinearVelocity:Dot(v87.Normal);

        if v87.Distance + v88 * v88 / (2 * workspace_Gravity) <= KartConfig.GroundRayLength + v86 then
            return v87;
        end;
    end;

    return nil;
end;

function u2.groundHit(p89) -- Line: 294
    -- upvalues: probeFloor (copy)
    return probeFloor(p89, false);
end;

function u2.groundUnder(p90) -- Line: 298
    -- upvalues: probeFloor (copy)
    return probeFloor(p90, true);
end;

local u91 = {};

local function notePuddle(p92) -- Line: 306
    -- upvalues: u91 (copy), KartConfig (copy)
    if p92:IsA("BasePart") and p92:IsDescendantOf(workspace) then
        local v93 = p92:GetAttribute("LandTime") or workspace:GetServerTimeNow();
        u91[p92] = {
            from = v93,
            till = v93 + (p92:GetAttribute("Duration") or KartConfig.InkPoolDuration)
        };
    end;
end;

CollectionService:GetInstanceAddedSignal("InkPool"):Connect(notePuddle);
CollectionService:GetInstanceRemovedSignal("InkPool"):Connect(function(p94) -- Line: 313
    -- upvalues: u91 (copy)
    u91[p94] = nil;
end);

for _, v in CollectionService:GetTagged("InkPool") do
    notePuddle(v);
end;

function u2.inPuddle(p95, p96) -- Line: 320
    -- upvalues: u91 (copy), KartConfig (copy)
    local v97 = u91[p95];
    local ServerTimeNow = workspace:GetServerTimeNow();

    if not (v97 and (ServerTimeNow >= v97.from and v97.till >= ServerTimeNow)) then
        return false;
    end;

    local v98 = p95.CFrame:PointToObjectSpace(p96);
    local v99;

    if v98.Y > -3 and v98.Y < 6 then
        v99 = v98.X * v98.X + v98.Z * v98.Z <= KartConfig.InkPoolHitRadius * KartConfig.InkPoolHitRadius;
    else
        v99 = false;
    end;

    return v99;
end;

function u2.inInk(p100) -- Line: 331
    -- upvalues: u91 (copy), Targeting (copy), u2 (copy)
    if not next(u91) or (Targeting.hasShields(p100) or (Targeting.isProtected(p100) or Targeting.hasFinished(p100))) then
        return false;
    end;

    local Position = Targeting.rootOf(p100).Position;

    for i in u91 do
        if u2.inPuddle(i, Position) then
            return true;
        end;
    end;

    return false;
end;

return u2;