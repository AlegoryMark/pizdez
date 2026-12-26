-- ModuleScript: EmitOverrides
-- Path: ReplicatedStorage/RaceGame/Part_Icles/EmitOverrides

-- Decompiled with Potassium's decompiler.

local NestedEmit = require(script.Parent.NestedEmit);

return function(p1) -- Line: 19
    -- upvalues: NestedEmit (copy)
    function p1.GetEmitData(p2, p3, p4) -- Line: 21
        -- upvalues: NestedEmit (ref)
        local Data = p2:GetData(p3);

        if not (Data and p4) then
            return Data;
        end;

        local Overrides = p4.Overrides;

        if Overrides then
            if Overrides.LinkMode ~= nil then
                Data.LinkMode = Overrides.LinkMode;
            end;

            if Overrides.EmitParent ~= nil then
                Data.EmitParent = Overrides.EmitParent;
            end;
        end;

        local v5 = NestedEmit.copyOf(Data.EmitParent, p4);

        if v5 then
            Data.EmitParent = v5;
            Data.EmitIntoCopy = true;
        end;

        return Data;
    end;
end;