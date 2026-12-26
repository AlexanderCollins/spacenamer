import SwiftUI

// Use the original property wrapper when the SwiftUIMacros plugin is unavailable
// (e.g. standalone Swift 6.4 Command Line Tools).
typealias LegacyState<Value> = SwiftUI.State<Value>
