-- ModuleScript: KJ Walk
-- Path: ReplicatedStorage/Emotes/VFX/Defs/KJ Walk

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy)
            local Char = p2.Char;
            local Bind = p2.Bind;

            if not (Char and Bind) then
                return;
            end;

            task.spawn(function() -- Line: 10
                -- upvalues: Bind (copy), script (ref), Char (copy)
                local v3 = {};

                for _, descendant in ipairs(Bind:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        v3[descendant] = descendant.LocalTransparencyModifier;
                        descendant.LocalTransparencyModifier = 1;
                    end;
                end;

                pcall(function() -- Line: 18
                    -- upvalues: Bind (ref), script (ref)
                    game:GetService("ContentProvider"):PreloadAsync({ Bind, script.RealAssets.OctoberEmotes["KJ Walk"].PlayerAnimation, script.Parent.CloneGlow });
                end);

                local function flash() -- Line: 21
                    -- upvalues: Char (ref), script (ref)
                    local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");

                    if not HumanoidRootPart then
                        return;
                    end;

                    local v4 = script.Parent.CloneGlow:Clone();
                    v4.Parent = HumanoidRootPart;
                    v4:Emit(5);
                    game:GetService("Debris"):AddItem(v4, v4.Lifetime.Max + 1);
                end;

                if not Bind:IsDescendantOf(Char) then
                    return;
                end;

                for i, v in pairs(v3) do
                    if i.Parent then
                        i.LocalTransparencyModifier = v;
                    end;
                end;

                flash();
                Bind.Destroying:Once(flash);
            end);
        end
    };
end;