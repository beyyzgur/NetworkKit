//
//  FileDownloadError.swift
//  NetworkKit
//
//  Created by beyyzgur on 10.09.2026.
//
import Foundation

public enum FileDownloadError: Error, Sendable, Equatable {
    case documentsDirectoryNotFound
}

extension FileDownloadError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .documentsDirectoryNotFound:
            return "The documents directory was not found."
        }
    }
}
