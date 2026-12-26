-- ModuleScript: Think
-- Path: ReplicatedStorage/Emotes/Defs/Think

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        Animation = 13801090462,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://9046379730",
                Volume = 0.75,
                Looped = true
            } },
        Keyframes = {
            claploop = function() -- Line: 14
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://9114456730",
                    Volume = 0.85,
                    Parent = u2.Head
                }):Play();
            end
        },

        Startup = function(p8, p9) -- Line: 23, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v10 = props.Think.Attachment:Clone();
            v10:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            v10.Parent = u2.HumanoidRootPart;
        end
    };
end;