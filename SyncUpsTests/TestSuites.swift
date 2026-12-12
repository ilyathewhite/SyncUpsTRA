//
//  TestSuites.swift
//  SyncUps
//
//  Created by Ilya Belenkiy on 2/16/26.
//

import SwiftUIExTesting
import Testing

@Suite
struct ModelTests {}

@Suite(.serialized)
struct EventTests {
    @Suite @MainActor struct UserEventTests {}
    @Suite @MainActor struct OverlayTests {}
    @Suite @MainActor struct IntegrationTests {}
}

@Suite @MainActor struct NavigationTests {}

extension EventGenerator {
    func tapToolbarButton(_ identifier: String) throws {
        // On iOS 27, a zero-sized toolbar ancestor fails Hammer's view check even when the button accepts taps.
        let marker = try viewWithIdentifier(identifier)
        let window = try #require(marker.window)
        try fingerTap(at: marker.convert(marker.bounds, to: window))
    }
}
