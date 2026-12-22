//
//  PrimaryButtonModifier.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 21/12/2026.
//

import SwiftUI

struct PrimaryButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .multilineTextAlignment(.center)
            .foregroundStyle(.contentOnBrand)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(.brandPrimary, in: .rect(cornerRadius: 12, style: .continuous))
    }
}

extension View {
    func PrimaryButtonStyle() -> some View {
        modifier(PrimaryButtonModifier())
    }
}
