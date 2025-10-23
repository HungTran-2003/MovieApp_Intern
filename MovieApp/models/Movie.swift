//
//  Movie.swift
//  MovieApp
//
//  Created by admin on 8/10/25.
//

import Foundation

struct Movie: Codable {
    let id: Int?
    let title: String?
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double?
    let popularity: Double?
    let duration: Int?
    let genres: [Genre]?
    

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview = "overview"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case popularity
        case duration = "runtime"
        case genres = "genres"
    }
    
    
}

