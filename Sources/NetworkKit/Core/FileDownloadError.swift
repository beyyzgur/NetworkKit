//
//  FileDownloadError.swift
//  NetworkKit
//
//  Created by beyyzgur on 10.09.2026.
//
import Foundation

public enum FileDownloadError: Error, Sendable, Equatable {
    case documentsDirectoryNotFound
    case invalidResponse
    case unacceptableStatusCode(statusCode: Int)
    case unexpectedContentType(type: String)
}

extension FileDownloadError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .documentsDirectoryNotFound:
            return "The documents directory was not found."
        case .invalidResponse:
            return "The server response is invalid."
        case .unacceptableStatusCode(let statusCode):
            return "The server returned an unacceptable status code: \(statusCode)."
        case .unexpectedContentType(let type):
            return "The server returned an unexpected content type: \(type)."
        }
    }
}
