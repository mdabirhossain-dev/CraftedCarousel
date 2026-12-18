# CraftedCarousel

40 animated, interactive SwiftUI carousel styles, distributed as a binary XCFramework.
iOS / iPadOS 18.6+, macOS 15.6+, visionOS 26.5+.

## Install (Swift Package Manager)
Xcode → File → Add Package Dependencies → `https://github.com/mdabirhossain-dev/CraftedCarousel` (version `1.0.0`), or:

```swift
.package(url: "https://github.com/mdabirhossain-dev/CraftedCarousel", from: "1.0.0")
```

## Use
```swift
import CraftedCarousel

CraftedCarousel(items, style: .coverflow, selection: $index) { item in MyCard(item) }
    .frame(height: 380)
```
See [Docs/API.md](Docs/API.md) and [Examples](Examples). Try everything with `CraftedCarouselShowcase()`.

## Style gallery

<!-- gallery:start -->
Each preview is a recording of the native SwiftUI demo on an iPhone 16 Pro Max simulator: two cards forward, two back. Pick a style by watching it, then copy its one line.

**Classic rows** · [Cover Flow](#cover-flow) · [Focus](#focus) · [Spotlight](#spotlight) · [Peek](#peek) · [Overlap](#overlap) · [Dock](#dock) · [Polaroid](#polaroid) · [Billboard](#billboard)

**Stacks and piles** · [Stack](#stack) · [Cascade](#cascade) · [Deck](#deck) · [Shuffle](#shuffle) · [Slide Over](#slide-over) · [Drop](#drop) · [Scatter](#scatter) · [Depth Fade](#depth-fade) · [Tunnel](#tunnel) · [Elastic](#elastic)

**3D and rotating** · [Cylinder](#cylinder) · [Cube](#cube) · [Flip](#flip) · [Flip Down](#flip-down) · [Page Turn](#page-turn) · [Fold](#fold) · [Rolodex](#rolodex) · [Isometric](#isometric)

**Circles and curves** · [Ring](#ring) · [Ferris](#ferris) · [Wheel](#wheel) · [Orbit](#orbit) · [Spiral](#spiral) · [Arch](#arch) · [Wave](#wave) · [Fan](#fan) · [Pinwheel](#pinwheel) · [Pendulum](#pendulum)

**Steps and lists** · [Vertical](#vertical) · [Stairs](#stairs) · [Zigzag](#zigzag) · [Lift](#lift)

### Overview

<table>
<tr>
<td align="center"><a href="#cover-flow"><img src="Documentation/Images/Styles/coverflow.gif" width="180" alt="Cover Flow"></a><br><sub><code>.coverflow</code></sub></td>
<td align="center"><a href="#focus"><img src="Documentation/Images/Styles/focus.gif" width="180" alt="Focus"></a><br><sub><code>.focus</code></sub></td>
<td align="center"><a href="#spotlight"><img src="Documentation/Images/Styles/spotlight.gif" width="180" alt="Spotlight"></a><br><sub><code>.spotlight</code></sub></td>
<td align="center"><a href="#peek"><img src="Documentation/Images/Styles/peek.gif" width="180" alt="Peek"></a><br><sub><code>.peek</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#overlap"><img src="Documentation/Images/Styles/overlap.gif" width="180" alt="Overlap"></a><br><sub><code>.overlap</code></sub></td>
<td align="center"><a href="#dock"><img src="Documentation/Images/Styles/dock.gif" width="180" alt="Dock"></a><br><sub><code>.dock</code></sub></td>
<td align="center"><a href="#polaroid"><img src="Documentation/Images/Styles/polaroid.gif" width="180" alt="Polaroid"></a><br><sub><code>.polaroid</code></sub></td>
<td align="center"><a href="#billboard"><img src="Documentation/Images/Styles/billboard.gif" width="180" alt="Billboard"></a><br><sub><code>.billboard</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#stack"><img src="Documentation/Images/Styles/stack.gif" width="180" alt="Stack"></a><br><sub><code>.stack</code></sub></td>
<td align="center"><a href="#cascade"><img src="Documentation/Images/Styles/cascade.gif" width="180" alt="Cascade"></a><br><sub><code>.cascade</code></sub></td>
<td align="center"><a href="#deck"><img src="Documentation/Images/Styles/deck.gif" width="180" alt="Deck"></a><br><sub><code>.deck</code></sub></td>
<td align="center"><a href="#shuffle"><img src="Documentation/Images/Styles/shuffle.gif" width="180" alt="Shuffle"></a><br><sub><code>.shuffle</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#slide-over"><img src="Documentation/Images/Styles/slideOver.gif" width="180" alt="Slide Over"></a><br><sub><code>.slideOver</code></sub></td>
<td align="center"><a href="#drop"><img src="Documentation/Images/Styles/drop.gif" width="180" alt="Drop"></a><br><sub><code>.drop</code></sub></td>
<td align="center"><a href="#scatter"><img src="Documentation/Images/Styles/scatter.gif" width="180" alt="Scatter"></a><br><sub><code>.scatter</code></sub></td>
<td align="center"><a href="#depth-fade"><img src="Documentation/Images/Styles/depthFade.gif" width="180" alt="Depth Fade"></a><br><sub><code>.depthFade</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#tunnel"><img src="Documentation/Images/Styles/tunnel.gif" width="180" alt="Tunnel"></a><br><sub><code>.tunnel</code></sub></td>
<td align="center"><a href="#elastic"><img src="Documentation/Images/Styles/elastic.gif" width="180" alt="Elastic"></a><br><sub><code>.elastic</code></sub></td>
<td align="center"><a href="#cylinder"><img src="Documentation/Images/Styles/cylinder.gif" width="180" alt="Cylinder"></a><br><sub><code>.cylinder</code></sub></td>
<td align="center"><a href="#cube"><img src="Documentation/Images/Styles/cube.gif" width="180" alt="Cube"></a><br><sub><code>.cube</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#flip"><img src="Documentation/Images/Styles/flip.gif" width="180" alt="Flip"></a><br><sub><code>.flip</code></sub></td>
<td align="center"><a href="#flip-down"><img src="Documentation/Images/Styles/flipDown.gif" width="180" alt="Flip Down"></a><br><sub><code>.flipDown</code></sub></td>
<td align="center"><a href="#page-turn"><img src="Documentation/Images/Styles/pageTurn.gif" width="180" alt="Page Turn"></a><br><sub><code>.pageTurn</code></sub></td>
<td align="center"><a href="#fold"><img src="Documentation/Images/Styles/fold.gif" width="180" alt="Fold"></a><br><sub><code>.fold</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#rolodex"><img src="Documentation/Images/Styles/rolodex.gif" width="180" alt="Rolodex"></a><br><sub><code>.rolodex</code></sub></td>
<td align="center"><a href="#isometric"><img src="Documentation/Images/Styles/isometric.gif" width="180" alt="Isometric"></a><br><sub><code>.isometric</code></sub></td>
<td align="center"><a href="#ring"><img src="Documentation/Images/Styles/ring.gif" width="180" alt="Ring"></a><br><sub><code>.ring</code></sub></td>
<td align="center"><a href="#ferris"><img src="Documentation/Images/Styles/ferris.gif" width="180" alt="Ferris"></a><br><sub><code>.ferris</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#wheel"><img src="Documentation/Images/Styles/wheel.gif" width="180" alt="Wheel"></a><br><sub><code>.wheel</code></sub></td>
<td align="center"><a href="#orbit"><img src="Documentation/Images/Styles/orbit.gif" width="180" alt="Orbit"></a><br><sub><code>.orbit</code></sub></td>
<td align="center"><a href="#spiral"><img src="Documentation/Images/Styles/spiral.gif" width="180" alt="Spiral"></a><br><sub><code>.spiral</code></sub></td>
<td align="center"><a href="#arch"><img src="Documentation/Images/Styles/arch.gif" width="180" alt="Arch"></a><br><sub><code>.arch</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#wave"><img src="Documentation/Images/Styles/wave.gif" width="180" alt="Wave"></a><br><sub><code>.wave</code></sub></td>
<td align="center"><a href="#fan"><img src="Documentation/Images/Styles/fan.gif" width="180" alt="Fan"></a><br><sub><code>.fan</code></sub></td>
<td align="center"><a href="#pinwheel"><img src="Documentation/Images/Styles/pinwheel.gif" width="180" alt="Pinwheel"></a><br><sub><code>.pinwheel</code></sub></td>
<td align="center"><a href="#pendulum"><img src="Documentation/Images/Styles/pendulum.gif" width="180" alt="Pendulum"></a><br><sub><code>.pendulum</code></sub></td>
</tr>
<tr>
<td align="center"><a href="#vertical"><img src="Documentation/Images/Styles/vertical.gif" width="180" alt="Vertical"></a><br><sub><code>.vertical</code></sub></td>
<td align="center"><a href="#stairs"><img src="Documentation/Images/Styles/stairs.gif" width="180" alt="Stairs"></a><br><sub><code>.stairs</code></sub></td>
<td align="center"><a href="#zigzag"><img src="Documentation/Images/Styles/zigzag.gif" width="180" alt="Zigzag"></a><br><sub><code>.zigzag</code></sub></td>
<td align="center"><a href="#lift"><img src="Documentation/Images/Styles/lift.gif" width="180" alt="Lift"></a><br><sub><code>.lift</code></sub></td>
</tr>
</table>

## Classic rows

### Cover Flow

![Cover Flow carousel](Documentation/Images/Styles/coverflow.gif)

**`.coverflow`**

Classic cover flow: side cards are tilted, the centre card is enlarged.

```swift
CraftedCarousel(items, style: .coverflow) { item in
    CardView(item)
}
```

### Focus

![Focus carousel](Documentation/Images/Styles/focus.gif)

**`.focus`**

Flat row: side cards are small, the centred card enlarges, the leaving card shrinks.

```swift
CraftedCarousel(items, style: .focus) { item in
    CardView(item)
}
```

### Spotlight

![Spotlight carousel](Documentation/Images/Styles/spotlight.gif)

**`.spotlight`**

Like focus, but the side cards are blurred and dimmed.

```swift
CraftedCarousel(items, style: .spotlight) { item in
    CardView(item)
}
```

### Peek

![Peek carousel](Documentation/Images/Styles/peek.gif)

**`.peek`**

Pager with neighbouring cards peeking in from both sides.

```swift
CraftedCarousel(items, style: .peek) { item in
    CardView(item)
}
```

### Overlap

![Overlap carousel](Documentation/Images/Styles/overlap.gif)

**`.overlap`**

Side cards overlap tightly behind a large centre card.

```swift
CraftedCarousel(items, style: .overlap) { item in
    CardView(item)
}
```

### Dock

![Dock carousel](Documentation/Images/Styles/dock.gif)

**`.dock`**

macOS-dock style magnification around the focused card.

```swift
CraftedCarousel(items, style: .dock) { item in
    CardView(item)
}
```

### Polaroid

![Polaroid carousel](Documentation/Images/Styles/polaroid.gif)

**`.polaroid`**

Cards alternate a gentle tilt like snapshots.

```swift
CraftedCarousel(items, style: .polaroid) { item in
    CardView(item)
}
```

### Billboard

![Billboard carousel](Documentation/Images/Styles/billboard.gif)

**`.billboard`**

Cards lean back like a billboard wall.

```swift
CraftedCarousel(items, style: .billboard) { item in
    CardView(item)
}
```

## Stacks and piles

### Stack

![Stack carousel](Documentation/Images/Styles/stack.gif)

**`.stack`**

Swipe sends the front card to the back and the next one comes forward.

```swift
CraftedCarousel(items, style: .stack) { item in
    CardView(item)
}
```

### Cascade

![Cascade carousel](Documentation/Images/Styles/cascade.gif)

**`.cascade`**

A diagonal pile; swipe flicks the top card up and away.

```swift
CraftedCarousel(items, style: .cascade) { item in
    CardView(item)
}
```

### Deck

![Deck carousel](Documentation/Images/Styles/deck.gif)

**`.deck`**

A messy pile of cards; swipe tosses the top one away.

```swift
CraftedCarousel(items, style: .deck) { item in
    CardView(item)
}
```

### Shuffle

![Shuffle carousel](Documentation/Images/Styles/shuffle.gif)

**`.shuffle`**

The top card slides out to the side and tucks under the pile.

```swift
CraftedCarousel(items, style: .shuffle) { item in
    CardView(item)
}
```

### Slide Over

![Slide Over carousel](Documentation/Images/Styles/slideOver.gif)

**`.slideOver`**

The next card slides over the current one, which recedes underneath.

```swift
CraftedCarousel(items, style: .slideOver) { item in
    CardView(item)
}
```

### Drop

![Drop carousel](Documentation/Images/Styles/drop.gif)

**`.drop`**

The front card falls away under gravity.

```swift
CraftedCarousel(items, style: .drop) { item in
    CardView(item)
}
```

### Scatter

![Scatter carousel](Documentation/Images/Styles/scatter.gif)

**`.scatter`**

Cards lie scattered like photos on a table.

```swift
CraftedCarousel(items, style: .scatter) { item in
    CardView(item)
}
```

### Depth Fade

![Depth Fade carousel](Documentation/Images/Styles/depthFade.gif)

**`.depthFade`**

Cards zoom through the screen while the next one fades in from depth.

```swift
CraftedCarousel(items, style: .depthFade) { item in
    CardView(item)
}
```

### Tunnel

![Tunnel carousel](Documentation/Images/Styles/tunnel.gif)

**`.tunnel`**

Cards recede into a tunnel; the front card zooms past the camera.

```swift
CraftedCarousel(items, style: .tunnel) { item in
    CardView(item)
}
```

### Elastic

![Elastic carousel](Documentation/Images/Styles/elastic.gif)

**`.elastic`**

Drag a card and the ones behind it stretch like rubber to follow.

```swift
CraftedCarousel(items, style: .elastic) { item in
    CardView(item)
}
```

## 3D and rotating

### Cylinder

![Cylinder carousel](Documentation/Images/Styles/cylinder.gif)

**`.cylinder`**

Cards sit on a 3D ring and rotate around it.

```swift
CraftedCarousel(items, style: .cylinder) { item in
    CardView(item)
}
```

### Cube

![Cube carousel](Documentation/Images/Styles/cube.gif)

**`.cube`**

Cards are the faces of a rotating cube.

```swift
CraftedCarousel(items, style: .cube) { item in
    CardView(item)
}
```

### Flip

![Flip carousel](Documentation/Images/Styles/flip.gif)

**`.flip`**

Each card flips over to reveal the next.

```swift
CraftedCarousel(items, style: .flip) { item in
    CardView(item)
}
```

### Flip Down

![Flip Down carousel](Documentation/Images/Styles/flipDown.gif)

**`.flipDown`**

The front card flips down around its bottom edge.

```swift
CraftedCarousel(items, style: .flipDown) { item in
    CardView(item)
}
```

### Page Turn

![Page Turn carousel](Documentation/Images/Styles/pageTurn.gif)

**`.pageTurn`**

The front card lifts and flips over its left edge like a page.

```swift
CraftedCarousel(items, style: .pageTurn) { item in
    CardView(item)
}
```

### Fold

![Fold carousel](Documentation/Images/Styles/fold.gif)

**`.fold`**

Side cards are folded like hinged panels.

```swift
CraftedCarousel(items, style: .fold) { item in
    CardView(item)
}
```

### Rolodex

![Rolodex carousel](Documentation/Images/Styles/rolodex.gif)

**`.rolodex`**

A vertical drum, like a Rolodex.

```swift
CraftedCarousel(items, style: .rolodex) { item in
    CardView(item)
}
```

### Isometric

![Isometric carousel](Documentation/Images/Styles/isometric.gif)

**`.isometric`**

Every card shares one isometric tilt.

```swift
CraftedCarousel(items, style: .isometric) { item in
    CardView(item)
}
```

## Circles and curves

### Ring

![Ring carousel](Documentation/Images/Styles/ring.gif)

**`.ring`**

Cards sit on an upright ring, tilted toward its centre. The ring is sized to fit the frame.

```swift
CraftedCarousel(items, style: .ring) { item in
    CardView(item)
}
```

### Ferris

![Ferris carousel](Documentation/Images/Styles/ferris.gif)

**`.ferris`**

Cards ride a vertical ferris wheel with the focused card at the bottom. The wheel is sized to fit the frame.

```swift
CraftedCarousel(items, style: .ferris) { item in
    CardView(item)
}
```

### Wheel

![Wheel carousel](Documentation/Images/Styles/wheel.gif)

**`.wheel`**

Cards hang along a wheel arc.

```swift
CraftedCarousel(items, style: .wheel) { item in
    CardView(item)
}
```

### Orbit

![Orbit carousel](Documentation/Images/Styles/orbit.gif)

**`.orbit`**

Cards circle on a flat ellipse, the front one lower and larger.

```swift
CraftedCarousel(items, style: .orbit) { item in
    CardView(item)
}
```

### Spiral

![Spiral carousel](Documentation/Images/Styles/spiral.gif)

**`.spiral`**

Cards spiral around a helix.

```swift
CraftedCarousel(items, style: .spiral) { item in
    CardView(item)
}
```

### Arch

![Arch carousel](Documentation/Images/Styles/arch.gif)

**`.arch`**

Cards follow a bowl-shaped arch that rises at the sides.

```swift
CraftedCarousel(items, style: .arch) { item in
    CardView(item)
}
```

### Wave

![Wave carousel](Documentation/Images/Styles/wave.gif)

**`.wave`**

Cards ride a sine ribbon and tilt along its slope.

```swift
CraftedCarousel(items, style: .wave) { item in
    CardView(item)
}
```

### Fan

![Fan carousel](Documentation/Images/Styles/fan.gif)

**`.fan`**

A hand of cards fanned out from the bottom. The fan narrows to stay inside the frame.

```swift
CraftedCarousel(items, style: .fan) { item in
    CardView(item)
}
```

### Pinwheel

![Pinwheel carousel](Documentation/Images/Styles/pinwheel.gif)

**`.pinwheel`**

Cards fan out from a pivot at the bottom-left corner.

```swift
CraftedCarousel(items, style: .pinwheel) { item in
    CardView(item)
}
```

### Pendulum

![Pendulum carousel](Documentation/Images/Styles/pendulum.gif)

**`.pendulum`**

Cards hang from the top and swing like pendulums.

```swift
CraftedCarousel(items, style: .pendulum) { item in
    CardView(item)
}
```

## Steps and lists

### Vertical

![Vertical carousel](Documentation/Images/Styles/vertical.gif)

**`.vertical`**

Vertical focus list: the centred row enlarges. Rows are spaced so three fit inside the frame.

```swift
CraftedCarousel(items, style: .vertical) { item in
    CardView(item)
}
```

### Stairs

![Stairs carousel](Documentation/Images/Styles/stairs.gif)

**`.stairs`**

Cards climb a staircase.

```swift
CraftedCarousel(items, style: .stairs) { item in
    CardView(item)
}
```

### Zigzag

![Zigzag carousel](Documentation/Images/Styles/zigzag.gif)

**`.zigzag`**

Cards alternate up and down.

```swift
CraftedCarousel(items, style: .zigzag) { item in
    CardView(item)
}
```

### Lift

![Lift carousel](Documentation/Images/Styles/lift.gif)

**`.lift`**

The focused card hops up and grows above its neighbours.

```swift
CraftedCarousel(items, style: .lift) { item in
    CardView(item)
}
```

<!-- gallery:end -->

## License
Free for personal and commercial apps; source stays proprietary. See [LICENSE](LICENSE).

## Troubleshooting
- *Checksum mismatch*: clear SwiftPM caches (`File → Packages → Reset Package Caches`).
- *Module compiled with a different Swift version*: the framework ships `.swiftinterface` with library evolution, so newer compilers work; update Xcode if you use an older one than 6.4.
- Crash reports are symbolicated by the owner from privately kept dSYMs.
