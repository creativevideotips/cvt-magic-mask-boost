-- ---------------------------------------------------------------------------
-- cvt_magic_mask_fs_name_savers_v1.02
--
-- From Creative Video Tips (CVT)
-- Created by Chadwick  |  https://creativevideotips.com
--
-- This file is part of CVT Magic Mask Boost Fusion Studio. Licence:
-- CC BY-NC 4.0 (https://creativecommons.org/licenses/by-nc/4.0/). Share and
-- adapt it with credit; not for commercial use.
--
-- What it does:
--   1. Names every CVT Magic Mask Boost Fusion Studio Saver in the comp from
--      the comp's name, split into base name and version tag as Fusion Saver
--      Bake does (Shot010_v027 and setup 2):
--        comp:/prerender/Shot010_saver2_v027/Shot010_saver2_v027.0000.exr
--   2. The number is the setup's own number. A second copy of the same setup
--      gets the next number no other setup is using, so two Savers never
--      write the same files.
--   3. Run it again after saving the comp as a new version. Other Savers are
--      not touched, nothing is rendered, and one Undo puts the names back.
--
-- The comp has to have been saved once (comp:/ is the folder it is in).
--
-- v1.01: renumbered to match the set, which now has 10 setups instead of 60.
-- v1.02: renumbered to match the set, whose Savers now write EXR DWAA level 45.
--
-- Install location: Fusion Studio  Fusion/Scripts/Comp  (run via Script menu)
-- ---------------------------------------------------------------------------

local TITLE = "Magic Mask Name Savers"
local function say(msg) print(TITLE .. " v1.02: " .. msg) end

local comp = comp or (fusion or Fusion()):GetCurrentComp()
if not comp then say("open a comp first.") return end

local attrs = comp:GetAttrs()
local name = string.gsub(attrs.COMPS_Name or "", "%.comp$", "")
if name == "" or (attrs.COMPS_FileName or "") == "" then
    say("save the comp first, then run this again.")
    comp:AskUser(TITLE, { { "Note", "Text", ReadOnly = true, Lines = 2,
        Default = "Save the comp first, then run this again." } })
    return
end
local base, version = string.match(name, "^(.*)_(v%d+)$")
base = base or name

local mine = {}
for _, s in ipairs(comp:GetToolList(false, "Saver") or {}) do
    local n = tonumber(s:GetData("cvtMagicMaskFS"))
    if n then mine[#mine + 1] = { saver = s, n = n } end
end
if #mine == 0 then say("no Magic Mask Boost Fusion Studio Savers in this comp.") return end

-- The Saver still carrying the setup's own node name keeps the number; its
-- copies (Saver_2_1 ...) get free ones.
table.sort(mine, function(a, b) return a.saver.Name < b.saver.Name end)
local used, copies = {}, {}
for _, m in ipairs(mine) do
    if used[m.n] then copies[#copies + 1] = m else used[m.n] = true m.number = m.n end
end
local free = 1
for _, m in ipairs(copies) do
    while used[free] do free = free + 1 end
    used[free] = true
    m.number = free
end

comp:StartUndo(TITLE)
comp:Lock()
for _, m in ipairs(mine) do
    local out = base .. "_saver" .. m.number .. (version and ("_" .. version) or "")
    local clip = "comp:/prerender/" .. out .. "/" .. out .. ".0000.exr"
    m.saver:SetInput("Clip", clip)
    say(m.saver.Name .. " -> " .. clip)
end
comp:Unlock()
comp:EndUndo(true)
say(#mine .. " Saver(s) named from " .. name .. ".")
