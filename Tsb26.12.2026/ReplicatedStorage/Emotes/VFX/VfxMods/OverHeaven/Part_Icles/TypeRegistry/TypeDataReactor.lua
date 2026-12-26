-- ModuleScript: TypeDataReactor
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/TypeRegistry/TypeDataReactor

-- Decompiled with Potassium's decompiler.

local v1 = {
    AFTER = { "Stay", "Fade", "Return" },
    BREAK = { "None", "Blocks", "Shards" },
    SHARD_PATTERNS = { "Even", "Around hit", "Cracks" },
    SCATTER_TURN = { "Upright", "Any way" },
    SCATTER_SHAPES = { "Box", "Circle", "Region shape" },
    ReactorProperties = {
        Hold = {
            type = "number",
            default = 0,
            nonNegative = true
        },
        HoldSpread = {
            type = "number",
            default = 0.3,
            nonNegative = true
        },
        Break = {
            type = "string",
            default = "None"
        },
        Pieces = {
            type = "number",
            default = 50,
            nonNegative = true
        },
        ShardPattern = {
            type = "string",
            default = "Even"
        },
        Collapse = {
            type = "boolean",
            default = true
        },
        Group = {
            type = "string",
            default = ""
        },
        Gravity = {
            type = "NumberRange",
            default = NumberRange.new(196.2)
        },
        Bounciness = {
            type = "NumberRange",
            nonNegative = true,
            default = NumberRange.new(0.3, 0.5)
        },
        Friction = {
            type = "NumberRange",
            nonNegative = true,
            default = NumberRange.new(0.5, 0.7)
        },
        TumbleSpeed = {
            type = "NumberRange",
            default = NumberRange.new(90, 360)
        },
        MaxAirTime = {
            type = "number",
            default = 15,
            nonNegative = true
        },
        After = {
            type = "string",
            default = "Stay"
        },
        AfterDelay = {
            type = "number",
            default = 2,
            nonNegative = true
        },
        AfterTime = {
            type = "number",
            default = 1.5,
            nonNegative = true
        },
        ScatterCount = {
            type = "number",
            default = 40,
            nonNegative = true
        },
        ScatterSpacing = {
            type = "number",
            default = 1,
            nonNegative = true
        },
        ScatterTurn = {
            type = "string",
            default = "Upright"
        },
        ScatterSize = {
            type = "NumberRange",
            nonNegative = true,
            default = NumberRange.new(0.8, 1.2)
        },
        ScatterSeed = {
            type = "number",
            default = 1
        },
        ScatterShape = {
            type = "string",
            default = "Box"
        },
        ScatterHollow = {
            type = "number",
            default = 0,
            nonNegative = true
        },
        MaxPieces = {
            type = "number",
            default = 800,
            nonNegative = true
        }
    }
};
v1.Types = {
    Reactor = {
        pDataType = "Reactor",
        uiSection = "Reactors",

        classCheck = function(p2) -- Line: 90, Name: classCheck
            local v3 = p2:IsA("Model") or p2:IsA("BasePart");

            if v3 then
                if p2:GetAttribute("IsReactor") == true then
                    v3 = p2:FindFirstChild("PartIcleProperties") ~= nil;
                else
                    v3 = false;
                end;
            end;

            return v3;
        end,

        properties = v1.ReactorProperties,
        resize = {
            scaleNumbers = { "Hold", "ScatterSpacing" },
            scaleRanges = { "Gravity" }
        },
        retime = {
            multiplyRanges = { "TumbleSpeed" },
            squareRanges = { "Gravity" },
            divideNumbers = { "AfterDelay", "AfterTime", "MaxAirTime" }
        },
        clipboard = { {
                name = "Response",
                props = { "Hold", "HoldSpread", "Group", "MaxPieces" }
            }, {
                name = "Break",
                props = { "Break", "Pieces", "ShardPattern", "Collapse" }
            }, {
                name = "Motion",
                props = { "Gravity", "Bounciness", "Friction", "TumbleSpeed", "MaxAirTime" }
            }, {
                name = "After",
                props = { "After", "AfterDelay", "AfterTime" }
            }, {
                name = "Scatter",
                props = { "ScatterShape", "ScatterHollow", "ScatterCount", "ScatterSpacing", "ScatterTurn", "ScatterSize", "ScatterSeed" }
            } }
    }
};

return v1;