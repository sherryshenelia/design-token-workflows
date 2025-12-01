//
// ButtonExample.swift
// Design Tokens Usage Example for iOS
//
// This file demonstrates how to use generated design tokens in iOS applications
//

import UIKit
import SwiftUI

// MARK: - UIKit Example

class ButtonExampleViewController: UIViewController {
    
    // Create a primary button using design tokens
    private lazy var primaryButton: UIButton = {
        let button = UIButton(type: .system)
        
        // Apply button component tokens
        button.backgroundColor = DesignTokens.Components.Button.Primary.background
        button.setTitleColor(DesignTokens.Components.Button.Primary.textColor, for: .normal)
        button.layer.cornerRadius = DesignTokens.Components.Button.Primary.borderRadius
        
        // Apply padding using content edge insets
        button.contentEdgeInsets = UIEdgeInsets(
            top: DesignTokens.Components.Button.Primary.paddingVertical,
            left: DesignTokens.Components.Button.Primary.paddingHorizontal,
            bottom: DesignTokens.Components.Button.Primary.paddingVertical,
            right: DesignTokens.Components.Button.Primary.paddingHorizontal
        )
        
        // Apply typography
        button.titleLabel?.font = UIFont.systemFont(
            ofSize: DesignTokens.Components.Button.Primary.fontSize,
            weight: UIFont.Weight(rawValue: DesignTokens.Components.Button.Primary.fontWeight / 100)
        )
        
        button.setTitle("Primary Button", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    // Create a secondary button using design tokens
    private lazy var secondaryButton: UIButton = {
        let button = UIButton(type: .system)
        
        // Apply secondary button tokens
        button.backgroundColor = DesignTokens.Components.Button.Secondary.background
        button.setTitleColor(DesignTokens.Components.Button.Secondary.textColor, for: .normal)
        button.layer.cornerRadius = DesignTokens.Components.Button.Secondary.borderRadius
        button.layer.borderWidth = DesignTokens.Components.Button.Secondary.borderWidth
        button.layer.borderColor = DesignTokens.Components.Button.Secondary.borderColor.cgColor
        
        button.contentEdgeInsets = UIEdgeInsets(
            top: DesignTokens.Components.Button.Secondary.paddingVertical,
            left: DesignTokens.Components.Button.Secondary.paddingHorizontal,
            bottom: DesignTokens.Components.Button.Secondary.paddingVertical,
            right: DesignTokens.Components.Button.Secondary.paddingHorizontal
        )
        
        button.setTitle("Secondary Button", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    // Create a card view using design tokens
    private lazy var cardView: UIView = {
        let view = UIView()
        
        // Apply card component tokens
        view.backgroundColor = DesignTokens.Components.Card.background
        view.layer.cornerRadius = DesignTokens.Components.Card.borderRadius
        view.layer.borderWidth = DesignTokens.Components.Card.borderWidth
        view.layer.borderColor = DesignTokens.Components.Card.borderColor.cgColor
        
        // Apply shadow
        view.layer.shadowColor = DesignTokens.Components.Card.shadowColor.cgColor
        view.layer.shadowOpacity = Float(DesignTokens.Components.Card.shadowOpacity)
        view.layer.shadowRadius = DesignTokens.Components.Card.shadowRadius
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set background using semantic token
        view.backgroundColor = DesignTokens.Colors.Background.primary
        
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(cardView)
        cardView.addSubview(primaryButton)
        cardView.addSubview(secondaryButton)
        
        NSLayoutConstraint.activate([
            // Card view constraints
            cardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            cardView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: DesignTokens.Spacing.lg),
            cardView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -DesignTokens.Spacing.lg),
            
            // Primary button constraints
            primaryButton.topAnchor.constraint(equalTo: cardView.topAnchor, constant: DesignTokens.Spacing.lg),
            primaryButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: DesignTokens.Spacing.lg),
            primaryButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -DesignTokens.Spacing.lg),
            
            // Secondary button constraints
            secondaryButton.topAnchor.constraint(equalTo: primaryButton.bottomAnchor, constant: DesignTokens.Spacing.md),
            secondaryButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: DesignTokens.Spacing.lg),
            secondaryButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -DesignTokens.Spacing.lg),
            secondaryButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -DesignTokens.Spacing.lg)
        ])
    }
}

// MARK: - SwiftUI Example

struct ButtonExampleView: View {
    var body: some View {
        VStack(spacing: DesignTokens.Spacing.md) {
            // Primary Button using design tokens
            Button("Primary Button") {
                // Action
            }
            .buttonStyle(PrimaryButtonStyle())
            
            // Secondary Button using design tokens
            Button("Secondary Button") {
                // Action
            }
            .buttonStyle(SecondaryButtonStyle())
            
            // Text in a card
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                Text("Card Title")
                    .font(.system(size: DesignTokens.Typography.fontSizeXl))
                    .foregroundColor(Color(DesignTokens.Colors.Text.primary))
                
                Text("This is a card using design tokens for consistent styling across the app.")
                    .font(.system(size: DesignTokens.Typography.fontSizeMd))
                    .foregroundColor(Color(DesignTokens.Colors.Text.secondary))
            }
            .padding(DesignTokens.Components.Card.padding)
            .background(Color(DesignTokens.Components.Card.background))
            .cornerRadius(DesignTokens.Components.Card.borderRadius)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Components.Card.borderRadius)
                    .stroke(Color(DesignTokens.Components.Card.borderColor), 
                           lineWidth: DesignTokens.Components.Card.borderWidth)
            )
            .shadow(
                color: Color(DesignTokens.Components.Card.shadowColor)
                    .opacity(Double(DesignTokens.Components.Card.shadowOpacity)),
                radius: DesignTokens.Components.Card.shadowRadius,
                x: 0,
                y: 2
            )
        }
        .padding(DesignTokens.Spacing.lg)
        .background(Color(DesignTokens.Colors.Background.secondary))
    }
}

// Custom button styles using design tokens
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(
                size: DesignTokens.Components.Button.Primary.fontSize,
                weight: .semibold
            ))
            .foregroundColor(Color(DesignTokens.Components.Button.Primary.textColor))
            .padding(.horizontal, DesignTokens.Components.Button.Primary.paddingHorizontal)
            .padding(.vertical, DesignTokens.Components.Button.Primary.paddingVertical)
            .background(
                configuration.isPressed ? 
                    Color(DesignTokens.Components.Button.Primary.backgroundHover) :
                    Color(DesignTokens.Components.Button.Primary.background)
            )
            .cornerRadius(DesignTokens.Components.Button.Primary.borderRadius)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(
                size: DesignTokens.Components.Button.Secondary.fontSize,
                weight: .semibold
            ))
            .foregroundColor(Color(DesignTokens.Components.Button.Secondary.textColor))
            .padding(.horizontal, DesignTokens.Components.Button.Secondary.paddingHorizontal)
            .padding(.vertical, DesignTokens.Components.Button.Secondary.paddingVertical)
            .background(
                configuration.isPressed ?
                    Color(DesignTokens.Components.Button.Secondary.backgroundHover) :
                    Color(DesignTokens.Components.Button.Secondary.background)
            )
            .cornerRadius(DesignTokens.Components.Button.Secondary.borderRadius)
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Components.Button.Secondary.borderRadius)
                    .stroke(Color(DesignTokens.Components.Button.Secondary.borderColor),
                           lineWidth: DesignTokens.Components.Button.Secondary.borderWidth)
            )
    }
}

// MARK: - Preview

struct ButtonExampleView_Previews: PreviewProvider {
    static var previews: some View {
        ButtonExampleView()
    }
}

