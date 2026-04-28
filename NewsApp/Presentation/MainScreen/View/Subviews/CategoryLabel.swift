//
//  CategoryLabel.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import UIKit

final class CategoryLabel: UIView {
    
    // MARK: - Constants
    
    private enum Constants {
        static let titleSize: CGFloat = 14
        static let titleLinesCount: Int = 1
        
        static let borderWidth: CGFloat = 1
        static let radius: CGFloat = 8
        static let insets: UIEdgeInsets = UIEdgeInsets(
            top: 4,
            left: 8,
            bottom: -4,
            right: -8
        )
    }
    
    // MARK: - Private Properties
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: Constants.titleSize, weight: .regular)
        label.numberOfLines = Constants.titleLinesCount
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Initializer
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public Methods
    
    func setupTitle(label text: String) {
        titleLabel.text = text
    }
    
    // MARK: - Private Methods
    
    private func configureView() {
        layer.cornerCurve = .continuous
        layer.cornerRadius = Constants.radius
        layer.borderWidth = Constants.borderWidth
        layer.borderColor = UIColor.lightGray.cgColor
        
        addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: Constants.insets.top),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.insets.bottom),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.insets.left),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.insets.right)
        ])
    }
    
}
