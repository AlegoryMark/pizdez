-- ModuleScript: Party Blower
-- Path: ReplicatedStorage/Emotes/Defs/Party Blower

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        IdleKeyframes = true,
        Infinite = true,
        Idle = 16599398107,
        Animation = 16599412902,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://12332077418",
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.blower:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Cylinder = v11.Cylinder.Cylinder;
            Cylinder:SetAttribute("EmoteProperty", true);
            table.insert(p8, Cylinder);
            p10.md = Cylinder;
            Cylinder.Part0 = u2.Head;
            Cylinder.Part1 = v11.Cylinder;
            Cylinder.Name = "Cylinder";
            Cylinder.Parent = u2.Head;
            v11.Parent = u2;
        end,

        Keyframes = {
            clap = function() -- Line: 23
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://16599449151",
                    Volume = 1.5,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;