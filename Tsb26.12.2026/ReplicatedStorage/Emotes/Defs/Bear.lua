-- ModuleScript: Bear
-- Path: ReplicatedStorage/Emotes/Defs/Bear

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Infinite = true,
        HideWeapon = true,
        Fix = true,
        Animation = 18897495704,
        Looped = true,
        Stun = "Slowed",
        Keyframes = {
            clap = function(p8) -- Line: 6
                -- upvalues: ogsfx (copy)
                if not p8.x then
                    p8.x = 1;
                end;

                ogsfx({
                    Volume = 0.3,
                    PlaybackSpeed = 1,
                    SoundId = ({ "rbxassetid://18846632392", "rbxassetid://18846632707", "rbxassetid://18846633000", "rbxassetid://18846633359" })[math.random(1, 4)],
                    Parent = p8.x % 2 == 0 and p8.b["BRight Leg"] or p8.b["BLeft Leg"]
                }):Play();
                p8.x = p8.x + 1;

                if p8.x % 5 == 0 then
                    ogsfx({
                        Volume = 1,
                        PlaybackSpeed = 1,
                        SoundId = ({ "rbxassetid://18846691304", "rbxassetid://18846691736", "rbxassetid://18846692037" })[math.random(1, 3)],
                        Parent = p8.b.Head
                    }):Play();
                end;
            end
        },
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 32, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v12 = props.Bear:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p9, v12);
            p11.Handle = v12;
            local Body = v12.Body.Body;
            Body:SetAttribute("EmoteProperty", true);
            table.insert(p9, Body);
            p11.md = Body;
            Body.Part0 = u2.PrimaryPart;
            Body.Part1 = v12.Body;
            Body.Parent = u2.PrimaryPart;
            v12.Parent = u2;
            p11.b = v12;
            ogsfx({
                Volume = 1,
                PlaybackSpeed = 1,
                SoundId = ({ "rbxassetid://18846691304", "rbxassetid://18846691736", "rbxassetid://18846692037" })[math.random(1, 3)],
                Parent = p11.b.Head
            }):Play();
        end
    };
end;