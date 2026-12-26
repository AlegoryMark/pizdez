-- ModuleScript: Absolute cinema
-- Path: ReplicatedStorage/Emotes/Defs/Absolute cinema

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 126284382237574,
        Looped = false,
        Ease = 0,
        Stun = "Freeze",
        NoRotate = true,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://106523863945534",
                ParentTorso = true,
                Volume = 1
            } },

        Startup = function(p8, p9) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            p9.Priority = Enum.AnimationPriority.Action4;
            local v10 = script.VFX.RealAssets.CinemaIronDiagnosis["Absolute cinema"];
            local v11 = v10.Prop:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            v11.Name = "Absolute cinemaProps";
            local v12 = v10.Joints:GetChildren()[1];
            local v13 = u2[v12:GetAttribute("LimbName")].CFrame * v12:GetAttribute("SourceLimb"):Inverse();

            for _, descendant in ipairs(v11:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CFrame = v13 * descendant.CFrame;
                    descendant.Anchored = false;
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                end;
            end;

            for _, child in ipairs(v10.Joints:GetChildren()) do
                local v14 = child:Clone();
                v14:SetAttribute("EmoteProperty", true);
                table.insert(p8, v14);
                v14.Part0 = u2[v14:GetAttribute("LimbName")];
                v14.Part1 = v11:FindFirstChild(v14:GetAttribute("PartName"), true);
                v14.Parent = v14.Part0;
            end;

            v11.Parent = u2;
            v11:SetAttribute("SceneStarted", workspace:GetServerTimeNow() - p9.TimePosition);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Absolute cinema",
                AnimSent = 126284382237574,
                Character = u2,
                RealBind = v11
            });
        end
    };
end;