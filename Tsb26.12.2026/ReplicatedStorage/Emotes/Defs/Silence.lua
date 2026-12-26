-- ModuleScript: Silence
-- Path: ReplicatedStorage/Emotes/Defs/Silence

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 14498033288,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14498550793",
                Volume = 0.75,
                Looped = false
            } },
        Keyframes = {
            deaf = function(p8, p9) -- Line: 14
                -- upvalues: u2 (copy)
                local shared_cfolder_ret = shared.cfolder({
                    Name = "#Deafened",
                    Parent = u2
                });
                shared_cfolder_ret:SetAttribute("EmoteProperty", true);
                table.insert(p9, shared_cfolder_ret);
            end,

            freeze = function(p10, p11, p12) -- Line: 23
                p12:AdjustSpeed(0);
            end
        },

        Startup = function(p13, p14, p15) -- Line: 28, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local Silence = props.Silence;
            local v16 = Silence["Earplug Handle"]:Clone();
            v16:SetAttribute("EmoteProperty", true);
            table.insert(p13, v16);
            p15.Handle = v16;
            local v17 = v16[v16.Name];
            v17:SetAttribute("EmoteProperty", true);
            table.insert(p13, v17);
            p15.md = v17;
            v17.Name = "Handle";
            v17.Part0 = u2["Right Arm"];
            v17.Part1 = v16;
            v17.Parent = u2["Right Arm"];
            v16.Parent = u2;
            local v18 = Silence["Earplug Handle2"]:Clone();
            v18:SetAttribute("EmoteProperty", true);
            table.insert(p13, v18);
            p15.Handle = v18;
            local v19 = v18[v18.Name];
            v19:SetAttribute("EmoteProperty", true);
            table.insert(p13, v19);
            p15.md = v19;
            v19.Name = "Handle";
            v19.Part0 = u2["Left Arm"];
            v19.Part1 = v18;
            v19.Parent = u2["Left Arm"];
            v18.Parent = u2;
        end
    };
end;