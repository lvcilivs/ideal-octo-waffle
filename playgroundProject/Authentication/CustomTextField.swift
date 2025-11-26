//
//  CustomTextField.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 14/11/25.
//
import UIKit
final class CustomTextField: UITextField {
    override init(frame: CGRect) {
           super.init(frame: frame)
           configure()
       }

       required init?(coder: NSCoder) {
           super.init(coder: coder)
           configure()
       }

       private func configure() {
           borderStyle = .roundedRect
           font = .systemFont(ofSize: 16)
           autocapitalizationType = .none
           autocorrectionType = .no
           translatesAutoresizingMaskIntoConstraints = false
           heightAnchor.constraint(equalToConstant: 50).isActive = true

           clearButtonMode = .whileEditing

           setContentHuggingPriority(.defaultLow, for: .horizontal)
           setContentCompressionResistancePriority(.defaultHigh, for: .vertical)
       }
}
