import SwiftUI

@main
struct KunstmuseumApp: App {
    
    @StateObject var viewModel = ArtViewModel()
    
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Home", systemImage: "homekit"){
                    NavigationStack{
                        HomeView()
                    }
                }
                Tab("ArtList", systemImage: "photo.artframe"){
                    NavigationStack{
                        ArtListView()
                    }
                }
                Tab("Favorites", systemImage: "star.leadinghalf.filled"){
                    NavigationStack{
                        FavoritesView()
                    }
                }
            }
            .environmentObject(viewModel)
        }
    }
}
