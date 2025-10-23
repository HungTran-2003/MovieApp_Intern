//
//  MovieDetailController.swift
//  MovieApp
//
//  Created by admin on 10/10/25.
//

import Foundation
import UIKit



class MovieDetailController: UIViewController, MovieViewModelDelegate {
    
    func changeState(to newState: State) {
        switch newState {
            case .loading:
            showLoading(show: true)
        
        case .idle:
            print("idle")
        case .error(errorMessage: let errorMessage):
            print(errorMessage)
        case .Success(IndexPath: let IndexPath):
            if IndexPath.isEmpty {
                showLoading(show: false)
                setUpUi(movie: viewModel!.movies[index])
                print("Success")
            }
        }
    }
    
    private(set) var viewModel : MovieViewModel?
    private(set) var index: Int!
    
    @IBOutlet weak var uiViewRatting: UIView!
    @IBOutlet weak var backDropImage: UIImageView!
    @IBOutlet weak var posterImage: UIImageView!
    @IBOutlet weak var moiveNameLabel: UILabel!
    @IBOutlet weak var releastDateLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var rattingLabel: UILabel!
    @IBOutlet weak var firstGenreLabel: UILabel!
    @IBOutlet weak var overViewLabel: UILabel!
    @IBOutlet weak var loadingView: UIView!
    @IBOutlet weak var indicatorView: UIActivityIndicatorView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = HexColor().BACKGROUND
        viewModel?.delegate = self
        loadingView.backgroundColor = HexColor().BACKGROUND
        
        navigationItem.title = "Detail"
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: UIImage(named: "bookmark"), style: .plain, target: nil, action: nil)
        
        if viewModel?.movies[index].duration == nil {
            viewModel?.getMovieDetail(moviePosition: index)
        } else {
            guard let movie = viewModel?.movies[index] else {return}
            setUpUi(movie: movie)
        }
        
    }
    
    func inject(viewModel: MovieViewModel, index: Int) {
        self.viewModel = viewModel
        self.index = index
    }
    
    func setUpUi(movie: Movie) {
        let posterUrl = "https://image.tmdb.org/t/p/w200\(movie.posterPath!)"
        let backDropUrl = "https://image.tmdb.org/t/p/w200\(movie.backdropPath!)"
        loadImage(from: posterUrl, into: backDropImage, placeholder: UIImage(named: "placeholder"))
        loadImage(from: backDropUrl, into: posterImage, placeholder: UIImage(named: "placeholder"))
        
        moiveNameLabel.text = movie.title
        
        let year = movie.releaseDate?.prefix(4) ?? "N/A"
        releastDateLabel.text = String(year)
        print(movie.releaseDate!)
        
        if let duration = movie.duration  {
            durationLabel.text = "\(duration) Minutes"
        } else {
            durationLabel.text = "N/A"
        }
        
        
        if let firstGenre = movie.genres?.first?.name  {
            firstGenreLabel.text = firstGenre
        } else {
            firstGenreLabel.text = "N/A"
        }
        
        overViewLabel.text = movie.overview ?? "No description available"
        
        
        uiViewRatting.layer.cornerRadius = 8
        uiViewRatting.backgroundColor = HexColor().darkNavyTransparent
        
        rattingLabel.textColor = HexColor().ORANGE
        rattingLabel.text =  String(format: "%.1f", movie.voteAverage!)
        
        backDropImage.layer.cornerRadius = 16
        
        posterImage.layer.cornerRadius = 16
        
    }
    
    func showLoading(show: Bool) {
        if show {
            loadingView.isHidden = false
            indicatorView.startAnimating()
        } else {
            indicatorView.stopAnimating()
            loadingView.isHidden = true
        }
    }
    
//    func loadImage(from urlString: String, into imageView: UIImageView) {
//        let baseUrl = "https://image.tmdb.org/t/p/w200\(urlString)"
//        guard let url = URL(string: baseUrl) else { return }
//
//        // Tải ảnh trên background thread
//        URLSession.shared.dataTask(with: url) { data, response, error in
//            if let data = data, let image = UIImage(data: data) {
//                DispatchQueue.main.async {
//                    imageView.image = image
//                }
//            }
//        }.resume()
//    }
}
