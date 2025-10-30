import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: Bool indicando si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Bool indicando si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Bool indicando si el dispositivo está disponible
    func isAvailable() -> Bool
}

/// Extensión con implementación por defecto
extension ConnectableDevice {
    func isAvailable() -> Bool {
        return !isConnected
    }
}