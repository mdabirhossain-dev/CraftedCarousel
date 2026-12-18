import SwiftUI
import CraftedCarousel

struct Demo: View {
    @State private var index = 0
    var body: some View {
        var config = CraftedCarouselConfiguration()
        config.showsPageIndicator = true
        config.loops = true
        return CraftedCarousel(CraftedSampleItem.all, style: .ring, selection: $index, configuration: config) { item in
            Text(item.title)
        }
    }
}
