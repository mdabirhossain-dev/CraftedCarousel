# Public API

- `CraftedCarousel(_ data:, style:, selection:, configuration:, content:)` — generic over any `RandomAccessCollection` of `Identifiable` and any SwiftUI content.
- `CraftedCarouselStyle` — 40 built-ins (`.stack`, `.coverflow`, `.focus`, … ; `CraftedCarouselStyle.allCases`), or build one with `init(id:title:axis:itemFraction:dragFactor:usesPull:isStackLike:layout:)`.
- `CraftedCarouselConfiguration` — aspectRatio, itemFraction, itemSize, cornerRadius, clipsContent, shadow*, spacing, scale/tilt/fade intensity, perspective, springResponse/springDamping/customAnimation, dragSensitivity, maxStepsPerSwipe, swipeThreshold, loops, autoplayInterval, tapToSelect, haptics, showsPageIndicator, visibleRange.
- `CraftedCardTransform`, `CraftedLayoutContext`, `CraftedMetrics` — for custom styles.
- `CraftedPageIndicator`, `CraftedCarouselShowcase`, `CraftedSampleItem` — helpers.
