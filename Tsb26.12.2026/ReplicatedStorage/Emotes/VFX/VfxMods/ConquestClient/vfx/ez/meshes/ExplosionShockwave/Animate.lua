-- ModuleScript: Animate
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ConquestClient/vfx/ez/meshes/ExplosionShockwave/Animate

-- Decompiled with Potassium's decompiler.

local u1 = { "rbxassetid://16612901487", "rbxassetid://16612901209", "rbxassetid://16612900970", "rbxassetid://16612900673", "rbxassetid://16612900426", "rbxassetid://16612900092", "rbxassetid://16612899797", "rbxassetid://16612899543", "rbxassetid://16612899179", "rbxassetid://16612898917", "rbxassetid://16612898595", "rbxassetid://16612898335", "rbxassetid://16612898097" };

return function(p2) -- Line: 17
    -- upvalues: u1 (copy)
    for _, v in u1 do
        script.Parent.Decal.Texture = v;
        task.wait(p2);
    end;
end;