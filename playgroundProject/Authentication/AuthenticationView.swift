import UIKit

final class AuthenticationView: UIView {

    let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "Login"
        l.font = .systemFont(ofSize: 28, weight: .semibold)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    let subtitleLabel: UILabel = {
        let l = UILabel()
        l.text = "Sign in to continue"
        l.font = .systemFont(ofSize: 14)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()
    
    let textBoxLabel: UILabel = {
        let l = UILabel()
        l.text = "Username"
        l.font = .systemFont(ofSize: 14, weight: .medium)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()
    
    let identifierField = LabeledTextField(labelText: "Username", placeholder: "Enter username")
    let passwordField: LabeledTextField = {
        let tf = LabeledTextField(labelText: "Password", placeholder: "Enter password", isSecure: true)
        return tf
    }()

    let passwordToggleButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Show", for: .normal)
        b.titleLabel?.font = .systemFont( ofSize: 13, weight: .medium)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()
    
    let forgotPasswordLink: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Forgot password?", for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 13, weight: .medium)
        b.setTitleColor(.secondaryLabel, for:.normal)
        b.contentHorizontalAlignment = .right
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    let loginButton = LoginButton(title: "Login")

    let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 24
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    let mainContentStackView: UIStackView = {
        let content = UIStackView()
        content.axis = .vertical
        content.spacing = 50
        content.alignment = .fill
        content.translatesAutoresizingMaskIntoConstraints = false
        return content
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        backgroundColor = .systemBackground
        setup()
    }

    private func setup() {
       addSubview(mainContentStackView)
            mainContentStackView.addArrangedSubview(titleLabel)
                                                    mainContentStackView.addArrangedSubview(stackView)
                                                                                                                                    mainContentStackView.addArrangedSubview(loginButton)
        
        
        stackView.addArrangedSubview(identifierField)
        stackView.addArrangedSubview(passwordField)
        stackView.addArrangedSubview(forgotPasswordLink)
        
        
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 72, height: 44))
        container.addSubview(passwordToggleButton)
        passwordToggleButton.centerYAnchor.constraint(equalTo: container.centerYAnchor).isActive = true
        passwordToggleButton.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -8).isActive = true
        passwordToggleButton.setContentHuggingPriority(.required, for: .horizontal)
        passwordField.textField.rightView = container
        passwordField.textField.rightViewMode = .always

        NSLayoutConstraint.activate([
            
            mainContentStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            mainContentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            mainContentStackView.trailingAnchor.constraint(equalTo: trailingAnchor , constant: -24),
        ])

        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let flex = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let done = UIBarButtonItem(title: "Done", style: .done, target: nil, action: nil)
        toolbar.items = [flex, done]

        identifierField.textField.inputAccessoryView = toolbar
        passwordField.textField.inputAccessoryView = toolbar

        if let doneItem = toolbar.items?.last {
            doneItem.target = nil
        }
    }
}

#Preview {
    let customView = AuthenticationView(frame: CGRect(x: 0, y: 0, width: 400, height: 650))
    return customView
}
