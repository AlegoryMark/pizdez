-- ModuleScript: Catch
-- Path: ReplicatedStorage/Fishing/Catch

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Effects = require(script_Parent:WaitForChild("Effects"));
local Confetti = require(script_Parent:WaitForChild("Confetti"));
local v1 = {};
local u2 = {};
local u3 = nil;

local function isWater(p4) -- Line: 17
    -- upvalues: Config (copy)
    return p4.Instance:IsA("Terrain") and p4.Material == Enum.Material.Water and true or p4.Instance:HasTag(Config.WaterTag);
end;

local function spotNear(p5, p6) -- Line: 21
    -- upvalues: Players (copy), Config (copy)
    if p5 then
        p5 = p5.Character;
    end;

    if p5 then
        p5 = p5:FindFirstChild("HumanoidRootPart");
    end;

    if not p5 then
        return nil;
    end;

    local v7 = (p6 - p5.Position) * Vector3.new(1, 0, 1);
    local v8 = v7.Magnitude > 0.1 and v7.Unit or (p5.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
    local v9 = v8:Cross(Vector3.new(0, 1, 0));
    local v10 = { workspace:FindFirstChild("Thrown"), workspace:FindFirstChild("Live") };

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v10, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v10;
    RaycastParams_new_ret.IgnoreWater = false;
    local v11 = p5.Position.Y - 3;
    local v12 = workspace:Raycast(p5.Position, Vector3.new(-0, -6, -0), RaycastParams_new_ret);
    local v13;

    if v12 == nil then
        v13 = false;
    else
        v13 = v12.Instance:IsA("Terrain") and v12.Material == Enum.Material.Water and true or v12.Instance:HasTag(Config.WaterTag);
    end;

    local v14 = {
        v8 * 4.5,
        v9 * 4.5,
        -v9 * 4.5,
        (v8 + v9) * 3,
        (v8 - v9) * 3,
        -v8 * 4
    };

    for i = 1, 2 do
        local v15 = i;

        for _, v in ipairs(v14) do
            local v16 = workspace:Raycast(p5.Position + v + Vector3.new(0, 3, 0), Vector3.new(-0, -14, -0), RaycastParams_new_ret);

            if v16 and not (v15 ~= 2 and not v13 and (v16.Instance:IsA("Terrain") and v16.Material == Enum.Material.Water or v16.Instance:HasTag(Config.WaterTag))) and math.abs(v16.Position.Y - v11) < (v15 == 2 and 6 or 3) then
                return v16.Position;
            end;
        end;
    end;

    return nil;
end;

local function build(p17, p18, p19) -- Line: 51
    -- upvalues: Effects (copy)
    local v20 = Effects.find(p19 or (p17.Model or "Present"));

    if not (v20 and v20:IsA("Model")) then
        return nil;
    end;

    local v21 = v20:Clone();

    if p18 and p18 ~= 1 then
        v21:ScaleTo(v21:GetScale() * p18);
    end;

    local BoundingBox, v22 = v21:GetBoundingBox();
    local v23 = CFrame.new(BoundingBox.Position - BoundingBox.UpVector * v22.Y / 2) * BoundingBox.Rotation;

    for _, descendant in ipairs(v21:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") or (descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint")) then
            descendant:Destroy();
        end;
    end;

    local v24 = {
        model = v21,
        height = v22.Y,
        parts = {},
        offsets = {},
        alpha = {},
        lid = {},
        cfs = {}
    };
    local v25 = p17.Lid or "Top";
    local v26 = nil;

    for _, descendant in ipairs(v21:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if not v26 then
                if descendant.Name == v25 then
                    v26 = descendant;
                end;
            end;

            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            table.insert(v24.parts, descendant);
            table.insert(v24.offsets, v23:ToObjectSpace(descendant.CFrame));
            table.insert(v24.alpha, descendant.Transparency);
        end;
    end;

    local v27 = (1 / 0);

    for i, v in ipairs(v24.parts) do
        local lid = v24.lid;
        local v28;

        if v26 == nil then
            v28 = false;
        else
            v28 = v == v26 and true or v:IsDescendantOf(v26);
        end;

        lid[i] = v28;

        if v24.lid[i] and v24.alpha[i] < 1 then
            v27 = math.min(v27, v24.offsets[i].Y - v.Size.Y / 2);
        end;
    end;

    if v26 then
        v24.lidPivot = v23:PointToObjectSpace(v26.Position);

        if v27 >= (1 / 0) then
            v27 = v24.lidPivot.Y;
        end;

        v24.lidLow = v27;
    end;

    return v24;
end;

local function draw(p29, p30, p31) -- Line: 88
    for i, _ in ipairs(p29.parts) do
        local v32;

        if p31 and p29.lid[i] then
            v32 = p30 * p31 * p29.offsets[i];
        else
            v32 = p30 * p29.offsets[i];
        end;

        p29.cfs[i] = v32;
    end;

    workspace:BulkMoveTo(p29.parts, p29.cfs, Enum.BulkMoveMode.FireCFrameChanged);
    p29.base = p30;
end;

local function around(p33, p34, p35) -- Line: 96
    return CFrame.new(p34) * p35 * CFrame.new(0, -p33.height / 2, 0);
end;

local function finish(p36) -- Line: 100
    -- upvalues: u2 (copy)
    u2[p36] = nil;
    p36.model:Destroy();
end;

local function openSound(p37, p38, p39) -- Line: 105
    -- upvalues: Config (copy), Effects (copy)
    local v40 = Config.Sounds or {};

    if v40.GiftOpen then
        Effects.sound(v40.GiftOpen, p37.finishC, v40.GiftOpenVolume, nil, nil, NumberRange.new(p38, p39));
    end;
end;

local function burstSound(p41, p42) -- Line: 112
    -- upvalues: openSound (copy), Config (copy)
    if p41.burst then
        return;
    end;

    p41.burst = true;
    openSound(p41, p42, Config.Sounds.GiftOpenEnd);
end;

local function popOpen(p43) -- Line: 118
    -- upvalues: Confetti (copy), Config (copy), openSound (copy)
    p43.phase = "open";
    p43.t = 0;
    local height = p43.height;

    if p43.lidPivot then
        local math_sqrt_ret = math.sqrt(90 * height * 0.9);
        local v44 = (math_sqrt_ret + math.sqrt(math_sqrt_ret * math_sqrt_ret + 90 * p43.lidLow)) / 45;
        p43.pop = {
            side = p43.popSide,
            up = math_sqrt_ret,
            time = v44,
            speed = height * 1.25 / v44,
            axis = (Vector3.new(0, 1, 0)):Cross(p43.popSide)
        };
    end;

    local v45 = p43.base * Vector3.new(0, height * 0.9, 0);
    Confetti.play(v45, p43.base.Position.Y, p43.confettiSeed);
    local GiftOpenBurst = Config.Sounds.GiftOpenBurst;

    if not p43.burst then
        p43.burst = true;
        openSound(p43, GiftOpenBurst, Config.Sounds.GiftOpenEnd);
    end;

    if p43.onPop then
        task.spawn(p43.onPop);
    end;
end;

local function solid(p46) -- Line: 132
    for _, descendant in ipairs(p46:GetDescendants()) do
        if descendant:IsA("MeshPart") and (descendant.Name == "Bottom" and descendant.Transparency < 1) then
            return descendant;
        end;
    end;

    return nil;
end;

local function veil(p47, p48) -- Line: 139
    -- upvalues: script_Parent (copy)
    local ChristmasShop = script_Parent.Parent:FindFirstChild("ChristmasShop");
    local v49 = p47.player and p47.player.Character;

    if ChristmasShop then
        if v49 then
            v49 = v49:FindFirstChild(require(ChristmasShop.Config).Present);
        end;
    else
        v49 = ChristmasShop;
    end;

    for _, v in ipairs(v49 and v49:GetDescendants() or {}) do
        if v:IsA("BasePart") then
            v.LocalTransparencyModifier = p48 and 1 or 0;
        end;
    end;
end;

local function handed(p50) -- Line: 148
    -- upvalues: script_Parent (copy), solid (copy), veil (copy), u2 (copy)
    local ChristmasShop = script_Parent.Parent:FindFirstChild("ChristmasShop");
    local v51 = p50.player and p50.player.Character;
    local v52;

    if ChristmasShop then
        if v51 then
            v52 = v51:FindFirstChild(require(ChristmasShop.Config).Present);
        else
            v52 = v51;
        end;
    else
        v52 = ChristmasShop;
    end;

    local v53;

    if v52 then
        v53 = v52:FindFirstChild("MasterBox");
    else
        v53 = v52;
    end;

    local v54;

    if v53 then
        v54 = v53:FindFirstChild("Hold");
    else
        v54 = v53;
    end;

    local v55;

    if v51 then
        v55 = v51:FindFirstChild("HumanoidRootPart");
    else
        v55 = v51;
    end;

    local v56 = solid(p50.model);

    if v52 then
        v52 = solid(v52);
    end;

    if not (v54 and (v55 and (v56 and v52))) then
        return false;
    end;

    local Client = require(ChristmasShop.Client);
    Client.caught(v51);
    Client.glide(v54, v55, v56.CFrame * v52.CFrame:ToObjectSpace(v53.CFrame), nil, require(ChristmasShop.Config).Catch.Blend);
    veil(p50, false);

    if p50.onPop then
        task.spawn(p50.onPop);
    end;

    u2[p50] = nil;
    p50.model:Destroy();

    return true;
end;

local function hands(p57) -- Line: 166
    local v58 = p57.player and p57.player.Character;

    if v58 then
        v58 = v58:FindFirstChild("HumanoidRootPart");
    end;

    if v58 and p57.solidAt then
        local v59 = v58.CFrame * p57.cfg.CarryAt * p57.solidAt:Inverse();
        local v60 = v59 * Vector3.new(0, p57.height / 2, 0);
        local Rotation = v59.Rotation;
        p57.finishC = v60;
        p57.yaw = Rotation;
    end;
end;

local function step(p61, p62) -- Line: 175
    -- upvalues: veil (copy), hands (copy), draw (copy), openSound (copy), Config (copy), handed (copy), popOpen (copy), u2 (copy)
    local cfg = p61.cfg;
    local height = p61.height;
    p61.t = p61.t + p62;

    if p61.phase == "leap" then
        local math_min_ret = math.min(p61.t / p61.leap, 1);

        if p61.carry then
            veil(p61, true);
            hands(p61);
        end;

        local v63 = p61.startC:Lerp(p61.finishC, math_min_ret) + Vector3.new(0, 1, 0) * p61.arc * 4 * math_min_ret * (1 - math_min_ret);
        local v64 = CFrame.fromAxisAngle(p61.flip, 6.283185307179586 * math_min_ret) * p61.yaw;
        draw(p61, CFrame.new(v63) * v64 * CFrame.new(0, -p61.height / 2, 0));

        if math_min_ret >= 1 then
            p61.phase = p61.carry and "wait" or "bounce";
            p61.t = 0;

            if not p61.carry then
                openSound(p61, 0, Config.Sounds.GiftOpenSplit);
            end;
        end;
    elseif p61.phase == "wait" then
        if handed(p61) then
            return;
        end;

        hands(p61);
        local yaw = p61.yaw;
        draw(p61, CFrame.new(p61.finishC) * yaw * CFrame.new(0, -p61.height / 2, 0));

        if p61.t >= (cfg.CarryWait or 1.5) then
            veil(p61, false);
            popOpen(p61);
        end;
    elseif p61.phase == "bounce" then
        local v65 = 0;
        local v66 = 0;
        local v67 = 0;

        for _, v in ipairs({ { 0.35, 0.28, 0.22 }, { 0.12, 0.18, 0.08 } }) do
            local v68 = (p61.t - v65) / v[2];

            if v68 >= 0 and v68 < 1 then
                v66 = v[1] * height * 4 * v68 * (1 - v68);
                v67 = v[3] * math.sin(3.141592653589793 * v68);
            end;

            v65 = v65 + v[2];
        end;

        local v69 = p61.finishC + Vector3.new(0, 1, 0) * v66;
        local v70 = CFrame.fromAxisAngle(p61.tilt, v67) * p61.yaw;
        draw(p61, CFrame.new(v69) * v70 * CFrame.new(0, -p61.height / 2, 0));

        if v65 <= p61.t then
            p61.phase = "wiggle";
            p61.t = 0;
        end;
    elseif p61.phase == "wiggle" then
        local wiggle = p61.wiggle;

        if p61.t >= wiggle - (Config.Sounds.GiftOpenBurst - Config.Sounds.GiftOpenSplit) then
            local GiftOpenSplit = Config.Sounds.GiftOpenSplit;

            if not p61.burst then
                p61.burst = true;
                openSound(p61, GiftOpenSplit, Config.Sounds.GiftOpenEnd);
            end;
        end;

        local v71 = p61.t / math.max(wiggle, 0.001);
        local math_min_ret = math.min(v71, 1);
        local v72 = CFrame.fromAxisAngle(p61.tilt, math.sin(p61.t * 38) * 0.12 * math_min_ret) * CFrame.Angles(0, math.sin(p61.t * 29) * 0.06 * math_min_ret, 0);
        local CFrame_new = CFrame.new;
        local math_sin_ret = math.sin(p61.t * 31);
        local v73 = CFrame_new(0, math.max(0, math_sin_ret) * 0.05 * height * math_min_ret, 0);
        local finishC = p61.finishC;
        local math_sin_ret2 = math.sin(p61.t * 38);
        local v74 = finishC + Vector3.new(0, 1, 0) * math.abs(math_sin_ret2) * 0.03 * height * math_min_ret;
        local v75 = v72 * p61.yaw;
        draw(p61, CFrame.new(v74) * v75 * CFrame.new(0, -p61.height / 2, 0), v73);

        if wiggle <= p61.t then
            popOpen(p61);
        end;
    elseif p61.phase == "open" or p61.phase == "fade" then
        local pop = p61.pop;
        local lidPivot = p61.lidPivot;
        local v76;

        if p61.phase == "open" then
            v76 = p61.t;
        else
            v76 = p61.t + p61.hold;
        end;

        local math_clamp_ret = math.clamp(v76 / 0.2, 0, 1);
        local yaw = p61.yaw;
        local v77 = CFrame.new(p61.finishC + Vector3.new(0, 0.1, 0) * height * 4 * math_clamp_ret * (1 - math_clamp_ret)) * yaw * CFrame.new(0, -p61.height / 2, 0);
        local v78;

        if lidPivot then
            local math_min_ret = math.min(v76, pop.time);
            local v79 = pop.side * pop.speed * math_min_ret + Vector3.new(0, 1, 0) * (pop.up * math_min_ret - math_min_ret * 45 * math_min_ret / 2);
            local v80 = (v76 - pop.time) / 0.16;

            if v80 > 0 and v80 < 1 then
                v79 = v79 + Vector3.new(0, 0.08, 0) * height * 4 * v80 * (1 - v80);
            end;

            local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(pop.axis, 6.283185307179586 * math.min(v76 / pop.time, 1));
            local v81 = CFrame.new(lidPivot + v79) * CFrame_fromAxisAngle_ret * CFrame.new(-lidPivot);
            v78 = CFrame.new(0, -0.1 * height * 4 * math_clamp_ret * (1 - math_clamp_ret), 0) * v81;
        else
            v78 = nil;
        end;

        draw(p61, v77, v78);

        if p61.phase == "open" and p61.t >= p61.hold then
            p61.phase = "fade";
            p61.t = 0;

            return;
        end;

        if p61.phase == "fade" then
            local v82 = p61.t / math.max(cfg.Fade or 0.6, 0.001);
            local math_min_ret = math.min(v82, 1);
            local v83 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);

            for i, v in ipairs(p61.parts) do
                v.Transparency = p61.alpha[i] + (1 - p61.alpha[i]) * v83;
            end;

            if math_min_ret >= 1 then
                u2[p61] = nil;
                p61.model:Destroy();
            end;
        end;
    end;
end;

local function stepAll(p84) -- Line: 250
    -- upvalues: u2 (copy), step (copy), u3 (ref)
    for i in pairs(u2) do
        local success, result = pcall(step, i, p84);

        if not success then
            warn("[Fishing] the catch broke: " .. tostring(result));
            u2[i] = nil;
            i.model:Destroy();
        end;
    end;

    if next(u2) == nil and u3 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function v1.start(p85, p86, p87, p88, p89) -- Line: 264
    -- upvalues: Config (copy), build (copy), solid (copy), spotNear (copy), draw (copy), Effects (copy), u2 (copy), u3 (ref), RunService (copy), stepAll (copy)
    local Catch = Config.Catch;

    if not Catch then
        return nil;
    end;

    local v90 = p89 or {};
    local v91;

    if v90.Carry then
        v91 = build(Catch, Catch.CarryScale);
    else
        v91 = build(Catch, Catch.Scale, Catch.Models and Catch.Models[v90.Rarity]);
    end;

    if not v91 then
        return nil;
    end;

    local Carry = v90.Carry;
    v91.player = p85;
    v91.carry = Carry;
    local v92 = v90.Times or table.pack(Config.catchTimes(p88:NextInteger(1, 1073741824)));
    local table_unpack_ret, v93, v94 = table.unpack(v92);
    v91.leap = table_unpack_ret;
    v91.wiggle = v93;
    v91.hold = v94;

    for i, v in ipairs(v91.parts) do
        if v == solid(v91.model) then
            v91.solidAt = v91.offsets[i];
        end;
    end;

    local height = v91.height;
    local v95 = spotNear(p85, p86);
    local OnPop = v90.OnPop;
    v91.cfg = Catch;
    v91.onPop = OnPop;
    v91.phase = "leap";
    v91.t = 0;
    v91.confettiSeed = p88:NextInteger(1, 1073741824);
    v91.startC = p86 - Vector3.new(0, 1.5, 0);
    local v96;

    if v95 then
        v96 = v95 + Vector3.new(0, 1, 0) * (height / 2);
    else
        v96 = p86 + Vector3.new(0, 1, 0) * (height * 0.25);
    end;

    v91.finishC = v96;
    local v97 = (v91.finishC - v91.startC) * Vector3.new(1, 0, 1);

    if v97.Magnitude < 0.1 then
        local v98 = p88:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v98);
        local math_sin_ret = math.sin(v98);
        v97 = Vector3.new(math_cos_ret, 0, math_sin_ret);
    end;

    v91.flip = (Vector3.new(0, 1, 0)):Cross(v97.Unit);
    v91.arc = ((Catch.LeapHeight or 6) + 1.5) * (v91.leap / Catch.LeapBase) ^ 2;
    v91.yaw = CFrame.Angles(0, p88:NextNumber(0, 6.283185307179586), 0);
    local v99 = p88:NextNumber(0, 6.283185307179586);
    local math_cos_ret = math.cos(v99);
    local math_sin_ret = math.sin(v99);
    v91.tilt = Vector3.new(math_cos_ret, 0, math_sin_ret);
    local v100 = p88:NextNumber(0, 6.283185307179586);
    local math_cos_ret2 = math.cos(v100);
    local math_sin_ret2 = math.sin(v100);
    v91.popSide = Vector3.new(math_cos_ret2, 0, math_sin_ret2);
    local yaw = v91.yaw;
    draw(v91, CFrame.new(v91.startC) * yaw * CFrame.new(0, -v91.height / 2, 0));
    v91.model.Parent = Effects.folder();
    u2[v91] = true;
    local v101 = Config.Sounds or {};

    if v101.GiftFly then
        Effects.sound(v101.GiftFly, p86, v101.GiftFlyVolume, nil, Catch.LeapBase / v91.leap);
    end;

    if not u3 then
        u3 = RunService.RenderStepped:Connect(stepAll);
    end;

    return v91;
end;

return v1;