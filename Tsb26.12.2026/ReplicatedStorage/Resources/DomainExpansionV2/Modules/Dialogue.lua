-- ModuleScript: Dialogue
-- Path: ReplicatedStorage/Resources/DomainExpansionV2/Modules/Dialogue

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local TextService = game:GetService("TextService");
local script_Parent = script.Parent;
require(script_Parent:WaitForChild("Trove"));
local TextEffects = require(script_Parent:WaitForChild("TextEffects"));
local Spring = require(script:WaitForChild("Spring"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local u1 = {
    Finished = Instance.new("BindableEvent")
};

local function addElementToDebris(u2, p3) -- Line: 22
    task.delay(p3 or 0, function() -- Line: 23
        -- upvalues: u2 (copy)
        if u2 then
            u2:Destroy();
        end;
    end);
end;

function u1.createDialogueUI() -- Line: 29
    -- upvalues: PlayerGui (copy), Spring (copy)
    local u4 = script:WaitForChild("DialogueUI"):Clone();
    u4.Name = "DomainDialogue";
    u4.Parent = PlayerGui;
    u4:SetAttribute("Visible", true);
    local Template = u4.Holder.Template;

    local function show(p5) -- Line: 37
        -- upvalues: Spring (ref), Template (copy)
        Spring.target(Template.HosterName, 0.85, 2, {
            TextTransparency = p5 and 0 or 1,
            TextStrokeTransparency = p5 and 0 or 1
        });
        Spring.target(Template.Hoster, 0.85, 2, {
            ImageTransparency = p5 and 0 or 1
        });
    end;

    u4:GetAttributeChangedSignal("Visible"):Connect(function() -- Line: 48
        -- upvalues: show (copy), u4 (copy)
        show(u4:GetAttribute("Visible"));
    end);
    show(true);

    return u4;
end;

local function getTextWidth(p6, p7) -- Line: 57
    -- upvalues: TextService (copy)
    local v8 = 0;

    for _, v in ipairs(string.split(p6, "")) do
        v8 = v8 + TextService:GetTextSize(v, p7.TextSize or 25, p7.TextFont or Enum.Font.GothamBold, Vector2.new(1000, 100)).X;
    end;

    return v8;
end;

function u1.createConversationWithOffset(p9, p10, p11, p12) -- Line: 72
    -- upvalues: TextService (copy), Spring (copy), TextEffects (copy)
    local Conversation = p9.Holder.Template.Conversation;

    for _, v in ipairs(string.split(p10, "")) do
        local TextSize = TextService:GetTextSize(v, p11.TextSize or 25, p11.TextFont or Enum.Font.GothamBold, Vector2.new(1000, 100));
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = v;
        TextLabel.Font = p11.TextFont or Enum.Font.GothamBold;
        TextLabel.TextSize = p11.TextSize or 25;
        TextLabel.TextTransparency = 1;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextColor3 = p11.AppearTextColor or Color3.new(1, 1, 1);
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.Position = UDim2.new(0.5, p12, 0.5, 0);
        TextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y);
        TextLabel.Parent = Conversation;

        if p11.GradientColor then
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = 90;
            UIGradient.Color = typeof(p11.GradientColor) == "ColorSequence" and p11.GradientColor or ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, p11.GradientColor) });
            UIGradient.Parent = TextLabel;
        end;

        Spring.target(TextLabel, 0.85, 2, {
            TextTransparency = 0,
            TextStrokeTransparency = 0.3
        });

        if p11.TextAnimation then
            TextEffects.animateText(TextLabel, p11.TextAnimation);
        end;

        p12 = p12 + TextSize.X;
        task.wait(0.015 / (p11.TypeSpeed or 1));
    end;

    return p12;
end;

function u1.clearConversation(p13) -- Line: 129
    -- upvalues: Spring (copy)
    for _, v in ipairs(p13) do
        if v:IsA("TextLabel") then
            Spring.target(v, 0.85, 2, {
                TextTransparency = 1,
                TextStrokeTransparency = 1,
                Position = v.Position + UDim2.fromOffset(0, 30)
            });
            task.delay(0.2, function() -- Line: 23
                -- upvalues: v (copy)
                if v then
                    v:Destroy();
                end;
            end);
        end;
    end;
end;

function u1.startDialogue(p14, p15) -- Line: 143
    -- upvalues: PlayerGui (copy), u1 (copy), getTextWidth (copy)
    assert(p15, "Missing text");
    local DomainDialogue = PlayerGui:FindFirstChild("DomainDialogue");

    if DomainDialogue then
        DomainDialogue:SetAttribute("Visible", false);
        task.delay(0.5, function() -- Line: 23
            -- upvalues: DomainDialogue (copy)
            if DomainDialogue then
                DomainDialogue:Destroy();
            end;
        end);
    end;

    local v16 = u1.createDialogueUI();
    v16.Holder.Template.HosterName.Text = p14 or "";

    for _, v in ipairs(p15) do
        if v.Texts then
            local v17 = v;
            local v18 = "";

            for _, v2 in ipairs(v.Texts) do
                v18 = v18 .. v2.Text .. " ";
            end;

            local v19 = -getTextWidth(v18, v17) / 2;

            for _, v2 in ipairs(v17.Texts) do
                v19 = u1.createConversationWithOffset(v16, v2.Text .. " ", v2, v19);
                task.wait(v2.WaitNext or 1.3);
            end;
        end;
    end;

    v16:SetAttribute("Visible", false);
    u1.clearConversation(v16.Holder.Template.Conversation:GetChildren());
    task.wait(0.4);
    u1.Finished:Fire();
end;

return u1;