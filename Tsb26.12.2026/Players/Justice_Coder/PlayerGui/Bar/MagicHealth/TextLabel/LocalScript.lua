-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Bar/MagicHealth/TextLabel/LocalScript

-- Decompiled with Potassium's decompiler.

task.wait();
local script_Parent = script.Parent;
game.Players.LocalPlayer.PlayerGui:WaitForChild("ShiftLock"):WaitForChild("SkipButton").MouseButton1Down:Connect(function() -- Line: 6
    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();

    if game.Players.LocalPlayer.Character:GetAttribute("DiedEmote") then
        game.Players.LocalPlayer.Character:FindFirstChild("Communicate"):FireServer({
            Goal = "SkipEmote"
        });
    end;
end);
local u1 = script_Parent:FindFirstChild("TextLabel") or script_Parent:WaitForChild("TextLabel", 1);
script_Parent:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 22
    -- upvalues: u1 (copy), script_Parent (copy)
    u1.Text = script_Parent.Text;
end);
local LocalPlayer = game.Players.LocalPlayer;
local u2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:wait();

local function v3() -- Line: 29
    -- upvalues: u2 (copy), script_Parent (copy)
    local Attribute = u2:GetAttribute("UltimateName");
    script_Parent.Text = u2:GetAttribute("IceBoss") and "SUB-ZERO SLASH STORM" or Attribute;

    if script_Parent.Text == "SORCERER" then
        script.Parent.Parent.Visible = false;
    end;
end;

u2:GetAttributeChangedSignal("UltimateName"):Connect(v3);
u2:GetAttributeChangedSignal("IceBoss"):Connect(v3);

if u2:GetAttribute("UltimateName") then
    local Attribute = u2:GetAttribute("UltimateName");
    script_Parent.Text = u2:GetAttribute("IceBoss") and "SUB-ZERO SLASH STORM" or Attribute;

    if script_Parent.Text == "SORCERER" then
        script.Parent.Parent.Visible = false;
    end;
else
    script_Parent.Text = "SELECT CHARACTER";
end;