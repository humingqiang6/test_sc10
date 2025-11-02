import UIKit

class ViewController_2025: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var actionButton: UIButton?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Additional setup before the view appears
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        title = "Sample View Controller"
        view.backgroundColor = .systemBackground
        
        // Setup title label
        titleLabel?.text = "Welcome to iOS App"
        titleLabel?.textAlignment = .center
        titleLabel?.font = UIFont.preferredFont(forTextStyle: .title1)
        
        // Setup action button
        actionButton?.setTitle("Tap Me", for: .normal)
        actionButton?.backgroundColor = .systemBlue
        actionButton?.layer.cornerRadius = 8
        actionButton?.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }
    
    // MARK: - Actions
    @objc private func buttonTapped() {
        let alert = UIAlertController(title: "Hello", message: "Button was tapped!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    // MARK: - Helper Methods
    private func performAction() {
        // Add any additional functionality here
        print("Performing action in ViewController_2025")
    }
}