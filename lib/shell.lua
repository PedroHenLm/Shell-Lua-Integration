local shell = {}

function shell.exec(cmd)
	local full_cmd = cmd .. " 2>&1; echo $?"
	local handle = io.popen(full_cmd)

	if not handle then
		return nil, -1, false
	end

	local result = handle:read("*a")
	handle:close()

	print("Debug")
	print("[" .. tostring(result) .. "]")

	local output, exit_code = result:match("^(.*)\n(%d+)\n?$")
	exit_code = tonumber(exit_code) or -1

	return output or "", exit_code, (exit_code == 0)
end

function shell.run_script(script_path, args)
	local arg_str = args and table.concat(args, " ") or ""

	--Permissão de execução
	os.execute("chmod +x" .. script_path)
	return shell.exec("./" .. script_path .. "" .. arg_str)
end

return shell
