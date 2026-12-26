-- ModuleScript: MeshEmitV2
-- Path: ReplicatedStorage/VfxUtils/MeshEmitV2

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function getTweenData(p1: userdata, p2: number, p3: string, p4: any) -- Line: 3
    local Attribute = p1:GetAttribute(p3 .. "_TweenParams");
    local v5 = {
        { "TweenStyle", p4 },
        { "TweenDirection", Enum.EasingDirection.Out }
    };
    local u6 = {};

    if typeof(Attribute) == "string" then
        local v7 = { Attribute:match("(%a+),(%a+)") };

        for i = 1, 2 do
            local u8 = v7[i];
            local v9 = v5[i];
            local u10 = v9[1];
            local v11 = v9[2];
            local v12;

            if u8 then
                if pcall(function() -- Line: 29
                    -- upvalues: u6 (copy), u10 (copy), u8 (copy)
                    u6[u10] = Enum[u10][u8];
                end) then
                    v12 = i;
                else
                    u6[u10] = v11;
                    v12 = i;
                end;
            else
                u6[u10] = v11;
                v12 = i;
            end;
        end;
    else
        for _, v in v5 do
            u6[v[1]] = v[2];
        end;
    end;

    return TweenInfo.new(p2, u6.TweenStyle, u6.TweenDirection);
end;

local function emitMeshOnce(p13: userdata) -- Line: 50
    -- upvalues: TweenService (copy), getTweenData (copy)
    if not (p13 and p13.Parent) then
        return;
    end;

    local End = p13.Parent:FindFirstChild("End");

    if not End then
        warn("Goal is not defined.");

        return;
    end;

    local v14 = p13.Parent:GetAttribute("RotationX") or NumberRange.new(0, 0);
    local v15 = p13.Parent:GetAttribute("RotationY") or NumberRange.new(0, 0);
    local v16 = p13.Parent:GetAttribute("RotationZ") or NumberRange.new(0, 0);
    local v17 = tonumber(p13.Parent:GetAttribute("StartTransparency")) or 0;
    local v18 = tonumber(p13.Parent:GetAttribute("Duration")) or 0.1;
    local Random_new_ret = Random.new(math.random(1, 2000000));
    local CFrame_Angles = CFrame.Angles;
    local v19 = Random_new_ret:NextNumber(v14.Min, v14.Max);
    local math_rad_ret = math.rad(v19);
    local v20 = Random_new_ret:NextNumber(v15.Min, v15.Max);
    local math_rad_ret2 = math.rad(v20);
    local v21 = Random_new_ret:NextNumber(v16.Min, v16.Max);
    local v22 = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v21)));
    local v23 = p13:Clone();
    v23.CFrame = v23.CFrame * v22;

    if v23:IsA("MeshPart") then
        v23.Transparency = v17;
    elseif v23:IsA("BasePart") and v23:FindFirstChildOfClass("Decal") then
        v23.Transparency = 1;
    end;

    v23.Parent = workspace.CurrentCamera;

    if v23:FindFirstChildOfClass("Decal") then
        TweenService:Create(v23, getTweenData(p13.Parent, v18, "Part", Enum.EasingStyle.Cubic), {
            Size = End.Size,
            CFrame = End.CFrame * v22
        }):Play();
    else
        TweenService:Create(v23, getTweenData(p13.Parent, v18, "Part", Enum.EasingStyle.Cubic), {
            Transparency = 1,
            Size = End.Size,
            CFrame = End.CFrame * v22
        }):Play();
    end;

    local v24 = v23:FindFirstChildOfClass("SpecialMesh");
    local v25 = End:FindFirstChildOfClass("SpecialMesh");

    if v24 and v25 then
        TweenService:Create(v24, getTweenData(p13.Parent, v18, "Mesh", Enum.EasingStyle.Sine), {
            Scale = v25.Scale
        }):Play();
    end;

    local v26 = v23:FindFirstChildOfClass("Decal");
    local v27 = End:FindFirstChildOfClass("Decal");

    if v26 and v27 then
        v26.Transparency = v17;
        TweenService:Create(v26, getTweenData(p13.Parent, v18, "Decal", Enum.EasingStyle.Cubic), {
            Transparency = v27.Transparency,
            Color3 = v27.Color3
        }):Play();
    end;

    task.delay(v18, v23.Destroy, v23);
end;

return function(u28: userdata) -- Line: 120
    -- upvalues: emitMeshOnce (copy)
    local u29 = u28.Parent:GetAttribute("EnabledDuration") or 0;
    local u30 = u28.Parent:GetAttribute("MeshRate") or 0;

    if u29 <= 0 or u30 <= 0 then
        emitMeshOnce(u28);

        return;
    end;

    local u31 = tick();
    task.spawn(function() -- Line: 126
        -- upvalues: u31 (copy), u29 (copy), emitMeshOnce (ref), u28 (copy), u30 (copy)
        while tick() - u31 <= u29 do
            emitMeshOnce(u28);
            task.wait(1 / u30);
        end;
    end);
end;