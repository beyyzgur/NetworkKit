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
        let (tempURL, _) = try await URLSession.shared.download(from: remoteURL)
        
        guard let documentsURL = FileManager.default.urls(for: .documentDirectory,
                                                          in: .userDomainMask).first else {
            throw FileDownloadError.documentsDirectoryNotFound
        }
        
        let destinationURL = documentsURL.appendingPathComponent(fileName)
        try FileManager.default.moveItem(at: tempURL, to: destinationURL)
        return destinationURL
    }
}
