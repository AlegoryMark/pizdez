-- ModuleScript: Emit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/AfterImage/Emit

-- Decompiled with Potassium's decompiler.

local Shared = require(script.Parent.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local _ = Shared.InstanceUtils;
local u1 = {};
local Color3_new_ret = Color3.new(0, 0, 0);
local SmoothPlastic = Enum.Material.SmoothPlastic;
local u2 = {
    Destroy = function() -- Line: 31, Name: Destroy
    end,

    IsAlive = function() -- Line: 31, Name: IsAlive
        return false;
    end
};
local u3 = setmetatable({}, {
    __mode = "k"
});

function u1.ResolveConfig(p4: any, p5: table?) -- Line: 35
    if typeof(p4) ~= "Instance" then
        return p4 or {};
    end;

    local v6 = not p5 and {} or table.clone(p5);
    v6.Model = p4;

    return v6;
end;

local function CollectParts(p7: userdata) -- Line: 44
    local v8 = {};

    for _, child in p7:GetChildren() do
        if child:IsA("BasePart") then
            if child.Transparency < 1 and child.Name ~= "HumanoidRootPart" then
                v8[#v8 + 1] = child;
            end;
        elseif child:IsA("Accessory") then
            local Handle = child:FindFirstChild("Handle");

            if Handle and (Handle:IsA("BasePart") and Handle.Transparency < 1) then
                v8[#v8 + 1] = Handle;
            end;
        end;
    end;

    return v8;
end;

local function Strip(p9: userdata) -- Line: 61
    for _, child in p9:GetChildren() do
        if child:IsA("SpecialMesh") then
            child.TextureId = "";
        else
            child:Destroy();
        end;
    end;

    if p9:IsA("MeshPart") then
        p9.TextureID = "";
    end;

    p9.Anchored = true;
    p9.CanCollide = false;
    p9.CanQuery = false;
    p9.CanTouch = false;
    p9.Massless = true;
    p9.CastShadow = false;
    p9.Reflectance = 0;
end;

local function GetTemplate(p10: userdata) -- Line: 81
    -- upvalues: u3 (copy), CollectParts (copy), Strip (copy)
    local v11 = u3[p10];

    if v11 then
        local v12 = true;

        for _, v in v11.Sources do
            if v.Parent == nil then
                v12 = false;
                break;
            end;
        end;

        if v12 then
            return v11;
        end;
    end;

    local v13 = CollectParts(p10);

    if #v13 == 0 then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "AfterImage";

    for i, v in v13 do
        local v14 = v:Clone();
        Strip(v14);
        v14.Name = tostring(i);
        v14.Parent = Model;
    end;

    local v15 = {
        Rig = Model,
        Sources = v13,
        Pool = {}
    };
    u3[p10] = v15;

    return v15;
end;

local function Acquire(p16: table, p17, p18: any, p19: number) -- Line: 105
    local v20 = table.remove(p16.Pool) or p16.Rig:Clone();

    for _, child in v20:GetChildren() do
        if child:IsA("BasePart") then
            local v21 = tonumber(child.Name);

            if v21 then
                v21 = p16.Sources[v21];
            end;

            if v21 and v21.Parent then
                child.CFrame = v21.CFrame;
            end;

            child.Color = p17;
            child.Material = p18;
            child.Transparency = p19;
        end;
    end;

    return v20;
end;

local function Release(p22: table, p23: userdata) -- Line: 122
    if #p22.Pool >= 24 then
        p23:Destroy();

        return;
    end;

    p23.Parent = nil;
    p22.Pool[#p22.Pool + 1] = p23;
end;

local Thrown = workspace:WaitForChild("Thrown");

function u1.Emit(p24: any, p25: table?) -- Line: 133
    -- upvalues: u1 (copy), u2 (copy), GetTemplate (copy), Color3_new_ret (copy), SmoothPlastic (copy), Acquire (copy), Thrown (copy), TimeUtils (copy)
    local v26 = u1.ResolveConfig(p24, p25);
    local Model = v26.Model;

    if not Model then
        return u2;
    end;

    local u27 = GetTemplate(Model);

    if not u27 then
        return u2;
    end;

    local u28 = v26.StartTransparency or 0.5;
    local v29 = (not v26.FadeTime or v26.FadeTime <= 0) and 0.4 or v26.FadeTime;
    local u30 = Acquire(u27, v26.Color or Color3_new_ret, v26.Material or SmoothPlastic, u28);
    u30.Parent = Thrown;
    local u31 = {};

    for _, child in u30:GetChildren() do
        if child:IsA("BasePart") then
            u31[#u31 + 1] = child;
        end;
    end;

    local u32 = false;
    local u33 = nil;

    local function Teardown() -- Line: 156
        -- upvalues: u32 (ref), u33 (ref), u27 (copy), u30 (copy)
        if u32 then
            return;
        end;

        u32 = true;

        if u33 and u33:IsAlive() then
            u33:Cancel();
        end;

        local v34 = u27;
        local v35 = u30;

        if #v34.Pool >= 24 then
            v35:Destroy();

            return;
        end;

        v35.Parent = nil;
        v34.Pool[#v34.Pool + 1] = v35;
    end;

    u33 = TimeUtils.Tween(v29, function(p36: number) -- Line: 163
        -- upvalues: u28 (copy), u31 (copy), u32 (ref), u33 (ref), u27 (copy), u30 (copy)
        local v37 = u28 + (1 - u28) * p36;

        for _, v in u31 do
            v.Transparency = v37;
        end;

        if p36 >= 1 then
            if u32 then
                return;
            end;

            u32 = true;

            if u33 and u33:IsAlive() then
                u33:Cancel();
            end;

            local v38 = u27;
            local v39 = u30;

            if #v38.Pool >= 24 then
                v39:Destroy();

                return;
            end;

            v39.Parent = nil;
            v38.Pool[#v38.Pool + 1] = v39;
        end;
    end);

    return {
        Destroy = function(p40) -- Line: 174, Name: Destroy
            -- upvalues: u32 (ref), u33 (ref), u27 (copy), u30 (copy)
            if u32 then
                return;
            end;

            u32 = true;

            if u33 and u33:IsAlive() then
                u33:Cancel();
            end;

            local v41 = u27;
            local v42 = u30;

            if #v41.Pool >= 24 then
                v42:Destroy();

                return;
            end;

            v42.Parent = nil;
            v41.Pool[#v41.Pool + 1] = v42;
        end,

        IsAlive = function(p43) -- Line: 175, Name: IsAlive
            -- upvalues: u32 (ref)
            return not u32;
        end
    };
end;

return u1;