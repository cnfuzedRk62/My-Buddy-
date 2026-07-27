//
//  FriendsModel.swift
//  MyApp
//
//  Created by Ravi on 24/07/26.
//

import Foundation

struct FriendsModel: Identifiable,Hashable {
    let name : String
    let age : Int
    let isverifiend : Bool
    let image : String
    let id = UUID()
}


struct Feed: Identifiable {

    let id = UUID()

    let userName: String
    let userImage: String
    let isVerified: Bool

    let postImage: String

    let likes: Int
    let caption: String
    let time: String
}
