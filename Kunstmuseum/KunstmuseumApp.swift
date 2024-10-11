import SwiftUI

@main
struct KunstmuseumApp: App {
    
    @ObservedObject var viewModel = ArtViewModel()
    
    var body: some Scene {
        WindowGroup {
            TabView {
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
