-- ModuleScript: Lightning
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Lightning

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Schema);

return {
    Create = function(p1, p2, p3) -- Line: 5, Name: Create
        local A = p1:FindFirstChild("A");
        local B = p1:FindFirstChild("B");
        assert(A and B, "Lightning needs attachments A and B");
        local v4 = {
            phase = -1,
            points = {},
            beams = {},
            a = A,
            b = B,
            random = p3
        };

        for i = 0, p2.Segments do
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "BoltPoint" .. i;
            Attachment.Parent = p1;
            table.insert(v4.points, Attachment);
            local v5;

            if i > 0 then
                local Beam = Instance.new("Beam");
                Beam.Attachment0 = v4.points[i];
                Beam.Attachment1 = Attachment;
                Beam.FaceCamera = true;
                Beam.LightEmission = 1;
                Beam.Segments = 1;
                Beam.Parent = p1;
                table.insert(v4.beams, Beam);
                v5 = i;
            else
                v5 = i;
            end;
        end;

        return v4;
    end,

    Update = function(p6, p7, p8, p9, p10, p11) -- Line: 26, Name: Update
        -- upvalues: Schema (copy)
        local math_floor_ret = math.floor(p8 * p7.Flicker);

        if math_floor_ret ~= p6.phase then
            p6.phase = math_floor_ret;
            local Position = p6.a.Position;
            local Position2 = p6.b.Position;
            local v12 = Position2 - Position;
            local v13 = v12.Magnitude > 0.001 and v12.Unit or Vector3.new(0, 1, 0);
            local Unit = v13:Cross(math.abs(v13.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
            local Unit2 = Unit:Cross(v13).Unit;

            for i, v in p6.points do
                local v14 = (i - 1) / (#p6.points - 1);
                local v15 = math.sin(3.141592653589793 * v14) * p7.Jaggedness;
                v.Position = Position:Lerp(Position2, v14) + Unit * p6.random:NextNumber(-v15, v15) + Unit2 * p6.random:NextNumber(-v15, v15);
            end;
        end;

        for i, v in p6.beams do
            local v16 = Schema.ColorAt(p7.SurfaceColors, (i - 1) / #p6.beams);
            local v17 = Schema.ColorAt(p7.SurfaceColors, i / #p6.beams);
            v.Color = ColorSequence.new(Color3.new(v16.R * p11.R, v16.G * p11.G, v16.B * p11.B), Color3.new(v17.R * p11.R, v17.G * p11.G, v17.B * p11.B));
            local v18 = p7.Width * p9;
            v.Width0 = p7.Width * p9;
            v.Width1 = v18;
            v.Transparency = NumberSequence.new(p10);
        end;
    end
};