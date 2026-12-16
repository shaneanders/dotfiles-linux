-- Keep only your personal input overrides here. Uncommented settings below
-- replace Omarchy's defaults.

-- Keyboard layout and options.
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input
-- hl.config({
--   input = {
--     -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt.
--     kb_layout = "us,dk,eu",
--     kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",
--
--     -- Use a specific keyboard variant if needed (e.g. intl for international keyboards).
--     kb_variant = "intl",
--
--     -- Change speed of keyboard repeat.
--     repeat_rate = 40,
--     repeat_delay = 250,
--
--     -- Start with numlock on by default.
--     numlock_by_default = true,
--
--     -- Increase sensitivity for mouse/trackpad (default: 0).
--     sensitivity = 0.35,
--
--     -- Turn off mouse acceleration (default: adaptive).
--     accel_profile = "flat",
--
--     touchpad = {
--       -- Use natural (inverse) scrolling.
--       natural_scroll = true,
--
--       -- Use two-finger clicks for right-click instead of lower-right corner.
--       clickfinger_behavior = true,
--
--       -- Control the speed of your scrolling.
--       scroll_factor = 0.4,
--
--       -- Enable the touchpad while typing.
--       disable_while_typing = false,
--
--       -- Left-click-and-drag with three fingers.
--       drag_3fg = 1,
--     },
--   },
-- })

-- App-specific touchpad scroll speeds.
-- o.window("(Alacritty|kitty)", { scroll_touchpad = 1.5 })
-- o.window("foot", { scroll_touchpad = 2.0 })
-- o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })

-- Enable touchpad gestures for changing workspaces.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
-- hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Enable touchpad gestures for moving focus (helpful on scrolling layout).
-- hl.gesture({ fingers = 3, direction = "left", action = function() hl.dispatch(hl.dsp.focus({ direction = "l" })) end })
-- hl.gesture({ fingers = 3, direction = "right", action = function() hl.dispatch(hl.dsp.focus({ direction = "r" })) end })

-- Detect Try Omarchy (the QEMU guest on macOS) from what the image ships,
-- not the hostname: the try-omarchy package's files, or the image's builder.
local function file_contains(path, needle)
  local f = io.open(path, "r")
  if not f then return false end
  local content = f:read("*a") or ""
  f:close()
  return needle == nil or content:find(needle, 1, true) ~= nil
end

local is_try_omarchy = file_contains("/usr/lib/try-omarchy/guest-status")
  or file_contains("/var/lib/omarchy/image/target.booted", "builder=try-omarchy")

hl.config({
  input = {
    accel_profile = "custom 1.032258 0 0.3043153 0.7428335 1.319092 2.025224 2.874073 3.845744 4.96601 6.223221 7.617378 9.14848 10.81653 12.62152 14.56346 16.64234 18.85817 21.22369 23.74128 26.399 29.19685 32.13484 35.21295 38.4312 41.78957 45.28808 48.92672 52.70548 56.62438 60.68341 64.88257 69.22186 73.70128 78.32084 83.20115 88.22984 93.40603 98.72971 104.2009 109.8196 115.5857 121.4994 127.5606 133.7693 140.1254 146.6291 153.2802 160.0789 167.025 174.1187 181.3598 188.7485 196.2846 203.8261 211.1832 218.6701 226.2867 234.033 241.5525 248.9265 256.4086 263.9989 271.6974 279.504 284.0121",
    kb_layout = "us",
    kb_options = "shift:both_capslock_cancel,caps:escape,altwin:swap_alt_win",
    -- Natural scroll everywhere except Try Omarchy.
    natural_scroll = not is_try_omarchy,
    sensitivity = 0,
  },
  cursor = {
        -- Prevents the cursor from warping to window centers on focus changes
        no_warps = true,
  },
})

-- MacBook trackpad.
hl.device({
  name = "apple-spi-trackpad",
  sensitivity = -0.2,
})

-- VM keyboards (Try Omarchy under QEMU on macOS): no Alt/Win swap here.
-- These devices only exist inside the VM, so other machines are unaffected.
for _, name in ipairs({ "qemu-virtio-keyboard", "qemu-qemu-usb-keyboard" }) do
  hl.device({ name = name, kb_options = "shift:both_capslock_cancel,caps:escape" })
end
