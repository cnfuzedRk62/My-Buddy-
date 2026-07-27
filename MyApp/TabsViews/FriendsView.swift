import SwiftUI

struct FriendsView: View {

    @StateObject private var viewModel = FriendsViewModel()
    @State private var viewMode: FriendsViewMode = .list

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        NavigationStack {

            ScrollView {

                if viewMode == .list {

                    LazyVStack(spacing: 15) {
                        friendList
                    }

                } else {

                    LazyVGrid(columns: columns, spacing: 20) {
                        friendGrid.padding(3)
                    }.padding(5)
                }
            }
            .padding()
            .navigationTitle("Friends")
            .navigationDestination(for: FriendsModel.self) {
                ProfileDetailView(profileObject: $0)
            }
            .toolbar {
                viewModeMenu
            }
        }
    }
}

// MARK: - Components

private extension FriendsView {

    var friendList: some View {
        ForEach(viewModel.friends) { friend in
            NavigationLink(value: friend) {
                FriendRow(friend: friend)
            }
            .buttonStyle(.plain)
        }
    }

    var friendGrid: some View {
        ForEach(viewModel.friends) { friend in
            NavigationLink(value: friend) {
                FriendGridCell(friend: friend)
            }
            .buttonStyle(.plain)
        }
    }

    @ToolbarContentBuilder
    var viewModeMenu: some ToolbarContent {

        ToolbarItem(placement: .topBarTrailing) {

            Menu {

                Button("List View", systemImage: "list.bullet") {
                    viewMode = .list
                }

                Button("Grid View", systemImage: "square.grid.2x2") {
                    viewMode = .grid
                }

            } label: {

                Image(systemName:
                        viewMode == .list
                        ? "list.bullet"
                        : "square.grid.2x2")
            }
        }
    }
}

#Preview {
    FriendsView()
}
