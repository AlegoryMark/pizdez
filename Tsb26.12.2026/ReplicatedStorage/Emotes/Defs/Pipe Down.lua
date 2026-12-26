-- ModuleScript: Pipe Down
-- Path: ReplicatedStorage/Emotes/Defs/Pipe Down

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 14406991505,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14406939515",
                Volume = 2,
                Looped = false
            } },
        Keyframes = {
            ["end"] = function(p8) -- Line: 15
                p8.pipe.Transparency = 1;
            end
        },

        Startup = function(p9, p10, p11) -- Line: 20, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v12 = props["metal pipe"]:Clone();
            local Part = v12.Part;
            Part.Part0 = u2["Right Arm"];
            Part.Part1 = v12["Metal pipe"].Part;
            p11.pipe = v12["Metal pipe"];

            for _, v in pairs({ v12, Part }) do
                v:SetAttribute("EmoteProperty", true);
                table.insert(p9, v);
            end;

            Part.Parent = u2["Right Arm"];
            v12.Parent = u2;
        end
    };
end;