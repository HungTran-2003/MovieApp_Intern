//
//  MovieViewModel.swift
//  MovieApp
//
//  Created by admin on 9/10/25.
//

import Foundation
import UIKit

protocol MovieViewModelDelegate: AnyObject {
    func changeState(to newState: State)
}

class MovieViewModel {

    private let API_KEY = "478908aed938fe4f6fb095c7e99043a3"
    private let BASE_URL = "https://api.themoviedb.org/3"
    private let GET_POPULAR = "/movie/popular"

    private var page = 1

    weak var delegate: MovieViewModelDelegate?

    private(set) var state: State = .idle {
        didSet {
            delegate?.changeState(to: state)
        }
    }

    private(set) var movies: [Movie] = []
    
    var movieIndex: Int = -1 {
        didSet {
            onUpdate?(movieIndex)
            print(movieIndex)
        }
    }
    var onUpdate: ((Int) -> Void)?

    func getData() {
        delegate?.changeState(to: .loading)
        DispatchQueue.global().asyncAfter(deadline: .now() + 3.0) {
            guard
                let url = URL(
                    string: self.BASE_URL + self.GET_POPULAR
                        + "?api_key=\(self.API_KEY)&page=\(self.page)}"
                )
            else { return }
            let task = URLSession.shared.dataTask(with: url) {
                [weak self] data, response, error in
                guard let self = self else { return }

                if let error = error {
                    DispatchQueue.main.async {
                        self.delegate?.changeState(
                            to: .error(
                                errorMessage: "Error while retrieving data"
                            )
                        )
                        let errorString = String(describing: error)
                        print(errorString)
                    }
                } else if let data = data {
                    let movieResponse = try! JSONDecoder().decode(
                        MovieResponse.self,
                        from: data
                    )
                    let startId = movies.count
                    self.movies.append(contentsOf: movieResponse.results)
                    let endId = movies.endIndex - 1
                    let indexPaths = (startId...endId).map {
                        IndexPath(item: $0, section: 0)
                    }
                    DispatchQueue.main.async {
                        self.delegate?.changeState(
                            to: .Success(IndexPath: indexPaths)
                        )
                        self.page += 1
                    }
                }
            }
            task.resume()
        }
    }

    func getMovieDetail(moviePosition: Int) {
        delegate?.changeState(to: .loading)
        DispatchQueue.global().asyncAfter(deadline: .now() + 3) {
            guard
                let url = URL(
                    string: self.BASE_URL
                        + "/movie/\(self.movies[moviePosition].id!)?api_key=\(self.API_KEY)"
                )
            else { return }

            print(self.movies[moviePosition].id!)
            
            let task = URLSession.shared.dataTask(with: url) {
                [weak self] data, response, error in
                guard let self = self else { return }

                if let error = error {
                    DispatchQueue.main.async {
                        self.delegate?.changeState(
                            to: .error(
                                errorMessage: "Error while retrieving data"
                            )
                        )
                        let errorString = String(describing: error)
                        print(errorString)
                    }
                } else if let data = data {
                    let movie = try! JSONDecoder().decode(
                        Movie.self,
                        from: data
                    )
                    
                    let movieCopy = Movie(
                        id: movies[moviePosition].id,
                        title: movies[moviePosition].title,
                        overview: movies[moviePosition].overview,
                        posterPath: movies[moviePosition].posterPath,
                        backdropPath: movies[moviePosition].backdropPath,
                        releaseDate: movies[moviePosition].releaseDate,
                        voteAverage: movies[moviePosition].voteAverage,
                        popularity: movies[moviePosition].popularity,
                        duration: movie.duration,
                        genres: movie.genres
                    )
                    
                    movies[moviePosition] = movieCopy
                    DispatchQueue.main.async {
                        self.delegate?.changeState(to: .Success(IndexPath: []))
                        self.movieIndex = moviePosition
                    }
                }
            }
            task.resume()
        }
    }
}
