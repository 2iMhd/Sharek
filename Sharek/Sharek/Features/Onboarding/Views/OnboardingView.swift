//
//  OnboardingView.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 16/12/2026.
//

import SwiftUI

struct OnboardingPage: Identifiable {
    let id: Int
    let image: ImageResource
    let title: LocalizedStringResource
    let body: LocalizedStringResource

    static let all: [OnboardingPage] = [
        .init(id: 0, image: .onboardingFirstScreen, title: .firstScreenTitle, body: .firstScreenBody),
        .init(id: 1, image: .onboardingSecondScreen, title: .secondScreenTitle, body: .secondScreenBody),
        .init(id: 2, image: .onboardingThirdScreen, title: .thirdScreenTitle, body: .thirdScreenBody),
    ]
}

struct OnboardingView: View {
    let page: OnboardingPage

    var body: some View {
        VStack {
            Image(page.image)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: 260)
                .padding(.horizontal, 16)
                .padding(.vertical, 56)

            // Reserve space below the image for the progress bar overlay (40 padding + 40 bar area)
            Spacer()
                .frame(height: 80)

            OnboardingViewText(titleText: page.title, bodyText: page.body)
                .padding(.horizontal, 8)
        }
    }
}

#Preview {
    let page = OnboardingPage(id: 0, image: .onboardingFirstScreen, title: .firstScreenTitle, body: .firstScreenBody)
    OnboardingView(page: page)
}
