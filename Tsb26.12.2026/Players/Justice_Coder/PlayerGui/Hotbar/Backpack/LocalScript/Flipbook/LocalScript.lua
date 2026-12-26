-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Hotbar/Backpack/LocalScript/Flipbook/LocalScript

-- Decompiled with Potassium's decompiler.

local u1 = 4;
local u2 = 4;
script.Parent.ImageRectSize = Vector2.new(204.8, 204.8);
shared.loop(function() -- Line: 3
    -- upvalues: u1 (ref), u2 (ref)
    u1 = u1 - 1;

    if u1 <= -1 then
        u2 = u2 - 1;
        u1 = 4;

        if u2 <= -1 then
            u2 = 4;
        end;
    end;

    script.Parent.ImageRectOffset = Vector2.new(u1 * 204.8, u2 * 204.8);
end, 24);