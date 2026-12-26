-- ModuleScript: FastSpawn
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/library/FastSpawn

-- Decompiled with Potassium's decompiler.

return function(u1, ...) -- Line: 5
    local v2 = type(u1) == "function";
    assert(v2);
    local u3 = { ... };
    local u4 = select("#", ...);
    local BindableEvent = Instance.new("BindableEvent");
    BindableEvent.Event:Connect(function() -- Line: 12
        -- upvalues: u1 (copy), u3 (copy), u4 (copy)
        u1(unpack(u3, 1, u4));
    end);
    BindableEvent:Fire();
    BindableEvent:Destroy();
end;