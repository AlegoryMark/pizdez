-- ModuleScript: InstanceUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Shared/InstanceUtils

-- Decompiled with Potassium's decompiler.

return {
    FlattenInstances = function(p1) -- Line: 3, Name: FlattenInstances
        if typeof(p1) == "Instance" then
            return { p1 };
        end;

        local u2 = {};
        local u3 = {};

        local function Push(p4) -- Line: 7
            -- upvalues: u2 (copy), u3 (copy), Push (copy)
            if typeof(p4) == "Instance" then
                u2[#u2 + 1] = p4;

                return;
            end;

            if type(p4) ~= "table" or u3[p4] then
                return;
            end;

            u3[p4] = true;

            for _, v in p4 do
                Push(v);
            end;
        end;

        Push(p1);

        return u2;
    end,

    ResolveCFrame = function(p5) -- Line: 20, Name: ResolveCFrame
        if typeof(p5) == "CFrame" then
            return p5;
        end;

        if typeof(p5) == "Vector3" then
            return CFrame.new(p5);
        end;

        if typeof(p5) == "Instance" then
            if p5:IsA("BasePart") then
                return p5.CFrame;
            end;

            if p5:IsA("Attachment") then
                return p5.WorldCFrame;
            end;

            if p5:IsA("Model") then
                if p5.PrimaryPart then
                    return p5.PrimaryPart.CFrame;
                end;

                return p5:GetPivot();
            end;
        end;

        return CFrame.new();
    end,

    ResolvePosition = function(p6) -- Line: 34, Name: ResolvePosition
        if typeof(p6) == "Vector3" then
            return p6;
        end;

        if typeof(p6) == "Instance" then
            if p6:IsA("BasePart") then
                return p6.Position;
            end;

            if p6:IsA("Attachment") then
                return p6.WorldPosition;
            end;

            if p6:IsA("Model") then
                return p6:GetPivot().Position;
            end;
        end;

        return nil;
    end
};