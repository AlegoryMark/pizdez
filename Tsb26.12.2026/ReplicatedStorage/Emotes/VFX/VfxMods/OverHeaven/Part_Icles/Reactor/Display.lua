-- ModuleScript: Display
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Display

-- Decompiled with Potassium's decompiler.

local EngineAttr = require(script.Parent.Parent.EngineAttr);
local Index = require(script.Parent.Index);
local u3 = {
    travels = function(p1) -- Line: 43, Name: travels
        if p1:IsA("BasePart") or p1:FindFirstChildWhichIsA("BasePart", true) then
            return false;
        end;

        if p1:IsA("JointInstance") or (p1:IsA("Constraint") or (p1:IsA("WeldConstraint") or p1:IsA("NoCollisionConstraint"))) then
            return false;
        end;

        if p1:IsA("LuaSourceContainer") or p1:IsA("ValueBase") then
            return false;
        end;

        return p1.Name ~= "PartIcleProperties" and not p1:GetAttribute("Transformed") and true or false;
    end,

    cracked = function(p2) -- Line: 60, Name: cracked
        return p2.strike ~= nil and true or p2.fixed == true;
    end
};

local function carryTextures(p4, p5) -- Line: 68
    -- upvalues: EngineAttr (copy)
    local cut = p5.cut;

    if not cut or (p5.fixed or (cut.face.axis ~= "Y" or cut.face.side ~= 1)) then
        return;
    end;

    local part = p5.part;
    local v6 = part.CFrame:PointToObjectSpace(p5.rest.Position);

    for _, child in ipairs(part:GetChildren()) do
        if child:IsA("Texture") and child.Face == Enum.NormalId.Top then
            local v7 = child:Clone();
            v7.OffsetStudsU = child.OffsetStudsU + part.Size.X / 2 - (v6.X + p5.halfExt.X);
            v7.OffsetStudsV = child.OffsetStudsV + part.Size.Z / 2 - (v6.Z + p5.halfExt.Z);
            EngineAttr.writeProp(v7, "LocalTransparencyModifier", 0);
            v7.Parent = p4;
        end;
    end;
end;

local function makeShard(p8) -- Line: 88
    -- upvalues: carryTextures (copy)
    local part = p8.part;
    local v9 = p8.shard:Clone();
    v9.Color = part.Color;

    if p8.fixed then
        v9.Color = Color3.new(part.Color.R * 0.6, part.Color.G * 0.6, part.Color.B * 0.6);
    end;

    v9.Material = part.Material;
    v9.MaterialVariant = part.MaterialVariant;
    v9.Transparency = part.Transparency;
    v9.Reflectance = part.Reflectance;
    v9.Archivable = false;
    v9.Anchored = true;
    v9.CanCollide = false;
    v9.CanQuery = false;
    v9.CanTouch = false;
    v9.Locked = true;
    v9:SetAttribute("_PartIcleEmit", true);
    carryTextures(v9, p8);

    return v9;
end;

local function makeStandIn(p10) -- Line: 110
    -- upvalues: makeShard (copy), Index (copy), u3 (copy)
    if p10.shard then
        return makeShard(p10);
    end;

    local part = p10.part;
    local Instance_fromExisting_ret = Instance.fromExisting(part);
    Instance_fromExisting_ret.Archivable = false;
    Instance_fromExisting_ret.Anchored = true;
    Instance_fromExisting_ret.CanCollide = false;
    Instance_fromExisting_ret.CanQuery = false;
    Instance_fromExisting_ret.CanTouch = false;
    Instance_fromExisting_ret.Locked = true;
    Index.unmark(Instance_fromExisting_ret);
    Instance_fromExisting_ret:SetAttribute("_PartIcleEmit", true);

    if p10.blockSize then
        Instance_fromExisting_ret.Size = p10.blockSize;

        return Instance_fromExisting_ret;
    end;

    for _, child in ipairs(part:GetChildren()) do
        if u3.travels(child) then
            local v11 = child:Clone();

            if v11 then
                v11.Parent = Instance_fromExisting_ret;
            end;
        end;
    end;

    return Instance_fromExisting_ret;
end;

local function setLocalHidden(p12, p13) -- Line: 142
    -- upvalues: EngineAttr (copy)
    local v14 = p13 and 1 or 0;
    EngineAttr.writeProp(p12, "LocalTransparencyModifier", v14);

    for _, child in ipairs(p12:GetChildren()) do
        if child:IsA("Decal") then
            EngineAttr.writeProp(child, "LocalTransparencyModifier", v14);
        end;
    end;
end;

function u3.hide(p15, p16, p17) -- Line: 157
    -- upvalues: setLocalHidden (copy), EngineAttr (copy)
    if not p16 then
        setLocalHidden(p15, true);

        return true;
    end;

    local v18 = {
        Transparency = p15.Transparency,
        CanCollide = p15.CanCollide,
        CanQuery = p15.CanQuery
    };
    EngineAttr.writeProp(p15, "Transparency", 1);

    if p17 then
        return v18;
    end;

    EngineAttr.writeProp(p15, "CanCollide", false);
    EngineAttr.writeProp(p15, "CanQuery", false);

    return v18;
end;

function u3.show(p19, p20, p21) -- Line: 173
    -- upvalues: setLocalHidden (copy), EngineAttr (copy)
    if not p19.Parent then
        return;
    end;

    if not p20 then
        setLocalHidden(p19, false);

        return;
    end;

    EngineAttr.writeProp(p19, "Transparency", p21.Transparency);
    EngineAttr.writeProp(p19, "CanCollide", p21.CanCollide);
    EngineAttr.writeProp(p19, "CanQuery", p21.CanQuery);
end;

function u3.unhide(p22) -- Line: 189
    -- upvalues: setLocalHidden (copy)
    setLocalHidden(p22, false);
end;

function u3.new(u23, u24, u25, u26) -- Line: 196
    -- upvalues: u3 (copy), makeStandIn (copy)
    local u27 = {};
    local u28 = {};
    local u29 = 0;
    local u30 = {};
    local u31 = {};
    local u32 = nil;

    for _, v in ipairs(u23) do
        if v.standOffset then
            u32 = {};
            break;
        end;
    end;

    local function hideOriginal(p33, p34) -- Line: 213
        -- upvalues: u26 (copy), u30 (copy), u3 (ref), u25 (copy)
        if u26 or u30[p33] then
            return;
        end;

        u30[p33] = u3.hide(p33, u25, p34);
    end;

    local function showOriginal(p35) -- Line: 220
        -- upvalues: u30 (copy), u3 (ref), u25 (copy)
        local v36 = u30[p35];

        if not v36 then
            return;
        end;

        u30[p35] = nil;
        u3.show(p35, u25, v36);
    end;

    local function place(p37) -- Line: 229
        -- upvalues: u23 (copy), makeStandIn (ref), u24 (copy), u31 (copy)
        local v38 = u23[p37];
        local v39 = makeStandIn(v38);

        if v38.standOffset then
            v39.CFrame = v38.rest * v38.standOffset;
        else
            v39.CFrame = v38.rest;
        end;

        v39.Parent = u24;
        u31[p37] = v39;
    end;

    function u27.wake(p40) -- Line: 242
        -- upvalues: u23 (copy), u31 (copy), makeStandIn (ref), u24 (copy), u3 (ref), u26 (copy), u30 (copy), u25 (copy)
        local v41 = u23[p40];
        local v42 = 0;

        if v41.siblings then
            for _, v in ipairs(v41.siblings) do
                if not u31[v] then
                    local v43 = u23[v];
                    local v44 = makeStandIn(v43);

                    if v43.standOffset then
                        v44.CFrame = v43.rest * v43.standOffset;
                    else
                        v44.CFrame = v43.rest;
                    end;

                    v44.Parent = u24;
                    u31[v] = v44;
                    v42 = v42 + 1;
                end;
            end;
        elseif not u31[p40] then
            local v45 = u23[p40];
            local v46 = makeStandIn(v45);

            if v45.standOffset then
                v46.CFrame = v45.rest * v45.standOffset;
            else
                v46.CFrame = v45.rest;
            end;

            v46.Parent = u24;
            u31[p40] = v46;
            v42 = 1;
        end;

        local part = v41.part;
        local v47 = u3.cracked(v41);

        if not u26 then
            if u30[part] then
                return v42;
            end;

            u30[part] = u3.hide(part, u25, v47);
        end;

        return v42;
    end;

    function u27.move(p48, p49, p50) -- Line: 262
        -- upvalues: u28 (copy), u31 (copy), u29 (ref), u32 (ref), u23 (copy)
        for i = 1, p50 do
            u28[i] = u31[p48[i]];
            local _ = i;
        end;

        for i = p50 + 1, u29 do
            u28[i] = nil;
            local _ = i;
        end;

        if u32 then
            for i = 1, p50 do
                local standOffset = u23[p48[i]].standOffset;
                local v51;

                if standOffset then
                    u32[i] = p49[i] * standOffset;
                    v51 = i;
                else
                    u32[i] = p49[i];
                    v51 = i;
                end;
            end;

            for i = p50 + 1, u29 do
                u32[i] = nil;
                local _ = i;
            end;

            p49 = u32;
        end;

        u29 = p50;
        workspace:BulkMoveTo(u28, p49, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    function u27.drop(p52) -- Line: 287
        -- upvalues: u31 (copy)
        local v53 = u31[p52];

        if v53 then
            v53:Destroy();
            u31[p52] = nil;
        end;
    end;

    function u27.restore(p54) -- Line: 296
        -- upvalues: u23 (copy), u27 (copy), u30 (copy), u3 (ref), u25 (copy)
        local v55 = u23[p54];

        if v55.siblings then
            for _, v in ipairs(v55.siblings) do
                u27.drop(v);
            end;
        else
            u27.drop(p54);
        end;

        local part = v55.part;
        local v56 = u30[part];

        if not v56 then
            return;
        end;

        u30[part] = nil;
        u3.show(part, u25, v56);
    end;

    function u27.clear() -- Line: 308
        -- upvalues: u31 (copy), u30 (copy), u3 (ref), u25 (copy)
        for i, v in pairs(u31) do
            v:Destroy();
            u31[i] = nil;
        end;

        for i in pairs(table.clone(u30)) do
            local v57 = u30[i];

            if v57 then
                u30[i] = nil;
                u3.show(i, u25, v57);
            end;
        end;
    end;

    function u27.original(p58) -- Line: 319
        -- upvalues: u23 (copy)
        return u23[p58].part;
    end;

    return u27;
end;

return u3;