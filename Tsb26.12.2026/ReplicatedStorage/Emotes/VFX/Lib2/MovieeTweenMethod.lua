-- ModuleScript: MovieeTweenMethod
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/MovieeTweenMethod

-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1
    local info = p1:FindFirstChild("info");
    local goal = p1:FindFirstChild("goal");
    local u3 = {};

    if not info then
        warn("no info");

        return;
    end;

    if goal then
        local function createinfo(p4) -- Line: 16
            -- upvalues: info (copy)
            local v5 = p4:FindFirstChild("info") and p4:FindFirstChild("info"):GetAttributes() or info:GetAttributes();

            return TweenInfo.new(v5.time, Enum.EasingStyle[v5.style], Enum.EasingDirection[v5.direction], tonumber(v5.Repeat), v5.reverse, (tonumber(v5.delay)));
        end;

        for _, child in goal:GetChildren() do
            if not child:IsA("Folder") then
                return;
            end;

            local v6 = createinfo(child);
            local v7;

            if child.Name == "Part" or child.Name == "MeshPart" then
                v7 = child:GetAttributes();
            else
                v7 = false;
            end;

            if v7 then
                v7.CFrame = p1.CFrame * v7.CFrame;
            end;

            local game_TweenService = game.TweenService;
            local v8 = p1:FindFirstChildOfClass(child.Name) or p1;

            if p1:FindFirstChildOfClass(child.Name) or not v7 then
                v7 = child:GetAttributes();
            end;

            local v9 = game_TweenService:Create(v8, v6, v7);
            u3[child.Name .. "Tween"] = v9;
        end;

        return {
            tweens = u3,

            play = function() -- Line: 41, Name: play
                -- upvalues: u3 (copy)
                for _, v in u3 do
                    v:Play();
                end;
            end
        };
    end;

    warn("no goal");
end;