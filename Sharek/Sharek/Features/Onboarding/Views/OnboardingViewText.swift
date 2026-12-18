//
//  OnboardingViewText.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct OnboardingViewText: View {
    let titleText: LocalizedStringResource
    let bodyText: LocalizedStringResource

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(titleText)
                .font(.title2)
                .bold()
                .foregroundStyle(.textPrimary)

            Text(bodyText)
                .font(.caption)
                .foregroundStyle(.textSecondary)
        }
    }
}

#Preview {
    OnboardingViewText(titleText: .firstScreenTitle, bodyText: .firstScreenBody)
}
