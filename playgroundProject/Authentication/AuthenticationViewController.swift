//
//  AuthenticationViewController.swift
//  playgroundProject
//
//  Created by Sanjit Roy on 14/11/25.
//

import UIKit

final class AuthenticationViewController: UIViewController, UITextFieldDelegate {

    private let rootView = AuthenticationView()
    private let viewModel = AuthenticationViewModel()

    private var keyboardWillShowObserver: Any?
    private var keyboardWillHideObserver: Any?

    override func loadView() {
        view = rootView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
        setupKeyboardObservers()
        setupAccessibility()
        setupActions()
    }
    
    private func setupActions() {
        rootView.loginButton.addAction(UIAction { [weak self] _ in
            self?.handleLoginTap()}, for: .touchUpInside)
    }
    
    private func handleLoginTap() {
        print("Login tapped...")
        
        let homeVc = HomeViewController()
        let searchVc = SearchViewController()
        let profileVc = ProfileViewController()
        let settingsVc = SettingsViewController()
        
        let homeNav = UINavigationController(rootViewController: homeVc)
        let searchNav = UINavigationController(rootViewController: searchVc)
        let profileNav = UINavigationController(rootViewController: profileVc)
        let settingsNav = UINavigationController(rootViewController: settingsVc)
        
        let tabBarController = UITabBarController()
        tabBarController.viewControllers = [homeNav,searchVc, profileVc, settingsNav]
        navigationController?.setViewControllers([tabBarController], animated: true)
    }
    
    deinit {
        if let o = keyboardWillShowObserver {
            NotificationCenter.default.removeObserver(o)
        }
        if let o = keyboardWillHideObserver {
            NotificationCenter.default.removeObserver(o)
        }
    }

    private func setupBindings() {
        let identifierAction = UIAction { [weak self] _ in self?.textChanged() }
        rootView.identifierField.textField.addAction(identifierAction, for: .editingChanged)

        let passwordAction = UIAction { [weak self] _ in self?.textChanged() }
        rootView.passwordField.textField.addAction(passwordAction, for: .editingChanged)

        rootView.loginButton.addAction(UIAction { [weak self] _ in
            self?.loginTapped()
        }, for: .touchUpInside)

        rootView.passwordToggleButton.addAction(UIAction { [weak self] _ in
            self?.togglePasswordVisibility()
        }, for: .touchUpInside)

        rootView.identifierField.textField.delegate = self
        rootView.passwordField.textField.delegate = self

    }

    private func setupKeyboardObservers() {
        keyboardWillShowObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main) { [weak self] note in
                self?.keyboardWillShow(note)
        }

        keyboardWillHideObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main) { [weak self] note in
                self?.keyboardWillHide(note)
        }
    }

    private func keyboardWillShow(_ note: Notification) {
        guard let info = note.userInfo,
              let frame = info[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let duration = info[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }

        let shift = (frame.height / 2)
        UIView.animate(withDuration: duration) {
            self.rootView.stackView.transform = CGAffineTransform(translationX: 0, y: -shift)
        }
    }

    private func keyboardWillHide(_ note: Notification) {
        guard let info = note.userInfo,
              let duration = info[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }

        UIView.animate(withDuration: duration) {
            self.rootView.stackView.transform = .identity
        }
    }

    private func textChanged() {
        let id = rootView.identifierField.textField.text ?? ""
        let pass = rootView.passwordField.textField.text ?? ""
        let valid = viewModel.isValid(identifier: id, password: pass)
        rootView.loginButton.isEnabled = valid
        rootView.loginButton.alpha = valid ? 1.0 : 0.6
    }

    private func togglePasswordVisibility() {
        rootView.passwordField.textField.isSecureTextEntry.toggle()
        let showTitle = rootView.passwordField.textField.isSecureTextEntry ? "Show" : "Hide"
        rootView.passwordToggleButton.setTitle(showTitle, for: .normal)

        if rootView.passwordField.textField.isFirstResponder {
            let currentText = rootView.passwordField.textField.text
            rootView.passwordField.textField.resignFirstResponder()
            rootView.passwordField.textField.becomeFirstResponder()
            rootView.passwordField.textField.text = currentText
        }
    }

    private func loginTapped() {
        view.endEditing(true)
        let id = rootView.identifierField.textField.text ?? ""
        let pass = rootView.passwordField.textField.text ?? ""

        rootView.loginButton.setLoading(true)

        viewModel.login(identifier: id, password: pass) { [weak self] success, message in
            guard let self = self else { return }
            self.rootView.loginButton.setLoading(false)
            self.textChanged()

            let alert = UIAlertController(title: success ? "Success" : "Error",
                                          message: message,
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }

    private func setupAccessibility() {
        rootView.identifierField.textField.accessibilityIdentifier = "identifierTextField"
        rootView.passwordField.textField.accessibilityIdentifier = "passwordTextField"
        rootView.loginButton.accessibilityIdentifier = "loginButton"
    }
}

//extension AuthenticationViewController: UITextFieldDelegate {
//    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
//        if textField == rootView.identifierTextField {
//            rootView.passwordTextField.becomeFirstResponder()
//        } else {
//            if rootView.loginButton.isEnabled {
//                loginTapped()
//            } else {
//                textField.resignFirstResponder()
//            }
//        }
//        return true
//    }
//}
