-- ModuleScript: Pressure
-- Path: ReplicatedStorage/Emotes/Defs/Pressure

-- Decompiled with Potassium's decompiler.

return function(u1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local EmoteHelpers = require(u1.script.EmoteHelpers);
    local u8 = nil;
    u8 = {
        Animation = 136034068847720,
        CutsceneAnimation = 140349692975109,
        FriendOneAnimation = 121567428127113,
        FriendTwoAnimation = 113888479936095,
        FriendThreeAnimation = 120566661623713,
        FriendFourAnimation = 87003271587953,
        CameraAnimation = 78841508653890,
        Looped = true,
        Ease = 0,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p9, p10, p11, p12, p13) -- Line: 5, Name: Startup
            -- upvalues: EmoteHelpers (copy), u1 (copy), u2 (copy), u3 (copy), u8 (ref)
            EmoteHelpers.callFriends(u1, u2, u3, p9, p13, "Pressure", u8.Animation, {
                u8.FriendOneAnimation,
                u8.FriendTwoAnimation,
                u8.FriendThreeAnimation,
                u8.FriendFourAnimation
            });
        end
    };

    return u8;
end;