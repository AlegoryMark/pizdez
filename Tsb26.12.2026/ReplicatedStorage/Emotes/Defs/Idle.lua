-- ModuleScript: Idle
-- Path: ReplicatedStorage/Emotes/Defs/Idle

-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1
    local CharacterIdle = require(game.ReplicatedStorage.Resources.CharacterIdle);
    local Attribute = p2:GetAttribute("Character");
    local v3 = CharacterIdle.animation(Attribute);
    local v4 = {
        HideWeapon = true,
        Stun = "Freeze",
        Animation = v3 or CharacterIdle.animation("Fallback")
    };
    local v5;

    if v3 == nil then
        v5 = false;
    else
        v5 = CharacterIdle.loops(Attribute);
    end;

    v4.Looped = v5;

    return v4;
end;