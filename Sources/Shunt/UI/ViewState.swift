import SwiftUI

/// SwiftUI's `State` property wrapper, to be used in place of `@State`. Newer SDKs
/// resolve that spelling to a macro whose compiler plugin only ships with full Xcode,
/// whereas a typealias always means the wrapper itself.
typealias ViewState = SwiftUI.State
