import SwiftUI

struct ContentView: View {
    @State private var userNote: String = ""
    @State private var isOnline: Bool = true

    var body: some View {
        // ZStack: фоновий градієнт + основний контент поверх нього
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.15), Color.indigo.opacity(0.25)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // VStack: головне вертикальне компонування екрана
            VStack(spacing: 20) {
                
                // Верхній блок профілю з накладанням статусу через ZStack
                ZStack(alignment: .bottomTrailing) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 110, height: 110)
                        .foregroundStyle(.indigo)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)

                    Circle()
                        .fill(isOnline ? Color.green : Color.gray)
                        .frame(width: 24, height: 24)
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 3)
                        )
                        .offset(x: -4, y: -4)
                }
                .padding(.top, 10)

                // Ім'я та спеціальність
                VStack(spacing: 6) {
                    Text("Ілля Кабан")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)

                    Text("Інженерія програмного забезпечення • НЛТУ України")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                // HStack: картки з короткою інформацією в ряд
                HStack(spacing: 12) {
                    InfoBadge(icon: "mappin.and.ellipse", title: "Місто", value: "Львів")
                    InfoBadge(icon: "laptopcomputer", title: "Стек", value: "Swift / C#")
                    InfoBadge(icon: "graduationcap.fill", title: "Статус", value: "Студент")
                }
                .padding(.horizontal)

                // Блок "Про себе"
                VStack(alignment: .leading, spacing: 8) {
                    Text("Про мене")
                        .font(.headline)
                        .foregroundColor(.indigo)

                    Text("Вивчаю розробку мобільних та десктопних застосунків, працюю з Git, Xcode та сучасними інтерфейсами на SwiftUI.")
                        .font(.body)
                        .foregroundColor(.primary.opacity(0.85))
                        .lineSpacing(4)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
                .padding(.horizontal)

                // Блок з TextField для інтерактивного статусу / нотатки
                VStack(alignment: .leading, spacing: 8) {
                    Text("Поточний статус або нотатка:")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)

                    HStack {
                        Image(systemName: "pencil.line")
                            .foregroundColor(.indigo)

                        TextField("Введіть ваш статус...", text: $userNote)
                            .font(.body)
                            .foregroundColor(.primary)
                            .autocorrectionDisabled()
                    }
                    .padding(12)
                    .background(Color.white)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.indigo.opacity(0.4), lineWidth: 1.5)
                    )

                    if !userNote.isEmpty {
                        Text("Ваш статус: \(userNote)")
                            .font(.footnote)
                            .italic()
                            .foregroundColor(.indigo)
                            .padding(.top, 2)
                    }
                }
                .padding(.horizontal)

                Spacer()
            }
        }
    }
}

// Допоміжний компонент для HStack-карток
struct InfoBadge: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.indigo)

            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)

            Text(value)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.9))
        .cornerRadius(14)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    ContentView()
}
