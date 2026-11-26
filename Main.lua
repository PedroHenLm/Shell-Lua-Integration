local shell = require("lib.shell")

local function limpar_tela()
	os.execute("clear")
end

local function menu()
	print("===================================")
	print("        LINUX FOR NOOBS      ")
	print("===================================")
	print("1. Ver pastas no diretorio")
	print("2. Criar Diretorio")
	print("0. Sair")
end

while true do
	menu()
	local opcao = io.read()

	limpar_tela()

	if opcao == "1" then
		local out, code, ok = shell.exec("ls")
		print("___ Coteudo ___")
		print(out)
	elseif opcao == "0" then
		print("Encerrando...")
		break
	else
		print("Opção invalida")
	end

	print("\nPressione ENTER para continuar")
	io.read()
	limpar_tela()
end
