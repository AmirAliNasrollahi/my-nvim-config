-- Use Nordic's syntax and plugin highlights with the Aci terminal palette.
local function accent(base, bright, dim)
    return { base = base, bright = bright, dim = dim }
end

local function aci(p)
    p.black0, p.black1, p.black2 = "#08111a", "#101f30", "#142538"
    p.gray0, p.gray1, p.gray2 = "#0d1926", "#192d40", "#243e54"
    p.gray3, p.gray4, p.gray5 = "#375671", "#59758b", "#8899aa"
    p.white0, p.white1, p.white2, p.white3 = "#b4e1fd", "#c5e8ff", "#dbf0ff", "#ecf8ff"
    p.blue0, p.blue1, p.blue2 = "#0883ff", "#1e8eff", "#76c0ff"
    p.cyan = accent("#08ff83", "#1eff8e", "#0dc772")
    p.green = accent("#83ff08", "#8eff1e", "#69cb0a")
    p.red = accent("#ff0883", "#ff1e8e", "#cf166f")
    p.orange = accent("#ff8308", "#ff8e1e", "#cc6906")
    p.yellow = accent("#ffae54", "#ffca8e", "#db9141")
    p.magenta = accent("#ba87ff", "#d4aeff", "#9955ec")
end

require("desktop_palette")("aci", aci)
