-- ModuleScript: Absolute cinema
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Absolute cinema

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local _ = p1.script;

    local function emit(p2) -- Line: 3
        local Descendants = p2:GetDescendants();

        if p2:IsA("ParticleEmitter") then
            table.insert(Descendants, p2);
        end;

        for _, v in ipairs(Descendants) do
            if v:IsA("ParticleEmitter") then
                local v3 = v:GetAttribute("EmitCount") or 1;

                if v3 > 0 then
                    v:Emit(v3);
                end;
            end;
        end;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p4) -- Line: 19, Name: StartupFunction
            -- upvalues: emit (copy)
            local Char = p4.Char;
            local Bind = p4.Bind;

            if not (Char and Bind) then
                return;
            end;

            task.spawn(function() -- Line: 24
                -- upvalues: Bind (copy), Char (copy), emit (ref)
                local Couch = Bind:WaitForChild("Couch", 3);

                if not Couch then
                    return;
                end;

                local u5 = -1;
                local u6 = {};
                local u7 = nil;

                local function clear() -- Line: 30
                    -- upvalues: u7 (ref)
                    if u7 then
                        u7:Disconnect();
                    end;
                end;

                u7 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 35
                    -- upvalues: Bind (ref), Char (ref), u7 (ref), u5 (ref), u6 (ref), emit (ref), Couch (copy)
                    if not (Bind.Parent and Char.Parent) then
                        if u7 then
                            u7:Disconnect();
                        end;

                        return;
                    end;

                    local v8 = nil;

                    for _, v in ipairs(Char.Humanoid.Animator:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId:find("126284382237574", 1, true) then
                            v8 = v;
                            break;
                        end;
                    end;

                    if not v8 or v8.Length <= 0 then
                        return;
                    end;

                    if v8.TimePosition < u5 - 0.1 then
                        u6 = {};
                    end;

                    u5 = v8.TimePosition;
                    local v9 = v8.TimePosition * 60;

                    for _, v in ipairs({ { 4, "Dust" }, { 63, "Text" } }) do
                        if not u6[v[2]] and v[1] <= v9 then
                            u6[v[2]] = true;
                            emit(Couch[v[2]]);
                            Bind:SetAttribute(v[2] .. "CueTime", v8.TimePosition);
                        end;
                    end;
                end);
                Bind.Destroying:Once(clear);
            end);
        end
    };
end;