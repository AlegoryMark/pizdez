-- ModuleScript: Boxed Up
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Boxed Up

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;

    return {
        ManualVfxMarkers = {
            axekick = function(p2) -- Line: 6
                -- upvalues: script (copy), emitAll (copy)
                local Char = p2.Char;
                local u3 = script.RealAssets["Boxed Up"].Part:Clone();
                u3.Transparency = 1;
                u3.Parent = workspace.Thrown;
                game.Debris:AddItem(u3, 5);
                u3.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0.4, -2.75, -4.5);
                task.delay(0.055, function() -- Line: 14
                    -- upvalues: emitAll (ref), u3 (copy)
                    emitAll(u3);
                end);
                table.insert(p2.cleanup, u3);
            end
        }
    };
end;