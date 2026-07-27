import SwiftUI

struct ProfileHeaderView: View {

    let profileObject: FriendsModel

    var body: some View {

        VStack(spacing: 0) {

            // MARK: Cover

            LinearGradient(
                colors: [.blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 140)
            .overlay(alignment: .bottom) {

                Image(profileObject.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .overlay {
                        Circle()
                            .stroke(.white, lineWidth: 5)
                    }
                    .shadow(radius: 8)
                    .offset(y: 60)
            }

            VStack(spacing: 12) {

                Spacer()
                    .frame(height: 60)

                HStack(spacing: 6) {

                    Text(profileObject.name)
                        .font(.title2)
                        .fontWeight(.bold)

                    if profileObject.isverifiend {

                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.blue)
                    }
                }

                Text("iOS Developer • India")
                    .foregroundStyle(.secondary)

                HStack {

                    StatView(title: "Posts", value: "125")

                    Divider()

                    StatView(title: "Friends", value: "1.2K")

                    Divider()

                    StatView(title: "Followers", value: "530")
                }
                .frame(height: 50)

                HStack(spacing: 15) {

                    Button("Message") {

                    }
                    .buttonStyle(.borderedProminent)

                    Button("Follow") {

                    }
                    .buttonStyle(.bordered)
                }
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .shadow(color: .black.opacity(0.15), radius: 10)
        .padding()
    }
}

struct StatView: View {

    let title: String
    let value: String

    var body: some View {

        VStack {

            Text(value)
                .font(.headline)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}
