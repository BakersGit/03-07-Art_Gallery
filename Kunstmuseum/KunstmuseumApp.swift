import SwiftUI

@main
struct KunstmuseumApp: App {
    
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
        }
    }
}
