-- ModuleScript: Config
-- Path: ReplicatedStorage/ChristmasShop/Config

-- Decompiled with Potassium's decompiler.

return {
    Open = true,
    Price = 500,
    RobuxProduct = ({
        [3808081382] = 3751473979
    })[game.GameId] or 0,
    RobuxPrice = 99,
    Pool = {
        { "Headlock", "Emote" },
        { "In My Head", "Emote" },
        { "Jubi Slide", "Emote" },
        { "Sturdy Dance", "Emote" },
        { "Smile Dance", "Emote" },
        { "Rat Dance", "Emote" },
        { "Wobbly Hero", "Emote" },
        { "Prince of Roblox", "Emote" },
        { "Aura Monster", "Emote" },
        { "RAHHHH", "Emote" },
        { "Release the Ghouls", "Emote" },
        { "I am L", "Emote" },
        { "Hei Party", "Emote" },
        { "Praise the Lord", "Emote" },
        { "Nut Cracker", "Emote" },
        { "Dance of Night", "Emote" },
        { "Jay Walking", "Emote" },
        { "Doom", "Emote" },
        { "Blizzard Aura", "Cosmetic" },
        { "Festive Cloak", "Cosmetic" },
        { "Winter Antlers", "Cosmetic" },
        { "Winter Nevermore", "Cosmetic" },
        { "Frozen Crown", "Cosmetic" },
        { "Frozen Halo", "Cosmetic" },
        { "Santa Hat", "Cosmetic" },
        { "Angels Halo", "Cosmetic" },
        { "Minty Horns", "Cosmetic" },
        { "Krampus Horns", "Cosmetic" },
        { "Candy Horns", "Cosmetic" },
        { "Ice Crown", "Cosmetic" },
        { "Frozen Crest", "Cosmetic" },
        { "Turtle Shell", "Cosmetic" },
        { "Cozy Scarf", "Cosmetic" },
        { "Red Scarf", "Cosmetic" },
        { "Frostbitten", "Cosmetic" },
        { "Holly Leaves", "Cosmetic" },
        { "Reindeer Bell", "Cosmetic" },
        { "Festive Lights", "Cosmetic" },
        { "Arm Ribbon", "Cosmetic" },
        { "Bell Gauntlets", "Cosmetic" },
        { "Candy Claws", "Cosmetic" },
        { "Candy Cane Aura", "Cosmetic" },
        { "Presents Aura", "Cosmetic" },
        { "Flow Aura", "Cosmetic" },
        { "Tendril Aura", "Cosmetic" },
        { "Code Aura", "Cosmetic" },
        { "Holy Aura", "Cosmetic" },
        { "Esper Aura", "Cosmetic" },
        { "Sparks Aura", "Cosmetic" },
        { "Angel Wings", "Cosmetic" },
        { "Shadow Cloak", "Cosmetic" },
        { "Soul Cloak", "Cosmetic" },
        { "White Cap", "Cosmetic" },
        { "Straw Hat", "Cosmetic" }
    },
    World = "ChristmasShop",
    Keeper = "Shopkeeper",
    Zone = "ShopZone",
    Range = 16,
    Spot = CFrame.new(0, -0.867, -5.366) * CFrame.Angles(0, 3.141592653589793, 0),
    State = "HoldingPresent",
    Present = "ShopPresent",
    Lead = 0,
    CookieGone = 2.05,
    BoxShown = 2.1,
    Take = 5.45,
    Serve = 5.52,
    Drift = 0.25,
    GlowOut = 1.8,
    Twist = CFrame.Angles(0, 1.5707963267948966, 0),
    Receive = "rbxassetid://127869056862835",
    TakeTime = 0.35,
    SlowDiv = 3.2,
    MaxHold = 180,
    ClickGrace = 1,
    Anims = {
        Idle = "rbxassetid://70423691535862",
        ToShop = "rbxassetid://93071373386925",
        ShopIdle = "rbxassetid://136977681894776",
        ToIdle = "rbxassetid://72244005851993",
        HandOver = "rbxassetid://104941101254915"
    },
    Sfx = {
        Range = { 12, 60 },
        Music = {
            Name = "CabinMusic",
            Out = 0.4,
            In = 1.5
        },
        Tracks = {
            Idle = {
                Id = "rbxassetid://78372540690536",
                At = 0,
                Volume = 1
            },
            ToShop = {
                Id = "rbxassetid://100584158264479",
                At = 0,
                Volume = 1
            },
            ShopIdle = {
                Id = "rbxassetid://113450873752113",
                At = 2.6,
                Volume = 1
            },
            ToIdle = {
                Id = "rbxassetid://117265606670152",
                At = 0,
                Volume = 1
            },
            HandOver = {
                Id = "rbxassetid://132123750622879",
                At = 0,
                Volume = 1
            },
            Jingle = {
                Track = "HandOver",
                Id = "rbxassetid://138019559001008",
                At = 0,
                Volume = 0.6
            }
        }
    },
    Carry = {
        Idle = "rbxassetid://113385853412159",
        Walk = "rbxassetid://115346996768701",
        Fade = 0.25,
        Stride = 3.7,
        Loop = {
            Id = "rbxassetid://102489667593087",
            Volume = 0.5,
            Fade = 0.4,
            Range = { 10, 40 }
        },
        Land = { 0.48, 0.97 },
        LandBack = { 0.06, 0.55 },
        Step = {
            Id = "rbxassetid://122958584125903",
            Volume = 0.6,
            Phase = 0.07,
            Back = 0.1,
            Range = { 10, 60 }
        }
    },
    Unwrap = {
        Anim = "rbxassetid://96773709524210",
        Length = 3.42,
        Pop = 2.05,
        Toss = 2.38,
        Release = 2.5,
        Drift = 0.06,
        Hit = 0.083,
        Land = 1.033,
        Done = 3.4,
        Shake = 1,
        Throw = Vector3.new(30, 12, 10),
        Spin = Vector3.new(3, -14, -4),
        Stay = 3.5,
        Vanish = 0.5,
        Floor = 2.2,
        Fade = 0.1,
        Sound = {
            Id = "rbxassetid://102589519823167",
            Volume = 0.8,
            Range = { 10, 60 }
        },
        LandAt = CFrame.new(0.0188, -1.8631, -4.2699),
        Settle = {
            At = 3.3,
            Fade = 0.3
        }
    },
    Catch = {
        Anim = "rbxassetid://109838506993966",
        Length = 1.17,
        Fade = 0.2,
        Blend = 0.12,
        Wait = 1.2
    },
    Give = {
        Giver = "rbxassetid://75204186858144",
        Receiver = "rbxassetid://82713780534012",
        Length = 1.55,
        Catch = 0.56,
        Lead = 0.4,
        Glide = 0.35,
        Apart = 5.5,
        Reach = 12,
        Slack = 4,
        Height = 4,
        Offer = 20,
        Denied = 10,
        Again = 3,
        Hold = 0.375,
        Step = 1.2,
        Fade = 0.1,
        Reward = 25,
        GiveText = "Give present",
        RequestText = "GIFT REQUEST",
        RequestHeight = 180,
        Sound = {
            Id = "rbxassetid://77335581561473",
            Volume = 1,
            Range = { 10, 60 }
        },
        Aww = {
            Id = "rbxassetid://99162523916254",
            Volume = 0.6,
            Range = { 10, 60 }
        },
        Settle = {
            At = 1.1,
            Fade = 0.4
        },
        RequestSound = { "rbxassetid://7116606826", 0.75 },
        ClickSound = { "rbxassetid://6895079853", 1.5 }
    },
    Highlight = {
        Time = 15,
        Fade = 0.35,
        Turn = 0.5,
        Tilt = 10,
        FillFade = 0.55,
        Fill = Color3.fromRGB(255, 210, 80),
        Outline = Color3.new(1, 1, 1)
    },
    Fade = {
        Enter = 0.2,
        Exit = 0.5,
        LeaveDelay = 2,
        EndHold = 0.05,
        MaxTransition = 5
    },
    Menu = {
        Title = "CHRISTMAS SHOP",
        Roll = "PURCHASE",
        Hint = "HOLD TO PURCHASE",
        HintTime = 1.5,
        Closed = "OPENS SOON",
        Owned = "You already own every Christmas shop item.",
        Background = "rbxassetid://131403494348654",
        BackgroundFade = 0.82,
        RollIcon = "rbxassetid://121042884301760",
        Width = 320,
        Row = 58,
        OpenPresent = "OPEN PRESENT",
        GiftPresent = "GIFT",
        Hold = 0.9,
        Delay = 0.6,
        Shake = 5,
        RobuxColor = Color3.fromRGB(158, 255, 174),
        Font = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold),
        ShakeRate = { 28, 52 },
        Hover = { "rbxassetid://112943077059489", 0.5 },
        Click = { "rbxassetid://110471526271093", 1 },
        Short = Color3.fromRGB(255, 95, 95),
        Rattle = {
            Jitter = 0.06,
            Ids = { "rbxassetid://111972703750795", "rbxassetid://131804242418020", "rbxassetid://121924754715659", "rbxassetid://76918081431896", "rbxassetid://102958546936870" },
            Every = { 0.14, 0.05 },
            Volume = { 0.25, 0.55 },
            Pitch = { 0.9, 1.4 }
        },
        Sprinkle = {
            Side = 70,
            Gravity = 1100,
            Size = { 24, 36 },
            Up = { 140, 280 },
            Life = { 0.45, 0.65 }
        },
        Burst = {
            Count = 18,
            Up = 220,
            Gravity = 1400,
            Spin = 720,
            Flash = 0.35,
            Grow = 18,
            Sound = { "rbxassetid://116174701038998", 0.9 },
            Speed = { 0.95, 1.05 },
            Size = { 40, 68 },
            Velocity = { 280, 640 },
            Life = { 0.6, 1 }
        }
    }
};