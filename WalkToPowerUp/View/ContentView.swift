import SwiftUI

struct ContentView: View {
    var mainView: MainView
    var body: some View {
        NavigationStack {
            mainView
        }
    }
}

#Preview {
    ContentView(mainView: MainView())
}
