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
    kb_layout = "us",
    kb_options = "shift:both_capslock_cancel,caps:escape,altwin:swap_alt_win",
    -- Natural scroll everywhere except Try Omarchy.
    natural_scroll = not is_try_omarchy,
    sensitivity = -0.8,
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
