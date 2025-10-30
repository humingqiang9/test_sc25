import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: Booleano indicando si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Booleano indicando si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Booleano indicando si el dispositivo está disponible
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    var isConnected: Bool = false
    let name: String
    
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