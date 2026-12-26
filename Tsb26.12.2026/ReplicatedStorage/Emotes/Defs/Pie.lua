-- ModuleScript: Pie
-- Path: ReplicatedStorage/Emotes/Defs/Pie

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 100120756694061,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Pie:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Pie = v11.Pie;
            Pie:SetAttribute("EmoteProperty", true);
            table.insert(p8, Pie);
            p10.md = Pie;
            Pie.Part0 = u2.PrimaryPart;
            Pie.Part1 = v11;
            Pie.Parent = Pie.Part0;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://102809211589234",
                Volume = 2,
                Parent = v11
            }):Play();
        end,

        Keyframes = {
            show = function(p12, p13, p14) -- Line: 24
                local Handle = p12.Handle;

                for _, v in pairs({ Handle, Handle["Meshes/pie_Circle"] }) do
                    v.Transparency = 0;
                end;
            end,

            ["end"] = function(p15, p16, p17) -- Line: 31
                p15.Handle:Destroy();
            end
        }
    };
end;