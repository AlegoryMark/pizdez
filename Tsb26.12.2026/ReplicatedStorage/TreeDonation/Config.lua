-- ModuleScript: Config
-- Path: ReplicatedStorage/TreeDonation/Config

-- Decompiled with Potassium's decompiler.

local u1 = {
    ZoneTag = "TreeDonationZone",
    TreeTag = "DonationTree",
    Goals = { 10000000, 20000000, 30000000, 40000000 },
    StartTotal = 0,
    SaveName = "ChristmasTree2026",
    Pots = 10,
    SyncTime = 60,
    ReadTime = 300,
    SaveTime = 120,
    StudioSaves = false,
    BoardName = "Gingerbread Leaderboard",
    BoardRows = 15,
    BoardTime = 180,
    TierGap = 1.9,
    TestAmount = 10000000
};

function u1.readGoals() -- Line: 22
    -- upvalues: u1 (copy)
    local Attribute = script.Parent:GetAttribute("Goals");

    if type(Attribute) == "string" then
        for i, v in Attribute:split(",") do
            if u1.Goals[i] and tonumber(v) then
                u1.Goals[i] = tonumber(v);
            end;
        end;
    end;

    return u1.Goals;
end;

return u1;