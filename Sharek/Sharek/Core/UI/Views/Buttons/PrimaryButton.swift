//
//  PrimaryButton.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 21/12/2026.
//

import SwiftUI

/// Sharek's primary button
/// Fills the available width, the caller adds the outside padding.
struct PrimaryButton: View {
    let title: LocalizedStringResource
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
                .foregroundStyle(.contentOnBrand)
                .frame(maxWidth: .infinity, minHeight: 50)
                .background(.brandPrimary, in: .rect(cornerRadius: 12, style: .continuous))
        }
    }
}

#Preview {
    PrimaryButton(title: .next) {
        print("DEBUG: Primary Button is tapped")
    }
}
