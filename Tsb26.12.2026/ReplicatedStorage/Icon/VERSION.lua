-- ModuleScript: VERSION
-- Path: ReplicatedStorage/Icon/VERSION

-- Decompiled with Potassium's decompiler.

local u1 = {
    appVersion = "v3.4.0",
    latestVersion = nil
};

function u1.getLatestVersion() -- Line: 14
    -- upvalues: u1 (copy)
    local latestVersion = u1.latestVersion;

    if latestVersion then
        return latestVersion;
    end;

    local v2 = "";

    for i = 1, 3 do
        local success, result = pcall(function() -- Line: 22
            return game:GetService("MarketplaceService"):GetProductInfo(117501901079852);
        end);

        if success and result then
            v2 = result.Name;
            break;
        end;

        if i == 3 then
            return nil;
        end;

        task.wait(5);
        local _ = i;
    end;

    local string_match_ret = string.match(v2, "^TopbarPlus (.*)$");

    if string_match_ret then
        string_match_ret = string_match_ret:gsub("%s+", "");
    end;

    u1.latestVersion = string_match_ret;

    return string_match_ret;
end;

function u1.getAppVersion() -- Line: 42
    -- upvalues: u1 (copy)
    return u1.appVersion;
end;

function u1.isUpToDate() -- Line: 46
    -- upvalues: u1 (copy)
    local LatestVersion = u1.getLatestVersion();
    local AppVersion = u1.getAppVersion();
    local v3;

    if LatestVersion == nil then
        v3 = false;
    else
        v3 = LatestVersion == AppVersion;
    end;

    return v3;
end;

return u1;