-- ModuleScript: PotionAim
-- Path: ReplicatedStorage/RaceGame/KartShared/PotionAim

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local InkPotion = require(script.Parent:WaitForChild("InkPotion"));
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);

local function beam(p2, p3, p4, p5) -- Line: 19
    -- upvalues: Color3_new_ret (copy)
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = p2;
    Beam.Attachment1 = p3;
    Beam.Segments = p4;
    Beam.Color = ColorSequence.new(Color3_new_ret);
    Beam.LightInfluence = 0;
    Beam.LightEmission = 0;
    Beam.Brightness = 1.5;
    Beam.Parent = p5;

    return Beam;
end;

local function hiddenPart(p6, p7) -- Line: 31
    local Part = Instance.new("Part");
    Part.Name = p6;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Parent = p7;

    return Part;
end;

function v1.new(u8) -- Line: 45
    -- upvalues: KartConfig (copy), Color3_new_ret (copy), InkPotion (copy)
    local PotionAimLine = KartConfig.PotionAimLine;
    local Model = Instance.new("Model");
    Model.Name = "PotionAim";
    local Part = Instance.new("Part");
    Part.Name = "Line";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Parent = Model;
    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    Attachment.Name = "From";
    Attachment2.Name = "To";
    Attachment.Parent = Part;
    Attachment2.Parent = Part;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Segments = 60;
    Beam.Color = ColorSequence.new(Color3_new_ret);
    Beam.LightInfluence = 0;
    Beam.LightEmission = 0;
    Beam.Brightness = 1.5;
    Beam.Parent = Part;
    local v9 = PotionAimLine.Width[2];
    Beam.Width0 = PotionAimLine.Width[1];
    Beam.Width1 = v9;
    local Part2 = Instance.new("Part");
    Part2.Name = "Circle";
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.1, 0.1, 0.1);
    Part2.Parent = Model;
    local u10 = {};
    local u11 = {};

    for i = 1, 20 do
        u10[i] = Instance.new("Attachment");
        u10[i].Name = "Point" .. i;
        u10[i].Parent = Part2;
        local _ = i;
    end;

    for i = 1, 20 do
        local v12 = u10[i];
        local v13 = u10[i % 20 + 1];
        local Beam2 = Instance.new("Beam");
        Beam2.Attachment0 = v12;
        Beam2.Attachment1 = v13;
        Beam2.Segments = 12;
        Beam2.Color = ColorSequence.new(Color3_new_ret);
        Beam2.LightInfluence = 0;
        Beam2.LightEmission = 0;
        Beam2.Brightness = 1.5;
        Beam2.Parent = Part2;
        u11[i] = Beam2;
        u11[i].FaceCamera = true;
        local _ = i;
    end;

    local u14 = 0;
    local u15 = -1;
    local u16 = nil;
    local u17 = nil;
    local u18 = 0;

    local function fade(p19) -- Line: 73
        -- upvalues: u15 (ref), PotionAimLine (copy), Beam (copy), u11 (copy)
        if p19 == u15 then
            return;
        end;

        u15 = p19;
        local v20 = {};

        for i = 0, 6 do
            local v21 = i / 6;
            local v22 = 1 - v21 * v21 * (3 - v21 * 2) * p19;
            table.insert(v20, i + 1, NumberSequenceKeypoint.new(v21 * PotionAimLine.Fade, v22));
            table.insert(v20, i + 2, NumberSequenceKeypoint.new(1 - v21 * PotionAimLine.Fade, v22));
            local _ = i;
        end;

        Beam.Transparency = NumberSequence.new(v20);
        local NumberSequence_new_ret = NumberSequence.new(1 - p19);

        for i = 1, 20 do
            u11[i].Transparency = NumberSequence_new_ret;
            local _ = i;
        end;
    end;

    local function lay(p23, p24) -- Line: 92
        -- upvalues: KartConfig (ref), u16 (ref), u11 (copy), u17 (ref), u18 (ref), InkPotion (ref), Part2 (copy), u10 (copy)
        local Position = p23.Position;
        local UpVector = p23.UpVector;
        local PotionAimCircleEdge = KartConfig.PotionAimCircleEdge;
        local v25 = math.clamp((workspace.CurrentCamera.CFrame.Position - Position).Magnitude / 60, 1, 4) * 10;
        local v26 = PotionAimCircleEdge * math.round(v25) / 10;

        if v26 ~= u16 then
            u16 = v26;

            for i = 1, 20 do
                local v27 = u11[i];
                u11[i].Width0 = v26;
                v27.Width1 = v26;
                local _ = i;
            end;
        end;

        if not u17 or os.clock() - u18 > 0.5 then
            local v28 = InkPotion.flightParams();
            local os_clock_ret = os.clock();
            u17 = v28;
            u18 = os_clock_ret;
        end;

        local v29 = InkPotion.cast(Position + UpVector, UpVector * 24, u17);
        local v30 = not v29 and 24 or v29.Distance;
        local table_create_ret = table.create(20);
        local table_create_ret2 = table.create(20);

        for i = 1, 20 do
            local v31 = i / 20 * 3.141592653589793 * 2;
            local math_cos_ret = math.cos(v31);
            local math_sin_ret = math.sin(v31);
            local v32 = Position + p23:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret))) * (p24 - v26 / 2);
            local v33 = InkPotion.castGround(v32 + UpVector * v30, -UpVector * (v30 + 24), u17);
            local v34;

            if v33 == nil or v33.Normal:Dot(UpVector) <= 0.5 then
                v34 = false;
            else
                v34 = math.abs(v33.Distance - v30) < 10;
            end;

            local v35;

            if v34 then
                v35 = v33.Normal;
            else
                v35 = UpVector;
            end;

            table_create_ret2[i] = v35;

            if v34 then
                v32 = v33.Position;
            end;

            table_create_ret[i] = v32 + table_create_ret2[i] * (0.3 + v26 / 2);
            local _ = i;
        end;

        Part2.CFrame = CFrame.new(Position);

        for i = 1, 20 do
            local v36 = table_create_ret[i % 20 + 1];
            local Unit = (v36 - table_create_ret[(i - 2) % 20 + 1]).Unit;
            u10[i].WorldCFrame = CFrame.fromMatrix(table_create_ret[i], Unit, table_create_ret2[i]:Cross(Unit).Unit);
            local v37 = (v36 - table_create_ret[i]).Magnitude * 0.335397986219036;
            local v38 = u11[i];
            u11[i].CurveSize0 = v37;
            v38.CurveSize1 = v37;
            local _ = i;
        end;
    end;

    return {
        step = function(p39, p40, p41, p42, p43) -- Line: 129, Name: step
            -- upvalues: u14 (ref), PotionAimLine (copy), Model (copy), u8 (copy), fade (copy), KartConfig (ref), Part (copy), Attachment (copy), Attachment2 (copy), Beam (copy), Part2 (copy), lay (copy)
            if not p40 and u14 == 0 then
                return;
            end;

            if not p40 then
                p39 = -p39;
            end;

            u14 = math.clamp(u14 + p39 / PotionAimLine.FadeTime, 0, 1);
            local v44;

            if u14 > 0 then
                v44 = u8;
            else
                v44 = nil;
            end;

            Model.Parent = v44;
            fade(u14);

            if not p40 then
                return;
            end;

            local v45 = not p42 and 1.6 or p42.time;
            local v46 = Vector3.new(0, 1, 0) * KartConfig.InkPotionGravity * v45;
            local v47 = p41 - v46;
            Part.CFrame = CFrame.new(p40);
            local v48 = p41:Cross(Vector3.new(0, 1, 0));
            local v49 = v48.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v48.Unit;
            Attachment.WorldCFrame = CFrame.fromMatrix(p40, p41.Unit, v49);
            Attachment2.WorldCFrame = CFrame.fromMatrix(p40 + p41 * v45 - v46 * v45 / 2, v47.Unit, v49);
            local v50 = v47.Magnitude * v45 / 3;
            Beam.CurveSize0 = p41.Magnitude * v45 / 3;
            Beam.CurveSize1 = v50;

            if p42 then
                p42 = p42.poolCFrame;
            end;

            local v51;

            if p42 then
                v51 = Model;
            else
                v51 = nil;
            end;

            Part2.Parent = v51;

            if p42 then
                lay(p42, p43);
            end;
        end
    };
end;

return v1;