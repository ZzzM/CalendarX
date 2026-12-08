//
//  View+.swift
//  CalendarX
//
//  Created by zm on 2022/1/27.
//

import SwiftUI
import WidgetKit

extension View {

    @ViewBuilder
    public func focusDisabled(_ disabled: Bool = true) -> some View {
        if #available(macOS 14.0, *) {
            focusEffectDisabled(disabled)
        } else if #available(macOS 12.0, *) {
            focusable(!disabled)
        } else {
            focusable(!disabled, onFocusChange: { _ in })
        }
    }

    @ViewBuilder
    public func appForeground(_ color: Color) -> some View {
        if #available(macOS 14.0, *) {
            foregroundStyle(color)
        } else {
            foregroundColor(color)
        }
    }

    @ViewBuilder
    public func preferredLocale(_ locale: Locale) -> some View {
        environment(\.locale, locale)
    }

    @ViewBuilder
    public func envColorScheme(_ colorScheme: ColorScheme?) -> some View {
        if let colorScheme {
            self.colorScheme(colorScheme)
        } else {
            self
        }
    }

    @ViewBuilder
    public func envTint(_ tint: Color) -> some View {
        if #available(macOS 12.0, *) {
            self.tint(tint).accentColor(tint)
        } else {
            self.accentColor(tint)
        }
    }
}

struct HoverModifier: ViewModifier {
    @State
    private var hovered = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(hovered ? 1.01 : 1.0)
            .animation(.default, value: hovered)
            .onHover { isHovered in
                hovered = isHovered
            }
    }
}

public struct ScaleButtonStyle: ButtonStyle {

    private var pressedScale: CGFloat = 0.95
    private var pressedOpacity: Double = 0.8
    private var animationDuration: Double = 0.1

    public func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? pressedScale : 1.0)
            .opacity(configuration.isPressed ? pressedOpacity : 1.0)
            .animation(
                .easeOut(duration: animationDuration),
                value: configuration.isPressed
            )
    }
}

extension ButtonStyle where Self == ScaleButtonStyle {
    public static var scale: Self { .init() }
}

extension View {
    public func onChange<V: Equatable>(of value: V, notification name: NSNotification.Name) -> some View {
        if #available(macOS 14.0, *) {
            return onChange(of: value) {
                NotificationCenter.default.post(name: name, object: .none)
            }
        } else {
            return onChange(of: value) { _ in
                NotificationCenter.default.post(name: name, object: .none)
            }
        }
    }

    public func fullScreenCover(_ backgroudColor: Color) -> some View {
        background(backgroudColor)
            .transition(.move(edge: .trailing))
            .zIndex(1)
    }

    public var hoverEffect: some View {
        modifier(HoverModifier())
    }
}

extension View {
    public func sideLength(_ width: CGFloat) -> some View {
        frame(width: width, height: width)
    }
}
