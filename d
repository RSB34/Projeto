import sqlite3

def conectar():
    return sqlite3.connect("ouvidoria.db")

def inicializar_sistema():
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS manifestacoes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            tipo TEXT,
            descricao TEXT
        )
    """)
    conn.commit()
    conn.close()

def salvar_no_banco(tipo, descricao):
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO manifestacoes (tipo, descricao) VALUES (?, ?)", (tipo, descricao))
    id_gerado = cursor.lastrowid
    conn.commit()
    conn.close()
    return id_gerado

def buscar_manifestacoes():
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM manifestacoes")
    dados = cursor.fetchall()
    conn.close()
    return dados

class SistemaOuvidoria:
    def __init__(self):
        inicializar_sistema()

    def adicionar_manifestacao(self, tipo, descricao):
        protocolo = salvar_no_banco(tipo, descricao)
        print(f"\n{tipo} enviada com sucesso! Protocolo: {protocolo}")

    def listar_manifestacoes(self):
        dados = buscar_manifestacoes()
        if not dados:
            print("\n📭 Nenhuma manifestação encontrada.")
        else:
            print("\n--- Lista de Manifestações ---")
            for m in dados:
                print(f"ID: {m[0]} | [{m[1]}] - {m[2]}")


ouvidoria = SistemaOuvidoria()

while True:
    print("\n--- RSB OUVIDORIA ---")
    print("1. Enviar Reclamação")
    print("2. Enviar Sugestão")
    print("3. Listar Todas")
    print("4. Sair")
    
    opcao = input("Escolha uma opção: ")

    if opcao == '1':
        desc = input("Descreva sua reclamação: ")
        ouvidoria.adicionar_manifestacao("Reclamação", desc)
    elif opcao == '2':
        desc = input("Descreva sua sugestão: ")
        ouvidoria.adicionar_manifestacao("Sugestão", desc)
    elif opcao == '3':
        ouvidoria.listar_manifestacoes()
    elif opcao == '4':
        print("Encerrando sistema. Até logo!")
        break
    else:
        print("Opção inválida.")
