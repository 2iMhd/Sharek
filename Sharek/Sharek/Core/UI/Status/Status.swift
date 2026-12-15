//
//  Status.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct Status: View {
    enum StatusType {
        case addTask, open, inProgress, done

        var accessibilityLabel: LocalizedStringResource {
            switch self {
            case .addTask: "Add task"
            case .open: "Open"
            case .inProgress: "In progress"
            case .done: "Done"
            }
        }
    }

    let statusType: StatusType
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        symbol
            .accessibilityLabel(statusType.accessibilityLabel)
    }

    @ViewBuilder
    private var symbol: some View {
        switch statusType {
        case .addTask:
            addTask
        case .open:
            open
        case .inProgress:
            inProgress
        case .done:
            done
        }
    }

    private var addTask: some View {
        Image(systemName: "plus.circle.dashed")
            .resizable()
            .scaledToFit()
            .foregroundStyle(.statusTodoBorder)
            .frame(width: width, height: height)
    }

    private var open: some View {
        Circle()
            .strokeBorder(.statusTodoBorder, lineWidth: 6)
            .frame(width: width, height: height)
    }

    private var inProgress: some View {
        Circle()
            .fill(
                LinearGradient(
                    stops: [
                        .init(color: .statusInProgressBackground, location: 0.0),
                        .init(color: .statusInProgressBackground, location: 0.5),
                        .init(color: .statusInProgressAccent, location: 0.5),
                        .init(color: .statusInProgressAccent, location: 1.0),
                    ],
                    startPoint: .leading,
                    endPoint: .trailing,
                ),
            )
            .frame(width: width, height: height)
    }

    private var done: some View {
        Image(systemName: "checkmark.circle.fill")
            .resizable()
            .scaledToFit()
            .symbolRenderingMode(.palette)
            .foregroundStyle(.white, .brandPrimary)
            .frame(width: width, height: height)
    }
}

#Preview {
    HStack {
        Status(statusType: .addTask, width: 60, height: 60)
        Status(statusType: .open, width: 60, height: 60)
        Status(statusType: .inProgress, width: 60, height: 60)
        Status(statusType: .done, width: 60, height: 60)
    }
}
