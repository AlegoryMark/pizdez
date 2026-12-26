-- ModuleScript: Sheathe
-- Path: ReplicatedStorage/Emotes/Defs/Sheathe

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Cooldown = 7.5,
        Animation = 0,
        Sounds = {},

        Startup = function() -- Line: 7, Name: Startup
            -- upvalues: u2 (copy)
            for i = 1, 10 do
                local GrabWeapon = u2:FindFirstChild("GrabWeapon");
                local v8;

                if GrabWeapon then
                    GrabWeapon:Destroy();
                    v8 = i;
                else
                    v8 = i;
                end;
            end;
        end
    };
end;