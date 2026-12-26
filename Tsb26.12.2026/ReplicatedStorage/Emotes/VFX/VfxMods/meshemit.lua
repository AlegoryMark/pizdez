-- ModuleScript: meshemit
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/meshemit

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

local function getTweenData(p1, p2) -- Line: 10
    if typeof(p2) ~= "string" then
        return;
    end;

    local Attribute = p1:GetAttribute("Duration");

    if typeof(Attribute) ~= "number" then
        return;
    end;

    local Attribute2 = p1:GetAttribute(p2);

    if typeof(Attribute2) ~= "string" then
        return;
    end;

    local string_split_ret = string.split(Attribute2, ",");

    if typeof(string_split_ret[1]) == "string" and typeof(string_split_ret[2]) == "string" then
        return TweenInfo.new(Attribute, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection[string_split_ret[2]]);
    end;

    if typeof(string_split_ret[1]) == "string" and typeof(string_split_ret[2]) ~= "string" then
        return TweenInfo.new(Attribute, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection.In);
    end;

    if typeof(string_split_ret[1]) ~= "string" and typeof(string_split_ret[2]) == "string" then
        return TweenInfo.new(Attribute, Enum.EasingStyle.Linear, Enum.EasingDirection[string_split_ret[2]]);
    end;

    if typeof(string_split_ret[1]) ~= "string" and typeof(string_split_ret[2]) ~= "string" then
        return TweenInfo.new(Attribute, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
    end;
end;

local TweenInfo_new_ret = TweenInfo.new(0);

return function(u3: userdata) -- Line: 38
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), getTweenData (copy)
    if not u3:FindFirstChild("End") then
        warn("Goal is not defined.");

        return;
    end;

    local v4 = tonumber(u3:GetAttribute("StartTransparency")) or 0;

    if typeof(v4) == "number" then
        if u3.Start:IsA("MeshPart") then
            TweenService:Create(u3.Start, TweenInfo_new_ret, {
                Transparency = v4
            }):Play();
            u3.Start.Transparency = v4;
        elseif u3.Start:IsA("BasePart") and u3.Start:FindFirstChild("Decal") then
            TweenService:Create(u3.Start.Decal, TweenInfo_new_ret, {
                Transparency = v4
            }):Play();
            u3.Start.Decal.Transparency = v4;
        end;
    end;

    u3.Parent = workspace.CurrentCamera;
    local v5 = tonumber(u3:GetAttribute("Duration")) or 0.1;
    task.delay(v5, function() -- Line: 64
        -- upvalues: u3 (copy)
        u3:Destroy();
    end);
    local v6 = {};
    local v7 = getTweenData(u3, "Part_TweenParams");

    if typeof(v7) == "TweenInfo" then
        local v8 = TweenService:Create(u3.Start, v7, {
            Transparency = 1,
            CFrame = u3.End.CFrame,
            Size = u3.End.Size
        });
        table.insert(v6, v8);
    end;

    local v9 = getTweenData(u3, "Mesh_TweenParams");

    if typeof(v9) == "TweenInfo" and (u3.Start:FindFirstChild("Mesh") and u3.End:FindFirstChild("Mesh")) then
        local v10 = TweenService:Create(u3.Start.Mesh, v9, {
            Scale = u3.End.Mesh.Scale
        });
        table.insert(v6, v10);
    end;

    local v11 = getTweenData(u3, "Decal_TweenParams");

    if typeof(v11) == "TweenInfo" and u3.Start:FindFirstChild("Decal") then
        local v12 = TweenService:Create(u3.Start.Decal, v11, {
            Transparency = 1
        });
        table.insert(v6, v12);
    end;

    for _, v in pairs(v6) do
        v:Play();
    end;
end;