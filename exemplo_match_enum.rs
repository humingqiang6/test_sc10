// Exemplo de uso de match com enums em Rust
// Arquivo gerado aleatoriamente

#[derive(Debug)]
enum Status {
    Concluido,
    Pendente,
    EmAndamento,
    Cancelado,
}

fn descricao_status(status: Status) -> String {
    match status {
        Status::Concluido => "Tarefa foi concluída com sucesso.".to_string(),
        Status::Pendente => "Tarefa aguardando início.".to_string(),
        Status::EmAndamento => "Tarefa em andamento.".to_string(),
        Status::Cancelado => "Tarefa foi cancelada.".to_string(),
    }
}

fn valor_numerico_status(status: Status) -> u8 {
    match status {
        Status::Concluido => 100,
        Status::Pendente => 0,
        Status::EmAndamento => 50,
        Status::Cancelado => -1i8 as u8, // -1 como unsigned: 255
    }
}

fn main() {
    let status_atual = Status::EmAndamento;
    
    println!("Status: {:?}", status_atual);
    println!("Descrição: {}", descricao_status(status_atual));
    println!("Valor numérico: {}", valor_numerico_status(status_atual));
    
    // Exemplo com todos os valores do enum
    let todos_status = vec![Status::Concluido, Status::Pendente, Status::EmAndamento, Status::Cancelado];
    
    println!("\n--- Todos os status ---");
    for status in todos_status {
        println!("{:?}: {} (valor: {})", 
                 status, 
                 descricao_status(status), 
                 valor_numerico_status(status));
    }
    
    // Exemplo com Option<T> que é um enum comum em Rust
    let resultado: Option<i32> = Some(42);
    
    match resultado {
        Some(valor) => println!("\nResultado encontrado: {}", valor),
        None => println!("\nNenhum resultado encontrado"),
    }
    
    // Exemplo com Result<T, E> que é outro enum comum
    let divisao = dividir(10, 2);
    
    match divisao {
        Ok(resultado) => println!("Divisão: {}", resultado),
        Err(mensagem) => println!("Erro na divisão: {}", mensagem),
    }
    
    let divisao_por_zero = dividir(10, 0);
    
    match divisao_por_zero {
        Ok(resultado) => println!("Divisão: {}", resultado),
        Err(mensagem) => println!("Erro na divisão: {}", mensagem),
    }
}

fn dividir(dividendo: f64, divisor: f64) -> Result<f64, String> {
    if divisor == 0.0 {
        Err("Divisão por zero não é permitida".to_string())
    } else {
        Ok(dividendo / divisor)
    }
}