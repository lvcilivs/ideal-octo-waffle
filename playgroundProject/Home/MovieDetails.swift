//
//  MovieDetails.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 26/11/25.
//


import Foundation

struct MovieDetails: Decodable {
    let id: String
    let name: String
    let year: Int
    let durationMinutes: Int
    let genres: [String]
    let rating: Double
    let posterUrl: String
    let bannerUrl: String
    let description: String
    let cast: [String]
    let director: String
}
