//
//  OnboardingScreen.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct OnboardingScreen: View {
    @State private var onboardingViewModel = OnboardingViewModel()

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                VStack {
                    skipButton

                    TabView(selection: $onboardingViewModel.currentPageIndex) {
                        ForEach(onboardingViewModel.pages) { page in
                            OnboardingView(page: page)
                                .tag(page.id)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))

                    nextButton
                }
                .background(.backgroundPrimary)

                OnboardingProgressBar(totalPages: onboardingViewModel.pagesCount, currentIndex: onboardingViewModel.currentPageIndex)
                    .offset(y: proxy.size.height * 0.17)
                    .offset(x: proxy.size.width * -0.39)
            }
        }
    }

    var skipButton: some View {
        HStack {
            Spacer()

            Button {
                // TODO: HIGH - Mark onboarding as completed and navigate to the auth screen
            } label: {
                Text(.skip)
                    .font(.headline)
                    .foregroundStyle(.textSecondary)
            }
            .opacity(onboardingViewModel.isLastPage ? 0 : 1)
            .disabled(onboardingViewModel.isLastPage)
        }
        .padding(.horizontal)
    }

    var nextButton: some View {
        Button {
            if onboardingViewModel.isLastPage {
                // TODO: HIGH - Mark onboarding as completed and navigate to the auth screen
            } else {
                withAnimation(.easeInOut) {
                    onboardingViewModel.goNextPage()
                }
            }
        } label: {
            Text(onboardingViewModel.isLastPage ? .getStarted : .next)
                .font(.headline)
                .bold()
                .frame(maxWidth: .infinity, minHeight: 50)
        }
        .buttonStyle(.borderedProminent)
        .tint(.brandPrimary)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}

#Preview {
    OnboardingScreen()
}
