-- ModuleScript: ZLib
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib

-- Decompiled with Potassium's decompiler.

local table_freeze_ret = table.freeze({ "MeshEmit", "Lighting", "Particles" });

return (function(p1: userdata, p2: table) -- Line: 12, Name: loadModules
    local v3 = {};
    local v4 = {};

    for _, child in p1:GetChildren() do
        if child:IsA("ModuleScript") then
            v3[child.Name] = child;
        end;
    end;

    for _, v in p2 do
        local v5 = v3[v];

        if v5 then
            local success, result = pcall(require, v5);

            if success then
                v4[v] = result;
            else
                warn((`[ZLib] Failed to load {v}: {result}`));
            end;
        else
            warn((`[ZLib] Module missing: {v}`));
        end;
    end;

    return table.freeze(v4);
end)(script, table_freeze_ret);