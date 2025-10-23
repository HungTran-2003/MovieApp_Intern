//
//  ItemMovie.swift
//  MovieApp
//
//  Created by admin on 8/10/25.
//

import UIKit

class MovieItem: UICollectionViewCell {

    private var movie: Movie?

    static let identifier = "MovieItem"

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private let image: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 16
        imageView.clipsToBounds = true
        imageView.widthAnchor.constraint(equalToConstant: 100).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        return imageView
    }()

    private let nameLabel: UILabel = {
        let movieName = UILabel()
        movieName.font = .systemFont(ofSize: 16, weight: .regular)
        movieName.textColor = .white
        movieName.heightAnchor.constraint(equalToConstant: 24).isActive = true
        return movieName
    }()

    private let movieInfoStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    private func setUpLayout() {
        let leftStack = UIStackView(arrangedSubviews: [
            nameLabel, movieInfoStack,
        ])
        leftStack.axis = .vertical
        leftStack.spacing = 14

        let itemView = UIStackView(arrangedSubviews: [image, leftStack])
        itemView.axis = .horizontal
        itemView.spacing = 13
        itemView.alignment = .center

        contentView.addSubview(itemView)
        itemView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            itemView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 13
            ),
            itemView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -24
            ),
            itemView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 24
            ),
        ])
    }

    func configure(movie: Movie) {

        let baseUrl = "https://image.tmdb.org/t/p/w200\(movie.posterPath!)"
        loadImage(from: baseUrl, into: image, placeholder: UIImage(named: "placeholder"))

        nameLabel.text = movie.title

        movieInfoStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let row1 = IconLabelView(
            iconName: "Star",
            labelName: String(format: "%.1f", movie.voteAverage!),
            textColor: HexColor().ORANGE,
            sizeIcon: 16
        )
        movieInfoStack.addArrangedSubview(row1)

        let genres = movie.genres?.first?.name ?? "N/A"
        
        let row2 = IconLabelView(
            iconName: "ticket",
            labelName: genres,
            textColor: nil,
            sizeIcon: 16
        )
        movieInfoStack.addArrangedSubview(row2)

        let year = movie.releaseDate?.prefix(4) ?? "N/A"

        let row3 = IconLabelView(
            iconName: "calendarBlank",
            labelName: String(year),
            textColor: nil,
            sizeIcon: 16
        )
        movieInfoStack.addArrangedSubview(row3)

        let row4 = IconLabelView(
            iconName: "clock",
            labelName: "\(movie.duration ?? 0) minutes",
            textColor: nil,
            sizeIcon: 16
        )
        movieInfoStack.addArrangedSubview(row4)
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
