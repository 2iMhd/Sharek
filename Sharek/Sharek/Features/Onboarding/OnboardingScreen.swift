//
//  OnboardingScreen.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct OnboardingScreen: View {
    var body: some View {
        TabView {
            OnboardingViewText(titleText: .firstScreenTitle, bodyText: .firstScreenBody)
            OnboardingViewText(titleText: .secondScreenTitle, bodyText: .secondScreenBody)
            OnboardingViewText(titleText: .thirdScreenTitle, bodyText: .thirdScreenBody)
        }
        .backgroundStyle(.backgroundPrimary)
        .tabViewStyle(.page)
    }
}

#Preview {
    OnboardingScreen()
}
