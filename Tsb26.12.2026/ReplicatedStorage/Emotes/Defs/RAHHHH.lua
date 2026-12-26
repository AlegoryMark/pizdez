-- ModuleScript: RAHHHH
-- Path: ReplicatedStorage/Emotes/Defs/RAHHHH

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 137655181402985,
        Looped = false,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://108835929816544",
                ParentTorso = true,
                Volume = 1.25,
                Looped = false
            } },

        Startup = function(p8) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            for i, v in pairs({
                Shield = "Left Arm",
                Skull = "Head",
                Sword = "Right Arm"
            }) do
                local v9 = props.RahhhDance[i]:Clone();
                v9:SetAttribute("EmoteProperty", true);
                table.insert(p8, v9);
                v9.Attach.Part0 = u2[v];
                v9.Parent = u2;
            end;
        end
    };
end;