-- ModuleScript: The Fallen
-- Path: ReplicatedStorage/Emotes/Defs/The Fallen

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local clean = p1.clean;
    local emotes = p1.emotes;
    local u8 = nil;
    u8 = {
        MeleeEffects = true,
        Idle = 120130979195929,
        Animation = 133818134745501,
        Preview = 117269959657192,
        HideWeapon = true,
        Stun = "Freeze",
        Limited = true,
        Sounds = { {
                SoundId = "rbxassetid://93369149563360",
                Volume = 2,
                ParentTorso = true
            } },

        Startup = function(p9, p10, p11) -- Line: 21, Name: Startup
            -- upvalues: u2 (copy), emotes (copy), clean (copy), u8 (ref)
            local DismantleEffect = u2:FindFirstChild("DismantleEffect");

            if DismantleEffect and DismantleEffect:GetAttribute("Interactable") then
                emotes:Play(u2, "BigSlash", nil, nil, true);
                DismantleEffect:SetAttribute("Interactable", false);

                return;
            end;

            clean(u2);
            local shared_cfolder_ret = shared.cfolder({
                Name = "PrideBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p9, shared_cfolder_ret);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Pride",
                CanRotate = true,
                Character = u2,
                EmoteBind = shared_cfolder_ret,
                AnimSent = u8.Animation
            });
            local DismantleEffect2 = u2:FindFirstChild("DismantleEffect");

            if DismantleEffect2 then
                DismantleEffect2:Destroy();
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "DismantleEffect";
            Accessory:SetAttribute("Interactable", true);
            Accessory:SetAttribute("EmoteEffect", true);
            Accessory:SetAttribute("Fallen", true);
            Accessory.Parent = u2;
        end
    };

    return u8;
end;