import Foundation
import Combine

@MainActor
public final class MenuSettings: ObservableObject {
    @Published public var isFeatureEnabled: Bool {
        didSet { UserDefaults.standard.set(isFeatureEnabled, forKey: "featureEnabled") }
    }

    @Published public var soundEnabled: Bool {
        didSet { UserDefaults.standard.set(soundEnabled, forKey: "soundEnabled") }
    }

    @Published public var brightness: Double {
        didSet { UserDefaults.standard.set(brightness, forKey: "brightness") }
    }

    @Published public var selectedMode: String {
        didSet { UserDefaults.standard.set(selectedMode, forKey: "selectedMode") }
    }

    public let modes = ["Standard", "Accessibility", "Low motion"]

    public init() {
        let defaults = UserDefaults.standard
        isFeatureEnabled = defaults.object(forKey: "featureEnabled") as? Bool ?? false
        soundEnabled = defaults.object(forKey: "soundEnabled") as? Bool ?? true
        brightness = defaults.object(forKey: "brightness") as? Double ?? 0.75
        selectedMode = defaults.object(forKey: "selectedMode") as? String ?? "Standard"
    }

    public func reset() {
        isFeatureEnabled = false
        soundEnabled = true
        brightness = 0.75
        selectedMode = "Standard"
    }
}
