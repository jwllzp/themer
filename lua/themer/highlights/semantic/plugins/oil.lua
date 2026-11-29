return function(c, o)
	return vim.tbl_extend("force", require("themer.highlights.default.plugins.oil")(c, o), {
		OilLink = { fg = c.blue },
	})
end
