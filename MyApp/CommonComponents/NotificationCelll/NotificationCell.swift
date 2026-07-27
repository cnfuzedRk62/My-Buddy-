//
//  NotificationCell.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import SwiftUI

struct NotificationCell: View {
    let notification: NotificationModel?
    var body: some View {
        HStack(spacing : 15){
            Image(notification?.image ?? "").resizable()
                .frame(width: 50, height: 50)
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 5){
                Text(notification?.title ?? "").font(.headline)
                Text(notification?.message ?? "").font(.subheadline)
            }
        }
        .padding(10)
    }
}

#Preview {
    NotificationCell(notification: NotificationModel(title: "Like", message: "You Got a like on your post", createdAt: "24/06/2026", image: "one"))
}
