import SwiftUI

@main
public struct SwiftMenuDemoApp: App {
    public init() {}

    public var body: some Scene {
        WindowGroup {
            #if DEBUG
            DebugMenuView()
            #else
            Text("Debug menu disabled")
                .font(.headline)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            #endif
        }
    }
}
