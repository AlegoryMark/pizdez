-- ModuleScript: TSB Board
-- Path: ReplicatedStorage/Emotes/Defs/TSB Board

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;
    local props = p1.props;

    return {
        Animation = 97128919301050,
        Idle = 82033098803825,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://125166946405745",
                Volume = 0.75,
                Looped = false
            }, {
                SoundId = "rbxassetid://99157886801241",
                Volume = 0.4,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: createHand (copy), u2 (copy), props (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
            local v11 = props["TSB BOARD"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = v11["Tic Tac Toe"]["Tic Tac Toe"];
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2["Right Arm"];
            v12.Part1 = v11["Tic Tac Toe"];
            v12.Parent = v12.Part0;
            v11.Parent = u2;
        end
    };
end;