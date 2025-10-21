import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct ContentView: View {
    @State private var showSearchViews = false
    @State private var showProfileViews = false
    @EnvironmentObject var session: UserSession
    @State private var selectedVideoId: String?
    @State private var hasFetchedSubscriptions: Bool = false
    @State private var query = ""
    @State private var isVisible = false
    @Environment(\.scenePhase) private var scenePhase
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    Text("Welcome, \(session.name.isEmpty ? "Guest" : session.name)")
                    
                    if session.subscriptions.isEmpty {
                        Text("Log In")
                    } else {
                        ScrollView {
                            SubscriptionsListView(
                                showSearchViews: $showSearchViews,
                                videos: $session.videos
                            )
                        }
                    }
                    
                    if showSearchViews {
                        VideosList(
                            selectedVideoId: $selectedVideoId,
                            showSearchViews: $showSearchViews
                        )
                    }
                    
                    NavigationLink(destination: Group{
                        if let videoID = selectedVideoId {
                            VideoPlayer(selectedVideoId: $selectedVideoId, isVisible: $isVisible, hasFetchedSubscriptions: $hasFetchedSubscriptions, showProfileViews: $showProfileViews, videoID: videoID)
                        }}, isActive: Binding(get: {selectedVideoId != nil}, set: {newValue in if !newValue {selectedVideoId = nil}})
                    ){EmptyView()}
                    
                    // Search overlay
                    if isVisible {
                        SearchView(isVisible: $isVisible, query: $query)
                            .transition(.move(edge: .top))
                            .zIndex(1)
                    }
                }
                .onChange(of: session.accessToken) { newToken in
                    if !newToken.isEmpty && !hasFetchedSubscriptions {
                        hasFetchedSubscriptions = true
                        fetchUserSubscriptions(accessToken: newToken) { channels in
                            DispatchQueue.main.async {
                                session.subscriptions = channels
                            }
                        }
                    }
                }
                .onAppear {
                    if !session.accessToken.isEmpty && !hasFetchedSubscriptions {
                        hasFetchedSubscriptions = true
                        fetchUserSubscriptions(accessToken: session.accessToken){
                            channels in DispatchQueue.main.async {
                                session.subscriptions = channels
                            }
                        }
                    }
                }
                .onChange(of: scenePhase){ newPhase in
                    if newPhase == .active{
                        if !session.accessToken.isEmpty{
                            hasFetchedSubscriptions = true
                            fetchUserSubscriptions(accessToken: session.accessToken){
                                channels in DispatchQueue.main.async {
                                    session.subscriptions = channels
                                }
                            }
                        }
                    }
                }
                
                .toolbar {
                    ToolbarItem(placement: .automatic) {
                        Image("2005logo")
                            .resizable()
                            .frame(width: 70, height: 24)
                    }
                    ToolbarItem(placement: .navigationBarLeading) {
                        HStack {
                            Button(action: { isVisible = true }) {
                                Image(systemName: "magnifyingglass")
                            }
                            Button(action: { showProfileViews = true }) {
                                Image(systemName: "person.circle")
                            }
                            .sheet(isPresented: $showProfileViews) {
                                showProfileView(hasFetchedSubscriptions: $hasFetchedSubscriptions)
                                    .environmentObject(session)
                            }
                        }
                    }
                }
            }
        }
    }}

#Preview {
    ContentView()
        .environmentObject(UserSession())
}
