//
//  SettingsViewController.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 18/11/25.
//

import UIKit

final class SettingsViewController: UIViewController {
    init() {
           super.init(nibName: nil, bundle: nil)
        tabBarItem = UITabBarItem(
            title: "Settings",
            image: UIImage(systemName: "gearshape"),
            selectedImage: UIImage(systemName: "gearshape.fill")
        )

       }

       required init?(coder: NSCoder) {
           fatalError("init(coder:) has not been implemented")
       }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Settings"

//        tabBarItem = UITabBarItem(
//            title: "Settings",
//            image: UIImage(systemName: "gearshape"),
//            selectedImage: UIImage(systemName: "gearshape.fill")
//        )

        let label = UILabel()
        label.text = "This is Settings Page"
        label.font = .systemFont(ofSize: 24, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
