enum StatusUsuario {
    case ativo(nome: String, nivelAcesso: Int)
    case inativo(motivo: String, data: String)
    case pendente(verificacao: Bool)
    case premium(nome: String, limite: Double, beneficios: [String])
}

// Exemplo de uso:
let usuario1 = StatusUsuario.ativo(nome: "Ana Silva", nivelAcesso: 2)
let usuario2 = StatusUsuario.inativo(motivo: "Conta suspensa", data: "2023-06-15")
let usuario3 = StatusUsuario.pendente(verificacao: true)
let usuario4 = StatusUsuario.premium(nome: "Carlos Souza", limite: 5000.0, beneficios: ["Armazenamento ilimitado", "Suporte 24h"])