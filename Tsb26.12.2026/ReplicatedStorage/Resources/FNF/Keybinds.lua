-- ModuleScript: Keybinds
-- Path: ReplicatedStorage/Resources/FNF/Keybinds

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local u1 = {};
local u2 = {
    Zero = "0",
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9",
    KeypadZero = "NUM 0",
    KeypadOne = "NUM 1",
    KeypadTwo = "NUM 2",
    KeypadThree = "NUM 3",
    KeypadFour = "NUM 4",
    KeypadFive = "NUM 5",
    KeypadSix = "NUM 6",
    KeypadSeven = "NUM 7",
    KeypadEight = "NUM 8",
    KeypadNine = "NUM 9",
    Space = "SPACE",
    Comma = ",",
    Minus = "-",
    Period = ".",
    Semicolon = ";",
    Equals = "=",
    Quote = "\'",
    LeftBracket = "[",
    RightBracket = "]",
    BackSlash = "\\",
    Up = "UP ARROW",
    Down = "DOWN ARROW",
    Left = "LEFT ARROW",
    Right = "RIGHT ARROW",
    LeftShift = "L SHIFT",
    RightShift = "R SHIFT",
    LeftControl = "L CTRL",
    RightControl = "R CTRL",
    LeftAlt = "L ALT",
    RightAlt = "R ALT",
    ButtonX = "X",
    ButtonY = "Y",
    ButtonA = "A",
    ButtonB = "B",
    ButtonL1 = "LB",
    ButtonR1 = "RB",
    ButtonL2 = "LT",
    ButtonR2 = "RT",
    ButtonL3 = "L STICK",
    ButtonR3 = "R STICK",
    DPadLeft = "D-PAD LEFT",
    DPadRight = "D-PAD RIGHT",
    DPadUp = "D-PAD UP"
};
local u3 = {
    EMOTES = {
        Blammed = true,
        ["M.O.M"] = true,
        South = true
    },
    KINDS = { "Keyboard", "Gamepad" },
    LANES = { "LEFT", "DOWN", "UP", "RIGHT" },
    DEFAULT = {
        Keyboard = { "A", "S", "W", "D" },
        Gamepad = { "ButtonX", "ButtonA", "ButtonY", "ButtonB" }
    }
};

for i = 65, 90 do
    u1[string.char(i)] = true;
    local _ = i;
end;

for i in pairs(u2) do
    if not (string.find(i, "^Button") or string.find(i, "^DPad")) then
        u1[i] = true;
    end;
end;

local u4 = {};

for _, v in ipairs({ "ButtonX", "ButtonY", "ButtonA", "ButtonB", "ButtonL1", "ButtonR1", "ButtonL2", "ButtonR2", "ButtonL3", "ButtonR3", "DPadLeft", "DPadRight", "DPadUp" }) do
    u4[v] = true;
end;

u3.ALLOWED = {
    Keyboard = u1,
    Gamepad = u4
};

function u3.kindOf(p5) -- Line: 43
    -- upvalues: u1 (copy), u4 (copy)
    if p5 then
        p5 = p5.Name;
    end;

    if u1[p5] then
        return "Keyboard";
    end;

    if u4[p5] then
        return "Gamepad";
    end;
end;

function u3.label(p6) -- Line: 52
    -- upvalues: u2 (copy)
    return u2[p6] or string.upper((tostring(p6)));
end;

function u3.clean(p7, p8) -- Line: 56
    -- upvalues: u3 (copy)
    local v9 = u3.ALLOWED[p7];

    if v9 and type(p8) == "table" then
        local v10 = {};
        local v11 = {};

        for i = 1, 4 do
            local v12 = p8[i];

            if type(v12) ~= "string" or (not v9[v12] or v10[v12]) then
                return;
            end;

            v10[v12] = true;
            v11[i] = v12;
            local _ = i;
        end;

        return v11;
    end;
end;

function u3.read(p13, p14) -- Line: 73
    -- upvalues: HttpService (copy), u3 (copy)
    if type(p13) == "string" then
        local success, result = pcall(HttpService.JSONDecode, HttpService, p13);
        p13 = success and result and result or nil;
    end;

    local v15;

    if type(p13) == "table" then
        v15 = p13[p14] or p13.Blammed;
    else
        v15 = false;
    end;

    local v16 = {};

    for _, v in ipairs(u3.KINDS) do
        v16[v] = type(v15) == "table" and u3.clean(v, v15[v]) or table.clone(u3.DEFAULT[v]);
    end;

    return v16;
end;

function u3.forPlayer(p17, p18) -- Line: 87
    -- upvalues: u3 (copy)
    return u3.read(p17:GetAttribute("EmoteKeybinds") or "{}", p18);
end;

return u3;