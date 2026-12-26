-- ModuleScript: GroundDisplay
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/GroundDisplay

-- Decompiled with Potassium's decompiler.

local EngineAttr = require(script.Parent.Parent.EngineAttr);
local Display = require(script.Parent.Display);
local Index = require(script.Parent.Index);
local Sites = require(script.Parent.Sites);
local v1 = {};

local function makeBox(p2, p3, p4) -- Line: 33
    -- upvalues: Index (copy)
    local Instance_fromExisting_ret = Instance.fromExisting(p2);
    Instance_fromExisting_ret.Name = "GroundBox";
    Instance_fromExisting_ret.Archivable = false;
    Instance_fromExisting_ret.Anchored = true;
    Instance_fromExisting_ret.CanCollide = false;
    Instance_fromExisting_ret.CanQuery = false;
    Instance_fromExisting_ret.CanTouch = false;
    Instance_fromExisting_ret.Locked = true;

    if p4 then
        Instance_fromExisting_ret.Transparency = p4.Transparency;
    end;

    Index.unmark(Instance_fromExisting_ret);
    Instance_fromExisting_ret:SetAttribute("_PartIcleEmit", true);
    Instance_fromExisting_ret.Parent = p3;

    return Instance_fromExisting_ret;
end;

local function carried(p5, p6) -- Line: 53
    local v7 = {};

    if p6.axis ~= "Y" or p6.side ~= 1 then
        return v7;
    end;

    for _, child in ipairs(p5:GetChildren()) do
        if child:IsA("Texture") and child.Face == Enum.NormalId.Top then
            table.insert(v7, child);
        end;
    end;

    return v7;
end;

function v1.new(u8, u9) -- Line: 66
    -- upvalues: Display (copy), carried (copy), makeBox (copy), EngineAttr (copy), Sites (copy)
    local u10 = {};
    local v11 = {};

    local function whole(p12) -- Line: 71
        -- upvalues: u10 (copy), Display (ref), u9 (copy)
        local v13 = u10[p12];

        if not v13 then
            return;
        end;

        u10[p12] = nil;

        for _, v in ipairs(v13.boxes) do
            v:Destroy();
        end;

        Display.show(p12, u9, v13.kept);
    end;

    function v11.draw(p14, p15, p16) -- Line: 83
        -- upvalues: whole (copy), u10 (copy), carried (ref), makeBox (ref), u8 (copy), u9 (copy), EngineAttr (ref), Sites (ref), Display (ref)
        local part = p14.part;

        if not p15 then
            whole(part);

            return;
        end;

        local v17 = u10[part];

        if not v17 then
            v17 = {
                boxes = {},
                textures = carried(part, p16)
            };
            u10[part] = v17;
        end;

        local boxes = v17.boxes;

        for i = #boxes, #p15 + 1, -1 do
            boxes[i]:Destroy();
            boxes[i] = nil;
            local _ = i;
        end;

        local v18 = p14.size[p16.axis];

        for i, v in ipairs(p15) do
            local v19 = boxes[i];
            local v20;

            if v19 then
                v20 = v;
            else
                local v21;

                if u9 then
                    v21 = v17.kept or nil;
                else
                    v21 = nil;
                end;

                v19 = makeBox(part, u8, v21);
                v20 = v;

                for _, v2 in ipairs(v17.textures) do
                    local v22 = v2:Clone();
                    EngineAttr.writeProp(v22, "LocalTransparencyModifier", 0);
                    v22.Parent = v19;
                end;

                boxes[i] = v19;
            end;

            local v23 = Sites.alongFace(p16.axis, (v20.minU + v20.maxU) / 2, (v20.minV + v20.maxV) / 2, 0);
            v19.Size = Sites.alongFace(p16.axis, v20.maxU - v20.minU, v20.maxV - v20.minV, v18);
            v19.CFrame = p14.frame * CFrame.new(v23.X, v23.Y, v23.Z);

            if #v17.textures > 0 then
                local v24 = {};

                for _, child in ipairs(v19:GetChildren()) do
                    if child:IsA("Texture") then
                        table.insert(v24, child);
                    end;
                end;

                for i2, v2 in ipairs(v17.textures) do
                    v24[i2].OffsetStudsU = v2.OffsetStudsU + p14.size.X / 2 - v20.maxU;
                    v24[i2].OffsetStudsV = v2.OffsetStudsV + p14.size.Z / 2 - v20.maxV;
                end;
            end;
        end;

        if not v17.kept then
            v17.kept = Display.hide(part, u9, true);
        end;
    end;

    function v11.clear() -- Line: 135
        -- upvalues: u10 (copy), whole (copy)
        for i in pairs(table.clone(u10)) do
            whole(i);
        end;
    end;

    return v11;
end;

return v1;