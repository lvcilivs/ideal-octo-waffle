//
//  CustomCTAButton.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 14/11/25.
//

import UIKit

final class LoginButton: UIButton {

    private var defaultTitle: String

    init(title: String) {
        self.defaultTitle = title
        super.init(frame: .zero)
        configure()
    }

    required init?(coder: NSCoder) {
        self.defaultTitle = "Continue"
        super.init(coder: coder)
        configure()
    }

    private func configure() {
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .systemBlue
        setTitle(defaultTitle, for: .normal)
        setTitleColor(.white, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        layer.cornerRadius = 10
        alpha = 0.6
        isEnabled = true
        heightAnchor.constraint(equalToConstant: 50).isActive = true
    }

    func setLoading(_ loading: Bool) {
        if loading {
            let ai = UIActivityIndicatorView(style: .medium)
            ai.translatesAutoresizingMaskIntoConstraints = false
            ai.startAnimating()
            ai.isUserInteractionEnabled = false
            addSubview(ai)
            NSLayoutConstraint.activate([
                ai.centerYAnchor.constraint(equalTo: centerYAnchor),
                ai.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            ])
            setTitle("Signing in…", for: .normal)
            isEnabled = true
            alpha = 0.8
        } else {
            subviews.compactMap { $0 as? UIActivityIndicatorView }.forEach { $0.removeFromSuperview() }
            setTitle(defaultTitle, for: .normal)
            alpha = isEnabled ? 1.0 : 0.6
        }
    }
}
