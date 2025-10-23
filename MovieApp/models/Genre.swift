//
//  Genre.swift
//  MovieApp
//
//  Created by admin on 8/10/25.
//
import Foundation

struct Genre: Codable{
    let genreId: Int
    let name: String?
    
    enum CodingKeys: String, CodingKey {
        case genreId = "id"
        case name = "name"
    }
}


