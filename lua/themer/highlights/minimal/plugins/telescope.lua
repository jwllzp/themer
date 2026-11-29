return function(c, o)
	local bg = o.transparent and c.none or c.bg
	return {
		TelescopeNormal = { fg = c.fg, bg = bg },
		TelescopeBorder = { fg = c.surface, bg = bg },
		TelescopeTitle = { fg = c.fg, bold = true },
		TelescopePromptPrefix = { fg = c.cyan },
		TelescopeSelection = { bg = c.bg_alt },
		TelescopeSelectionCaret = { fg = c.cyan, bg = c.bg_alt },
		TelescopeMultiSelection = { fg = c.cyan },
		TelescopeMatching = { fg = c.cyan, bold = true },
	}
end
