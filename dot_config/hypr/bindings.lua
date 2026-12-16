-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

-- Swap bindings for fullscreen and maximize
hl.unbind("SUPER + F")
hl.unbind("SUPER + ALT + F")
o.bind("SUPER + F", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.bind("SUPER + ALT + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Remap toggle background transparency
hl.unbind("SUPER + BACKSPACE")
o.bind("SUPER + DELETE", "Toggle window transparency", "omarchy-hyprland-window-transparency-toggle")

-- Emacs/macOS-style line navigation: Ctrl+A -> Home, Ctrl+E -> End.
-- Terminals get the original Ctrl+A / Ctrl+E (shells and tmux handle them).
-- Select all stays on SUPER + A (Omarchy default, sends Ctrl+A).
local function send_once(mods, key)
  hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end

local function active_is_terminal()
  local window = hl.get_active_window()
  for _, tag in ipairs((window and window.tags) or {}) do
    if tag:gsub("%*$", "") == "terminal" then return true end
  end
  return false
end

local function line_nav(key, passthrough)
  return function()
    if active_is_terminal() then
      send_once("CTRL", passthrough)
    else
      send_once("", key)
    end
  end
end

o.bind("CTRL + A", "Line start (Home)", line_nav("HOME", "A"))
o.bind("CTRL + E", "Line end (End)", line_nav("END", "E"))

local omacast_file = io.open(os.getenv("HOME") .. "/.config/hypr/omacast.lua", "r")
if omacast_file then
  omacast_file:close()
  require("hypr.omacast")
end
-- app_switcher = { style = "icons" }
-- dofile("/home/shane/Work/workspaces/app_switcher.lua")
