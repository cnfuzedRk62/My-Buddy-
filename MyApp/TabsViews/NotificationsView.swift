//
//  NotificationsView.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import SwiftUI

struct NotificationsView: View {
    
    @StateObject var viewModel = NotificationViewModel()

    var body: some View {
        NavigationStack {
           
            List(viewModel.notifications){ object in
                NotificationCell(notification: object)
            }.navigationTitle("Notifications")
        }
    }
}

#Preview {
    NotificationsView()
}
