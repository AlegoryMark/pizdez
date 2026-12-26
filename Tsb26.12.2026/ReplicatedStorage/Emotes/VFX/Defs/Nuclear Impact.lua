-- ModuleScript: Nuclear Impact
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Nuclear Impact

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    return {
        StartupFunction = function(p2) -- Line: 16, Name: StartupFunction
            local Character = game.Players.LocalPlayer.Character;
            local v3;

            if Character then
                v3 = Character.PrimaryPart;
            else
                v3 = Character;
            end;

            local v4;

            if Character == p2.Char or Character == p2.targChar then
                v3 = game.Players.LocalPlayer.PlayerGui;
                v4 = 2;
            else
                v4 = 4;
            end;

            if p2.Char ~= game.Players.LocalPlayer.Character and p2.targChar ~= game.Players.LocalPlayer.Character then
                v3 = p2.Char.PrimaryPart;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://72216855452054",
                TimePosition = 0.35,
                RollOffMaxDistance = 120,
                Parent = v3,
                Volume = v4
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
            local shared_sfx = shared.sfx;
            local v5 = {
                SoundId = "rbxassetid://115702738192823",
                TimePosition = 0.25,
                RollOffMaxDistance = 120
            };
            v3:IsA("BasePart");
            v5.Parent = v3;
            local v6 = v3:IsA("BasePart") and p2.Char.PrimaryPart.CFrame;
            v5.CFrame = v6;
            v5.Volume = v4;
            local v7 = shared_sfx(v5);
            v7:Play();
            table.insert(p2.cleanup, v7);
        end,

        RealModule = p1.script.VfxMods.Atomic
    };
end;