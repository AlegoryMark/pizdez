-- ModuleScript: BeatBox
-- Path: ReplicatedStorage/Emotes/VFX/Defs/BeatBox

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local RunService = game:GetService("RunService");

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 8, Name: StartupFunction
            -- upvalues: RunService (copy)
            local Char = p2.Char;
            local Bind = p2.Bind;

            if not (Char and Bind) then
                return;
            end;

            task.spawn(function() -- Line: 13
                -- upvalues: Char (copy), Bind (copy), RunService (ref)
                local BeatBoxGem = Char:WaitForChild("BeatBoxGem", 3);

                if BeatBoxGem then
                    BeatBoxGem = BeatBoxGem:FindFirstChildWhichIsA("SurfaceAppearance", true);
                end;

                if not (BeatBoxGem and Bind:IsDescendantOf(game)) then
                    return;
                end;

                local u3 = RunService.RenderStepped:Connect(function() -- Line: 19
                    -- upvalues: BeatBoxGem (copy)
                    BeatBoxGem.Color = Color3.fromHSV(workspace:GetServerTimeNow() / 3 % 1, 0.75, 1);
                end);
                local u4 = nil;
                u4 = Bind.AncestryChanged:Connect(function() -- Line: 23
                    -- upvalues: Bind (ref), u4 (ref), u3 (copy)
                    if Bind:IsDescendantOf(game) then
                        return;
                    end;

                    u4:Disconnect();
                    u3:Disconnect();
                end);
            end);
        end
    };
end;