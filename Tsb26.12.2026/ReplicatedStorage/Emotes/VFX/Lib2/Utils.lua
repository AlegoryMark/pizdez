-- ModuleScript: Utils
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/Utils

-- Decompiled with Potassium's decompiler.

return {
    FixMesh = function(p1: table, p2: userdata) -- Line: 3, Name: FixMesh
        local Highlight = Instance.new("Highlight");
        Highlight.Parent = p2;
        Highlight.OutlineTransparency = 1;
        Highlight.FillTransparency = 1;

        return Highlight;
    end,

    scaleModel = function(p3: table, p4: userdata, u5: any) -- Line: 11, Name: scaleModel
        local v6;

        if typeof(p4) == "Instance" then
            v6 = p4:IsA("Model");
        else
            v6 = false;
        end;

        assert(v6, "Input must be a Model");
        local v7;

        if typeof(u5) == "number" then
            v7 = u5 > 0;
        else
            v7 = false;
        end;

        assert(v7, "Scale must be a positive number");
        p4:ScaleTo(u5);

        local function scaleAttributes(p8) -- Line: 15
            -- upvalues: u5 (copy)
            local v9 = { "VertexColor", "Transparency", "delay", "Repeat", "time" };

            for i, v in p8:GetAttributes() do
                if not table.find(v9, i) then
                    if typeof(v) == "Vector3" then
                        p8:SetAttribute(i, v * u5);
                    elseif typeof(v) == "number" then
                        p8:SetAttribute(i, v * u5);
                    end;
                end;
            end;
        end;

        for _, descendant in p4:GetDescendants() do
            scaleAttributes(descendant);
        end;
    end,

    createinfo = function(p10, p11) -- Line: 49, Name: createinfo
        local Attributes = p11:GetAttributes();

        return TweenInfo.new(Attributes.time, Enum.EasingStyle[Attributes.style], Enum.EasingDirection[Attributes.direction], tonumber(Attributes.Repeat), Attributes.reverse, (tonumber(Attributes.delay)));
    end
};