-- ModuleScript: DJ
-- Path: ReplicatedStorage/Emotes/Defs/DJ

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 18897558226,
        Idle = 18897555962,
        Stun = "Slowed",
        StunAttribute = 1.25,
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local u11 = props.dj_Pad:Clone();
            u11:SetAttribute("EmoteProperty", true);
            table.insert(p8, u11);
            p10.Handle = u11;
            local Base = u11.Base.Base;
            Base:SetAttribute("EmoteProperty", true);
            table.insert(p8, Base);
            p10.md = Base;
            Base.Part0 = u2.PrimaryPart;
            Base.Part1 = u11.Base;
            Base.Parent = u2.PrimaryPart;
            u11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18844058756",
                Volume = 1,
                Parent = u11.Base
            }):Play();
            task.delay(1.2, function() -- Line: 27
                -- upvalues: u11 (copy), ogsfx (ref)
                if not u11.Parent then
                    return;
                end;

                ogsfx({
                    SoundId = "rbxassetid://1836681160",
                    Volume = 1,
                    Looped = true,
                    Parent = u11.Base
                }):Play();
            end);
        end
    };
end;