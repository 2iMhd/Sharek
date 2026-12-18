//
//  OnboardingProgressBar.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct OnboardingProgressBar: View {
    let currentIndex: Int

    var body: some View {
        HStack {
            ForEach(0 ..< OnboardingPage.all.count) { index in
                RoundedRectangle(cornerRadius: 18)
                    .frame(width: index == currentIndex ? 18 : 8, height: 8)
                    .foregroundStyle(index == currentIndex ? .brandPrimary : .backgroundMuted)
            }
        }
    }
}

#Preview {
    OnboardingProgressBar(currentIndex: 1)
}
