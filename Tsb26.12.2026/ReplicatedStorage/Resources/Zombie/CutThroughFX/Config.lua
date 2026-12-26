-- ModuleScript: Config
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/Config

-- Decompiled with Potassium's decompiler.

return {
    Scene = "Cut Through Whiff",
    DashStart = 63,
    End = 166,
    Origin = CFrame.new(420, 3, -150, -1, 0, 0, 0, 1, 0, 0, 0, -1),
    Follow = CFrame.new(0.075134, -0.896758, 0.583908, -1, 0, 0, 0, 1, 0, 0, 0, -1),
    Path = {
        0,
        7.886673,
        15.063538,
        21.594482,
        27.537643,
        32.945923,
        37.867462,
        42.346054,
        46.42157,
        50.130295,
        53.505234,
        56.576431,
        59.371223,
        61.914474,
        64.228844,
        66.334915,
        68.251434,
        69.995476,
        71.66214,
        73.328812,
        74.995476,
        76.66214,
        78.328812,
        79.995476,
        81.66214,
        83.328812,
        84.995476,
        86.66214,
        88.328812,
        89.995476,
        91.66214,
        93.328812,
        94.995476,
        96.66214,
        98.328812,
        99.995476,
        101.66214,
        103.328812,
        104.995476,
        106.66214,
        108.328812,
        109.995476,
        111.66214,
        113.328812,
        114.995476,
        116.66214,
        118.328812,
        119.995476,
        121.66214,
        123.328812,
        124.995476,
        126.66214,
        128.328812,
        129.995468,
        131.66214,
        133.328812,
        134.995468,
        136.66214,
        138.328812,
        139.995468,
        141.66214,
        143.328812,
        144.995468,
        146.66214,
        148.328812,
        149.995468,
        151.66214,
        153.328812,
        154.995468,
        156.66214,
        158.328812,
        159.995468,
        161.66214,
        163.328812,
        164.995468,
        166.66214,
        168.328812,
        169.828812,
        171.178802,
        172.393814,
        173.487305,
        174.471451,
        175.357193,
        176.154358,
        176.871796,
        177.517502,
        178.098633,
        178.621643,
        179.092361,
        179.516006,
        179.897293,
        180.240448,
        180.549271,
        180.827225,
        181.077393,
        181.302536,
        181.505157,
        181.687531,
        181.851654,
        181.999374,
        182.132309,
        182.251968,
        182.35965,
        182.456558
    },
    Trails = { "Rock Trail L", "Rock Trail R" },
    TrailSpacing = 6,
    TrailCluster = 3,
    TrailScatter = 1.5,
    Lifetime = 12,
    Timeline = {
        {
            Frame = 7,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].User[\"Machete Left\"].Blade.Attachment)"
        },
        {
            Frame = 12,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].User[\"Machete Left\"].Blade.E1, workspace[\"Cut Through Whiff\"].User[\"Machete Right\"].Blade.E1)"
        },
        {
            Frame = 16,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].User[\"Machete Left\"].Blade.Attachment)"
        },
        {
            Frame = 20,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].Start)"
        },
        {
            Frame = 37,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].User.Head[\"1\"], workspace[\"Cut Through Whiff\"].User.Head[\"2\"])"
        },
        {
            Frame = 40,
            Code = "require(game.ReplicatedStorage.CutThroughWhiff.Haki:Clone()).Play(workspace[\"Cut Through Whiff\"].User)"
        },
        {
            Frame = 48,
            Code = "require(game.ReplicatedStorage.CutThroughWhiff.Haki:Clone()).Release(workspace[\"Cut Through Whiff\"].User)"
        },
        {
            Frame = 60,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"][\"meshes n beams\"])\nshared.vfx.emit(workspace[\"Cut Through Whiff\"].Follow)"
        },
        {
            Frame = 63,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].Shake)"
        },
        {
            Frame = 72,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].EW)"
        },
        {
            Frame = 80,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].M2)"
        },
        {
            Frame = 107,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].EW2)"
        },
        {
            Frame = 116,
            Code = "shared.vfx.emit(workspace[\"Cut Through Whiff\"].M3)"
        }
    }
};