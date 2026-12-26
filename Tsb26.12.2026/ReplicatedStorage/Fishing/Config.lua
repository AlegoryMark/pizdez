-- ModuleScript: Config
-- Path: ReplicatedStorage/Fishing/Config

-- Decompiled with Potassium's decompiler.

local u1 = {
    ToolName = "FishingRod",
    RodGrip = CFrame.new(
        -0.109346628,
        -0.999999762,
        -0.239497915,
        -1.34117556e-6,
        1.41557655e-6,
        -1,
        2.3841416e-7,
        1,
        1.41555631e-6,
        1,
        -2.38408617e-7,
        -1.34115373e-6
    ),
    RodSlide = Vector3.new(0.4, 0, 0),
    StateName = "Fishing",
    WaterTag = "FishingWater",
    PromptTag = "FishingPrompt",
    Shore = 12,
    AutoCast = 0.35,
    LineLimit = 60,
    BiteTurn = 16,
    MaxDistance = 45,
    MinDistance = 6,
    Aim = {
        Down = -50,
        Up = 0
    },
    CastDelay = 0.15,
    Animations = {
        HoldIdle = "rbxassetid://134471495551924",
        Cast = "rbxassetid://133367043300735",
        StrugglingIdle = "rbxassetid://108389766178730",
        Catch = "rbxassetid://104593688398720",
        CatchFail = "rbxassetid://126068390791578",
        FadeIn = {
            HoldIdle = 0.08
        },
        Pushes = {
            Catch = {
                Back = 1,
                Time = 0.4
            },
            FailBefore = {
                Back = 0.8,
                Time = 0.4,
                Delay = 0.2
            },
            FailAfter = {
                Back = 1.2,
                Time = 0.5
            }
        }
    },
    LockMovement = true,
    FlightTime = { 0.6, 1.15 },
    ArcHeight = { 3, 0.25 },
    Drag = 1.5,
    Yank = {
        Height = 0.45,
        Time = { 0.3, 0.55 }
    },
    ReelTime = 0.28,
    ReelSpeed = 75,
    ReelHop = 0.15,
    Plop = {
        Dip = 0.35,
        Time = 1.1
    },
    Float = {
        Height = 0.08,
        Period = 1.6,
        Tilt = 5
    },
    Bite = {
        Window = 2,
        LateClick = 0.5,
        Tugs = 4,
        TugTime = 0.35,
        Dip = 0.45,
        Jerk = 0.35,
        TugSplash = 0.75,
        Finish = 0.55,
        BigSplash = "BigSplash",
        BigDrops = 2,
        Nibble = {
            Dip = 0.4,
            Time = 0.45,
            Gap = 0.65,
            Splash = 0.5
        },
        Delay = { 4, 12 },
        Gap = { 0.4, 0.65 }
    },
    Catch = {
        Model = "Present",
        Lid = "Top",
        Scale = 1.5,
        CarryScale = 2.433,
        CarryEarly = 0.35,
        CarryWait = 1.5,
        LeapHeight = 6,
        LeapBase = 0.9,
        Fade = 0.6,
        Models = {
            Gold = "Present2",
            Diamond = "Present2",
            Rainbow = "Present3",
            Christmas = "Present4"
        },
        CarryAt = CFrame.new(
            -0.0458670929,
            0.503498197,
            -3.47879291,
            -0.0567889214,
            0.00229912833,
            -0.998383522,
            0.270249158,
            0.962700546,
            -0.0131550506,
            0.961114168,
            -0.2705594,
            -0.0552920662
        ),
        LeapTime = { 0.8, 1.05 },
        Wiggle = { 0.35, 0.8 },
        Hold = { 2.6, 3.4 }
    },
    Confetti = {
        Particles = 0.5,
        ParticleScale = 0.45,
        Trails = {
            Count = 4,
            SpeedMin = 13,
            SpeedMax = 19,
            UpBias = 1.4,
            Gravity = 45,
            Drag = 0.6,
            Curl = 0.8,
            Width = 0.6,
            MaxLife = 2.5
        },
        Pieces = {
            Count = 8,
            SpeedMin = 9,
            SpeedMax = 15,
            UpBias = 1.2,
            Gravity = 45,
            AirDrag = 2,
            FallMin = 3.5,
            FallMax = 6,
            SwayMin = 1,
            SwayMax = 2.5,
            Spin = 8,
            SizeMin = Vector3.new(0.28, 0.03, 0.18),
            SizeMax = Vector3.new(0.45, 0.03, 0.28),
            StayTime = 2.5,
            ShrinkTime = 0.5,
            MaxOnGround = 60
        },
        Colors = {
            Color3.fromRGB(255, 70, 70),
            Color3.fromRGB(255, 211, 79),
            Color3.fromRGB(87, 255, 84),
            Color3.fromRGB(89, 202, 255),
            Color3.fromRGB(255, 108, 240)
        }
    },
    Chances = {
        Normal = 50,
        Gold = 25,
        Diamond = 14,
        Rainbow = 8,
        Christmas = 3
    },
    Prizes = {
        Limited = true,
        Gift = true
    },
    Rarities = {
        Gold = {
            BigSplash = "Gold/BigSplash",
            Drop = "Gold/water/Gold",
            DropSplash = "Gold/water/smallGoldsplash",
            TugSplash = "Gold/BigSplash",
            TugScale = 0.21,
            RareTugs = 4
        },
        Diamond = {
            BigSplash = "Diamond/BigSplash",
            Drop = "Diamond/water/Diamon",
            DropSplash = "Diamond/water/smallDiamondsplash",
            TugSplash = "Diamond/BigSplash",
            TugScale = 0.21,
            TugDrops = 2,
            TugParticles = 0.4,
            RareTugs = 4
        },
        Rainbow = {
            BigSplash = "Rainbow/BigSplash",
            Drop = "Rainbow/water/Gold",
            DropSplash = "Rainbow/water/smallGoldsplash",
            TugSplash = "Rainbow/BigSplash",
            TugScale = 0.21,
            RareTugs = 4
        },
        Christmas = {
            BigSplash = "Christmas/BigSplash",
            DropSplash = "Christmas/water/smallDiamondsplash",
            TugSplash = "Christmas/BigSplash",
            TugScale = 0.21,
            TugDrops = 2,
            TugParticles = 0.4,
            RareTugs = 4,
            DropColors = {
                Color3.fromRGB(215, 12, 28),
                Color3.fromRGB(40, 200, 90),
                Color3.fromRGB(255, 210, 90),
                Color3.fromRGB(245, 250, 255)
            }
        }
    }
};
u1.Rarities.Gift = u1.Rarities.Christmas;
u1.Rarities.Limited = u1.Rarities.Rainbow;
u1.Minigame = {
    OnScreen = false,
    ShareRate = 15,
    WorldHeight = 6.5,
    WorldOffset = Vector3.new(-3.5, 0.3, 0.6),
    Scale = 0.9,
    FollowGap = 16,
    StartProgress = 0.35,
    GainRate = 0.28,
    LossRate = 0.23,
    CrankSpeed = 900,
    BarSpeed = 1.35,
    ReelLock = 0.75,
    Difficulty = {
        Normal = {
            HookSize = 0.32,
            Difficulty = 0.65
        },
        Gold = {
            HookSize = 0.28,
            Difficulty = 0.75
        },
        Diamond = {
            HookSize = 0.25,
            Difficulty = 0.85
        },
        Rainbow = {
            HookSize = 0.22,
            Difficulty = 0.85
        },
        Christmas = {
            HookSize = 0.21,
            Difficulty = 0.95
        },
        Gift = {
            HookSize = 0.25,
            Difficulty = 0.85
        },
        Limited = {
            HookSize = 0.3,
            Difficulty = 0.55
        }
    },
    FishColors = {
        Normal = {
            Angle = 90,
            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 205, 255)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(64, 132, 214)), ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 90, 170)) })
        },
        Gold = {
            Angle = 90,
            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 120)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(245, 184, 52)), ColorSequenceKeypoint.new(1, Color3.fromRGB(205, 128, 24)) })
        },
        Diamond = {
            Angle = 90,
            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(205, 250, 255)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(125, 215, 245)), ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 150, 230)) })
        },
        Rainbow = {
            Angle = 0,
            Spin = 220,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 92, 92)),
                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 170, 60)),
                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(240, 220, 70)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(80, 210, 120)),
                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(70, 150, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 100, 255))
            })
        },
        Christmas = {
            Angle = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 70, 80)),
                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(205, 30, 45)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(40, 165, 80)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 130, 60))
            })
        },
        Gift = {
            Angle = 90,
            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 225, 225)), ColorSequenceKeypoint.new(1, Color3.fromRGB(225, 25, 40)) })
        },
        Limited = {
            Angle = 0,
            Spin = 220,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 225, 110)),
                ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 120, 215)),
                ColorSequenceKeypoint.new(0.7, Color3.fromRGB(150, 80, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 225, 110))
            })
        }
    }
};
u1.Sounds = {
    Escape = "rbxassetid://86882482461211",
    Volume = 0.02,
    CatchVolume = 0.3,
    CatchRarityVolume = 0.5,
    BobberLand = "rbxassetid://80408983474415",
    BobberLandVolume = 0.5,
    PitchVary = 0.08,
    BobberLoop = "rbxassetid://102869918390691",
    BobberLoopVolume = 0.5,
    StruggleLoop = "rbxassetid://128149806331652",
    StruggleLoopVolume = 0.5,
    CastRod = "rbxassetid://106208744370784",
    CastRodVolume = 0.5,
    CatchRod = "rbxassetid://140374797783529",
    CatchRodVolume = 0.5,
    Snap = "rbxassetid://86727653530739",
    SnapVolume = 0.5,
    ReelStart = "rbxassetid://77206722276373",
    ReelStartVolume = 0.5,
    PresentPop = "rbxassetid://104865316718567",
    PresentPopVolume = 0.8,
    GiftFly = "rbxassetid://80637682182824",
    GiftFlyVolume = 1.8,
    GiftOpen = "rbxassetid://129360645036641",
    GiftOpenVolume = 0.5,
    GiftOpenSplit = 0.85,
    GiftOpenBurst = 1.08,
    GiftOpenEnd = 2.6,
    Catch = { "rbxassetid://121388227011978", "rbxassetid://102257225416086" },
    CatchRarity = {
        Normal = "rbxassetid://88561744180039",
        Gold = "rbxassetid://74307311321926",
        Diamond = "rbxassetid://116752650212544",
        Rainbow = "rbxassetid://97045985225365",
        Christmas = "rbxassetid://102591060182703",
        Gift = "rbxassetid://102591060182703",
        Limited = "rbxassetid://97045985225365"
    }
};
u1.CatchPopup = {
    Image = "rbxassetid://104669608285552",
    Present = "rbxassetid://121042884301760",
    Gift = "CHRISTMAS PRESENT",
    Limited = "LIMITED EMOTE PRESENT",
    Title = "YOU CAUGHT",
    Size = 0.22,
    Height = 0.32,
    Spin = 40,
    Hold = 1.5,
    Outline = 0.012
};
u1.Gingerbread = {
    Icon = "rbxassetid://96600865369364",
    IconRect = Rect.new(124, 124, 910, 910),
    Rewards = {
        Normal = 5,
        Gold = 10,
        Diamond = 15,
        Rainbow = 25,
        Christmas = 50,
        Gift = 50,
        Limited = 50
    },
    PrivateRewards = {
        Normal = 1,
        Gold = 1,
        Diamond = 1,
        Rainbow = 2,
        Christmas = 3,
        Gift = 3,
        Limited = 3
    },
    Flash = {
        Strength = 0.2,
        Width = 0.3,
        In = 0.06,
        Out = 0.45,
        Color = Color3.fromRGB(255, 241, 165)
    }
};
u1.Shake = {
    Fight = 0.12,
    Hold = 1.5,
    Every = 0.03333333333333333,
    Cast = 0.6,
    Reel = 2,
    Catch = 1.6,
    Fail = 2.6
};
u1.ReelFlash = {
    Transparency = 0.1,
    Time = 0.45,
    Color = Color3.new(1, 1, 1)
};
u1.Iframes = {
    After = 1.5,
    Max = 60,
    Rarities = {
        Gold = true,
        Diamond = true,
        Rainbow = true,
        Christmas = true,
        Gift = true,
        Limited = true
    }
};
u1.HookAlert = {
    Model = "ExclamationMark",
    Size = 1.4,
    Height = 1.5,
    Rise = 1,
    Glow = 1.5,
    LightRange = 6,
    In = 0.2,
    Out = 0.25,
    Sound = "rbxassetid://114304247839263",
    SoundVolume = 0.5,
    SoundPitch = 1,
    Color = Color3.fromRGB(255, 35, 35)
};
u1.BiteFlash = {
    Strength = 0.45,
    Width = 0.3,
    In = 0.1,
    Out = 0.7,
    Color = Color3.fromRGB(185, 90, 255)
};
u1.Drops = {
    Count = 6,
    Spread = 45,
    Gravity = 90,
    Speed = { 14, 24 }
};
u1.Line = {
    Width = 0.05,
    Transparency = 0.2,
    Slack = 0.12,
    FlySlack = 0.05,
    Color = Color3.fromRGB(235, 235, 235)
};
u1.MaxPerSecond = 4;

function u1.reward(p2) -- Line: 352
    -- upvalues: u1 (copy)
    local Gingerbread = u1.Gingerbread;
    local v3 = script.Parent:GetAttribute("Private") and Gingerbread.PrivateRewards or Gingerbread.Rewards;

    return v3[p2 or "Normal"] or v3.Normal;
end;

function u1.biteWait(p4, p5) -- Line: 358
    -- upvalues: u1 (copy)
    local Delay = u1.Bite.Delay;

    return Random.new(math.floor(p4) % 1073741824 + 31 + (p5 or 0) * 7919):NextNumber(Delay[1], Delay[2]);
end;

function u1.catchTimes(p6) -- Line: 363
    -- upvalues: u1 (copy)
    local Catch = u1.Catch;
    local Random_new_ret = Random.new(math.floor(p6) % 1073741824 + 11);

    return Random_new_ret:NextNumber(Catch.LeapTime[1], Catch.LeapTime[2]), Random_new_ret:NextNumber(Catch.Wiggle[1], Catch.Wiggle[2]), Random_new_ret:NextNumber(Catch.Hold[1], Catch.Hold[2]);
end;

function u1.waterNear(p7) -- Line: 369
    -- upvalues: u1 (copy)
    local Map = workspace:FindFirstChild("Map");

    if not Map then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { Map };

    for _, v in game:GetService("CollectionService"):GetTagged(u1.WaterTag) do
        local v8 = v.CFrame:PointToObjectSpace(p7);
        local v9 = v.Size / 2;
        local v10 = v8.Y - v9.Y;

        if v10 > -4 and (v10 < 12 and (math.abs(v8.X) <= v9.X + u1.Shore and math.abs(v8.Z) <= v9.Z + u1.Shore)) then
            local v11 = (v.Position - p7) * Vector3.new(1, 0, 1);
            local v12 = v11.Magnitude <= 0.001 and Vector3.new(0, 0, 0) or v11.Unit;
            local v13 = v;

            for i = 0, u1.Shore, 4 do
                local v14 = p7 + v12 * math.min(i, v11.Magnitude);
                local v15 = workspace:Raycast(v14 + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

                if v15 and v15.Instance == v13 then
                    return v15.Position;
                end;

                local _ = i;
            end;
        end;
    end;

    return nil;
end;

function u1.inLake(p16) -- Line: 392
    -- upvalues: u1 (copy)
    local Map = workspace:FindFirstChild("Map");

    if not Map then
        return false;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { Map };

    local function under(p17) -- Line: 398
        -- upvalues: RaycastParams_new_ret (copy), u1 (ref)
        local v18 = p17 + Vector3.new(0, 1, 0);
        local v19 = p17.Y - 20;

        for i = 1, 6 do
            local v20 = workspace:Raycast(v18, Vector3.new(0, v19 - v18.Y, 0), RaycastParams_new_ret);

            if not v20 then
                return nil, false;
            end;

            if v20.Instance:HasTag(u1.WaterTag) then
                return v20, true;
            end;

            if v20.Instance.Name ~= "ice" then
                return v20, false;
            end;

            v18 = v20.Position - Vector3.new(0, 0.05, 0);
            local _ = i;
        end;

        return nil, false;
    end;

    local _, v21 = under(p16);

    if not v21 then
        return false;
    end;

    for i = -1, 1 do
        local v22 = i;

        for i2 = -1, 1 do
            local v23, v24 = under(p16 + Vector3.new(v22 * 1.2, 0, i2 * 1.2));

            if v23 and (not v24 and math.abs(v23.Position.Y - (p16.Y - 3)) < 0.6) then
                return false;
            end;

            local _ = i2;
        end;
    end;

    return true;
end;

return u1;