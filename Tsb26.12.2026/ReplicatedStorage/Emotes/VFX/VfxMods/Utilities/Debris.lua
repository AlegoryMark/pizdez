-- ModuleScript: Debris
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Utilities/Debris

-- Decompiled with Potassium's decompiler.

local u1 = {
    Removing = setmetatable({}, {
        __mode = "k"
    })
};

function u1.AddItem(p2: table, u3: userdata, p4: number) -- Line: 4
    -- upvalues: u1 (copy)
    u1.Removing[u3] = true;
    task.delay(p4, function() -- Line: 7
        -- upvalues: u3 (copy), u1 (ref)
        if not u3:IsDescendantOf(game) then
            return;
        end;

        if not u1.Removing[u3] then
            return;
        end;

        u1.Removing[u3] = nil;
        u3:Destroy();
    end);
end;

function u1.RemoveItem(p5: table, p6: userdata) -- Line: 16
    -- upvalues: u1 (copy)
    if not u1.Removing[p6] then
        return;
    end;

    u1.Removing[p6] = nil;
end;

return u1;