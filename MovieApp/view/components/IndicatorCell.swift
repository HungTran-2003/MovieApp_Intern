//
//  FooterLoading.swift
//  MovieApp
//
//  Created by admin on 9/10/25.
//

import UIKit

class IndicatorCell : UICollectionReusableView {

    static let identifier = "Indicator"
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    var inidicator : UIActivityIndicatorView = {
        let view = UIActivityIndicatorView()
        view.style = .large
        view.color = .white
        view.hidesWhenStopped = true
        view.translatesAutoresizingMaskIntoConstraints = false
        view.stopAnimating()
        return view
    }()
    
    func setup(){
        addSubview(inidicator)
        NSLayoutConstraint.activate([
            inidicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            inidicator.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
}
