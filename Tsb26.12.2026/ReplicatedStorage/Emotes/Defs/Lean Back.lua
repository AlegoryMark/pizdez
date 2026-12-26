-- ModuleScript: Lean Back
-- Path: ReplicatedStorage/Emotes/Defs/Lean Back

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Fix = true,
        Animation = 17106924052,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.CHAIR:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "CHAIR";
            Handle.Part0 = u2.Torso;
            Handle.Part1 = v11;
            Handle.Parent = u2.Torso;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17106914725",
                Volume = 1,
                Parent = u2.Torso
            }):Play();
        end
    };
end;