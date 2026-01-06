import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            MainView(vm: MainViewModel())
        }
    }
}

#Preview {
    ContentView()
}
