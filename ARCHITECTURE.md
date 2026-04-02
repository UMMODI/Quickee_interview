# Luxury Flash Drop - Architecture Notes

## Overview

This project is a single Product Detail Page built for a flash sale scenario where price and inventory change in real-time. 
The main goal was to keep everything smooth (no frame drops) while handling continuous updates and heavy data parsing.

---

## State Management

I used BLoC for state management since it's something I’ve worked with before and it gives good 
control over streams and UI updates.

- Real-time updates are handled using `emit.forEach`
- UI rebuilds are controlled using `buildWhen` to avoid unnecessary work
- State is immutable using Equatable

---

## Data Flow

- A mock repository simulates a WebSocket using `Stream.periodic`
- It emits updated price and inventory every 800ms
- The BLoC listens to this stream and updates UI accordingly

---

## Heavy Data Handling

To simulate real-world load, I generated around 50,000 records of historical price data.

Initially, parsing this on the main thread caused UI lag, so I moved it to a background isolate using `Isolate.run`.

After parsing:
- I don’t render the full dataset
- Only a smaller subset (~100 points) is used for the chart

This keeps the UI smooth while still processing large data in the background.

---

## Chart Implementation

The chart is built using CustomPainter.

Some decisions I made here:
- Used a single Path instead of multiple draw calls for better performance
- Added gradient stroke and fill for a cleaner look
- Wrapped it inside RepaintBoundary to avoid unnecessary repaints

Also, the chart only rebuilds when its data changes (not on every price update).

---

## Animations

### Price Updates
Price changes are animated using AnimatedSwitcher so they don’t jump abruptly.

### Hold to Secure Button
This is handled using an AnimationController.

Flow:
- Idle → Holding → Loading → Success

- Holding fills a circular progress over 2 seconds
- If released early, it resets
- If completed, it shows loading and then success

---

## Performance Considerations

A few things I paid attention to:

- Avoided rebuilding the whole screen on every stream update
- Limited chart data points to reduce GPU load
- Used RepaintBoundary for chart and button
- Moved heavy work to isolate
- Used const widgets wherever possible

I tested using Flutter performance overlay to ensure there are no continuous frame drops.

---

## Folder Structure

I followed a simple clean structure:

- data → models and repository
- presentation → bloc, UI, widgets
- core → isolate logic and utilities

---

## Final Thoughts

The main challenge was balancing real-time updates with performance.

Especially:
- Handling isolate without blocking UI
- Preventing unnecessary rebuilds
- Keeping animations smooth while data updates frequently

Overall, the focus was on keeping everything responsive and clean rather than over-engineering.