//
//  CusTomLabelWithIcon.swift
//  MovieApp
//
//  Created by admin on 10/10/25.
//

import UIKit

class IconLabelView: UIStackView {

    private let iconImageView = UIImageView()
    private let textLabel = UILabel()

    init(iconName: String, labelName: String, textColor: UIColor?, sizeIcon: CGFloat) {
        super.init(frame: .zero)
        setupView(
            iconName: iconName,
            labelName: labelName,
            textColor: textColor,
        )
    }

    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView(
        iconName: String,
        labelName: String,
        textColor: UIColor?,
    ) {
        // Icon setup
        iconImageView.image = UIImage(named: iconName)
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = .white
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.widthAnchor.constraint(equalToConstant: 16).isActive =
            true
        iconImageView.heightAnchor.constraint(equalToConstant: 16).isActive =
            true

        // Label setup
        textLabel.text = labelName
        if let textColor = textColor {
            textLabel.font = .systemFont(ofSize: 16, weight: .semibold)
            textLabel.textColor = textColor
        } else {
            textLabel.font = .systemFont(ofSize: 14, weight: .regular)
            textLabel.textColor = .white
        }

        // StackView setup
        axis = .horizontal
        spacing = 5
        alignment = .center
        translatesAutoresizingMaskIntoConstraints = false

        addArrangedSubview(iconImageView)
        addArrangedSubview(textLabel)
    }
}
