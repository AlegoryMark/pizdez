-- ModuleScript: Haki
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/Haki

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local u1 = {
    TimeScale = 1
};

local function Template() -- Line: 11
    -- upvalues: ReplicatedStorage (copy)
    local v2 = script.Parent or ReplicatedStorage:FindFirstChild("CutThroughWhiff");

    if v2 then
        v2 = v2:FindFirstChild("LegHaki");
    end;

    return v2;
end;

local function Number(p3, p4, p5) -- Line: 16
    local Attribute = p3:GetAttribute(p4);

    if type(Attribute) == "number" then
        return Attribute;
    end;

    return p5;
end;

local function Limbs(p6) -- Line: 21
    local v7 = {};
    local Attribute = p6:GetAttribute("Limbs");

    if type(Attribute) == "string" then
        for i in string.gmatch(Attribute, "[^,]+") do
            local string_match_ret = string.match(i, "^%s*(.-)%s*$");

            if string_match_ret ~= "" then
                table.insert(v7, string_match_ret);
            end;
        end;
    end;

    return #v7 == 0 and { "Left Leg", "Right Leg" } or v7;
end;

local function Settings(p8) -- Line: 38
    local v9 = {};
    local Attribute = p8:GetAttribute("Spread");
    local v10 = type(Attribute) ~= "number" and 0.1 or Attribute;
    v9.Spread = math.max(v10, 0.01);
    local Attribute2 = p8:GetAttribute("Shine");
    local v11 = type(Attribute2) ~= "number" and 0.14 or Attribute2;
    v9.Shine = math.max(v11, 0.01);
    local Attribute3 = p8:GetAttribute("Flash");
    local v12 = type(Attribute3) ~= "number" and 0.04 or Attribute3;
    v9.Flash = math.max(v12, 0);
    local Attribute4 = p8:GetAttribute("Drain");
    local v13 = type(Attribute4) ~= "number" and 0.1 or Attribute4;
    v9.Drain = math.max(v13, 0.01);
    local Attribute5 = p8:GetAttribute("Flare");
    local v14 = type(Attribute5) ~= "number" and 0.06 or Attribute5;
    v9.Flare = math.max(v14, 0.01);
    local Attribute6 = p8:GetAttribute("Glow");
    v9.Glow = type(Attribute6) ~= "number" and 2.6 or Attribute6;
    local Attribute7 = p8:GetAttribute("Peak");
    v9.Peak = type(Attribute7) ~= "number" and 6 or Attribute7;
    local Attribute8 = p8:GetAttribute("Life");
    local v15 = type(Attribute8) ~= "number" and 1.5 or Attribute8;
    v9.Life = math.max(v15, 0.1);
    local Attribute9 = p8:GetAttribute("Sparks");
    local v16 = type(Attribute9) ~= "number" and 10 or Attribute9;
    v9.Sparks = math.floor(v16);

    return v9;
end;

local function Clamp(p17) -- Line: 53
    return math.clamp(p17, 0, 1);
end;

local function Out(p18) -- Line: 57
    local math_clamp_ret = math.clamp(p18, 0, 1);

    return 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
end;

local function In(p19) -- Line: 62
    local math_clamp_ret = math.clamp(p19, 0, 1);

    return math_clamp_ret * math_clamp_ret;
end;

local function Lerp(p20, p21, p22) -- Line: 67
    return p20 + (p21 - p20) * p22;
end;

local function Build(p23, p24) -- Line: 72
    local v25 = p24:Clone();
    v25.Name = "LegHaki";
    v25.Archivable = false;
    v25.Anchored = false;
    v25.CanCollide = false;
    v25.CanQuery = false;
    v25.CanTouch = false;
    v25.Massless = true;
    v25.Size = p23.Size + Vector3.new(0.08, 0.06, 0.08);
    v25.CFrame = p23.CFrame;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p23;
    Weld.Part1 = v25;
    Weld.Parent = v25;
    local v26 = {
        Sides = {}
    };

    for _, child in v25:GetChildren() do
        local v27 = child:IsA("SurfaceGui") and child:FindFirstChild("Clip");

        if v27 then
            if child.Face == Enum.NormalId.Bottom then
                local Ring = child:FindFirstChild("Ring");
                local v28 = {
                    Gui = child,
                    Coat = v27:FindFirstChild("Coat"),
                    Core = v27:FindFirstChild("Core"),
                    Hot = v27:FindFirstChild("Hot"),
                    Ring = Ring
                };
                local v29;

                if Ring then
                    v29 = Ring:FindFirstChildOfClass("UIStroke");
                else
                    v29 = Ring;
                end;

                v28.Stroke = v29;
                v28.RingSize = Ring and Ring.Size.X.Scale or 0.84;
                v26.Sole = v28;
            else
                local v30 = v25.Size.Y * child.PixelsPerStud;
                local v31 = {
                    Gui = child,
                    Clip = v27,
                    Edge = child:FindFirstChild("Edge"),
                    Layers = {}
                };

                for _, child2 in v27:GetChildren() do
                    if child2:IsA("GuiObject") then
                        child2.Size = UDim2.new(1, 0, 0, v30);
                        table.insert(v31.Layers, child2);
                    end;
                end;

                local Flow = v27:FindFirstChild("Flow");
                local Shine = v27:FindFirstChild("Shine");
                v31.Flow = Flow;

                if Flow then
                    Flow = Flow:FindFirstChildOfClass("UIGradient");
                end;

                v31.FlowGradient = Flow;
                v31.Shine = Shine;

                if Shine then
                    Shine = Shine:FindFirstChildOfClass("UIGradient");
                end;

                v31.Glint = Shine;
                v31.EdgeHeight = not v31.Edge and 20 or v31.Edge.Size.Y.Offset;
                table.insert(v26.Sides, v31);
            end;
        end;
    end;

    v26.Rim = v25:FindFirstChildOfClass("Highlight");

    if v26.Rim then
        v26.Rim.Adornee = p23;
    end;

    local Spark = v25:FindFirstChild("Spark");

    if Spark and Spark:IsA("Attachment") then
        Spark.Position = Vector3.new(0, -v25.Size.Y / 2, 0);
        v26.Sparks = Spark:FindFirstChildOfClass("ParticleEmitter");
    end;

    v25.Parent = p23;

    return v25, v26;
end;

local function Apply(p32, p33, p34, p35) -- Line: 138
    local v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46;

    if p35 then
        if p35 < p33.Flash then
            local math_clamp_ret = math.clamp(p35 / p33.Flash, 0, 1);
            local v47 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            v36 = 1 - v47;
            local Glow = p33.Glow;
            v37 = Glow + (p33.Peak - Glow) * v47;
            local v48 = p33.Glow * 1.2;
            v38 = v48 + (p33.Peak * 0.8 - v48) * v47;
            v39 = 0.15 + -0.15 * v47;
            v40 = 0;
            v41 = 1;
            v42 = 0;
            v43 = true;
            v44 = 1;
            v45 = 1;
            v46 = 1;
        elseif p35 < p33.Flash + p33.Drain then
            local math_clamp_ret = math.clamp((p35 - p33.Flash) / p33.Drain, 0, 1);
            v40 = math_clamp_ret * math_clamp_ret;
            v45 = 1 - v40;
            local Peak = p33.Peak;
            v37 = Peak + (p33.Glow * 1.2 - Peak) * v40;
            local v49 = p33.Peak * 0.8;
            v38 = v49 + (p33.Peak - v49) * v40;
            v39 = 0 + 0.35 * v40;
            v46 = 1 - v40 * 0.5;
            v36 = 0;
            v41 = 1;
            v42 = 0;
            v43 = false;
            v44 = 1;
        else
            local math_clamp_ret = math.clamp((p35 - p33.Flash - p33.Drain) / p33.Flare, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            v36 = 1 - (1 - math_clamp_ret2) * (1 - math_clamp_ret2);
            local math_clamp_ret3 = math.clamp(math_clamp_ret, 0, 1);
            v44 = 1 + 1.6 * (1 - (1 - math_clamp_ret3) * (1 - math_clamp_ret3));
            local Peak = p33.Peak;
            v37 = Peak + (p33.Glow - Peak) * math_clamp_ret;
            local math_clamp_ret4 = math.clamp(math_clamp_ret, 0, 1);
            v41 = 1 - math_clamp_ret4 * math_clamp_ret4;
            v38 = p33.Peak * (1 + -0.4 * math_clamp_ret);
            local math_clamp_ret5 = math.clamp(math_clamp_ret, 0, 1);
            v42 = 1 - (1 - math_clamp_ret5) * (1 - math_clamp_ret5);
            local math_clamp_ret6 = math.clamp(math_clamp_ret, 0, 1);
            v39 = 0.35 + 0.65 * (1 - (1 - math_clamp_ret6) * (1 - math_clamp_ret6));
            v40 = 1;
            v43 = false;
            v45 = 0;
            v46 = 0;
        end;
    else
        local math_clamp_ret = math.clamp(p34 / p33.Spread, 0, 1);
        v40 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
        v36 = math.clamp((p34 - p33.Spread) / 0.05, 0, 1);
        v37 = p33.Glow * (0.75 + 0.25 * v40) * (math.sin(p34 * 40) * 0.06 + 1);
        local math_clamp_ret2 = math.clamp((p34 - p33.Spread * 0.8) / 0.05, 0, 1);
        v41 = 1 - (1 - math_clamp_ret2) * (1 - math_clamp_ret2);
        v38 = p33.Glow * 1.2;
        v39 = 1 + -0.85 * v40;
        v46 = math.clamp((p34 - p33.Spread * 0.4) / 0.06, 0, 1);
        v45 = v40;
        v42 = 0;
        v43 = true;
        v44 = 1;
    end;

    local math_clamp_ret = math.clamp((p34 - p33.Spread * 0.6) / p33.Shine, 0, 1);
    local v50 = (p34 - p33.Spread * 0.4) / 0.3 % 2 - 1;
    local v51 = v43 and 0 or 1;

    for _, v in p32.Sides do
        v.Gui.Brightness = v37;
        v.Clip.AnchorPoint = Vector2.new(0, v51);
        v.Clip.Position = UDim2.fromScale(0, v51);
        v.Clip.Size = UDim2.fromScale(1, v45);
        local v52 = v;

        for _, v2 in v.Layers do
            v2.AnchorPoint = Vector2.new(0, v51);
            v2.Position = UDim2.fromScale(0, v51);
        end;

        if v52.Flow then
            v52.Flow.BackgroundTransparency = 1 - v46;
        end;

        if v52.FlowGradient then
            v52.FlowGradient.Offset = Vector2.new(0, v50);
        end;

        if v52.Shine then
            local v53;

            if v43 then
                if math_clamp_ret > 0 then
                    v53 = math_clamp_ret < 1;
                else
                    v53 = false;
                end;
            else
                v53 = v43;
            end;

            v52.Shine.Visible = v53;
        end;

        if v52.Glint then
            v52.Glint.Offset = Vector2.new(-1 + 2 * math_clamp_ret, 0);
        end;

        if v52.Edge then
            v52.Edge.Position = UDim2.fromScale(0, v40);
            v52.Edge.BackgroundTransparency = v36;
            v52.Edge.Size = UDim2.new(1, 0, 0, v52.EdgeHeight * v44);
        end;
    end;

    local Sole = p32.Sole;

    if Sole then
        Sole.Gui.Brightness = v38;

        if Sole.Coat then
            Sole.Coat.BackgroundTransparency = 1 - v41;
        end;

        if Sole.Core then
            Sole.Core.BackgroundTransparency = 1 - v41 * 0.8;
        end;

        if Sole.Hot then
            Sole.Hot.BackgroundTransparency = 1 - v41 * 0.9;
        end;

        if Sole.Ring then
            local v54 = Sole.RingSize + 0.7 * v42;
            Sole.Ring.Size = UDim2.fromScale(v54, v54);
        end;

        if Sole.Stroke then
            local v55;

            if v42 > 0 then
                v55 = 0.1 + 0.9 * v42;
            else
                v55 = 1 - v41 * 0.9;
            end;

            Sole.Stroke.Transparency = v55;
        end;
    end;

    if p32.Rim then
        p32.Rim.OutlineTransparency = v39;
    end;
end;

local function Start(p56, p57, u58) -- Line: 251
    -- upvalues: Build (copy), RunService (copy), u1 (copy), Apply (copy)
    local u59, u60 = Build(p56, p57);
    local u61 = 0;
    local u62 = nil;
    local u63 = false;
    local u64 = u58.Flash + u58.Drain + u58.Flare;
    local u65 = nil;
    u65 = RunService.Heartbeat:Connect(function(p66) -- Line: 258
        -- upvalues: u59 (copy), u65 (ref), u61 (ref), u1 (ref), u62 (ref), u58 (copy), Apply (ref), u60 (copy), u63 (ref), u64 (copy)
        if not u59.Parent then
            u65:Disconnect();

            return;
        end;

        u61 = u61 + p66 * u1.TimeScale;

        if not (u62 or not u59:GetAttribute("Release") and u61 < u58.Life) then
            u62 = u61;
        end;

        local v67;

        if u62 then
            v67 = u61 - u62;
        else
            v67 = nil;
        end;

        Apply(u60, u58, u61, v67);

        if v67 and (not u63 and u58.Flash + u58.Drain <= v67) then
            u63 = true;

            if u60.Sparks and u58.Sparks > 0 then
                u60.Sparks:Emit(u58.Sparks);
            end;
        end;

        if v67 and u64 + 0.35 <= v67 then
            u65:Disconnect();
            u59:Destroy();
        end;
    end);
    Apply(u60, u58, 0, nil);

    return u59;
end;

function u1.Play(p68) -- Line: 285
    -- upvalues: ReplicatedStorage (copy), Settings (copy), Limbs (copy), Start (copy)
    local v69 = script.Parent or ReplicatedStorage:FindFirstChild("CutThroughWhiff");

    if v69 then
        v69 = v69:FindFirstChild("LegHaki");
    end;

    if not (p68 and v69) then
        return;
    end;

    local v70 = Settings(v69);

    for _, v in Limbs(v69) do
        local v71 = p68:FindFirstChild(v);

        if v71 and v71:IsA("BasePart") then
            local LegHaki = v71:FindFirstChild("LegHaki");

            if LegHaki then
                LegHaki:Destroy();
            end;

            Start(v71, v69, v70);
        end;
    end;
end;

function u1.Release(p72) -- Line: 303
    -- upvalues: ReplicatedStorage (copy), Limbs (copy)
    local v73 = script.Parent or ReplicatedStorage:FindFirstChild("CutThroughWhiff");

    if v73 then
        v73 = v73:FindFirstChild("LegHaki");
    end;

    if not (p72 and v73) then
        return;
    end;

    for _, v in Limbs(v73) do
        local v74 = p72:FindFirstChild(v);

        if v74 then
            v74 = v74:FindFirstChild("LegHaki");
        end;

        if v74 then
            v74:SetAttribute("Release", true);
        end;
    end;
end;

return u1;