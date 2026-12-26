-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Version/TextLabel/LocalScript

-- Decompiled with Potassium's decompiler.

local v1 = nil;

for _, v in game:GetService("AssetService"):GetGamePlacesAsync(game.GameId):GetCurrentPage() do
    v1 = v.PlaceId;
    break;
end;

local ProductInfo = game:GetService("MarketplaceService"):GetProductInfo(v1);
local Updated = ProductInfo.Updated;
local v2 = 5381;

for i = 1, #Updated do
    local string_byte_ret = string.byte(Updated, i);
    local v3 = bit32.lshift(v2, 5) + v2 + string_byte_ret;
    v2 = bit32.band(v3, 4294967295);
    local _ = i;
end;

local string_format_ret = string.format("%08x", v2);
local v4 = string.rep(string_format_ret, 4):sub(1, 32);
local Name = ProductInfo.Name;
local v6 = (Name:match("^[^%-]+") or Name):lower():gsub("%a+", function(p5) -- Line: 26
    return p5:sub(1, 1);
end):gsub("[^a-z]", "");

if workspace:GetAttribute("VIPServer") then
    v4 = "ps" .. v4:sub(0, #v4 - 2);
end;

local v7 = ("Yielding Arts %s • %s"):format(v6:upper(), v4);
script.Parent.Text = v7;