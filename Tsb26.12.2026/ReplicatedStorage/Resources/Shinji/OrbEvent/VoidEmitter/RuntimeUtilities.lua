-- ModuleScript: RuntimeUtilities
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/RuntimeUtilities

-- Decompiled with Potassium's decompiler.

local Targets = require(script.Parent.Targets);
local Schema = require(script.Parent.Runtime.Schema);
local Transforms = require(script.Parent.Transforms);
local NativeData = require(script.Parent.NativeData);
local UtilityOps = require(script.Parent.UtilityOps);
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local PartCache = require(script.Parent.Runtime.PartCache);
local TimeScale = require(script.Parent.Runtime.TimeScale);
local v8 = {
    resize = function(p1, p2) -- Line: 14, Name: resize
        -- upvalues: Transforms (copy), Targets (copy)
        return Transforms.Plan(Transforms.Resolve(Targets.Arguments(p1)), "Resize", p2)();
    end,

    retime = function(p3, p4) -- Line: 17, Name: retime
        -- upvalues: Transforms (copy), Targets (copy)
        return Transforms.Plan(Transforms.Resolve(Targets.Arguments(p3)), "Retime", p4)();
    end,

    recolor = function(p5, p6) -- Line: 20, Name: recolor
        -- upvalues: Targets (copy), UtilityOps (copy), NativeData (copy)
        local v7 = Targets.Resolve(Targets.Arguments(p5));
        local table_clone_ret = table.clone(v7.Native);

        for _, v in v7.Particles do
            table.insert(table_clone_ret, v);
        end;

        return UtilityOps.Recolor(UtilityOps.Fields(v7, NativeData.Objects(table_clone_ret)), p6)();
    end
};
local u9 = setmetatable({}, {
    __mode = "k"
});

function v8.cacheAttributes(p10, u11) -- Line: 26
    -- upvalues: Targets (copy), u9 (copy)
    local u12 = {};
    local u13 = {};

    for _, v in Targets.Arguments(p10) do
        local u14 = {};
        local u15 = {};

        local function visit(p16) -- Line: 30
            -- upvalues: u15 (copy), u14 (copy), u12 (copy), u13 (copy), u11 (copy), visit (copy)
            if u15[p16] or p16:IsA("LuaSourceContainer") then
                return;
            end;

            u15[p16] = true;
            local v17 = {
                Object = p16,
                Attributes = p16:GetAttributes()
            };
            table.insert(u14, v17);

            if not u12[p16] then
                u12[p16] = true;
                table.insert(u13, v17);
            end;

            if not u11 then
                for _, child in p16:GetChildren() do
                    visit(child);
                end;
            end;
        end;

        visit(v);
        u9[v] = u14;
    end;

    return u13;
end;

function v8.restoreAttributes(p18, p19) -- Line: 41
    -- upvalues: u9 (copy)
    if typeof(p18) == "Instance" then
        p18 = u9[p18];

        if not p18 then
            return;
        end;

        if p19 then
            p18 = { p18[1] } or p18;
        end;
    end;

    for _, v in p18 do
        local Object = v.Object;

        if Object.Parent then
            local v20 = v;

            for i in Object:GetAttributes() do
                if v20.Attributes[i] == nil then
                    Object:SetAttribute(i, nil);
                end;
            end;

            for i, v2 in v20.Attributes do
                Object:SetAttribute(i, v2);
            end;
        end;
    end;
end;

function v8.preload(p21) -- Line: 54
    -- upvalues: Targets (copy), ParticleRuntime (copy), Schema (copy), PartCache (copy), EffectFlipbook (copy)
    local v22 = Targets.Arguments(p21);
    pcall(ParticleRuntime.Prewarm, v22);
    local v23 = {};
    local v24 = {};

    for _, v in v22 do
        local v25 = Schema.Descendants(v);

        if not Schema.Skipped(v) then
            table.insert(v25, v);
        end;

        for _, v2 in v25 do
            if v2:HasTag("LightningBolt") then
                local v26 = tonumber(v2:GetAttribute("Segments")) or 8;
                local math_floor_ret = math.floor(v26);
                local math_clamp_ret = math.clamp(math_floor_ret, 2, 128);
                local Prewarm = PartCache.Prewarm;
                local v27 = tonumber(v2:GetAttribute("EmitCount")) or 1;
                local math_floor_ret2 = math.floor(v27);
                Prewarm("Block", math_clamp_ret * math.clamp(math_floor_ret2, 1, 20));
            end;
        end;
    end;

    for _, v in v22 do
        if not Schema.Skipped(v) then
            table.insert(v24, v);
        end;

        local v28 = Schema.Descendants(v);

        if not Schema.Skipped(v) then
            table.insert(v28, v);
        end;

        for _, v2 in v28 do
            local v29 = false;

            for _, v3 in v2:GetTags() do
                if v3:sub(1, 16) == "_local_flipbook_" then
                    v29 = true;
                end;
            end;

            for _, v3 in EffectFlipbook.Decode(v2:GetAttribute("FlipbookTextures")) do
                local v30;

                if v29 then
                    v30 = v3:gsub("rbxassetid://", "rbxtemp://");
                else
                    v30 = v3;
                end;

                if not v23[v30] then
                    v23[v30] = true;
                    table.insert(v24, v30);
                end;
            end;
        end;
    end;

    game:GetService("ContentProvider"):PreloadAsync(v24);
end;

function v8.setTimeScale(p31, p32) -- Line: 82
    -- upvalues: TimeScale (copy)
    TimeScale.Set(p31, p32);
end;

function v8.getTimeScale(p33) -- Line: 85
    -- upvalues: TimeScale (copy)
    return TimeScale.Get(p33);
end;

function v8.setPlayingTimeScale(p34, p35) -- Line: 88
    -- upvalues: TimeScale (copy)
    TimeScale.SetPlaying(p34, p35);
end;

function v8.getPlayingTimeScale() -- Line: 91
    -- upvalues: TimeScale (copy)
    return TimeScale.GetPlaying();
end;

return v8;