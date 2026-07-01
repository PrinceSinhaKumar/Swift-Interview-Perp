// RepositoryError.swift
// Centralized error enum for repository/data operations

import Foundation

/// Errors that can occur during repository/data operations.
enum RepositoryError: Error {
    /// The specified file was not found in the bundle.
    case fileNotFound(fileName: String)
    /// Failed to load data from file or resource, with optional underlying error.
    case dataLoadingFailed(fileName: String, underlying: Error?)
    /// Failed to decode data into the desired model, with optional underlying error.
    case decodingFailed(underlying: Error?)
    /// An unknown error occurred, with the underlying error.
    case unknown(Error)
}
extension RepositoryError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .fileNotFound(let fileName):
            return "File not found: \(fileName)"
        case .dataLoadingFailed(let fileName, let underlying):
            var description = "Failed to load data from file: \(fileName)."
            if let err = underlying {
                description += " Underlying error: \(err.localizedDescription)"
            }
            return description
        case .decodingFailed(let underlying):
            if let err = underlying {
                return "Failed to decode data. Underlying error: \(err.localizedDescription)"
            } else {
                return "Failed to decode data."
            }
        case .unknown(let error):
            return error.localizedDescription
        }
    }
}

