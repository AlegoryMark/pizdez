-- ModuleScript: Poet
-- Path: ReplicatedStorage/Emotes/Defs/Poet

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 91228869240203,
        Idle = 83196818755529,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://73094641303819",
                Volume = 0.5,
                Looped = false
            },
            [2.25] = {
                SoundId = "rbxassetid://80725552338935",
                Volume = 0.2,
                Looped = true
            },
            [1] = {
                SoundId = "rbxassetid://1838577168",
                Volume = 0.8,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 25, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.poet.Book:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11.Handle;
            Handle.Parent = Handle.Part0;
            v11.Parent = u2;
            local v12 = props.poet.feather:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Handle2 = v12.Handle.Handle;
            Handle2:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle2);
            p10.md = Handle2;
            Handle2.Part0 = u2["Right Arm"];
            Handle2.Part1 = v12.Handle;
            Handle2.Parent = Handle2.Part0;
            v12.Parent = u2;
            local v13 = props.poet["studious chair"]:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local Motor6D = Instance.new("Motor6D");
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2.PrimaryPart;
            Motor6D.Part1 = v13.mainpiece;
            Motor6D.C0 = CFrame.new(
                -1.39691925,
                1.01877403,
                1.46870232,
                0.707105875,
                0,
                -0.707105875,
                0,
                1,
                0,
                0.707105875,
                0,
                0.707105875
            );
            Motor6D.Parent = Motor6D.Part0;
            v13.Parent = u2;
        end
    };
end;