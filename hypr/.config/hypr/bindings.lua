-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false


-- ═══════════════════════════════════════════════════════════════════════════════
-- HJKL Vim-style navigation (keyboard has no arrow keys)
-- Unbind defaults that conflict, move them to SUPER + CTRL + <letter>
-- ═══════════════════════════════════════════════════════════════════════════════

-- ORIGINAL: SUPER + J was "Toggle window split"
hl.unbind("SUPER + J")
-- ORIGINAL: SUPER + K was "Keybindings menu"
hl.unbind("SUPER + K")
-- ORIGINAL: SUPER + L was "Toggle workspace layout"
hl.unbind("SUPER + L")
-- ORIGINAL: SUPER + CTRL + K was "Herdr keybindings"
-- (movido para SUPER + ALT + H, liberando SUPER + CTRL + K para o menu de
-- keybindings; o Herdr nao e usado, mas o menu padrao continuava nessa tecla)
hl.unbind("SUPER + CTRL + K")
o.bind("SUPER + ALT + H", "Herdr keybindings", "omarchy-menu-herdr-keybindings")
-- ORIGINAL: SUPER + CTRL + L was "Lock system"
-- (movido para SUPER + CTRL + SHIFT + L, liberando SUPER + CTRL + L para
-- alternar o layout do workspace)
hl.unbind("SUPER + CTRL + L")
o.bind("SUPER + CTRL + SHIFT + L", "Lock system", "omarchy-system-lock")

-- Remapped (CTRL + same letter preserves mnemonic)
o.bind("SUPER + CTRL + J", "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + CTRL + K", "Keybindings", "omarchy-menu-keybindings")
o.rebind("SUPER + CTRL + L", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- Focus movement (HJKL)
o.bind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus up",   hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "r" }))

-- Swap windows (SHIFT + HJKL)
o.bind("SUPER + SHIFT + H", "Swap left",  hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + J", "Swap down",  hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + SHIFT + K", "Swap up",    hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + L", "Swap right", hl.dsp.window.swap({ direction = "r" }))

-- Move window to monitor (CTRL + ALT + HJKL), follows the window
-- ORIGINAL: SUPER + SHIFT + CTRL + <arrow keys>, which needs FN on this board.
o.bind("SUPER + CTRL + ALT + H", "Move window to left monitor",  o.workspaces.move_window_to_monitor("l"))
o.bind("SUPER + CTRL + ALT + J", "Move window to down monitor",  o.workspaces.move_window_to_monitor("d"))
o.bind("SUPER + CTRL + ALT + K", "Move window to up monitor",    o.workspaces.move_window_to_monitor("u"))
o.bind("SUPER + CTRL + ALT + L", "Move window to right monitor", o.workspaces.move_window_to_monitor("r"))


-- ═══════════════════════════════════════════════════════════════════════════════
-- Flameshot (replaces default Omarchy screenshot on PRINT key)
-- ORIGINAL: PRINT was "Screenshot (omarchy-capture-screenshot)"
-- ═══════════════════════════════════════════════════════════════════════════════

hl.unbind("PRINT")
o.bind("PRINT", "Screenshot (Flameshot)", "flameshot screen -e -n $(hyprctl monitors -j | jq 'map(select(.focused == true)) | .[0].id')")
-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
-- ═══════════════════════════════════════════════════════════════════════════════
-- Quick terminal: kitty flutuante (liga/desliga) no workspace especial quickterm
-- A janela é criada sob demanda em hyprland.lua (app-id quickterm)
-- ═══════════════════════════════════════════════════════════════════════════════
o.bind("SUPER + ALT + T", "Kitty flutuante (quick)", hl.dsp.workspace.toggle_special("quickterm"))

-- ═══════════════════════════════════════════════════════════════════════════════
-- Obsidian scratchpad: workspace especial, janela criada sob demanda em
-- hyprland.lua (classe md.obsidian.Obsidian). SUPER + ALT + O é o atalho novo;
-- ORIGINAL: SUPER + SHIFT + O era "Obsidian" (abrir/focar o app) e agora
-- alterna o mesmo painel, para o app não abrir fora do scratchpad.
-- ═══════════════════════════════════════════════════════════════════════════════
o.bind("SUPER + ALT + O", "Obsidian (scratchpad)", hl.dsp.workspace.toggle_special("obsidian"))
o.rebind("SUPER + SHIFT + O", "Obsidian (scratchpad)", hl.dsp.workspace.toggle_special("obsidian"))
-- omarchy-which-key:begin
local omarchy_which_key_codes = {
  [37] = { name = "ctrl_1", bit = 4 },
  [50] = { name = "shift_1", bit = 1 },
  [62] = { name = "shift_2", bit = 1 },
  [64] = { name = "alt_1", bit = 8 },
  [105] = { name = "ctrl_2", bit = 4 },
  [133] = { name = "super_1", bit = 64 },
  [134] = { name = "super_2", bit = 64 },
  [203] = { name = "alt_2", bit = 8 },
  [205] = { name = "alt_3", bit = 8 },
  [206] = { name = "super_3", bit = 64 },
}
local omarchy_which_key_bits = {
  ctrl_1 = 4,
  shift_1 = 1,
  shift_2 = 1,
  alt_1 = 8,
  ctrl_2 = 4,
  super_1 = 64,
  super_2 = 64,
  alt_2 = 8,
  alt_3 = 8,
  super_3 = 64,
}
local omarchy_which_key_held = {}
hl.on("input.keyboard.key", function(keycode, time, state)
  local key = omarchy_which_key_codes[keycode]
  -- Only a modifier change moves the guide. A shortcut key is ignored so
  -- that one held Super can run several shortcuts in a row.
  if not key then return end
  local pressed = state == 1
  omarchy_which_key_held[key.name] = pressed or nil
  local mask = 0
  for name, _ in pairs(omarchy_which_key_held) do
    mask = mask | omarchy_which_key_bits[name]
  end
  hl.exec_cmd("which-key-trigger state " .. tostring(time) .. " " .. tostring(mask))
end)
-- omarchy-which-key:end
