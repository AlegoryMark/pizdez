-- ModuleScript: MovieeRockMethods
-- Path: ReplicatedStorage/RaceGame/KartShared/MovieeRockDebri/MovieeRockMethods

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
game:GetService("TweenService");
local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;
RaycastParams_new_ret.IgnoreWater = true;
local u1 = { "Karts", "Effects", "ClientEffects", "IcePools", "IceCubes", "IceEffects", "InkPools" };

if workspace:FindFirstChild("Effects") then
    local _ = workspace.Effects;
else
    local Folder = Instance.new("Folder");
    Folder.Name = "Effects";
    Folder.Parent = workspace;
end;

local u5 = {
    RayParams = RaycastParams_new_ret,

    RefreshRayParams = function(p2) -- Line: 29
        -- upvalues: u1 (copy), Players (copy), CollectionService (copy), RaycastParams_new_ret (copy)
        local v3 = {};

        for _, v in u1 do
            local v4 = workspace:FindFirstChild(v);

            if v4 then
                table.insert(v3, v4);
            end;
        end;

        for _, v in Players:GetPlayers() do
            if v.Character then
                table.insert(v3, v.Character);
            end;
        end;

        for _, v in CollectionService:GetTagged("KartDummy") do
            table.insert(v3, v);
        end;

        if type(p2) == "table" then
            for _, v in p2 do
                if typeof(v) == "Instance" then
                    table.insert(v3, v);
                end;
            end;
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v3;
    end
};
u5.RefreshRayParams();

local function smokeFolder() -- Line: 50
    -- upvalues: RaceGame (copy)
    local Assets = RaceGame:FindFirstChild("Assets");

    if Assets then
        Assets = Assets:FindFirstChild("Vfx");
    end;

    if Assets then
        Assets = Assets:FindFirstChild("VFX");
    end;

    if Assets then
        local RockDebri = Assets:FindFirstChild("RockDebri");

        if not RockDebri then
            Assets = RockDebri;
        end;
    end;

    return Assets;
end;

function u5.scaleNumberSequence(p6, p7) -- Line: 57
    local Keypoints = p6.Keypoints;

    for i = 1, #Keypoints do
        Keypoints[i] = NumberSequenceKeypoint.new(Keypoints[i].Time, Keypoints[i].Value * p7, Keypoints[i].Envelope * p7);
        local _ = i;
    end;

    return NumberSequence.new(Keypoints);
end;

function u5.scaleNumberRange(p8, p9) -- Line: 65
    return NumberRange.new(p8.Min * p9, p8.Max * p9);
end;

function u5.AllowedMateirals(p10) -- Line: 69
    return table.find({
        Enum.Material.Concrete,
        Enum.Material.Air,
        Enum.Material.Wood,
        Enum.Material.Neon,
        Enum.Material.WoodPlanks,
        Enum.Material.Glass,
        Enum.Material.Basalt,
        Enum.Material.Brick,
        Enum.Material.Sand,
        Enum.Material.Salt,
        Enum.Material.Sandstone,
        Enum.Material.Slate
    }, p10);
end;

function u5.CreateSmoke(p11, p12, p13) -- Line: 87
    -- upvalues: RaceGame (copy), u5 (copy), Debris (copy)
    local v14 = p13.SmokeLifetime or p13.LifeTime;
    local Assets = RaceGame:FindFirstChild("Assets");

    if Assets then
        Assets = Assets:FindFirstChild("Vfx");
    end;

    if Assets then
        Assets = Assets:FindFirstChild("VFX");
    end;

    if Assets then
        local RockDebri = Assets:FindFirstChild("RockDebri");

        if not RockDebri then
            Assets = RockDebri;
        end;
    end;

    if not Assets then
        return;
    end;

    local v15 = Assets.RockDebri.SmokeArea:Clone();
    v15.CFrame = p11;
    v15.Parent = workspace.Effects;

    for _, descendant in v15:GetDescendants() do
        if descendant and descendant:IsA("ParticleEmitter") then
            descendant.Lifetime = NumberRange.new(v14 / 2, v14 * 1.76);
            local v16 = u5.scaleNumberSequence(descendant.Size, p12);
            local v17 = u5.scaleNumberRange(descendant.Speed, p12);
            descendant.Size = v16;
            descendant.Speed = v17;
            descendant.Acceleration = Vector3.new(0, -p12 / 5, 0);
            descendant:Emit(5);
        end;
    end;

    Debris:AddItem(v15, v14 + 1);
end;

function u5.PlaceSmoke(p18) -- Line: 125
    -- upvalues: RaceGame (copy), u5 (copy), Debris (copy)
    local Part = p18.Part;
    local Assets = RaceGame:FindFirstChild("Assets");

    if Assets then
        Assets = Assets:FindFirstChild("Vfx");
    end;

    if Assets then
        Assets = Assets:FindFirstChild("VFX");
    end;

    if Assets then
        local RockDebri = Assets:FindFirstChild("RockDebri");

        if not RockDebri then
            Assets = RockDebri;
        end;
    end;

    if not Assets then
        return;
    end;

    local v19 = Assets.RockDebri.Smoke.SmokeAttach.ParticleEmitter:Clone();
    v19.Parent = Part;
    local v20 = math.max(Part.Size.X, Part.Size.Y, Part.Size.Z) / 2;
    local v21 = p18.LifeTime / 1.5;
    v19.Lifetime = NumberRange.new(0.5, v21);
    local v22 = u5.scaleNumberSequence(v19.Size, v20);
    local v23 = u5.scaleNumberRange(v19.Speed, v20);
    v19.ZOffset = -1;
    v19.Size = v22;
    v19.Speed = v23;
    v19.Acceleration = Vector3.new(0, v20 / 10, 0);
    v19:Emit(5);
    Debris:AddItem(v19, v21);
end;

function u5.CreatePart(p24, p25) -- Line: 152
    local u26 = {};
    local Size = p25.Size;
    local Part = Instance.new("Part");
    Part.Name = "Main";
    Part.Size = p25.Size;
    Part.CFrame = p24;
    Part.Parent = workspace.Effects;
    table.insert(u26, Part);

    if p25.Top then
        local Part2 = Instance.new("Part");
        Part2.Name = "Top";
        Part2.Size = Vector3.new(Size.X * 1.05, Size.Y * 0.25, Size.Z * 1.05);
        Part2.CFrame = Part.CFrame * CFrame.new(0, Part.Size.Y / 2, 0);
        Part2.Parent = workspace.Effects;
        table.insert(u26, Part2);
    end;

    return {
        ReturnedRock = u26,

        ReturnedToCache = function() -- Line: 175, Name: ReturnedToCache
            -- upvalues: u26 (copy)
            for _, v in u26 do
                v:Destroy();
            end;
        end
    };
end;

function u5.FetchGround(p27: vector, p28: number?) -- Line: 185
    -- upvalues: RaycastParams_new_ret (copy)
    local v29 = workspace:Raycast(p27, Vector3.new(0, 1, 0) * -(p28 or 8), RaycastParams_new_ret);

    if v29 then
        return {
            Position = v29.Position,
            Normal = v29.Normal,
            Color = v29.Instance.Color,
            Material = v29.Instance.Material,
            Raw = v29
        };
    end;
end;

function u5.GetRandomOrientation() -- Line: 198
    local v30 = 360 * math.random();
    local v31 = 360 * math.random();
    local v32 = 360 * math.random();

    return Vector3.new(v30, v31, v32);
end;

u5.Ran = Random.new();

function u5.NextInt(p33, p34) -- Line: 203
    return Random.new():NextInteger(p33, p34);
end;

function u5.GetRandomAngle(p35, p36) -- Line: 207
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(p35, p36);
    local math_rad_ret = math.rad(math_random_ret);
    local math_random_ret2 = math.random(p35, p36);
    local math_rad_ret2 = math.rad(math_random_ret2);
    local math_random_ret3 = math.random(p35, p36);

    return CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
end;

return u5;