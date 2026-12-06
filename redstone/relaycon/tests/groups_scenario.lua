local Emu = dofile(SCRATCH .. "/ccemu.lua")
local function read(p) local f = assert(io.open(p, "rb")); local d = f:read("a"); f:close(); return d end
local RELAY = read(REPO .. "/redstone/relaycon/relay.lua")
local results, failed = {}, 0
local function check(name, cond, info)
    results[#results + 1] = (cond and "PASS  " or "FAIL  ") .. name .. ((not cond and info) and ("  -> " .. tostring(info)) or "")
    if not cond then failed = failed + 1 end
end
local function mk(mode)
    local world = Emu.world()
    local out = {}
    local base = world:computer({ name = "base", id = 1, w = 51, h = 19, peripherals = {
        rr = { setOutput = function(side, st) out[side] = st end } } })
    local function R(id, name, side, group)
        return { id = id, name = name, relayName = "rr", side = side, mode = "toggle", state = false,
            paused = false, override = false, pinned = false, group = group }
    end
    base.files["relays.json"] = Emu.json_encode({
        relays = { R(1, "Lamp A", "top", "Lights"), R(2, "Lamp B", "bottom", "Lights"), R(3, "Lamp C", "left", "Lights"),
            R(4, "Solo", "right"), R(5, "Fan 1", "front", "Fans"), R(6, "Fan 2", "back", "Fans") },
        nextId = 7, groupMode = mode,
        groups = { Lights = { max = 2, overflow = "block" }, Fans = { max = 1, overflow = "oldest" } } })
    base:start(RELAY)
    world:run(1)
    return world, base, out
end

-- collapse mode ---------------------------------------------------------------
do
    local world, base, out = mk("collapse")
    check("no crash on boot", not base.error, base.error)
    check("group header shown", base:has("[-] Lights") and base:has("0/3 on max 2"), base:text())
    check("members indented under header", base:has("  1.Lamp A"), base:text())
    base:tap(3, 3); world:run(0.3)
    base:tap(3, 4); world:run(0.3)
    check("two lamps on", out.top == true and out.bottom == true, base:text())
    base:tap(3, 5); world:run(0.3)
    check("third lamp blocked by max", out.left ~= true, base:text())
    check("toast says full", base:has("Lights is full"), base:text())
    check("header counts 2/3", base:has("2/3 on"), base:text())
    world:run(4)   -- let the toast banner expire so rows are back in place
    base:tap(3, 10); world:run(0.3)   -- Fan 1 (rows: 2 hdr,3-5 lamps,6 solo,7 hdr,8 f1,9 f2)
    base:tap(3, 8); world:run(0.3)
    base:tap(3, 9); world:run(0.3)
    check("oldest evicted in Fans", out.back == true and out.front == false, tostring(out.front) .. tostring(out.back))
    world:run(4)
    base:tap(10, 2); world:run(0.3)
    check("tap header folds group", base:has("[+] Lights") and not base:has("Lamp A"), base:text())
    base:tap(10, 2); world:run(0.3)
    check("tap again unfolds", base:has("[-] Lights") and base:has("Lamp A"), base:text())
    local saved = Emu.json_decode(base.files["relays.json"])
    check("config keeps groups", saved.groups and saved.groups.Lights and saved.groups.Lights.max == 2)
end
-- popup mode ------------------------------------------------------------------
do
    local world, base, out = mk("popup")
    check("popup mode hides members", base:has("[>] Lights") and not base:has("Lamp A"), base:text())
    check("ungrouped still listed", base:has("Solo"), base:text())
    base:tap(10, 2); world:run(0.3)
    check("header opens popup with members", base:has("Lamp A") and base:has("Lamp C") and base:has("0/3 on"), base:text())
    base:tap(10, 2); world:run(0.3)   -- first member row
    check("popup click toggles", out.top == true and base:has("1/3 on"), base:text())
    base:key("o"); world:run(0.3)
    check("all off", out.top == false and base:has("0/3 on"), base:text())
    base:key("escape"); world:run(0.3)
    check("escape returns to list", base:has("[>] Lights") and base:has("Solo"), base:text())
end
for _, r in ipairs(results) do print(r) end
print(failed == 0 and "ALL OK" or (failed .. " FAILED"))
