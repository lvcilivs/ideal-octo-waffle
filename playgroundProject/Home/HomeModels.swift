//
//  HomeModels.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 26/11/25.
//

import Foundation

struct HomePageResponse: Decodable {
    let pageId: String
    let timestamp: String
    let carousel: [CarouselItem]
    let sections: [Section]
}

struct CarouselItem: Decodable {
    let id: String
    let title: String
    let imageUrl: String
    let description: String
    let type: String
    let targetId: String
}

struct Section: Decodable {
    let sectionId: String
    let title: String
    let layout: String
    let items: [MovieItem]
}

struct MovieItem: Decodable {
    let id: String
    let name: String
    let posterUrl: String
}
