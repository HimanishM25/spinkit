//
//  DiscoverView.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import SwiftUI
import AuthenticationServices

struct DiscoverView: View {
    @Environment(\.services) private var services
    @Environment(\.webAuthenticationSession) private var webAuthenticationSession
    
    @State private var viewModel: DiscoverViewModel?
    
    private let gridColumns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    if let viewModel {
                        if !viewModel.isLoggedIn {
                            Button("Log In to Spotify") {
                                Task {
                                    do {
                                        let url = try viewModel.getAuthURL()
                                        let callback = try await webAuthenticationSession.authenticate(
                                            using: url,
                                            callbackURLScheme: "com.kfene8.spinkit"
                                        )
                                        await viewModel.handleLoginCallback(callback)
                                    } catch { print("Login Error: \(error)") }
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .padding()
                        }
                        
                        LazyVGrid(columns: gridColumns, spacing: 16) {
                            ForEach(viewModel.albums) { album in
                                AlbumCardView(album: album)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("New Releases")
            .task {
                if viewModel == nil {
                    let vm = DiscoverViewModel(spotifyService: services.spotifyService)
                    self.viewModel = vm
                    await vm.bootstrapFromPersistedState()
                }
            }
        }
    }
}
