return {
    	--"catppuccin/nvim",
    	--name = "catppuccin",
    	--priority = 1000,
    	--config = function()
    		--vim.cmd.colorscheme("catppuccin")
    	--end,
--    "AlexvZyl/nordic.nvim",
--    lazy = false,
--    priority = 1000,
--    config = function()
--       require("nordic").load()
--    end,
  "Tsuzat/NeoSolarized.nvim",
   lazy = false, -- make sure we load this during startup if it is your main colorscheme
   priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      vim.cmd [[ colorscheme NeoSolarized ]]
    end
}
