-- ModuleScript: Iron Combo
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Iron Combo

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local enable = p1.enable;
    local markerBind = p1.markerBind;
    local parent = p1.parent;
    local shake = p1.shake;

    return {
        StartupFunction = function(u2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy), parent (copy), emitAll (copy), shake (copy), enable (copy), markerBind (copy)
            local Char = u2.Char;
            local _ = u2.Char.PrimaryPart;
            local targChar = u2.targChar;
            local cleanup = u2.cleanup;
            local u3 = script.RealAssets["Iron Combo"];
            local u4 = {};
            local u5 = nil;
            markerBind({
                DontDisconnectMarkers = false,
                anim = u2.RealAnim,
                markers = {
                    Stomp = function() -- Line: 18
                        -- upvalues: parent (ref), Char (copy), u3 (copy), cleanup (copy), emitAll (ref), shake (ref), u2 (copy)
                        local v6 = parent(Char, u3.Stomp);
                        table.insert(cleanup, v6);
                        v6.Anchored = true;
                        game.Debris:AddItem(v6, 6);
                        emitAll(v6);
                        shake({ Char, u2.CutsceneBind }, 2);
                    end,

                    Hit1 = function() -- Line: 29
                        -- upvalues: parent (ref), Char (copy), u3 (copy), cleanup (copy), u5 (ref), targChar (copy), emitAll (ref), shake (ref), u2 (copy)
                        local v7 = parent(Char, u3.VictimEffect);
                        table.insert(cleanup, v7);
                        game.Debris:AddItem(v7, 6);
                        v7.Transparency = 1;
                        u5 = v7;
                        local Weld = Instance.new("Weld");
                        table.insert(cleanup, Weld);
                        Weld.Part0 = targChar.Torso;
                        Weld.Part1 = v7;
                        Weld.Parent = v7;
                        emitAll(v7);
                        shake({ Char, u2.CutsceneBind }, 2);
                    end,

                    Hit2 = function() -- Line: 47
                        -- upvalues: shake (ref), Char (copy), u2 (copy), emitAll (ref), u5 (ref)
                        shake({ Char, u2.CutsceneBind }, 2);
                        emitAll(u5);
                    end,

                    Rotation = function() -- Line: 52
                        -- upvalues: u3 (copy), cleanup (copy), Char (copy), emitAll (ref), enable (ref), u4 (copy)
                        local v8 = u3.SpinKick:Clone();
                        table.insert(cleanup, v8);
                        game.Debris:AddItem(v8, 6);
                        v8.Parent = workspace.Thrown;
                        local v9 = u3.BodyRotation:Clone();
                        table.insert(cleanup, v9);
                        game.Debris:AddItem(v9, 6);
                        v9.Parent = workspace.Thrown;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = Char["Left Leg"];
                        Weld.Part1 = v8;
                        Weld.Parent = v8;
                        Weld.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(0, 3.141592653589793, 0);
                        local Weld2 = Instance.new("Weld");
                        Weld2.Part0 = Char.Torso;
                        Weld2.Part1 = v9;
                        Weld2.Parent = v9;
                        table.insert(cleanup, Weld);
                        table.insert(cleanup, Weld2);
                        emitAll(v8);
                        enable(v8, true);
                        enable(v9, true);

                        for _, v in pairs({ v9, v8 }) do
                            table.insert(u4, v);
                        end;
                    end,

                    Hit3 = function() -- Line: 87
                        -- upvalues: shake (ref), Char (copy), u2 (copy), u4 (copy), enable (ref), emitAll (ref), u5 (ref)
                        shake({ Char, u2.CutsceneBind }, 2);

                        for _, v in pairs(u4) do
                            enable(v, false);
                        end;

                        emitAll(u5);
                    end,

                    Hit4 = function() -- Line: 97
                        -- upvalues: shake (ref), Char (copy), u2 (copy), emitAll (ref), u5 (ref)
                        shake({ Char, u2.CutsceneBind }, 2);
                        emitAll(u5);
                    end,

                    Hit5 = function() -- Line: 103
                        -- upvalues: shake (ref), Char (copy), u2 (copy), emitAll (ref), u5 (ref), u3 (copy), parent (ref), cleanup (copy)
                        shake({ Char, u2.CutsceneBind }, 4, 0.5);
                        emitAll(u5);

                        for _, v in pairs({ u3.Knockback, u3.KnockbackDust }) do
                            local v10 = parent(Char, v);
                            v10.Anchored = true;
                            game.Debris:AddItem(v10, 5);
                            table.insert(cleanup, v10);
                            emitAll(v10);
                        end;
                    end
                },
                sendingdata = u2,
                cleanup = cleanup
            });
        end
    };
end;