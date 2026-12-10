//
//  Error+Network.swift
//  TravelSchedule
//

import Foundation
import OpenAPIRuntime

extension Error {
    var isNoInternet: Bool {
        guard let code = urlErrorCode else { return false }
        return [.notConnectedToInternet, .networkConnectionLost, .dataNotAllowed].contains(code)
    }

    var isCancellation: Bool {
        if self is CancellationError { return true }
        if let clientError = self as? ClientError, clientError.underlyingError is CancellationError { return true }
        return urlErrorCode == .cancelled
    }

    private var urlErrorCode: URLError.Code? {
        if let urlError = self as? URLError { return urlError.code }
        if let clientError = self as? ClientError { return (clientError.underlyingError as? URLError)?.code }
        return nil
    }
}
