import SwiftUI

struct LoginScreen: View {

    @State private var username = ""
    @State private var password = ""
    @StateObject private var viewModel = LoginViewModel()

    var body: some View {
        VStack {
            // Title of the login screen
            Text("Iniciar sesión")
                .foregroundColor(.blue)
                .font(.title)

            TextField("Usuario", text: $username)
            SecureField("Contraseña", text: $password)

            Button("Entrar") {
                print("Login tapped")
                viewModel.login(username: username, password: password)
            }
        }
        .padding()
    }
}

class LoginViewModel: ObservableObject {

    @Published var isLoading = false

    func login(username: String, password: String) {
        isLoading = true
        // Call API
        URLSession.shared.dataTask(with: URL(string: "https://api.example.com")!) { data, response, error in
            self.isLoading = false
        }.resume()
    }
}
// test trigger
// trigger v2
// trigger v3
// trigger v4
