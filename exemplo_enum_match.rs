// Exemplo de uso de enum e match em Rust
use std::fs::File;
use std::io::Write;

// Definindo um enum para representar diferentes tipos de mensagem
#[derive(Debug)]
enum Mensagem {
    Sair,
    Mover { x: i32, y: i32 },
    Escrever(String),
    MudarCor(i32, i32, i32),
}

// Função que processa a mensagem usando match
fn processar_mensagem(msg: Mensagem) -> String {
    match msg {
        Mensagem::Sair => String::from("Recebido comando para sair"),
        Mensagem::Mover { x, y } => format!("Movendo para posição x: {}, y: {}", x, y),
        Mensagem::Escrever(texto) => format!("Escrevendo texto: '{}'", texto),
        Mensagem::MudarCor(r, g, b) => format!("Mudando cor para RGB({}, {}, {})", r, g, b),
    }
}

fn main() {
    // Criando diferentes instâncias do enum
    let mensagens = vec![
        Mensagem::Sair,
        Mensagem::Mover { x: 10, y: 20 },
        Mensagem::Escrever(String::from("Olá, Rust!")),
        Mensagem::MudarCor(255, 0, 0),
        Mensagem::Mover { x: -5, y: 15 },
        Mensagem::Escrever(String::from("Match em Rust é poderoso!")),
    ];

    // Processando cada mensagem e coletando os resultados
    let resultados: Vec<String> = mensagens.into_iter()
        .map(processar_mensagem)
        .collect();

    // Concatenando os resultados em uma única string
    let conteudo_saida = resultados.join("\n");

    // Salvando em um arquivo
    let mut arquivo = File::create("saida_exemplo_match.txt").expect("Falha ao criar arquivo");
    arquivo.write_all(conteudo_saida.as_bytes()).expect("Falha ao escrever no arquivo");

    println!("Resultados salvos em 'saida_exemplo_match.txt':");
    println!("{}", conteudo_saida);
}