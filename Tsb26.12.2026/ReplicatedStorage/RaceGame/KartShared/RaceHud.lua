-- ModuleScript: RaceHud
-- Path: ReplicatedStorage/RaceGame/KartShared/RaceHud

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local BindableEvent = Instance.new("BindableEvent");
local u1 = false;
local u2 = false;
local u3 = {};
local u4 = {
    shown = false,
    watching = false,
    Changed = BindableEvent.Event
};

local function check() -- Line: 14
    -- upvalues: u1 (ref), LocalPlayer (copy), u4 (copy), BindableEvent (copy)
    local Attribute = workspace:GetAttribute("RaceState");

    if Attribute == "Intro" then
        u1 = false;
    end;

    local v5;

    if LocalPlayer:GetAttribute("InRace") == true and Attribute ~= "Intro" then
        v5 = not u1;
    else
        v5 = false;
    end;

    local v6 = u4.watching and u1 and LocalPlayer:GetAttribute("InRace") == true;

    if v5 ~= u4.shown or v6 ~= u4.watching then
        u4.shown = v5;
        u4.watching = v6;
        BindableEvent:Fire();
    end;
end;

function u4.finish() -- Line: 27
    -- upvalues: u1 (ref), check (copy)
    u1 = true;
    check();
end;

function u4.notFinished() -- Line: 32
    -- upvalues: u1 (ref), check (copy)
    u1 = false;
    check();
end;

function u4.done() -- Line: 37
    -- upvalues: u1 (ref), LocalPlayer (copy)
    local v7 = u1 and LocalPlayer:GetAttribute("InRace") == true;

    return v7;
end;

function u4.watch(p8) -- Line: 41
    -- upvalues: u4 (copy), BindableEvent (copy)
    if u4.watching ~= p8 then
        u4.watching = p8;
        BindableEvent:Fire();
    end;
end;

local function fader(u9, u10) -- Line: 48
    -- upvalues: TweenService (copy)
    local Parent = u9.Parent;
    local u11 = nil;
    local u12 = nil;
    local u13 = nil;

    return {
        drop = function() -- Line: 52, Name: drop
            -- upvalues: u13 (ref), u11 (ref), u9 (copy), u12 (ref), Parent (copy)
            if u13 then
                u13:Cancel();
                u13 = nil;
            end;

            if u11 then
                if u9.Parent == u12 then
                    u9.Parent = Parent;
                end;

                u11:Destroy();
                u11 = nil;
                u12 = nil;
            end;
        end,

        hide = function() -- Line: 65, Name: hide
            -- upvalues: u11 (ref)
            u11.Visible = false;
        end,

        to = function(p14, p15, u16) -- Line: 68, Name: to
            -- upvalues: u11 (ref), u10 (copy), u12 (ref), Parent (copy), u9 (copy), u13 (ref), TweenService (ref)
            if not u11 then
                u11 = Instance.new("CanvasGroup");
                u11.Name = "Fade";
                u11.BackgroundTransparency = 1;
                u11.AnchorPoint = Vector2.new(0.5, 0.5);
                u11.Position = UDim2.fromScale(0.5, 0.5);
                u11.Size = UDim2.fromScale(u10 or 1, u10 or 1);
                u11.GroupTransparency = p14 and 1 or 0;
                u12 = u11;

                if u10 then
                    u12 = Instance.new("Frame");
                    u12.BackgroundTransparency = 1;
                    u12.AnchorPoint = Vector2.new(0.5, 0.5);
                    u12.Position = UDim2.fromScale(0.5, 0.5);
                    u12.Size = UDim2.fromScale(1 / u10, 1 / u10);
                    u12.Parent = u11;
                end;

                u11.Parent = Parent;
                u9.Parent = u12;
            end;

            if u13 then
                u13:Cancel();
            end;

            u11.Visible = true;
            u13 = TweenService:Create(u11, TweenInfo.new(p15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                GroupTransparency = p14 and 0 or 1
            });
            local u17 = u13;
            u13.Completed:Connect(function(p18) -- Line: 95
                -- upvalues: u13 (ref), u17 (copy), u16 (copy)
                if p18 == Enum.PlaybackState.Completed and u13 == u17 then
                    u16();
                end;
            end);
            u13:Play();
        end
    };
end;

function u4.follow(u19, u20) -- Line: 105
    -- upvalues: fader (copy), u4 (copy), BindableEvent (copy), u2 (ref), u3 (copy)
    local u21 = fader(u19);

    local function wanted() -- Line: 107
        -- upvalues: u4 (ref), u20 (copy)
        local shown = u4.shown;

        if not shown then
            if u20 == true then
                shown = u4.watching;
            else
                shown = false;
            end;
        end;

        return shown;
    end;

    local shown = u4.shown;

    if not shown then
        if u20 == true then
            shown = u4.watching;
        else
            shown = false;
        end;
    end;

    u19.Visible = shown;
    BindableEvent.Event:Connect(function() -- Line: 112
        -- upvalues: u4 (ref), u20 (copy), shown (ref), u2 (ref), u19 (copy), u21 (copy)
        local shown2 = u4.shown;

        if not shown2 then
            if u20 == true then
                shown2 = u4.watching;
            else
                shown2 = false;
            end;
        end;

        if shown2 == shown then
            return;
        end;

        shown = not shown;

        if shown and not (u4.shown or u2) then
            u19.Visible = true;
            u21.to(true, 0.3, u21.drop);

            return;
        end;

        if not (shown or (u2 or not u19.Visible)) then
            u21.to(false, 0.3, function() -- Line: 126
                -- upvalues: u19 (ref), u21 (ref)
                u19.Visible = false;
                u21.drop();
            end);

            return;
        end;

        u19.Visible = shown;
        u21.drop();
    end);
    table.insert(u3, function(p22) -- Line: 131
        -- upvalues: shown (ref), u2 (ref), u21 (copy)
        if not shown then
            return;
        end;

        if u2 then
            u21.to(false, p22, u21.hide);

            return;
        end;

        u21.to(true, p22, u21.drop);
    end);
end;

function u4.withRest(p23, p24) -- Line: 142
    -- upvalues: fader (copy), u3 (copy), u2 (ref)
    local u25 = fader(p23, p24);
    table.insert(u3, function(p26) -- Line: 144
        -- upvalues: u2 (ref), u25 (copy)
        if u2 then
            u25.to(false, p26, u25.hide);

            return;
        end;

        u25.to(true, p26, u25.drop);
    end);
end;

local function setAside(p27, p28) -- Line: 153
    -- upvalues: u2 (ref), u3 (copy)
    if u2 ~= p27 then
        u2 = p27;

        for _, v in u3 do
            v(p28);
        end;
    end;
end;

local u29 = {};

function u4.stepAside(p30, p31) -- Line: 163
    -- upvalues: u29 (copy), u2 (ref), u3 (copy)
    u29[p31 or "Shot"] = true;

    if u2 ~= true then
        u2 = true;

        for _, v in u3 do
            v(p30);
        end;
    end;
end;

function u4.comeBack(p32, p33) -- Line: 168
    -- upvalues: u29 (copy), u2 (ref), u3 (copy)
    u29[p33 or "Shot"] = nil;

    if not next(u29) and u2 ~= false then
        u2 = false;

        for _, v in u3 do
            v(p32);
        end;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(check);
workspace:GetAttributeChangedSignal("RaceState"):Connect(check);
check();

return u4;