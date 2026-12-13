//
//  Status.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 13/12/2026.
//

import SwiftUI

struct Status: View {
    enum StatusType: Hashable {
        case addTask, open, onProgress, done
    }

    let statusType: StatusType

    var body: some View {
        getSymboal(statusType)
    }

    func getSymboal(_ status: StatusType) -> some View {
        switch status {
        case .addTask:
            return Text(.firstScreenBody)
        case .open:
            return Text(.firstScreenBody)
        case .onProgress:
            return Text(.firstScreenBody)
        case .done:
            return Text(.firstScreenBody)
        }
    }

    var addTask: some View {
        Circle()
            .stroke()
    }
}

#Preview {
    Status(statusType: .addTask)
}
