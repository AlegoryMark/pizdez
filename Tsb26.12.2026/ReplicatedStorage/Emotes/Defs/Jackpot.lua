-- ModuleScript: Jackpot
-- Path: ReplicatedStorage/Emotes/Defs/Jackpot

-- Decompiled with Potassium's decompiler.

return function(u1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local EmoteHelpers = require(u1.script.EmoteHelpers);
    local u8 = nil;
    u8 = {
        Animation = 74650565166855,
        FriendAnimation = 82130069088342,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,

        Startup = function(p9, p10, p11, p12, p13) -- Line: 5, Name: Startup
            -- upvalues: u2 (copy), u1 (copy), EmoteHelpers (copy), u3 (copy), u8 (ref)
            p10.Priority = Enum.AnimationPriority.Action4;
            local v14 = u2:FindFirstChild("Right Arm");

            if v14 then
                local v15 = u1.script.VFX.RealAssets.Jackpot.Ebony:Clone();
                local Motor6D = Instance.new("Motor6D");
                Motor6D.Name = "Handle";
                local PrimaryPart = v15.PrimaryPart;
                Motor6D.Part0 = v14;
                Motor6D.Part1 = PrimaryPart;
                Motor6D.C0 = CFrame.new(0, -1, 0);

                for _, v in { v15, Motor6D } do
                    v:SetAttribute("EmoteProperty", true);
                    table.insert(p9, v);
                end;

                v15.Parent = u2;
                Motor6D.Parent = v14;
            end;

            EmoteHelpers.callFriends(u1, u2, u3, p9, p13, "Jackpot", u8.Animation, { u8.FriendAnimation });
        end,

        Sounds = { {
                SoundId = "rbxassetid://75650594672623",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } }
    };

    return u8;
end;