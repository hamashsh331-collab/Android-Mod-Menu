import SwiftUI

#if DEBUG
public struct DebugMenuView: View {
    @StateObject private var settings = MenuSettings()

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Demo options") {
                    Toggle("Enable demo option", isOn: $settings.isFeatureEnabled)
                    Toggle("Sound", isOn: $settings.soundEnabled)

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Brightness")
                            Spacer()
                            Text("\(Int(settings.brightness * 100))%")
                                .foregroundStyle(.secondary)
                        }
                        Slider(value: $settings.brightness, in: 0...1)
                    }

                    Picker("Mode", selection: $settings.selectedMode) {
                        ForEach(settings.modes, id: \.self) { mode in
                            Text(mode)
                        }
                    }
                }

                Section {
                    Button("Reset settings", role: .destructive) {
                        settings.reset()
                    }
                }
            }
            .navigationTitle("Debug Menu")
        }
    }
}
#endif
