//
//  OnboardingViewModel.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 18/12/2026.
//

import SwiftUI

@Observable
final class OnboardingViewModel {
    var currentPageIndex = 0
    let pages = OnboardingPage.all
    var pagesCount: Int { pages.count }

    var isLastPage: Bool { currentPageIndex == pagesCount - 1 }

    // MARK: - Func

    func completeOnboarding() {
        // TODO: HIGH - Persist onboarding completion
    }

    func goNextPage() {
        guard !isLastPage else { return }
        currentPageIndex += 1
    }

    func goPreviousPage() {
        guard currentPageIndex > 0 else { return }
        currentPageIndex -= 1
    }
}
