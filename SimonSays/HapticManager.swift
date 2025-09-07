//
//  HapticManager.swift
//  special_project
//
//  Created by Amos Reginald Jr. on 9/5/25.
//

import UIKit

/// Should have @AppStorage(UserDefaults.hapticsEnabledKey) var hapticsEnabled = true in a final class Settings : ObservableObject

extension UserDefaults {
    static let hapticsEnabledKey = "hapticsEnabled"
}

final class HapticManager { 
    static let shared = HapticManager()
    
    // Cache the generators
    private let notificationGenerator = UINotificationFeedbackGenerator()
    private let lightImpactGenerator = UIImpactFeedbackGenerator(style: .light)
    private let mediumImpactGenerator = UIImpactFeedbackGenerator(style: .medium)
    private let heavyImpactGenerator = UIImpactFeedbackGenerator(style: .heavy)
    
    private init() {
        // "Warm up" the generators (optional, helps reduce first-time delay)
        notificationGenerator.prepare()
        lightImpactGenerator.prepare()
        mediumImpactGenerator.prepare()
        heavyImpactGenerator.prepare()
    }
    
    // Check if haptics are enabled from UserDefaults.
        private var hapticsAreEnabled: Bool {
            return UserDefaults.standard.bool(forKey: UserDefaults.hapticsEnabledKey)
        }
    
    //Notification Feedback ----- success, warning, error
    /// This is used to give the user haptic feedback when they complete a task
    /// - Parameter type: .success, .warning, .error
    func notify(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        guard hapticsAreEnabled else { return }
        notificationGenerator.notificationOccurred(type)
    }
    
    //Impact Feedback ----- light, medium, heavy, soft, rigid
    //button press = light | card snapping = medium | drag and drop = heavy
    /// This is used to give the user haptic feedback when they perform a task
    /// - Parameter style: .light | typically used for a button press
    /// - Parameter style: .medium | typically used for card snapping
    /// - Parameter style: .heavy | typically used for a drag and drop action
    func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        guard hapticsAreEnabled else { return }
        switch style {
        case .light: lightImpactGenerator.impactOccurred()
        case .medium: mediumImpactGenerator.impactOccurred()
        case .heavy: heavyImpactGenerator.impactOccurred()
        default:
            let generator = UIImpactFeedbackGenerator(style: style)
            generator.impactOccurred()
        }
    }
}
