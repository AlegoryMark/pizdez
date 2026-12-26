-- LocalScript: PositionHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/RacePositionHUD/PositionHUDClient

-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local PositionHUD = require(script.Parent:WaitForChild("PositionHUD"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local Controls = require(KartShared:WaitForChild("Controls"));
local HUD = script.Parent:WaitForChild("HUD");
local Position = HUD.Position;
local AnchorPoint = HUD.AnchorPoint;

local function place() -- Line: 11
    -- upvalues: Controls (copy), HUD (copy), AnchorPoint (copy), Position (copy), GuiService (copy)
    if Controls.scheme() == "Touch" then
        HUD.AnchorPoint = Vector2.new(AnchorPoint.X, 0);
        HUD.Position = UDim2.new(Position.X, UDim.new(0, GuiService.TopbarInset.Max.Y + 6));

        return;
    end;

    HUD.AnchorPoint = AnchorPoint;
    HUD.Position = Position;
end;

Controls.Changed:Connect(place);
GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(place);
place();
PositionHUD.start(script.Parent);
RaceHud.follow(HUD);