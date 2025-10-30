import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// ID único del dispositivo
    var deviceId: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: Booleano indicando si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Booleano indicando si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Booleano indicando si el dispositivo está disponible
    func isAvailable() -> Bool
    
    /// Envía datos al dispositivo
    /// - Parameter data: Datos a enviar
    /// - Returns: Booleano indicando si el envío fue exitoso
    func sendData(_ data: Data) -> Bool
}

/// Extensión con implementación por defecto opcional
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return isConnected
    }
    
    func sendData(_ data: Data) -> Bool {
        guard isConnected else { return false }
        // Implementación por defecto puede ser sobreescrita
        print("Enviando \(data.count) bytes al dispositivo \(name)")
        return true
    }
}