-- ModuleScript: Oof Note
-- Path: ReplicatedStorage/Emotes/Defs/Oof Note

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local mainFunction = p1.mainFunction;

    return {
        Animation = 99079524123987,
        CameraAnimation = 128510051061131,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,
        Sounds = {
            {
                SoundId = "rbxassetid://112690935459294",
                ParentTorso = true,
                Volume = 1,
                Looped = false,
                exclude = { p3 }
            }
        },

        Startup = function(u8, u9) -- Line: 15, Name: Startup
            -- upvalues: mainFunction (copy), u2 (copy)
            u9.Priority = Enum.AnimationPriority.Action4;
            mainFunction({
                name = "OofNote",
                char = u2,
                cleanup = u8
            });

            for _, v in ipairs({ "Left", "Right" }) do
                local v10 = u2:FindFirstChild(v .. "Handle");

                if v10 then
                    local v11 = v;

                    for _, descendant in ipairs(v10:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(descendant, u2[v11 .. " Arm"]);
                        end;
                    end;
                end;
            end;

            task.spawn(function() -- Line: 26
                -- upvalues: u9 (copy), u2 (ref), u8 (copy)
                local v12 = os.clock() + 3;

                while (u9.Length <= 0 or not u9.IsPlaying) and os.clock() < v12 do
                    task.wait();
                end;

                local Length = u9.Length;

                if Length <= 0 then
                    return;
                end;

                while u9.IsPlaying and u2.Parent do
                    if u9.TimePosition >= Length - 0.15 then
                        for i = #u8, 1, -1 do
                            local v13 = u8[i];
                            local v14;

                            if typeof(v13) == "Instance" and (v13:IsA("Sound") and (v13.SoundId == "rbxassetid://112690935459294" and v13:IsDescendantOf(u2))) then
                                table.remove(u8, i);
                                game:GetService("Debris"):AddItem(v13, math.max(v13.TimeLength - v13.TimePosition, 0) + 0.5);
                                v14 = i;
                            else
                                v14 = i;
                            end;
                        end;

                        return;
                    end;

                    task.wait(0.05);
                end;
            end);
        end
    };
end;