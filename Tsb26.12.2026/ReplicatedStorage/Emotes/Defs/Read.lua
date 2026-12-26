-- ModuleScript: Read
-- Path: ReplicatedStorage/Emotes/Defs/Read

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 13735596559,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            book = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://7244593699",
                    Volume = 0.75,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://4458782689",
                    Volume = 0.75,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            start = function(p8, p9) -- Line: 20
                -- upvalues: props (copy), u2 (copy), ogsfx (copy), maxdist (copy)
                local v10 = props.Book.BookRig:Clone();
                local v11 = props.Book.MiddleCover:Clone();
                v11.Part0 = u2["Left Arm"];
                v11.Part1 = v10.MiddleCover;
                v11.Parent = u2["Left Arm"];
                v10.LeftCover.SurfaceGui.TextLabel.Text = u2.Name;
                v10:SetAttribute("EmoteProperty", true);
                v11:SetAttribute("EmoteProperty", true);
                v10.Parent = u2;
                table.insert(p9, v10);
                table.insert(p9, v11);
                p8.book = v10;
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.3333333333333333,
                    PlaybackSpeed = 1.5,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.25,
                    Volume = 0.39999999999999997,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://13726870246",
                    Volume = 0.39999999999999997,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            up = function() -- Line: 58
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://4458775948",
                    Volume = 0.6,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            close = function() -- Line: 66
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://3763472732",
                    Volume = 0.7,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            away = function() -- Line: 74
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://3848838070",
                    Volume = 0.39999999999999997,
                    PlaybackSpeed = 1.5,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            gone = function(p12) -- Line: 83
                if p12.book then
                    p12.book:Destroy();
                end;
            end,

            swish1 = function() -- Line: 89
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://4458759938",
                    Volume = 0.5,
                    PlaybackSpeed = 1.15,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            swish2 = function() -- Line: 98
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://3929467449",
                    Volume = 0.5,
                    PlaybackSpeed = 1.35,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            swish3 = function() -- Line: 107
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://3929467229",
                    Volume = 0.5,
                    PlaybackSpeed = 1.25,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            swish4 = function() -- Line: 116
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://4458759938",
                    Volume = 0.5,
                    PlaybackSpeed = 1.25,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            step = function() -- Line: 125
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            step2 = function() -- Line: 135
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;