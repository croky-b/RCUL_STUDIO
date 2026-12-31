-- RCUL - EdgeTX AUX1 link (EdgeTX >= 2.8)
-- SD: /SCRIPTS/FUNCTIONS/rcul.lua
local PERIOD = 5 -- getTime(): 10 ms units
local seq = 0
local last

local function init()
    setSerialBaudrate(115200)
    last = nil
    seq = 0
end

local function run()
    local now = getTime()
    if last and now >= last and (now - last) < PERIOD then
        return
    end
    last = now

    local fields = {"RCUL", tostring(seq)}
    for ch = 0, 15 do
        fields[#fields + 1] = string.format("%d", getOutputValue(ch))
    end
    local body = table.concat(fields, ",")
    local sum = 0
    for i = 1, #body do
        sum = (sum + string.byte(body, i)) % 65536
    end
    serialWrite(body .. string.format("*%04X\n", sum))
    seq = (seq + 1) % 65536
end

return { init = init, run = run }
