-- ModuleScript: Waiting Game
-- Path: ReplicatedStorage/Emotes/Defs/Waiting Game

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 92923174594620,
        Idle = 83076312996826,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://82159691260897",
                Volume = 0.85,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(u8, p9, p10, p11) -- Line: 14, Name: Startup
            -- upvalues: u4 (copy), props (copy), u2 (copy)
            if u4 then
                return;
            end;

            local function _(p12) -- Line: 19
                -- upvalues: u8 (copy)
                p12:SetAttribute("EmoteProperty", true);
                table.insert(u8, p12);
            end;

            local v13 = props.WaitingGame.ShadeHandle:Clone();
            v13.Parent = u2;
            local v14 = v13:FindFirstChildOfClass("Motor6D");
            v14.Part0 = u2["Right Arm"];
            v14.Parent = u2["Right Arm"];
            v13:SetAttribute("EmoteProperty", true);
            table.insert(u8, v13);
            v14:SetAttribute("EmoteProperty", true);
            table.insert(u8, v14);
        end
    };
end;