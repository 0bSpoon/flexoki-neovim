local palette = require('flexoki.palette')

local M = {}

M.groups = function()
	local c = palette.palette()

	local levels = {
		Error = c['re'],
		Warn  = c['or'],
		Info  = c['bl'],
		Hint  = c['cy'],
		Ok    = c['gr'],
	}

	--- @type table<string, vim.api.keyset.highlight>
	local groups = {
		["LspReferenceRead"]     = { fg = 'NONE',   bg = c['ui-2'] },
		["LspReferenceText"]     = { fg = 'NONE',   bg = c['ui-2'] },
		["LspReferenceWrite"]    = { fg = 'NONE',   bg = c['ui-2'] },
		["LspCodeLens"]          = { fg = c['tx-3'], bg = 'NONE', italic = true },
		["LspCodeLensSeparator"] = { fg = c['tx-3'], bg = 'NONE', italic = true },
	}

	for level, color in pairs(levels) do
		groups['Diagnostic' .. level]            = { fg = color, bg = 'NONE' }
		groups['DiagnosticSign' .. level]        = { fg = color, bg = 'NONE' }
		groups['DiagnosticVirtualText' .. level] = { fg = color, bg = 'NONE' }
		groups['DiagnosticFloating' .. level]    = { fg = color, bg = 'NONE' }
		groups['DiagnosticUnderline' .. level]   = { sp = color, undercurl = true }
	end

	return groups
end

return M
