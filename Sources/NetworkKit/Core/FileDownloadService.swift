//
//  FileDownloadService.swift
//  NetworkKit
//
//  Created by beyyzgur on 10.09.2026.
//

import Foundation

public protocol FileDownloadServiceProtocol: Sendable {
    func downloadFile(from remoteURL: URL, fileName: String) async throws -> URL
}

public final class FileDownloadService: FileDownloadServiceProtocol {
    public init() {}
    
    public func downloadFile(from remoteURL: URL, fileName: String) async throws -> URL {
        let (tempURL, response) = try await URLSession.shared.download(from: remoteURL)
        defer { try? FileManager.default.removeItem(at: tempURL) }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw FileDownloadError.invalidResponse
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw FileDownloadError.unacceptableStatusCode(statusCode: httpResponse.statusCode)
        }
        
        if let mimeType = httpResponse.mimeType, mimeType.hasPrefix("text/") {
            throw FileDownloadError.unexpectedContentType(type: mimeType)
        }
        
        guard let documentsURL = FileManager.default.urls(for: .documentDirectory,
                                                          in: .userDomainMask).first else {
            throw FileDownloadError.documentsDirectoryNotFound
        }
        
        let destinationURL = documentsURL.appendingPathComponent(fileName)
        try FileManager.default.moveItem(at: tempURL, to: destinationURL)
        return destinationURL
    }
}
