-- ModuleScript: Eggceleration
-- Path: ReplicatedStorage/Emotes/Defs/Eggceleration

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 136339706043215,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://127734089249377",
                Volume = 0.4,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props["Hard Boiled Roadster"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;

            for _, v in pairs({ "1Wheel", "2Wheel", "3Wheel", "4Wheel", "Base" }) do
                local v12 = v11:FindFirstChild(v):FindFirstChild(v);

                if v12 then
                    v12:SetAttribute("EmoteProperty", true);
                    table.insert(p8, v12);
                    p10.md = v12;
                    v12.Parent = u2.PrimaryPart;
                    v12.Part0 = u2.PrimaryPart;
                    v12.Part1 = v11:FindFirstChild(v);
                end;
            end;

            v11.Parent = u2;
        end
    };
end;