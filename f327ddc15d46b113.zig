// Demonstração de tratamento de erros em Zig com union enums
const std = @import("std");

// Definindo um enum de erros
const MyError = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
    InvalidInput,
};

// Usando union para representar um resultado que pode ser sucesso ou erro
const ResultUnion = union(enum) {
    success: i32,
    error: MyError,
};

// Função que pode retornar sucesso ou erro
fn divide(a: i32, b: i32) MyError!i32 {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return @divTrunc(a, b);
}

// Função que retorna nosso union personalizado
fn safeDivide(a: i32, b: i32) ResultUnion {
    if (b == 0) {
        return ResultUnion{ .error = MyError.InvalidInput };
    }
    return ResultUnion{ .success = @divTrunc(a, b) };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Exemplo 1: Usando o operador ! e catch
    stdout.print("Exemplo 1 - Divisão com tratamento de erro:\n", .{});
    
    var result1 = divide(10, 2) catch |err| {
        std.debug.print("Erro ocorreu: {any}\n", .{err});
        return;
    };
    try stdout.print("10 / 2 = {}\n", .{result1});
    
    // Tentando uma divisão por zero
    result1 = divide(10, 0) catch |err| {
        std.debug.print("Erro esperado: {any}\n", .{err});
    };
    
    // Exemplo 2: Usando nosso union personalizado
    stdout.print("\nExemplo 2 - Usando union personalizado:\n", .{});
    
    const result2 = safeDivide(15, 3);
    switch (result2) {
        .success => |value| try stdout.print("15 / 3 = {}\n", .{value}),
        .error => |err| std.debug.print("Erro: {any}\n", .{err}),
    }
    
    const result3 = safeDivide(15, 0);
    switch (result3) {
        .success => |value| try stdout.print("Resultado: {}\n", .{value}),
        .error => |err| std.debug.print("Erro esperado: {any}\n", .{err}),
    }
    
    // Exemplo 3: Usando if e unwrap para tipos que podem ser nulos ou erros
    stdout.print("\nExemplo 3 - Tratamento de possíveis erros:\n", .{});
    
    var maybe_error: ?MyError!i32 = null;
    
    // Simulando um valor que pode ser um erro
    maybe_error = divide(20, 4);
    
    if (maybe_error) |value| {
        const unwrapped_value = value catch |err| {
            std.debug.print("Erro capturado: {any}\n", .{err});
            return;
        };
        try stdout.print("20 / 4 = {}\n", .{unwrapped_value});
    }
    
    stdout.print("\nDemonstração completa!\n", .{});
}
