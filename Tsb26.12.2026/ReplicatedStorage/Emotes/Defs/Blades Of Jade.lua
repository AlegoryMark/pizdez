-- ModuleScript: Blades Of Jade
-- Path: ReplicatedStorage/Emotes/Defs/Blades Of Jade

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local emitAll = p1.emitAll;

    return {
        Animation = 121440687354239,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        Infinite = true,
        DontDisconnectMarkers = true,
        Sounds = { {
                SoundId = "rbxassetid://82078299414169",
                Volume = 1,
                Looped = true
            } },
        Keyframes = {
            floorhit = function() -- Line: 15
                -- upvalues: u2 (copy)
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, workspace.Live };

                local function v10(p8) -- Line: 23
                    -- upvalues: u2 (ref), RaycastParams_new_ret (copy)
                    for _, descendant in pairs(p8:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            if tostring(descendant) == "smoke" then
                                local v9 = workspace:Raycast(u2.PrimaryPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                                if v9 and v9.Instance ~= workspace.Terrain then
                                    descendant.Color = ColorSequence.new(v9.Instance.Color);
                                end;
                            end;

                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end;

                for _, v in pairs({ "JadeL", "JadeR" }) do
                    local v11 = u2:FindFirstChild(v);

                    if v11 and v11:IsA("Model") then
                        v10(v11);
                    end;
                end;
            end,

            touchfloor = function() -- Line: 46
                -- upvalues: u2 (copy), emitAll (copy)
                local ClashVFX = u2.PrimaryPart:FindFirstChild("ClashVFX");

                if ClashVFX then
                    emitAll(ClashVFX);
                end;
            end
        },

        Startup = function(u12, p13, p14) -- Line: 55, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy)
            local function _(p15) -- Line: 56
                -- upvalues: u12 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p15:SetAttribute("EmoteProperty", true);
                table.insert(u12, p15);
                cs:AddTag(p15, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;

            local BladesOfJade = script.BladesOfJade;

            for _, child in pairs(BladesOfJade.Attach:GetChildren()) do
                local v16 = child:Clone();
                v16.Parent = u2.Head;
                v16:SetAttribute("EmoteProperty", true);
                table.insert(u12, v16);
                cs:AddTag(v16, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;

            for _, v in pairs({ BladesOfJade.JadeL, BladesOfJade.JadeR }) do
                local v17 = v:Clone();
                v17:SetAttribute("EmoteProperty", true);
                table.insert(u12, v17);
                cs:AddTag(v17, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                local v18 = v17:FindFirstChildOfClass("Motor6D");
                v18:SetAttribute("EmoteProperty", true);
                table.insert(u12, v18);
                cs:AddTag(v18, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                local v19 = u2["Right Arm"];

                if v.Name == "JadeL" then
                    v19 = u2["Left Arm"];
                end;

                v18.Part0 = v19;
                v18.Part1 = v17.ChainPart1;
                v18.Parent = v19;
                v17.Parent = u2;
                v18.Name = "ChainPart1";
            end;

            local v20 = BladesOfJade.Part.ClashVFX:Clone();
            v20.Parent = u2.PrimaryPart;
            v20:SetAttribute("EmoteProperty", true);
            table.insert(u12, v20);
            cs:AddTag(v20, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
        end
    };
end;