import UIKit

class ViewController: UIViewController {
    
    private let titleLabel = UILabel()
    private let actionButton = UIButton(type: .system)
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        configureUI()
    }
    
    // MARK: - UI Configuration
    
    private func configureUI() {
        configure titleLabel {
            $0.text = "Hello, iOS!"
            $0.textColor = .label
            $0.font = .systemFont(ofSize: 24, weight: .bold)
            $0.textAlignment = .center
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        configure actionButton {
            $0.setTitle("Tap Me", for: .normal)
            $0.setTitleColor(.systemBlue, for: .normal)
            $0.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        view.addSubview(titleLabel)
        view.addSubview(actionButton)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            actionButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24),
            actionButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    private func configure<T>(_ view: T, _ configureBlock: (T) -> Void) {
        configureBlock(view)
    }
    
    // MARK: - Actions
    
    @objc private func buttonTapped() {
        titleLabel.text = "Button Tapped!"
        titleLabel.textColor = .systemGreen
    }
}
