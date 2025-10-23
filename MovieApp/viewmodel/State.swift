//
//  State.swift
//  MovieApp
//
//  Created by admin on 9/10/25.
//

import Foundation

enum State {
    case idle
    case loading
    case error(errorMessage: String)
    case Success(IndexPath: [IndexPath])
}
