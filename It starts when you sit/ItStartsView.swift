import Foundation
import SwiftUI

struct ItStartsEntryScreen: View {
    @StateObject private var loader: ItStartsWebLoader

    init(loader: ItStartsWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            ItStartsWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                ItStartsProgressIndicator(value: percent)
            case .failure(let err):
                ItStartsErrorIndicator(err: err)
            case .noConnection:
                ItStartsOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct ItStartsProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            ItStartsLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct ItStartsErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct ItStartsOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
