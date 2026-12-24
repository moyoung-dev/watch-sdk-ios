import Foundation
import CoreBluetooth
#if !targetEnvironment(simulator)
import CRPSmartBand
#endif

typealias Values = [String: Any]

enum ExampleResponse {
    case value(Values), sent, failure(String), received(String, Values)
}

#if !targetEnvironment(simulator)
extension ExampleResponse {
    static func callback(_ name: String, _ values: Values, _ error: CRPError) -> Self {
        error == .none ? .received(name, values) : .failure(error.label)
    }
}
extension CRPError {
    var label: String {
        switch self {
        case .none: return ".none"
        case .disconnected: return ".disconnected"
        case .busy: return ".busy"
        case .timeout: return ".timeout"
        case .interrupted: return ".interrupted"
        case .internalError: return ".internalError"
        case .noCentralManagerSet: return ".noCentralManagerSet"
        case .other: return ".other"
        @unknown default: return "CRPError(\(rawValue))"
        }
    }
}
#endif
