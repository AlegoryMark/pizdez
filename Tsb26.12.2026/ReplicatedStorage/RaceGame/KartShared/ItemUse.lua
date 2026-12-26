-- ModuleScript: ItemUse
-- Path: ReplicatedStorage/RaceGame/KartShared/ItemUse

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local u2 = {
    handlers = {},

    kindOf = function(p1) -- Line: 6, Name: kindOf
        -- upvalues: CollectionService (copy)
        return p1:GetAttribute("Potion") and "Potion" or (p1:GetAttribute("RainbowGem") and "RainbowGem" or (p1:GetAttribute("LightningPotion") and "LightningPotion" or (CollectionService:HasTag(p1, "MagicWand") and "MagicWand" or (p1:GetAttribute("Bomb") and "Bomb" or (p1:GetAttribute("Shield") and "Shield" or (p1:GetAttribute("Cookie") and "Cookie" or nil))))));
    end
};

function u2.use(p3) -- Line: 25
    -- upvalues: u2 (copy)
    local v4 = u2.kindOf(p3);

    if v4 then
        v4 = u2.handlers[v4];
    end;

    if v4 then
        return v4(p3) ~= false;
    end;

    return nil;
end;

return u2;