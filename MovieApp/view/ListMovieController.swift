//
//  ViewController.swift
//  MovieApp
//
//  Created by admin on 8/10/25.
//

import UIKit

class ListMovieController: UIViewController, MovieViewModelDelegate {
    func upDateData(to index: Int) {
        let indexPath = IndexPath(index: index)
        collectionView.reloadItems(at: [indexPath])
    }
    

    private var collectionView: UICollectionView!

    private var viewModel = MovieViewModel()

    private var isLoading = false

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = HexColor().BACKGROUND
        viewModel.delegate = self
        setupUi()
        setUpTopbar()
        
        viewModel.onUpdate = { [weak self] index in
            let indexPath = IndexPath(item: index, section: 0)
            self?.collectionView.reloadItems(at: [indexPath])
            print(index)
        }

    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if viewModel.movies.isEmpty {
            viewModel.getData()
        }
    }

    func setupUi() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 20
        layout.itemSize = CGSize(width: view.bounds.width, height: 130)

        collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(
            MovieItem.self,
            forCellWithReuseIdentifier: MovieItem.identifier
        )
        collectionView.register(
            IndicatorCell.self,
            forSupplementaryViewOfKind: UICollectionView
                .elementKindSectionFooter,
            withReuseIdentifier: IndicatorCell.identifier
        )

        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            collectionView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            collectionView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

    }

    func setUpTopbar() {
        navigationItem.title = "Movie"

        let textAttributes = [
            NSAttributedString.Key.foregroundColor: UIColor.white,
            .font: UIFont.boldSystemFont(ofSize: 18),
        ]
        navigationController?.navigationBar.titleTextAttributes = textAttributes

    }

    func changeState(to newState: State) {
        switch newState {
        case .loading:
            print("Loading")
            isLoading = true
            collectionView.reloadSections(IndexSet(integer: 0))
        case .error(let errorMessage):
            print("Error: ", errorMessage)
        case .Success(let indexPaths):
            isLoading = false
            collectionView.insertItems(at: indexPaths)
        default:
            print("normal")
        }
    }
}

extension ListMovieController: UIScrollViewDelegate {

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height

        // Vuốt thêm 50px khi tới cuối
        if !isLoading, !viewModel.movies.isEmpty {
            if contentHeight > height, offsetY > contentHeight - height + 50 {
                print("V")
                viewModel.getData()
            }
        }
    }
}

extension ListMovieController: UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        referenceSizeForFooterInSection section: Int
    ) -> CGSize {
        return isLoading
            ? CGSize(width: collectionView.frame.width, height: 100) : .zero
    }

    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "MovieDetailController") as? MovieDetailController {
            vc.inject(viewModel: viewModel, index: indexPath.row)
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension ListMovieController: UICollectionViewDataSource {

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return viewModel.movies.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell =
            collectionView.dequeueReusableCell(
                withReuseIdentifier: MovieItem.identifier,
                for: indexPath
            ) as! MovieItem

        let movie = viewModel.movies[indexPath.item]

        cell.configure(movie: movie)
        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        viewForSupplementaryElementOfKind kind: String,
        at indexPath: IndexPath
    ) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionFooter {
            let footer =
                collectionView.dequeueReusableSupplementaryView(
                    ofKind: kind,
                    withReuseIdentifier: IndicatorCell.identifier,
                    for: indexPath
                ) as! IndicatorCell
            if isLoading {
                footer.inidicator.startAnimating()
            } else {
                footer.inidicator.stopAnimating()
            }
            return footer
        }
        return UICollectionReusableView()
    }
}
