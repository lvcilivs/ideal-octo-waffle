//
//  APIClient.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 26/11/25.
//


import Foundation
import Alamofire

final class APIClient {

    static let shared = APIClient()
    private init() {}

    private let baseURL = "http://localhost:3000"

    private func request<T: Decodable>(
        _ endpoint: String,
        method: HTTPMethod = .get,
        parameters: Parameters? = nil,
        encoding: ParameterEncoding = URLEncoding.default,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        let url = baseURL + endpoint

        AF.request(url,
                   method: method,
                   parameters: parameters,
                   encoding: encoding,
                   headers: nil)
        .validate()
        .responseDecodable(of: T.self) { response in
            switch response.result {
            case .success(let decoded):
                completion(.success(decoded))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }


    func fetchHome(completion: @escaping (Result<HomePageResponse, Error>) -> Void) {
        request("/api/home", completion: completion)
    }

    func fetchMovieDetails(id: String,
                           completion: @escaping (Result<MovieDetails, Error>) -> Void) {
        request("/api/movies/\(id)", completion: completion)
    }
}
