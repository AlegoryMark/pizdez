-- ModuleScript: Rolling
-- Path: ReplicatedStorage/Emotes/Defs/Rolling

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Infinite = true,
        Animation = 15310866392,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Film:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://15310783637",
                Volume = 0.5,
                Looped = true,
                Parent = v11
            }):Play();
        end,

        Keyframes = {
            claploop = function() -- Line: 26, Name: claploop
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15310800059",
                    Volume = 1.5,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;