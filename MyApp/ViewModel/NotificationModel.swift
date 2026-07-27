//
//  NotificationModel.swift
//  MyApp
//
//  Created by Ravi on 25/07/26.
//

import Foundation
import Combine
struct NotificationModel: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let createdAt: String
    let image: String
}


class NotificationViewModel: ObservableObject {
    @Published var notifications: [NotificationModel] = [NotificationModel(title: "Like your comment", message: "Apeksha has love your comment", createdAt: "25/07/2026", image: "one"),NotificationModel(title: "Replayed your comment", message: "Good One, but you can also put some other things in this comment like , current government policies, or a link to a website", createdAt: "25/07/2026", image: "two"),NotificationModel(title: "Re-share your Post", message: "Apeksha has Reshare your post", createdAt: "23/07/2026", image: "three"),NotificationModel(title: "you got a like", message: "someone gives you like on your post", createdAt: "22/07/2026", image: "four"),NotificationModel(title: "Like your comment", message: "Apeksha has love your comment", createdAt: "25/07/2026", image: "five"),NotificationModel(title: "Like your comment", message: "Apeksha has love your comment", createdAt: "25/07/2026", image: "one"),NotificationModel(title: "Replayed your comment", message: "Good One", createdAt: "25/07/2026", image: "two"),NotificationModel(title: "Re-share your Post", message: "Apeksha has Reshare your post", createdAt: "23/07/2026", image: "three"),NotificationModel(title: "you got a like", message: "someone gives you like on your post", createdAt: "22/07/2026", image: "four"),NotificationModel(title: "Like your comment", message: "Apeksha has love your comment", createdAt: "25/07/2026", image: "five")]
}

