local function format(val, depth)
	if not depth then
		depth = 0
	end

	local indent = string.rep("  ", depth)

	if type(val) == "table" then
		local entries = {}
		for k, v in pairs(val) do
			if type(k) == "number" then
				table.insert(entries, indent .. "  " .. format(v, depth + 1))
			else
				table.insert(entries, indent .. "  " .. k .. ": " .. format(v, depth + 1))
			end
		end
		if #entries == 0 then
			return "{}"
		end
		return "{\n" .. table.concat(entries, ",\n") .. "\n" .. indent .. "}"
	else
		return tostring(val)
	end
end

local function empty(val)
	if type(val) == "table" then
		return #val == 0
	end
	return val == nil
end

---@param w HL.Window
local function print_window(w)
	local fields = {
		"title",
		"class",
		"floating",
		"pinned",
		"fullscreen",
		"content_type",
		"xdg_tag",
		"xdg_description",
		"tags",
		"pid",
		"xwayland",
	}

	local lines = {}
	for _, key in ipairs(fields) do
		local v = w[key]
		if not empty(v) then
			table.insert(lines, key .. " = " .. format(v))
		end
	end

	return table.concat(lines, "\n")
end

return {
	format = format,
	print_window = print_window,
}
