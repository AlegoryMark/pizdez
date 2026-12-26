-- ModuleScript: Me Reading The Book That
-- Path: ReplicatedStorage/Emotes/Defs/Me Reading The Book That

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Fix = true,
        HideWeapon = true,
        Looped = true,
        Animation = 17268619636,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Bookk:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Bookk = v11.Bookk;
            Bookk:SetAttribute("EmoteProperty", true);
            table.insert(p8, Bookk);
            p10.md = Bookk;
            v11.Name = "Book";
            Bookk.Part0 = u2.PrimaryPart;
            Bookk.Part1 = v11.Base;
            Bookk.Name = "Base";
            Bookk.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            p10.handle = v11;
            ogsfx({
                SoundId = "rbxassetid://17268616635",
                Volume = 1,
                Parent = v11.Base
            }):Play();
            p10.s = ogsfx({
                SoundId = "rbxassetid://9043379206",
                Volume = 1,
                Parent = u2.Torso
            });
            p10.s:Play();
        end,

        Keyframes = {
            stop = function(p12, p13, p14) -- Line: 35
                if p12.s then
                    p12.s:Stop();
                end;
            end,

            freeze = function(p15, p16, p17) -- Line: 41
                p17:AdjustSpeed(0);
            end
        }
    };
end;