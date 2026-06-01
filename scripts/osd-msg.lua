-- osd-msg.lua
-- 提供一些可自定义格式的 OSD 消息，并修复默认消息可能存在的属性获取滞后问题
-- show-edition, show-chapter, show-filename, show-time, show-ab-loop

local mp = require "mp"
local utils = require "mp.utils"

local function format_time(t, fmt)
    local h = math.floor(t / 3600)
    local m = math.floor((t % 3600) / 60)
    local s = t % 60
    return string.format(fmt or "%02d:%02d:%02d", h, m, s)
end

local function show_edition(msg, def)
    local id = mp.get_property("edition")
    local title = def or "(不可用)"
    local edition_list = mp.get_property_native("user-data/edition-list", {})
    if id == "auto" then
        for _, edition in ipairs(edition_list) do
            if edition.default == true then
                title = string.format("默认 (%s)", edition.title or (edition.id + 1))
                break
            end
        end
    elseif id then
        local edition = edition_list[id + 1]
        title = edition and edition.title or (id + 1)
    end
    mp.osd_message(string.format(msg or "版本: %s", title))
end

local function show_chapter(msg, fmt, def)
    local id = mp.get_property_number("chapter")
    local title = def or "(不可用)"
    if id then
        fmt = fmt or "(%d) %s"
        local chapter_list = mp.get_property_native("chapter-list", {})
        local chapter_title = chapter_list[id + 1].title
        local num = id + 1
        local result = string.gsub(fmt, "(%%[^%%]-)([ds])", function(prefix, spec)
            if spec == "d" then
                return string.format(prefix .. "d", num)
            else
                return string.format(prefix .. "s", chapter_title)
            end
        end)
        title = result
    end
    mp.osd_message(string.format(msg or "章节: %s", title))
end

local function show_filename(msg)
    local id = mp.get_property_number("playlist-pos")
    local playlist = mp.get_property_native("playlist", {})
    local _, filename = utils.split_path(playlist[id + 1].filename)
    mp.osd_message(string.format(msg or "%s", filename))
end

local function show_time(msg)
    local function show()
        local t = mp.get_property_number("playback-time")
        if not t then return end
        mp.osd_message(format_time(t, msg))
    end
    if mp.get_property_bool("seeking") then
        show()
        local function on_seeking(_, s)
            if s then return end
            mp.unobserve_property(on_seeking)
            show()
        end
        mp.observe_property("seeking", "bool", on_seeking)
    else
        local skip = true
        local function on_time()
            if skip then skip = false; return end
            mp.unobserve_property(on_time)
            show()
        end
        mp.observe_property("playback-time", "number", on_time)
    end
end

local function show_ab_loop()
    local a = mp.get_property_number("ab-loop-a")
    local b = mp.get_property_number("ab-loop-b")
    if a and not b then
        mp.osd_message("A-B 循环起点: " .. format_time(a))
    elseif a and b then
        mp.osd_message("A-B 循环: " .. format_time(a) .. " - " .. format_time(b))
    else
        mp.osd_message("清除 A-B 循环")
    end
end

mp.register_script_message("show-edition", show_edition)
mp.register_script_message("show-chapter", show_chapter)
mp.register_script_message("show-filename", show_filename)
mp.register_script_message("show-time", show_time)
mp.register_script_message("show-ab-loop", show_ab_loop)