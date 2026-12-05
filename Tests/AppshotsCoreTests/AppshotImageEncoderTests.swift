@testable import AppshotsCore
import Foundation
import Testing

struct AppshotImageEncoderTests {
    @Test func `App icon renders as a single 128px bitmap`() throws {
        let store = AppshotStore(rootURL: FileManager.default.temporaryDirectory)

        let icon = try #require(store.appIconCGImage(forBundleID: "com.apple.finder"))

        #expect(icon.width == AppshotStore.appIconPixelSize)
        #expect(icon.height == AppshotStore.appIconPixelSize)
    }

    @Test func `App icon is nil for an unknown or blank bundle id`() {
        let store = AppshotStore(rootURL: FileManager.default.temporaryDirectory)

        #expect(store.appIconCGImage(forBundleID: "invalid.appshots.missing-app") == nil)
        #expect(store.appIconCGImage(forBundleID: "  ") == nil)
    }
}
