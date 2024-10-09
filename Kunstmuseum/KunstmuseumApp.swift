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
            }
        }
    }
}
