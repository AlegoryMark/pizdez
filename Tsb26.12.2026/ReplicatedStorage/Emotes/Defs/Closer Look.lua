-- ModuleScript: Closer Look
-- Path: ReplicatedStorage/Emotes/Defs/Closer Look

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 110165153895915,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://109152804297772",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.mag:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Motor6D = v11["Meshes/magnifying glass_Magnifying glass"].Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2["Right Arm"];
            Motor6D.Part1 = v11["Meshes/magnifying glass_Magnifying glass"];
            Motor6D.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;