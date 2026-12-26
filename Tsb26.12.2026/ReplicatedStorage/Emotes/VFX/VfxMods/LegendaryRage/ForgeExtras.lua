-- ModuleScript: ForgeExtras
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LegendaryRage/ForgeExtras

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local v1 = {};

local function roll(p2, p3) -- Line: 6
    if typeof(p2) == "NumberRange" then
        return p2.Min + (p2.Max - p2.Min) * math.random();
    end;

    if type(p2) == "number" then
        return p2;
    end;

    return p3;
end;

local function number_at(p4, p5) -- Line: 15
    if typeof(p4) ~= "NumberSequence" then
        return p5;
    end;

    local Keypoints = p4.Keypoints;

    for i = 1, #Keypoints - 1 do
        local v6 = Keypoints[i];
        local v7 = Keypoints[i + 1];

        if p5 <= v7.Time then
            return v6.Value + (v7.Value - v6.Value) * (v7.Time <= v6.Time and 1 or (p5 - v6.Time) / (v7.Time - v6.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local function color_at(p8, p9) -- Line: 30
    if typeof(p8) == "Color3" then
        return p8;
    end;

    if typeof(p8) ~= "ColorSequence" then
        return Color3.new(1, 1, 1);
    end;

    local Keypoints = p8.Keypoints;

    for i = 1, #Keypoints - 1 do
        local v10 = Keypoints[i];
        local v11 = Keypoints[i + 1];

        if p9 <= v11.Time then
            return v10.Value:Lerp(v11.Value, v11.Time <= v10.Time and 1 or (p9 - v10.Time) / (v11.Time - v10.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local function animate(u12, u13, u14, u15) -- Line: 47
    -- upvalues: RunService (copy)
    local u16 = 0;
    local u17 = nil;
    u17 = RunService.RenderStepped:Connect(function(p18) -- Line: 50
        -- upvalues: u16 (ref), u12 (copy), u13 (copy), u17 (ref), u15 (copy), u14 (copy)
        u16 = u16 + p18;

        if u12.live() and u13 > u16 then
            u14(u16);

            return;
        end;

        u17:Disconnect();

        if u15 then
            u15();
        end;
    end);
    table.insert(u12.connections, u17);
end;

local function quiet(p19) -- Line: 64
    p19.Anchored = true;
    p19.CanCollide = false;
    p19.CanTouch = false;
    p19.CanQuery = false;
    p19.CastShadow = false;
end;

local function random_direction(p20, p21) -- Line: 72
    local math_clamp_ret = math.clamp(p20, 0, 180);
    local math_rad_ret = math.rad(math_clamp_ret);
    local math_cos_ret = math.cos(math_rad_ret);
    local v22 = math_cos_ret + (1 - math_cos_ret) * math.random();
    local v23 = math.random() * 2 * 3.141592653589793;
    local math_max_ret = math.max(0, 1 - v22 * v22);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), p21);
    local v24 = math_sqrt_ret * math.cos(v23);
    local v25 = math_sqrt_ret * math.sin(v23);

    return CFrame_lookAt_ret:VectorToWorldSpace((Vector3.new(v24, v25, -v22)));
end;

local function charge(u26, u27) -- Line: 80
    -- upvalues: random_direction (copy), number_at (copy), RunService (copy)
    local Template = u27:FindFirstChild("Template");

    if not (Template and Template:IsA("BasePart")) then
        return;
    end;

    local Attribute = u27:GetAttribute("Range");
    local Attribute2 = u27:GetAttribute("Bend");
    local Attribute3 = u27:GetAttribute("SpreadAngle");
    local u28;

    if typeof(Attribute3) == "NumberRange" then
        u28 = Attribute3.Min + (Attribute3.Max - Attribute3.Min) * math.random();
    else
        u28 = type(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local u29 = u27:GetAttribute("Direction") ~= "Out";
    local u30 = u27:GetAttribute("FacePath") == true;
    local u31 = u27:GetAttribute("SyncPosition") == true;
    local Attribute4 = u27:GetAttribute("EffectDuration");
    local Attribute5 = u27:GetAttribute("DestroyDelay");
    local u32;

    if typeof(Attribute5) == "NumberRange" then
        u32 = Attribute5.Min + (Attribute5.Max - Attribute5.Min) * math.random();
    else
        u32 = type(Attribute5) ~= "number" and 0 or Attribute5;
    end;

    local Attribute6 = u27:GetAttribute("Easing_Curve");

    local function streak() -- Line: 95
        -- upvalues: Attribute (copy), random_direction (ref), u28 (copy), Attribute2 (copy), u29 (copy), u27 (copy), Template (copy), u26 (copy), u31 (copy), u30 (copy), Attribute4 (copy), number_at (ref), Attribute6 (copy), u32 (copy), RunService (ref)
        local v33 = Attribute;
        local v34;

        if typeof(v33) == "NumberRange" then
            v34 = v33.Min + (v33.Max - v33.Min) * math.random();
        else
            v34 = type(v33) ~= "number" and 10 or v33;
        end;

        local v35 = random_direction(u28, Vector3.new(0, 1, 0));
        local v36 = v35 * v34;
        local v37 = v35:Cross(random_direction(180, Vector3.new(0, 1, 0)));
        local v38;

        if v37.Magnitude > 0.001 then
            v38 = v37.Unit;
        else
            v38 = v35:Cross(Vector3.new(1, 0, 0)).Unit;
        end;

        local v39 = Attribute2;
        local v40;

        if typeof(v39) == "NumberRange" then
            v40 = v39.Min + (v39.Max - v39.Min) * math.random();
        else
            v40 = type(v39) ~= "number" and 0 or v39;
        end;

        local math_rad_ret = math.rad(v40);
        local u41 = v36 * 0.5 + v38 * (math.tan(math_rad_ret) * v34 * 0.5);
        local u42 = not u29 and Vector3.new(0, 0, 0) or v36;
        local u43 = u29 and Vector3.new(0, 0, 0) or v36;
        local WorldCFrame = u27.WorldCFrame;
        local u44 = Template:Clone();
        u44.Anchored = true;
        u44.CanCollide = false;
        u44.CanTouch = false;
        u44.CanQuery = false;
        u44.CastShadow = false;

        for _, descendant in ipairs(u44:GetDescendants()) do
            if descendant:IsA("Trail") then
                descendant.Enabled = true;
            end;
        end;

        u44.Parent = workspace.Thrown;
        table.insert(u26.objects, u44);

        local function place(p45) -- Line: 115
            -- upvalues: u31 (ref), u27 (ref), WorldCFrame (copy), u42 (copy), u41 (copy), u43 (copy), u30 (ref), u44 (copy)
            local v46;

            if u31 and u27.Parent then
                v46 = u27.WorldCFrame;
            else
                v46 = WorldCFrame;
            end;

            local v47 = 1 - p45;
            local v48 = v46 * (u42 * v47 * v47 + u41 * 2 * v47 * p45 + u43 * p45 * p45);
            local v49 = v46:VectorToWorldSpace((u41 - u42) * 2 * v47 + (u43 - u41) * 2 * p45);

            if u30 and v49.Magnitude > 0.0001 then
                u44.CFrame = CFrame.lookAt(v48, v48 + v49);

                return;
            end;

            u44.CFrame = CFrame.new(v48);
        end;

        local v50 = Attribute4;
        local u51;

        if typeof(v50) == "NumberRange" then
            u51 = v50.Min + (v50.Max - v50.Min) * math.random();
        else
            u51 = type(v50) ~= "number" and 0.3 or v50;
        end;

        place(0);
        local u52 = u26;

        local function u55(p53) -- Line: 129
            -- upvalues: place (copy), number_at (ref), Attribute6 (ref), u51 (copy)
            local v54 = number_at(Attribute6, p53 / u51);
            place((math.clamp(v54, 0, 1)));
        end;

        local function u56() -- Line: 131
            -- upvalues: place (copy), u32 (ref), u44 (copy)
            place(1);
            task.delay(u32, function() -- Line: 133
                -- upvalues: u44 (ref)
                u44:Destroy();
            end);
        end;

        local u57 = 0;
        local u58 = nil;
        u58 = RunService.RenderStepped:Connect(function(p59) -- Line: 50
            -- upvalues: u57 (ref), u52 (copy), u51 (copy), u58 (ref), u56 (copy), u55 (copy)
            u57 = u57 + p59;

            if u52.live() and u51 > u57 then
                u55(u57);

                return;
            end;

            u58:Disconnect();

            if u56 then
                u56();
            end;
        end);
        table.insert(u52.connections, u58);
    end;

    local task_wait = task.wait;
    local Attribute7 = u27:GetAttribute("EmitDelay");
    local v60;

    if typeof(Attribute7) == "NumberRange" then
        v60 = Attribute7.Min + (Attribute7.Max - Attribute7.Min) * math.random();
    else
        v60 = type(Attribute7) ~= "number" and 0 or Attribute7;
    end;

    task_wait(v60);
    local Attribute8 = u27:GetAttribute("EmitDuration");
    local v61;

    if typeof(Attribute8) == "NumberRange" then
        v61 = Attribute8.Min + (Attribute8.Max - Attribute8.Min) * math.random();
    else
        v61 = type(Attribute8) ~= "number" and 0 or Attribute8;
    end;

    local Attribute9 = u27:GetAttribute("Rate");
    local v62;

    if typeof(Attribute9) == "NumberRange" then
        v62 = Attribute9.Min + (Attribute9.Max - Attribute9.Min) * math.random();
    else
        v62 = type(Attribute9) ~= "number" and 0 or Attribute9;
    end;

    if v61 > 0 and v62 > 0 then
        local os_clock_ret = os.clock();

        while u26.live() and os.clock() - os_clock_ret < v61 do
            streak();
            task.wait(1 / v62);
        end;
    else
        local Attribute10 = u27:GetAttribute("EmitCount");
        local v63;

        if typeof(Attribute10) == "NumberRange" then
            v63 = Attribute10.Min + (Attribute10.Max - Attribute10.Min) * math.random();
        else
            v63 = type(Attribute10) ~= "number" and 1 or Attribute10;
        end;

        local math_floor_ret = math.floor(v63);

        for i = 1, math.max(1, math_floor_ret) do
            streak();
            local _ = i;
        end;
    end;
end;

local function outline_rim(u64, p65) -- Line: 155
    -- upvalues: color_at (copy), RunService (copy)
    local Parent = p65.Parent;

    if not Parent then
        return;
    end;

    local v66 = {};

    if Parent:IsA("BasePart") then
        table.insert(v66, Parent);
    else
        for _, descendant in ipairs(Parent:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant.Transparency < 1 and descendant.Name ~= "HumanoidRootPart") then
                table.insert(v66, descendant);
            end;
        end;
    end;

    local Attribute = p65:GetAttribute("Color");
    local Attribute2 = p65:GetAttribute("ColorCycle");
    local u67;

    if typeof(Attribute2) == "NumberRange" then
        u67 = Attribute2.Min + (Attribute2.Max - Attribute2.Min) * math.random();
    else
        u67 = type(Attribute2) ~= "number" and 0 or Attribute2;
    end;

    local Attribute3 = p65:GetAttribute("EffectDuration");
    local u68;

    if typeof(Attribute3) == "NumberRange" then
        u68 = Attribute3.Min + (Attribute3.Max - Attribute3.Min) * math.random();
    else
        u68 = type(Attribute3) ~= "number" and 1 or Attribute3;
    end;

    local Attribute4 = p65:GetAttribute("Duration");
    local u69;

    if typeof(Attribute4) == "NumberRange" then
        u69 = Attribute4.Min + (Attribute4.Max - Attribute4.Min) * math.random();
    else
        u69 = type(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    local Attribute5 = p65:GetAttribute("Material");
    local Attribute6 = p65:GetAttribute("Push");
    local u70;

    if typeof(Attribute6) == "NumberRange" then
        u70 = Attribute6.Min + (Attribute6.Max - Attribute6.Min) * math.random();
    else
        u70 = type(Attribute6) ~= "number" and 0 or Attribute6;
    end;

    local Attribute7 = p65:GetAttribute("Thickness");
    local v71;

    if typeof(Attribute7) == "NumberRange" then
        v71 = Attribute7.Min + (Attribute7.Max - Attribute7.Min) * math.random();
    else
        v71 = type(Attribute7) ~= "number" and 0.05 or Attribute7;
    end;

    local Attribute8 = p65:GetAttribute("Transparency");
    local u72;

    if typeof(Attribute8) == "NumberRange" then
        u72 = Attribute8.Min + (Attribute8.Max - Attribute8.Min) * math.random();
    else
        u72 = type(Attribute8) ~= "number" and 0 or Attribute8;
    end;

    local Attribute9 = p65:GetAttribute("Rotation");
    local u73;

    if typeof(Attribute9) == "Vector3" then
        u73 = CFrame.fromOrientation(math.rad(Attribute9.X), math.rad(Attribute9.Y), (math.rad(Attribute9.Z)));
    else
        u73 = CFrame.identity;
    end;

    local task_wait = task.wait;
    local Attribute10 = p65:GetAttribute("EmitDelay");
    local v74;

    if typeof(Attribute10) == "NumberRange" then
        v74 = Attribute10.Min + (Attribute10.Max - Attribute10.Min) * math.random();
    else
        v74 = type(Attribute10) ~= "number" and 0 or Attribute10;
    end;

    task_wait(v74);

    if not u64.live() then
        return;
    end;

    local u75 = {};

    for _, v in ipairs(v66) do
        local Archivable = v.Archivable;
        v.Archivable = true;
        local u76 = v:Clone();
        v.Archivable = Archivable;

        if u76 then
            local v77 = v;

            for _, child in ipairs(u76:GetChildren()) do
                if not child:IsA("DataModelMesh") then
                    child:Destroy();
                end;
            end;

            u76.Anchored = true;
            u76.CanCollide = false;
            u76.CanTouch = false;
            u76.CanQuery = false;
            u76.CastShadow = false;
            u76.Name = "OutlineRim";
            u76.Massless = true;
            local v78;

            if typeof(Attribute5) == "EnumItem" then
                v78 = Attribute5;
            else
                v78 = Enum.Material.Neon;
            end;

            u76.Material = v78;
            u76.Transparency = u72;

            if u76:IsA("MeshPart") then
                pcall(function() -- Line: 209
                    -- upvalues: u76 (copy)
                    u76.TextureID = "";
                end);
            end;

            local v79 = v77.Size + Vector3.new(1, 1, 1) * v71 * 2;
            local v80 = u76:FindFirstChildWhichIsA("SpecialMesh");

            if v80 then
                v80.TextureId = "";

                if v80.MeshType == Enum.MeshType.FileMesh then
                    v80.Scale = v80.Scale * (v79 / v77.Size);
                end;
            end;

            u76.Size = v79;
            u76.Parent = workspace.Thrown;
            table.insert(u64.objects, u76);
            table.insert(u75, {
                shell = u76,
                part = v77
            });
        end;
    end;

    local function u85(p81) -- Line: 227
        -- upvalues: color_at (ref), Attribute (copy), u67 (copy), u72 (copy), u69 (copy), u68 (copy), u75 (copy), u70 (copy), u73 (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v82 = color_at(Attribute, u67 <= 0 and 0 or p81 / u67 % 1);
        local v83 = u72;

        if u69 > 0 and u68 - u69 < p81 then
            v83 = v83 + (1 - u72) * ((p81 - (u68 - u69)) / u69);
        end;

        for _, v in ipairs(u75) do
            if v.part.Parent then
                local v84 = v.part.Position - workspace_CurrentCamera.CFrame.Position;
                v.shell.CFrame = CFrame.new((v84.Magnitude <= 0.001 and Vector3.new(0, 0, 0) or v84.Unit) * u70) * v.part.CFrame * u73;
                v.shell.Color = v82;
                v.shell.Transparency = v83;
            end;
        end;
    end;

    local function u86() -- Line: 243
        -- upvalues: u75 (copy)
        for _, v in ipairs(u75) do
            v.shell:Destroy();
        end;
    end;

    local u87 = 0;
    local u88 = nil;
    u88 = RunService.RenderStepped:Connect(function(p89) -- Line: 50
        -- upvalues: u87 (ref), u64 (copy), u68 (copy), u88 (ref), u86 (copy), u85 (copy)
        u87 = u87 + p89;

        if u64.live() and u68 > u87 then
            u85(u87);

            return;
        end;

        u88:Disconnect();

        if u86 then
            u86();
        end;
    end);
    table.insert(u64.connections, u88);
end;

local function position_attach(u90, u91) -- Line: 250
    -- upvalues: RunService (copy)
    local Parent = u91.Parent;
    local AttachTo = u91:FindFirstChild("AttachTo");
    local u92 = AttachTo and AttachTo:IsA("ObjectValue") and AttachTo.Value;

    if not (Parent and (Parent:IsA("BasePart") and (u92 and u92:IsA("BasePart")))) then
        return;
    end;

    local Attribute = u91:GetAttribute("Offset");
    local u93 = typeof(Attribute) ~= "Vector3" and Vector3.new(0, 0, 0) or Attribute;
    local Attribute2 = u91:GetAttribute("EmitDuration");
    local v94;

    if typeof(Attribute2) == "NumberRange" then
        v94 = Attribute2.Min + (Attribute2.Max - Attribute2.Min) * math.random();
    else
        v94 = type(Attribute2) ~= "number" and 0 or Attribute2;
    end;

    local Attribute3 = u91:GetAttribute("EffectDuration");
    local v95;

    if typeof(Attribute3) == "NumberRange" then
        v95 = Attribute3.Min + (Attribute3.Max - Attribute3.Min) * math.random();
    else
        v95 = type(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local math_max_ret = math.max(v94, v95);
    local CFrame2 = Parent.CFrame;

    local function _() -- Line: 261
        -- upvalues: Parent (copy), u92 (copy), u93 (ref), CFrame2 (copy)
        Parent.CFrame = CFrame.new(u92.Position + u93) * CFrame2.Rotation;
    end;

    Parent.CFrame = CFrame.new(u92.Position + u93) * CFrame2.Rotation;

    local function reset() -- Line: 265
        -- upvalues: u91 (copy), Parent (copy), CFrame2 (copy)
        if u91:GetAttribute("ResetOnFinish") ~= false and Parent.Parent then
            Parent.CFrame = CFrame2;
        end;
    end;

    table.insert(u90.restores, reset);

    local function u96() -- Line: 271
        -- upvalues: u92 (copy), Parent (copy), u93 (ref), CFrame2 (copy)
        if u92.Parent then
            Parent.CFrame = CFrame.new(u92.Position + u93) * CFrame2.Rotation;
        end;
    end;

    local u97 = 0;
    local u98 = nil;
    u98 = RunService.RenderStepped:Connect(function(p99) -- Line: 50
        -- upvalues: u97 (ref), u90 (copy), math_max_ret (copy), u98 (ref), reset (copy), u96 (copy)
        u97 = u97 + p99;

        if u90.live() and math_max_ret > u97 then
            u96(u97);

            return;
        end;

        u98:Disconnect();

        if reset then
            reset();
        end;
    end);
    table.insert(u90.connections, u98);
end;

function v1.new_session(p100) -- Line: 278
    return {
        objects = {},
        connections = {},
        restores = {},
        live = p100
    };
end;

function v1.emit(p101, p102) -- Line: 282
    -- upvalues: CollectionService (copy), position_attach (copy), charge (copy), outline_rim (copy)
    local Descendants = p102:GetDescendants();
    table.insert(Descendants, p102);

    for _, v in ipairs(Descendants) do
        if v:IsA("RayValue") and CollectionService:HasTag(v, "PositionAttach") then
            position_attach(p101, v);
        end;
    end;

    for _, v in ipairs(Descendants) do
        if v:IsA("Attachment") and CollectionService:HasTag(v, "Charge") then
            task.spawn(charge, p101, v);
        elseif v:IsA("RayValue") and CollectionService:HasTag(v, "OutlineRim") then
            task.spawn(outline_rim, p101, v);
        end;
    end;
end;

function v1.cleanup(p103) -- Line: 299
    for _, v in ipairs(p103.connections) do
        v:Disconnect();
    end;

    for _, v in ipairs(p103.restores) do
        pcall(v);
    end;

    for _, v in ipairs(p103.objects) do
        v:Destroy();
    end;

    table.clear(p103.connections);
    table.clear(p103.restores);
    table.clear(p103.objects);
end;

return v1;