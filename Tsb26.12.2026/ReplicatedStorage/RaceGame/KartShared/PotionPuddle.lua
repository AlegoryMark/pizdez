-- ModuleScript: PotionPuddle
-- Path: ReplicatedStorage/RaceGame/KartShared/PotionPuddle

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local v1 = {};
local u2 = { 2, 5 };
local u3 = {
    middle = {
        delay = { 0, 0.02 },
        time = { 0.8, 1 },
        style = Enum.EasingStyle.Back
    },
    lobe = {
        delay = { 0, 0.07 },
        time = { 0.6, 1.5 },
        style = Enum.EasingStyle.Back
    },
    drop = {
        delay = { 0.02, 0.12 },
        time = { 0.5, 1.2 },
        style = Enum.EasingStyle.Quart
    }
};

local function layOutPiece(p4, p5, p6) -- Line: 17
    p5.part.Size = Vector3.new(0.06, p5.length * p6, p5.diameter * p6);
    p5.part.CFrame = p4 * CFrame.new(p5.offset.X * p6, p5.lift, p5.offset.Y * p6) * CFrame.Angles(0, p5.yaw, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
end;

function v1.create(p7, u8, p9) -- Line: 24
    -- upvalues: u2 (copy), layOutPiece (copy), u3 (copy), TweenService (copy)
    local Random_new_ret = Random.new(p7:GetAttribute("Seed") or 0);
    local X = p7.Size.X;
    local Model = Instance.new("Model");
    Model.Name = u8.name or "Puddle";
    local u10 = {};

    local function addDisc(p11, p12, p13, p14, p15) -- Line: 32
        -- upvalues: u8 (copy), Model (copy), u10 (copy)
        local Part = Instance.new("Part");
        Part.Name = u8.part or "Puddle";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Shape = Enum.PartType.Cylinder;
        Part.Material = u8.material;
        Part.Color = u8.color;
        Part.Reflectance = u8.reflectance or 0;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Parent = Model;
        local v16 = {
            kind = p11,
            part = Part,
            offset = p12,
            diameter = p13,
            length = p13 * (p15 or 1),
            yaw = -math.atan2(p12.Y, p12.X),
            lift = p14
        };
        table.insert(u10, v16);
    end;

    addDisc("middle", Vector2.zero, X * 0.7, 0);
    local v17 = {};

    for i = 1, 8 do
        local v18 = (i + Random_new_ret:NextNumber(-0.35, 0.35)) / 8 * 3.141592653589793 * 2;
        local v19 = X * Random_new_ret:NextNumber(0.14, 0.3);
        local v20 = Vector2.new(math.cos(v18), (math.sin(v18))) * v19;
        local v21 = X * Random_new_ret:NextNumber(0.24, 0.46);
        addDisc("lobe", v20, v21, i * 0.002);
        table.insert(v17, {
            offset = v20,
            diameter = v21
        });
        local _ = i;
    end;

    local v22 = Random_new_ret:NextInteger(u2[1], u2[2]);
    local v23 = Random_new_ret:NextNumber(0, 6.283185307179586);

    for i = 1, v22 do
        local v24 = v23 + (i + Random_new_ret:NextNumber(-0.35, 0.35)) / v22 * 3.141592653589793 * 2;
        local Vector2_new_ret = Vector2.new(math.cos(v24), (math.sin(v24)));
        local v25 = Random_new_ret:NextNumber() ^ 1.6;
        local v26 = X * (0.07 - v25 * 0.04) * Random_new_ret:NextNumber(0.7, 1.3);
        addDisc("drop", Vector2_new_ret * (X * (0.48 + v25 * 0.26)), v26, i * 0.002 + 0.02, Random_new_ret:NextNumber(1.1, 1.9));
        local _ = i;
    end;

    Model.Parent = p9;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v27 = {
        model = Model,
        landTime = p7:GetAttribute("LandTime") or ServerTimeNow,
        duration = p7:GetAttribute("Duration") or u8.duration,
        middleRadius = X * 0.35,
        lobes = v17
    };
    v27.fresh = ServerTimeNow - v27.landTime < u8.growTime;
    local CFrame2 = p7.CFrame;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    NumberValue.Parent = Model;

    local function layOut(p28) -- Line: 92
        -- upvalues: layOutPiece (ref), CFrame2 (copy), NumberValue (copy)
        layOutPiece(CFrame2, p28, p28.grow.Value * NumberValue.Value);
    end;

    NumberValue.Changed:Connect(function() -- Line: 95
        -- upvalues: u10 (copy), layOutPiece (ref), CFrame2 (copy), NumberValue (copy)
        for _, v in u10 do
            layOutPiece(CFrame2, v, v.grow.Value * NumberValue.Value);
        end;
    end);
    local Random_new_ret2 = Random.new();

    for _, v in u10 do
        local NumberValue2 = Instance.new("NumberValue");
        NumberValue2.Value = v27.fresh and 0.15 or 1;
        NumberValue2.Parent = Model;
        v.grow = NumberValue2;
        NumberValue2.Changed:Connect(function() -- Line: 107
            -- upvalues: v (copy), layOutPiece (ref), CFrame2 (copy), NumberValue (copy)
            local v29 = v;
            layOutPiece(CFrame2, v29, v29.grow.Value * NumberValue.Value);
        end);
        layOutPiece(CFrame2, v, v.grow.Value * NumberValue.Value);

        if v27.fresh then
            local v30 = u3[v.kind];
            TweenService:Create(NumberValue2, TweenInfo.new(u8.growTime * Random_new_ret2:NextNumber(v30.time[1], v30.time[2]), v30.style, Enum.EasingDirection.Out, 0, false, Random_new_ret2:NextNumber(v30.delay[1], v30.delay[2])), {
                Value = 1
            }):Play();
        end;
    end;

    task.delay(math.max(v27.landTime + v27.duration - ServerTimeNow, 0), function() -- Line: 125
        -- upvalues: Model (copy), u8 (copy), TweenService (ref), NumberValue (copy), u10 (copy)
        if not Model.Parent then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(u8.fadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        TweenService:Create(NumberValue, TweenInfo_new_ret, {
            Value = 0.55
        }):Play();

        for _, v in u10 do
            TweenService:Create(v.part, TweenInfo_new_ret, {
                Transparency = 1
            }):Play();
        end;
    end);

    return v27;
end;

return v1;