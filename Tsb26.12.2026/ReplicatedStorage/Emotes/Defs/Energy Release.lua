-- ModuleScript: Energy Release
-- Path: ReplicatedStorage/Emotes/Defs/Energy Release

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 120953105100764,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = {
            {
                Volume = 2,
                SoundId = ({ "rbxassetid://132683371495025", "rbxassetid://128900017804077" })[math.random(1, 2)]
            }
        },

        Startup = function(p8, p9, p10, p11, u12) -- Line: 18, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local u13 = script["PowerupT Hing"]:Clone();
            u13:SetAttribute("EmoteProperty", true);
            table.insert(p8, u13);
            cs:AddTag(u13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            u13.Parent = u2;
            local Weld = Instance.new("Weld");
            Weld.Parent = u13;
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = u13;
            wait(0.25);

            local function u15(p14) -- Line: 31
                -- upvalues: u2 (ref)
                local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(u2);

                if PlayerFromCharacter then
                    game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
                        Effect = "Camshake",
                        Intensity = p14
                    });
                end;
            end;

            if u12.interrupted then
                return;
            end;

            u15(1);
            u13.BurstAir.Burst:Emit(1);

            for _, child in pairs(u13.Floor:GetChildren()) do
                if tostring(child) ~= "Crack" then
                    child.Enabled = true;
                end;
            end;

            task.delay(0.85, function() -- Line: 53
                -- upvalues: u12 (copy), u13 (copy), u15 (copy)
                if u12.interrupted then
                    return;
                end;

                for i = 1, 3 do
                    if u12.interrupted then
                        return;
                    end;

                    for i2, child in pairs(u13.Lightning:GetChildren()) do
                        if i2 == 3 then
                            child.Enabled = true;
                        else
                            u15(1);
                            child:Emit(math.random(2, 5));
                        end;
                    end;

                    wait(i == 2 and 1.75 or 1);
                end;
            end);
            task.delay(4, function() -- Line: 74
                -- upvalues: u12 (copy), u15 (copy), u13 (copy)
                if u12.interrupted then
                    return;
                end;

                u15(2);
                u13.Floor.Crack:Emit(1);

                for _, child in pairs(u13.Lightning:GetChildren()) do
                    child.Enabled = false;
                end;

                for _, child in pairs(u13.BurstAir:GetChildren()) do
                    if tostring(child) ~= "Burst" then
                        child:Emit(child:GetAttribute("EmitCount") * 1.2);
                    end;
                end;

                for _, child in pairs(u13.Floor:GetChildren()) do
                    if tostring(child) ~= "Crack" then
                        child.Enabled = false;
                    end;
                end;
            end);
        end
    };
end;