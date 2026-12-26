-- ModuleScript: Randomizer
-- Path: ReplicatedStorage/Resources/LegacyReplication/MoonBezier/Utility/Randomizer

-- Decompiled with Potassium's decompiler.

local Random_new_ret = Random.new(tick());
local u4 = {
    GetRandomNumber = function(p1: number, p2: number, p3: boolean) -- Line: 8, Name: GetRandomNumber
        -- upvalues: Random_new_ret (copy)
        if p3 then
            return Random_new_ret:NextNumber(p1, p2);
        end;

        return Random_new_ret:NextInteger(p1, p2);
    end
};

function u4.GetRandomSign() -- Line: 16
    -- upvalues: u4 (copy)
    local RandomNumber = u4.GetRandomNumber(-1, 1);

    return RandomNumber == 0 and 1 or RandomNumber;
end;

return u4;