// The Swift Programming Language
// https://docs.swift.org/swift-book
import UIKit

public class UIButtonComponent: UIButton {

    public override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        setTitle("Click Me", for: .normal)
        setTitleColor(.white, for: .normal)
        backgroundColor = .systemBlue
        addTarget(self, action: #selector(buttonClicked), for: .touchUpInside)
    }

    @objc private func buttonClicked() {
        print("Clicked")
    }
}
