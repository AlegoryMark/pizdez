-- ModuleScript: Folk Band
-- Path: ReplicatedStorage/Emotes/Defs/Folk Band

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Animation = 131512449351432,
        Looped = true,
        Stun = "Slowed",
        Multi = {
            Range = 30,
            Roles = { {
                    Name = "Concertina",
                    Animation = 131512449351432,
                    Music = { "rbxassetid://132354881276036", "rbxassetid://131989956443645" }
                }, {
                    Name = "Banjo",
                    Animation = 92562795582030,
                    Music = { "rbxassetid://77659351863389", "rbxassetid://115799470765817" }
                }, {
                    Name = "Flute",
                    Animation = 116499811875649,
                    Music = { "rbxassetid://98534787482282", "rbxassetid://136257198824843" }
                }, {
                    Name = "Drums",
                    Animation = 106982216195503,
                    Music = { "rbxassetid://79872608820524", "rbxassetid://75926844336021" }
                } }
        }
    };
end;