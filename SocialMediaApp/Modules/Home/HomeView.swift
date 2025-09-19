//
//  ContentView.swift
//  SocialMediaApp
//
//  Created by Mehmood on 04/09/2025.
//

import SwiftUI
import SwiftData
import Combine

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    var presenter = PassthroughSubject<HomePresenter, Never>()

    var body: some View {
        self.presenter.sink { postsArray in
            
            NavigationSplitView {
                List {
                    postsArray.posts.forEach { post in
                        NavigationLink {
    //                        Text("Item at \(item.name, format: Date.FormatStyle(date: .numeric, time: .standard))")
                        } label: {
    //                        Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                        }
                    }
                    .onDelete { index in
                        deleteItems(offsets: index)
                    }
                }
    #if os(macOS)
                .navigationSplitViewColumnWidth(min: 180, ideal: 200)
    #endif
                .toolbar {
    #if os(iOS)
                    ToolbarItem(placement: .navigationBarTrailing) {
                        EditButton()
                    }
    #endif
                    ToolbarItem {
                        Button(action: addItem) {
                            Label("Add Item", systemImage: "plus")
                        }
                    }
                }
            }
        }
         detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
        withAnimation {
            let user = User(id: 1, name: "Mehmood", email: "mehmood@example.com", avatar: "", posts: [])
            let newItem = Post(id: 1, user: user, text: "Hello, World!", createdAt: Date(), comments: [], assets: [], likesCount: 2)
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: Post.self, inMemory: true)
}
