//
//  OnboardingScreen.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct OnboardingScreen: View {
    @State private var currentPageIndex = 0
    private let pages = OnboardingPage.all
    private var isLastPage: Bool { currentPageIndex == pages.count - 1 }
    
    

    var body: some View {
        VStack {
            skipButton

            TabView(selection: $currentPageIndex) {
                ForEach(pages) { page in
                    OnboardingView(page: page)
                        .tag(page.id)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            nextButton
        }
        .background(.backgroundPrimary)
        .overlay(alignment: .leading) {
            OnboardingProgressBar(currentIndex: currentPageIndex)
                .padding(.top, 280)
        }
     
    }

    var skipButton: some View {
        HStack {
            Spacer()

            Button {
                print("DEBUG: Skip button tapped")
            } label: {
                Text(.skip)
                    .font(.headline)
                    .foregroundStyle(.textSecondary)
            }
            .opacity(isLastPage ? 0 : 1)
            .disabled(isLastPage)
        }
        .padding(.horizontal)
    }
    
    var nextButton: some View {
        Button {
            if isLastPage {
                // TODO: HIGH - do somehting
            }else {
                withAnimation(.easeInOut) {
                    currentPageIndex += 1
                }
            }
        } label: {
            Text(isLastPage ? .getStarted : .next)
                .font(.title3)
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
