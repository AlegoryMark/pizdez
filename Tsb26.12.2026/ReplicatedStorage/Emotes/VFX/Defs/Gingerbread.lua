-- ModuleScript: Gingerbread
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Gingerbread

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local u2 = setmetatable({}, {
        __mode = "k"
    });

    local function slow(u3) -- Line: 9
        -- upvalues: Players (copy), u2 (copy), RunService (copy)
        local u4;

        if u3 then
            u4 = u3:FindFirstChildOfClass("Humanoid");
        else
            u4 = u3;
        end;

        if not (u4 and (Players.LocalPlayer.Character == u3 and not u2[u3])) then
            return;
        end;

        u2[u3] = true;
        local u5 = nil;
        local u6 = nil;
        u6 = RunService.PreSimulation:Connect(function() -- Line: 17
            -- upvalues: u3 (copy), u6 (ref), u4 (copy), u5 (ref)
            if not u3:IsDescendantOf(workspace) then
                u6:Disconnect();

                return;
            end;

            local v7 = u3:GetAttribute("GingerbreadWidth") or 0;

            if v7 > 0 and u4.WalkSpeed ~= u5 then
                local v8 = u4;
                v8.WalkSpeed = v8.WalkSpeed * (1 - v7 * 0.04);
                u5 = u4.WalkSpeed;
            end;
        end);
    end;

    local u9 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 31, Name: watch
            -- upvalues: u9 (ref), RunService (copy), script (copy)
            if u9 or not RunService:IsClient() then
                return;
            end;

            u9 = true;
            task.spawn(function() -- Line: 36
                -- upvalues: script (ref)
                pcall(function() -- Line: 37
                    -- upvalues: script (ref)
                    game:GetService("ContentProvider"):PreloadAsync({ script.RealAssets.Gingerbread });
                end);
            end);
        end,

        StartupFunction = function(p10) -- Line: 46, Name: StartupFunction
            -- upvalues: slow (copy)
            slow(p10.Char);
        end
    };
end;