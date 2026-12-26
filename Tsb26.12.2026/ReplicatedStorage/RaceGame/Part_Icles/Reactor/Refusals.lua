-- ModuleScript: Refusals
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Reactor/Refusals

-- Decompiled with Potassium's decompiler.

local Log = require(script.Parent.Parent.Log);
local v1 = {};
local u2 = {};
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = {};
local u5 = {};
local u6 = 0;

local function contentObject(p7) -- Line: 46
    return p7.MeshContent.Object;
end;

local function meshOf(p8) -- Line: 50
    -- upvalues: contentObject (copy)
    if not p8:IsA("MeshPart") then
        return nil;
    end;

    local MeshId = p8.MeshId;

    if MeshId ~= nil and MeshId ~= "" then
        return MeshId;
    end;

    local success, result = pcall(contentObject, p8);

    if success then
        return result;
    end;

    return nil;
end;

function v1.notSolid(p9) -- Line: 65
    return string.find(p9, "manifold", 1, true) ~= nil;
end;

local function verdictOf(p10) -- Line: 70
    -- upvalues: u2 (copy), u3 (copy)
    local v11 = u2[p10];

    if not v11 then
        if u3[p10] then
            return true;
        end;

        v11 = nil;
    end;

    return v11;
end;

local function tell(p12, p13) -- Line: 74
    -- upvalues: contentObject (copy), u4 (copy), Log (copy)
    local v14;

    if p12:IsA("MeshPart") then
        v14 = p12.MeshId;

        if v14 == nil or v14 == "" then
            local v15;
            v15, v14 = pcall(contentObject, p12);

            if not v15 then
                v14 = nil;
            end;
        end;
    else
        v14 = nil;
    end;

    local v16 = v14 or "part:" .. p12:GetFullName();

    if u4[v16] then
        return;
    end;

    u4[v16] = true;
    local v17 = string.find(p13, "manifold", 1, true) ~= nil and " A mesh must be a closed solid to be cut." or "";
    Log.warn(string.format("[Part-Icles] Reactor: the engine will not cut %s (%s), so it moves whole.%s", p12:GetFullName(), p13, v17));
end;

local function settle(p18, p19) -- Line: 87
    -- upvalues: u2 (copy), u3 (copy)
    local v20 = u2[p18] or (u3[p18] and true or nil);

    if type(v20) == "string" then
        return;
    end;

    if p19 == true and type(p18) ~= "string" then
        u2[p18] = nil;
        u3[p18] = true;
    else
        u2[p18] = p19;
    end;

    if type(v20) == "table" then
        for _, v in ipairs(v20) do
            v();
        end;
    end;
end;

function v1.refused(p21) -- Line: 105
    -- upvalues: contentObject (copy), u2 (copy), u3 (copy)
    local v22;

    if p21:IsA("MeshPart") then
        v22 = p21.MeshId;

        if v22 == nil or v22 == "" then
            local v23;
            v23, v22 = pcall(contentObject, p21);

            if not v23 then
                v22 = nil;
            end;
        end;
    else
        v22 = nil;
    end;

    local v24;

    if v22 == nil then
        v24 = false;
    else
        v24 = type(u2[v22] or (u3[v22] and true or nil)) == "string";
    end;

    return v24;
end;

function v1.cut(p25) -- Line: 110
    -- upvalues: contentObject (copy), settle (copy)
    local v26;

    if p25:IsA("MeshPart") then
        v26 = p25.MeshId;

        if v26 == nil or v26 == "" then
            local v27;
            v27, v26 = pcall(contentObject, p25);

            if not v27 then
                v26 = nil;
            end;
        end;
    else
        v26 = nil;
    end;

    if v26 then
        settle(v26, true);
    end;
end;

function v1.refuse(p28, p29) -- Line: 117
    -- upvalues: contentObject (copy), settle (copy), tell (copy)
    local v30;

    if p28:IsA("MeshPart") then
        v30 = p28.MeshId;

        if v30 == nil or v30 == "" then
            local v31;
            v31, v30 = pcall(contentObject, p28);

            if not v31 then
                v30 = nil;
            end;
        end;
    else
        v30 = nil;
    end;

    if v30 and string.find(p29, "manifold", 1, true) ~= nil then
        settle(v30, p29);
    end;

    tell(p28, p29);
end;

function v1.explain(p32) -- Line: 125
    -- upvalues: contentObject (copy), u2 (copy), u3 (copy), tell (copy)
    local v33;

    if p32:IsA("MeshPart") then
        v33 = p32.MeshId;

        if v33 == nil or v33 == "" then
            local v34;
            v34, v33 = pcall(contentObject, p32);

            if not v34 then
                v33 = nil;
            end;
        end;
    else
        v33 = nil;
    end;

    if v33 then
        v33 = u2[v33] or (u3[v33] and true or nil);
    end;

    if type(v33) == "string" then
        tell(p32, v33);
    end;
end;

local function judgeWaiting(p35) -- Line: 133
    -- upvalues: u5 (copy), contentObject (copy), settle (copy), u6 (ref)
    while #u5 > 0 do
        local table_remove_ret = table.remove(u5, 1);
        local v36;

        if table_remove_ret:IsA("MeshPart") then
            v36 = table_remove_ret.MeshId;

            if v36 == nil or v36 == "" then
                local v37;
                v37, v36 = pcall(contentObject, table_remove_ret);

                if not v37 then
                    v36 = nil;
                end;
            end;
        else
            v36 = nil;
        end;

        local Instance_fromExisting_ret = Instance.fromExisting(table_remove_ret);
        Instance_fromExisting_ret.Archivable = true;
        Instance_fromExisting_ret.Anchored = true;
        local CFrame = Instance_fromExisting_ret.CFrame;
        local v38 = Instance_fromExisting_ret.Size / 4;
        local v39, v40 = p35(Instance_fromExisting_ret, { CFrame:PointToWorldSpace(v38), CFrame:PointToWorldSpace(-v38) });
        Instance_fromExisting_ret:Destroy();

        for _, v in ipairs(v39 or {}) do
            v.Instance:Destroy();
        end;

        if v36 then
            if v40 and string.find(v40, "manifold", 1, true) ~= nil then
                settle(v36, v40);
            else
                settle(v36, true);
            end;
        end;
    end;

    u6 = u6 - 1;
end;

function v1.judge(p41, p42, p43) -- Line: 158
    -- upvalues: contentObject (copy), u2 (copy), u3 (copy), u5 (copy), u6 (ref), judgeWaiting (copy)
    local v44;

    if p41:IsA("MeshPart") then
        v44 = p41.MeshId;

        if v44 == nil or v44 == "" then
            local v45;
            v45, v44 = pcall(contentObject, p41);

            if not v45 then
                v44 = nil;
            end;
        end;
    else
        v44 = nil;
    end;

    local v46;

    if v44 then
        v46 = u2[v44] or (u3[v44] and true or nil);
    else
        v46 = nil;
    end;

    if type(v46) == "table" then
        if p43 then
            table.insert(v46, p43);
        end;

        return;
    end;

    if not v44 or v46 ~= nil then
        if p43 then
            p43();
        end;

        return;
    end;

    u2[v44] = { p43 };
    table.insert(u5, p41);

    if u6 < 2 then
        u6 = u6 + 1;
        task.spawn(judgeWaiting, p42);
    end;
end;

return v1;