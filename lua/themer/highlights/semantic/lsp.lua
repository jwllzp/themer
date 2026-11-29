return function(c, o)
	return vim.tbl_extend("force", require("themer.highlights.default.lsp")(c, o), {
		-- Xcode issue markers.
		DiagnosticError = { fg = c.bright_red },
		DiagnosticSignError = { fg = c.bright_red },
		DiagnosticFloatingError = { fg = c.bright_red },
		DiagnosticVirtualTextError = { fg = c.bright_red, bg = o.transparent and c.none or c.bg_alt },
		DiagnosticUnderlineError = { sp = c.bright_red, undercurl = true },
		DiagnosticWarn = { fg = c.bright_yellow },
		DiagnosticSignWarn = { fg = c.bright_yellow },
		DiagnosticFloatingWarn = { fg = c.bright_yellow },
		DiagnosticVirtualTextWarn = { fg = c.bright_yellow, bg = o.transparent and c.none or c.bg_alt },
		DiagnosticUnderlineWarn = { sp = c.bright_yellow, undercurl = true },
		LspReferenceWrite = { bg = c.surface, underline = true },
	})
end
