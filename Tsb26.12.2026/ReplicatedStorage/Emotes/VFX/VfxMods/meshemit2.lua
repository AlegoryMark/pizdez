-- ModuleScript: meshemit2
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/meshemit2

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

return function(u3: userdata, p4: any) -- Line: 38
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), getTweenData (copy)
    if not u3:FindFirstChild("End") then
        return;
    end;

    local v5 = tonumber(u3:GetAttribute("StartTransparency")) or 0;

    if typeof(v5) == "number" then
        if u3.Start:IsA("MeshPart") then
            TweenService:Create(u3.Start, TweenInfo_new_ret, {
                Transparency = v5
            }):Play();
            u3.Start.Transparency = v5;
        elseif u3.Start:IsA("BasePart") and u3.Start:FindFirstChild("Decal") then
            TweenService:Create(u3.Start.Decal, TweenInfo_new_ret, {
                Transparency = v5
            }):Play();
            u3.Start.Decal.Transparency = v5;
        end;
    end;

    u3.Parent = workspace.CurrentCamera;
    local v6 = tonumber(u3:GetAttribute("Duration")) or 0.1;
    task.delay(v6, function() -- Line: 64
        -- upvalues: u3 (copy)
        u3:Destroy();
    end);
    local v7 = {};
    local v8 = getTweenData(u3, "Part_TweenParams");

    if typeof(v8) == "TweenInfo" then
        local v9 = TweenService:Create(u3.Start, v8, {
            Transparency = 1,
            CFrame = p4,
            Size = u3.End.Size
        });
        table.insert(v7, v9);
    end;

    local v10 = getTweenData(u3, "Mesh_TweenParams");

    if typeof(v10) == "TweenInfo" and (u3.Start:FindFirstChild("Mesh") and u3.End:FindFirstChild("Mesh")) then
        local v11 = TweenService:Create(u3.Start.Mesh, v10, {
            Scale = u3.End.Mesh.Scale
        });
        table.insert(v7, v11);
    end;

    local v12 = getTweenData(u3, "Decal_TweenParams");

    if typeof(v12) == "TweenInfo" and u3.Start:FindFirstChild("Decal") then
        local v13 = TweenService:Create(u3.Start.Decal, v12, {
            Transparency = 1
        });
        table.insert(v7, v13);
    end;

    for _, v in pairs(v7) do
        v:Play();
    end;
end;