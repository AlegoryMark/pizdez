-- ModuleScript: Fade
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Container/Fade

-- Decompiled with Potassium's decompiler.

return {
    KINDS = { "Emitter", "Mesh", "Beam", "Trail", "Part", "Effect" },
    KIND_OF_TYPE = {
        Part = "Mesh",
        Beam = "Beam",
        TrailEmitter = "Trail",
        Highlight = "Effect",
        Lightning = "Effect",
        Rope = "Effect",
        Rocks = "Effect",
        Matte = "Effect",
        Distortion = "Effect",
        ImageLabel = "Effect",
        PointLight = "Effect"
    },

    combine = function(p1, p2) -- Line: 48, Name: combine
        return 1 - (1 - p1) * (1 - p2);
    end,

    number = function(p3, p4) -- Line: 52, Name: number
        return 1 - (1 - p3) * (1 - p4);
    end,

    light = function(p5, p6) -- Line: 56, Name: light
        return p5 * (1 - p6);
    end,

    sequence = function(p7, p8) -- Line: 60, Name: sequence
        local v9 = 1 - p8;
        local v10 = {};

        for i, v in ipairs(p7.Keypoints) do
            v10[i] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * v9, v.Envelope * v9);
        end;

        return NumberSequence.new(v10);
    end,

    moved = function(p11, p12) -- Line: 69, Name: moved
        return (p11 == nil or math.abs(p12 - p11) > 0.00390625) and true or p12 == 0 ~= (p11 == 0);
    end,

    of = function(p13) -- Line: 73, Name: of
        return p13 and p13.transparency or 0;
    end,

    fading = function(p14) -- Line: 77, Name: fading
        local v15;

        if p14 == nil or p14.play == nil then
            v15 = false;
        else
            v15 = p14.play._fades == true;
        end;

        return v15;
    end
};