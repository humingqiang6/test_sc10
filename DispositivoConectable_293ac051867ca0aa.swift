import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: Verdadero si la conexión fue exitosa, falso en caso contrario
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Verdadero si la desconexión fue exitosa, falso en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Verdadero si el dispositivo está disponible para conexión
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        print("Conectando al dispositivo \(name)...")
        // Lógica de conexión aquí
        isConnected = true
        return isConnected
    }
    
    func disconnect() -> Bool {
        print("Desconectando del dispositivo \(name)...")
        // Lógica de desconexión aquí
        isConnected = false
        return !isConnected
    }
    
    func isAvailable() -> Bool {
        // Lógica para verificar disponibilidad
        return true
    }
}