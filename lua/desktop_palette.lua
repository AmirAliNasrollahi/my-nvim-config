return function(name, palette)
    local nordic = require("nordic")
    local utils = require("nordic.utils")
    local original = require("nordic.config").options.on_palette
    local rgb_to_hex = utils.rgb_to_hex

    -- The pinned Nordic version drops leading zeroes when blending dark colors.
    utils.rgb_to_hex = function(r, g, b)
        return string.format("#%02X%02X%02X", r, g, b)
    end
    local ok, err = pcall(nordic.load, { on_palette = palette })
    utils.rgb_to_hex = rgb_to_hex
    nordic.setup({ on_palette = original })
    if not ok then
        error(err)
    end
    vim.g.colors_name = name
end
