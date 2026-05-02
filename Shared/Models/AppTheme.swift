import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:  (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:  (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:  (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 200, 200, 200)
        }
        self.init(.sRGB,
                  red: Double(r) / 255,
                  green: Double(g) / 255,
                  blue: Double(b) / 255,
                  opacity: Double(a) / 255)
    }
}

enum AppTheme: String, CaseIterable, Identifiable {
    case alpineLake  = "Alpine Lake"
    case forest      = "Forest"
    case rock        = "Rock"
    case meditation  = "Meditation"
    case mountain    = "Mountain"
    case nature      = "Nature"

    var id: String { rawValue }

    // Returns URL for the background image bundled with the app.
    //
    // Source files live in  Shared/Files/Background/  — add them to the Xcode target
    // (drag into the project navigator, tick "Copy items if needed" + your app target)
    // using the short bundle-resource names listed below.
    //
    // Source → bundle resource name
    //   scenic-austrian-almtal-valley-almsee-lake-*.jpeg                            → alpine-lake.jpeg
    //   mountain-lake-landscape-*/Forest.jpg                                         → forest.jpg
    //   tattooed-man-sitting-in-lotus-position-on-rock-*.jpg                        → man-rock.jpg
    //   businessman-practicing-meditation-peacefully-*/…Peacefully in Nature.jpg    → meditation-iso.jpg
    //   nature-mountain-landscape-cartoon-vector-*/131.jpg                          → mountain-cartoon.jpg
    //   attractive-young-woman-enjoying-nature-*.jpg                                → woman-nature.jpg
    var photoURL: URL? {
        switch self {
        case .alpineLake:
            return Bundle.main.url(forResource: "alpine-lake",       withExtension: "jpeg")
                ?? Bundle.main.url(forResource: "alpine-lake",       withExtension: "jpg")
        case .forest:
            return Bundle.main.url(forResource: "forest",            withExtension: "jpg")
        case .rock:
            return Bundle.main.url(forResource: "man-rock",          withExtension: "jpg")
        case .meditation:
            return Bundle.main.url(forResource: "meditation-iso",    withExtension: "jpg")
        case .mountain:
            return Bundle.main.url(forResource: "mountain-cartoon",  withExtension: "jpg")
        case .nature:
            return Bundle.main.url(forResource: "woman-nature",      withExtension: "jpg")
        }
    }

    var fallbackGradient: LinearGradient {
        switch self {
        case .alpineLake:
            return LinearGradient(colors: [Color(hex: "0D2B3E"), Color(hex: "1A4A5C"), Color(hex: "0A1E2B")],
                                  startPoint: .top, endPoint: .bottom)
        case .forest:
            return LinearGradient(colors: [Color(hex: "0D2B1A"), Color(hex: "1A4A2E"), Color(hex: "0A1E10")],
                                  startPoint: .top, endPoint: .bottom)
        case .rock:
            return LinearGradient(colors: [Color(hex: "2B1A0D"), Color(hex: "3D2B1A"), Color(hex: "1E0D0A")],
                                  startPoint: .top, endPoint: .bottom)
        case .meditation:
            return LinearGradient(colors: [Color(hex: "1A0D2B"), Color(hex: "2E1A4A"), Color(hex: "100A1E")],
                                  startPoint: .top, endPoint: .bottom)
        case .mountain:
            return LinearGradient(colors: [Color(hex: "0D1A0D"), Color(hex: "1A2E1A"), Color(hex: "0A100A")],
                                  startPoint: .top, endPoint: .bottom)
        case .nature:
            return LinearGradient(colors: [Color(hex: "2B0D1A"), Color(hex: "4A1A2E"), Color(hex: "1E0A10")],
                                  startPoint: .top, endPoint: .bottom)
        }
    }

    var accent: Color {
        switch self {
        case .alpineLake:  return Color(hex: "5BC8D0")
        case .forest:      return Color(hex: "5ECC85")
        case .rock:        return Color(hex: "E8924A")
        case .meditation:  return Color(hex: "A78BCA")
        case .mountain:    return Color(hex: "7DB87A")
        case .nature:      return Color(hex: "C97B8A")
        }
    }

    var symbol: String {
        switch self {
        case .alpineLake:  return "mountain.2.fill"
        case .forest:      return "tree.fill"
        case .rock:        return "figure.hiking"
        case .meditation:  return "figure.mind.and.body"
        case .mountain:    return "mountain.2"
        case .nature:      return "leaf.fill"
        }
    }

    var label: String { rawValue }
}
