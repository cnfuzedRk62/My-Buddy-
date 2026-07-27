//
//  ProfileDetailView.swift
//  MyApp
//
//  Created by Ravi on 26/07/26.
//

import SwiftUI

struct ProfileDetailView: View {
    let profileObject : FriendsModel
    var body: some View {
        VStack(spacing : 10){
            ProfileHeaderView(profileObject: profileObject)
        }
    }
}

#Preview {
    ProfileDetailView(profileObject: FriendsModel(name: "Ravinder", age: 34, isverifiend: true, image: "one"))
}
