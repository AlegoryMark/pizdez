-- ModuleScript: Brick Wall
-- Path: ReplicatedStorage/Emotes/Defs/Brick Wall

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Looped = true,
        Animation = 82845057792209,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://82109086143085",
                Volume = 0.8,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: u2 (copy)
            local Part = Instance.new("Part");
            Part:SetAttribute("EmoteProperty", true);
            table.insert(p8, Part);
            p10.Handle = Part;
            Part.Color = Color3.fromRGB(165, 91, 91);
            Part.Material = Enum.Material.Brick;
            Part.CanCollide = false;
            Part.CanTouch = false;
            Part.CanQuery = false;
            Part.Massless = true;
            Part.Size = Vector3.new(14, 10, 2);
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = Part;
            Weld.C0 = CFrame.new(
                -0.0000152587891,
                1.99996948,
                -5.00027466,
                1.00000024,
                -5.55111512e-17,
                0.0000116825104,
                -5.55111645e-17,
                1,
                -6.485096e-22,
                -0.0000116825104,
                0,
                1.00000024
            );
            Weld.Parent = Part;
            Part.Parent = u2;
        end
    };
end;