//
//  ImageCell.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 26/11/25.
//

import UIKit
import SDWebImage

final class ImageCell: UICollectionViewCell {

    static let reuseIdentifier = "ImageCell"

    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 12
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.clipsToBounds = true
        contentView.addSubview(imageView)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])

        imageView.sd_imageIndicator = SDWebImageActivityIndicator.medium
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }


    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.sd_cancelCurrentImageLoad()
        imageView.image = nil
    }


    func configure(with urlString: String) {
        guard let url = URL(string: urlString) else {
            imageView.image = UIImage(systemName: "photo")
            return
        }

        imageView.sd_setImage(
            with: url,
            placeholderImage: UIImage(systemName: "photo"),
            options: [.retryFailed, .continueInBackground],
            completed: nil
        )
    }

    func configure(with movie: MovieItem) {
        configure(with: movie.posterUrl)
    }
}
