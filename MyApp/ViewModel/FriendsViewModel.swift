//
//  FriendsViewModel.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import Foundation
import SwiftUI
import Combine
class FriendsViewModel: ObservableObject {
    @Published var friends: [FriendsModel] = [FriendsModel(name: "Rohit", age: 34, isverifiend: true, image: "one"),FriendsModel(name: "Ravi", age: 34, isverifiend: true, image: "two"),FriendsModel(name: "Appu", age: 30, isverifiend: false, image: "three"),FriendsModel(name: "Komal", age: 36, isverifiend: true, image: "four"),FriendsModel(name: "Sona", age: 37, isverifiend: false, image: "five"),FriendsModel(name: "Rohit", age: 34, isverifiend: true, image: "one"),FriendsModel(name: "Ravi", age: 34, isverifiend: true, image: "two"),FriendsModel(name: "Appu", age: 30, isverifiend: false, image: "three"),FriendsModel(name: "Komal", age: 36, isverifiend: true, image: "four"),FriendsModel(name: "Sona", age: 37, isverifiend: false, image: "five"),FriendsModel(name: "Rohit", age: 34, isverifiend: true, image: "one"),FriendsModel(name: "Ravi", age: 34, isverifiend: true, image: "two"),FriendsModel(name: "Appu", age: 30, isverifiend: false, image: "three"),FriendsModel(name: "Komal", age: 36, isverifiend: true, image: "four"),FriendsModel(name: "Sona", age: 37, isverifiend: false, image: "five"),FriendsModel(name: "Rohit", age: 34, isverifiend: true, image: "one"),FriendsModel(name: "Ravi", age: 34, isverifiend: true, image: "two"),FriendsModel(name: "Appu", age: 30, isverifiend: false, image: "three"),FriendsModel(name: "Komal", age: 36, isverifiend: true, image: "four"),FriendsModel(name: "Sona", age: 37, isverifiend: false, image: "five")]
    
    @Published var posts: [Feed] = [

            Feed(
                userName: "Rahul Sharma",
                userImage: "one",
                isVerified: true,
                postImage: "one",
                likes: 245,
                caption: "Enjoying the beautiful weather ☀️",
                time: "2h"
            ),

            Feed(
                userName: "Ravi",
                userImage: "two",
                isVerified: false,
                postImage: "two",
                likes: 78,
                caption: "Coffee Time ❤️",
                time: "5h"
            ),
            Feed(
                userName: "Rohit",
                userImage: "three",
                isVerified: true,
                postImage: "three",
                likes: 245,
                caption: "Enjoying the beautiful weather ☀️",
                time: "2h"
            ),

            Feed(
                userName: "Apeksha",
                userImage: "four",
                isVerified: false,
                postImage: "four",
                likes: 78,
                caption: "Coffee Time ❤️",
                time: "5h"
            ),
            Feed(
                userName: "Komal",
                userImage: "five",
                isVerified: false,
                postImage: "five",
                likes: 78,
                caption: "Coffee Time ❤️",
                time: "5h"
            )
        ]
}
