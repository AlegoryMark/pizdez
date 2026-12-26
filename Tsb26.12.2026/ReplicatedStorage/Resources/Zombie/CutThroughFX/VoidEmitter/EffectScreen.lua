-- ModuleScript: EffectScreen
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectScreen

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local EffectMath = require(script.Parent.EffectMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Driven = require(script.Parent.Runtime.Driven);
local Get = Attributes.Get;
local u14 = {
    OriginKey = "ScreenLockOrigin",
    SizeKey = "ScreenLockSize",

    Follows = function(p1) -- Line: 14, Name: Follows
        return p1:GetAttribute("LockToScreen") ~= false;
    end,

    Lockable = function(p2) -- Line: 17, Name: Lockable
        if p2:IsA("BasePart") then
            return typeof(p2:GetAttribute("LockToScreen")) == "boolean" and true or p2:HasTag("ScreenEffect");
        end;

        return false;
    end,

    Placement = function(p3, p4) -- Line: 25, Name: Placement
        -- upvalues: EffectMath (copy), Get (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return nil, nil;
        end;

        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local math_max_ret = math.max(0.01, EffectMath.Number(p3, "PartDistance", 1.5));
        local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView * 0.5);
        local v5 = math.tan(math_rad_ret) * 2 * math_max_ret;
        local v6 = Get(p3, "PartScale");

        if typeof(v6) == "Vector2" then
            v6 = Vector3.new(v6.X, v6.Y, 1);
        end;

        local v7 = typeof(v6) ~= "Vector3" and Vector3.new(1, 1, 1) or v6;
        local v8 = Get(p3, "OffsetPosition");
        local v9 = typeof(v8) ~= "Vector3" and Vector3.new(0, 0, 0) or v8;
        local v10 = Get(p3, "OffsetRotation");
        local v11 = typeof(v10) ~= "Vector3" and Vector3.new(0, 0, 0) or v10;
        local Size = EffectMath.Size;
        local v12 = v5 * ViewportSize.X / math.max(1, ViewportSize.Y);
        local v13 = Size(Vector3.new(v12, v5, p4) * v7);

        return workspace_CurrentCamera.CFrame * CFrame.new(v9 + Vector3.new(0, 0, -math_max_ret)) * EffectMath.Rotation(v11), v13;
    end
};
local u15 = {};
local u16 = {};
local u17 = nil;

local function runFollowers() -- Line: 56
    -- upvalues: u15 (copy)
    for _, v in u15 do
        pcall(v);
    end;
end;

local function dropCamera() -- Line: 61
    -- upvalues: u16 (copy)
    for _, v in u16 do
        v:Disconnect();
    end;

    table.clear(u16);
end;

local function watchCamera() -- Line: 67
    -- upvalues: u16 (copy), u15 (copy), runFollowers (copy)
    for _, v in u16 do
        v:Disconnect();
    end;

    table.clear(u16);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera or next(u15) == nil then
        return;
    end;

    for _, v in { "CFrame", "FieldOfView", "ViewportSize" } do
        local PropertyChangedSignal = workspace_CurrentCamera:GetPropertyChangedSignal(v);
        table.insert(u16, PropertyChangedSignal:Connect(runFollowers));
    end;
end;

function u14.Follow(u18, u19) -- Line: 77
    -- upvalues: u15 (copy), EffectMath (copy), u17 (ref), watchCamera (copy)
    local v20 = next(u15) == nil;
    u15[u18] = u19;
    EffectMath.OnRender(u18, function() -- Line: 80
        -- upvalues: u15 (ref), u18 (copy), u19 (copy)
        if u15[u18] ~= u19 then
            return false;
        end;

        u19();

        return true;
    end, true);

    if v20 then
        u17 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
        watchCamera();
    end;
end;

function u14.Unfollow(p21) -- Line: 92
    -- upvalues: u15 (copy), u16 (copy), u17 (ref)
    if u15[p21] == nil then
        return;
    end;

    u15[p21] = nil;

    if next(u15) ~= nil then
        return;
    end;

    for _, v in u16 do
        v:Disconnect();
    end;

    table.clear(u16);

    if u17 then
        u17:Disconnect();
        u17 = nil;
    end;
end;

local u22 = setmetatable({}, {
    __mode = "k"
});
local u23 = {
    "CFrame",
    "Size",
    "Locked",
    "@" .. u14.OriginKey,
    "@" .. u14.SizeKey
};

local function place(p24, p25) -- Line: 110
    -- upvalues: u14 (copy)
    local v26, v27 = u14.Placement(p24, p25.size.Z);

    if not v26 then
        return;
    end;

    if p24.Size ~= v27 then
        p24.Size = v27;
    end;

    if p24.CFrame ~= v26 then
        p24.CFrame = v26;
    end;
end;

function u14.Locked(p28) -- Line: 122
    -- upvalues: u22 (copy)
    return u22[p28] ~= nil;
end;

function u14.Lock(u29) -- Line: 125
    -- upvalues: u22 (copy), u14 (copy), u23 (copy), Driven (copy), RunService (copy)
    local u30 = u22[u29];

    if not u30 then
        local Attribute = u29:GetAttribute(u14.OriginKey);
        local Attribute2 = u29:GetAttribute(u14.SizeKey);
        local v31 = {
            count = 0
        };

        if typeof(Attribute) ~= "CFrame" then
            Attribute = u29.CFrame;
        end;

        v31.frame = Attribute;

        if typeof(Attribute2) ~= "Vector3" then
            Attribute2 = u29.Size;
        end;

        v31.size = Attribute2;
        v31.locked = u29.Locked;
        u30 = v31;
        u22[u29] = u30;

        for _, v in u23 do
            Driven.Begin(u29, v);
        end;

        pcall(function() -- Line: 139
            -- upvalues: u29 (copy), u14 (ref), u30 (ref), RunService (ref)
            u29:SetAttribute(u14.OriginKey, u30.frame);
            u29:SetAttribute(u14.SizeKey, u30.size);

            if not RunService:IsRunning() then
                u29.Locked = true;
            end;
        end);
        local v32, v33 = u14.Placement(u29, u30.size.Z);

        if v32 then
            if u29.Size ~= v33 then
                u29.Size = v33;
            end;

            if u29.CFrame ~= v32 then
                u29.CFrame = v32;
            end;
        end;

        u14.Follow(u29, function() -- Line: 147
            -- upvalues: u22 (ref), u29 (copy), u30 (ref), u14 (ref)
            if u22[u29] == u30 and u29.Parent then
                local v34 = u29;
                local v35, v36 = u14.Placement(v34, u30.size.Z);

                if not v35 then
                    return;
                end;

                if v34.Size ~= v36 then
                    v34.Size = v36;
                end;

                if v34.CFrame ~= v35 then
                    v34.CFrame = v35;
                end;
            end;
        end);
    end;

    u30.count = u30.count + 1;
    local u37 = false;

    return function() -- Line: 155
        -- upvalues: u37 (ref), u30 (ref), u22 (ref), u29 (copy), u14 (ref), u23 (ref), Driven (ref)
        if u37 then
            return;
        end;

        u37 = true;
        local v38 = u30;
        v38.count = v38.count - 1;

        if u30.count > 0 or u22[u29] ~= u30 then
            return;
        end;

        u22[u29] = nil;
        u14.Unfollow(u29);
        pcall(function() -- Line: 166
            -- upvalues: u29 (ref), u30 (ref), u14 (ref)
            u29.Size = u30.size;
            u29.CFrame = u30.frame;
            u29.Locked = u30.locked;
            u29:SetAttribute(u14.OriginKey, nil);
            u29:SetAttribute(u14.SizeKey, nil);
        end);
        task.defer(function() -- Line: 173
            -- upvalues: u23 (ref), Driven (ref), u29 (ref)
            for _, v in u23 do
                Driven.End(u29, v);
            end;
        end);
    end;
end;

function u14.RestoreStale(u39) -- Line: 180
    -- upvalues: u22 (copy), u14 (copy)
    if u22[u39] or not u39:IsA("BasePart") then
        return;
    end;

    local Attribute = u39:GetAttribute(u14.OriginKey);

    if typeof(Attribute) ~= "CFrame" then
        return;
    end;

    local Attribute2 = u39:GetAttribute(u14.SizeKey);
    pcall(function() -- Line: 189
        -- upvalues: Attribute2 (copy), u39 (copy), Attribute (copy), u14 (ref)
        if typeof(Attribute2) == "Vector3" then
            u39.Size = Attribute2;
        end;

        u39.CFrame = Attribute;
        u39:SetAttribute(u14.OriginKey, nil);
        u39:SetAttribute(u14.SizeKey, nil);
    end);
end;

return u14;