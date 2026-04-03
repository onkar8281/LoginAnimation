import SwiftUI

// MARK: - Main Entry

struct ContentView: View {
    var body: some View {
        LoginView()
    }
}

#Preview {
    ContentView()
}

// MARK: - Login View

struct LoginView: View {
    
    @State private var animateBG = false
    @State private var email = ""
    @State private var password = ""
    
    @FocusState private var focusedField: Field?
    
    enum Field {
        case email, password
    }
    
    var body: some View {
        ZStack {
            
            // Animated Gradient Background
            LinearGradient(
                colors: [.black, .blue.opacity(0.6), .purple],
                startPoint: animateBG ? .topLeading : .bottomTrailing,
                endPoint: animateBG ? .bottomTrailing : .topLeading
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 6).repeatForever(), value: animateBG)
            
            // ✨ Dark + White Spark Layer
            SparkView()
            
            VStack(spacing: 20) {
                
                Text("Welcome Back")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                
                // Email Field
                TextField("Email", text: $email)
                    .padding()
                    .background(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                focusedField == .email ? Color.blue : Color.white.opacity(0.2),
                                lineWidth: 2
                            )
                            .shadow(color: focusedField == .email ? .blue : .clear, radius: 8)
                    )
                    .cornerRadius(12)
                    .focused($focusedField, equals: .email)
                
                // Password Field
                SecureField("Password", text: $password)
                    .padding()
                    .background(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                focusedField == .password ? Color.purple : Color.white.opacity(0.2),
                                lineWidth: 2
                            )
                            .shadow(color: focusedField == .password ? .purple : .clear, radius: 8)
                    )
                    .cornerRadius(12)
                    .focused($focusedField, equals: .password)
                
                // Login Button
                Button(action: {}) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.top)
            }
            .padding()
        }
        .onAppear {
            animateBG = true
        }
    }
}

// MARK: - Spark Model

struct Spark: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var opacity: Double
    var color: Color
}

// MARK: - Spark View

struct SparkView: View {
    
    @State private var sparks: [Spark] = []
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(sparks) { spark in
                    Circle()
                        .fill(spark.color)
                        .frame(width: spark.size, height: spark.size)
                        .position(x: spark.x, y: spark.y)
                        .opacity(spark.opacity)
                        .blur(radius: spark.color == .white ? 2 : 1)
                }
            }
            .onAppear {
                createSparks(size: geo.size)
                animateSparks(size: geo.size)
            }
        }
        .ignoresSafeArea()
    }
    
    func createSparks(size: CGSize) {
        sparks = (0..<50).map { _ in
            
            let isWhite = Bool.random()
            
            return Spark(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height),
                size: CGFloat.random(in: isWhite ? 2...4 : 1...3),
                opacity: Double.random(in: isWhite ? 0.5...1 : 0.2...0.5),
                color: isWhite ? .white : Color.white.opacity(0.3)
            )
        }
    }
    
    func animateSparks(size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 2, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 3)) {
                for i in sparks.indices {
                    
                    let isWhite = sparks[i].color == .white
                    
                    sparks[i].x = CGFloat.random(in: 0...size.width)
                    sparks[i].y = CGFloat.random(in: 0...size.height)
                    
                    // Twinkle effect
                    sparks[i].opacity = Double.random(in: isWhite ? 0.5...1 : 0.2...0.5)
                }
            }
        }
    }
}
