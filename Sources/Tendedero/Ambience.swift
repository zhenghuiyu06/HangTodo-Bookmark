import SwiftUI

enum AmbienceMode: String, CaseIterable, Identifiable {
    case auto
    case christmas
    case sakura
    case fireflies
    case autumn
    case newYear
    case aurora
    case none

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .auto: return "sparkles"
        case .christmas: return "snowflake"
        case .sakura: return "camera.macro"
        case .fireflies: return "sparkle"
        case .autumn: return "leaf.fill"
        case .newYear: return "flame.fill"
        case .aurora: return "moon.stars.fill"
        case .none: return "slash.circle"
        }
    }

    var badgeEmoji: String {
        switch resolved() {
        case .christmas: return "❄️"
        case .sakura: return "🌸"
        case .fireflies: return "✨"
        case .autumn: return "🍁"
        case .newYear: return "🏮"
        case .aurora: return "🌌"
        case .none, .auto: return "○"
        }
    }

    var title: String {
        switch self {
        case .auto: return L("自动应季 / 节日")
        case .christmas: return L("圣诞初雪")
        case .sakura: return L("春风落樱")
        case .fireflies: return L("夏夜萤火")
        case .autumn: return L("秋日落叶")
        case .newYear: return L("新春星火")
        case .aurora: return L("极光星尘")
        case .none: return L("纯净无特效")
        }
    }

    func resolved(date: Date = Date()) -> AmbienceMode {
        guard self == .auto else { return self }
        let cal = Calendar.current
        let month = cal.component(.month, from: date)
        let day = cal.component(.day, from: date)
        switch month {
        case 12:
            return .christmas
        case 1:
            return .newYear
        case 2:
            return day <= 20 ? .newYear : .sakura
        case 3, 4, 5:
            return .sakura
        case 6, 7, 8:
            return .fireflies
        case 9, 10, 11:
            return .autumn
        default:
            return .christmas
        }
    }
}

struct CelebrationEvent: Identifiable, Equatable {
    let id = UUID()
    let origin: CGPoint
    let color: Color
    let createdAt: Date = Date()
}

/// Decorative glowing lights / lanterns / buds draped along the parabolic rope.
struct RopeDecorView: View {
    let width: CGFloat
    let mode: AmbienceMode
    let active: Bool

    var body: some View {
        let resolved = mode.resolved()
        if resolved == .christmas || resolved == .newYear || resolved == .sakura || resolved == .fireflies || resolved == .aurora {
            TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: !active)) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                Canvas { context, size in
                    switch resolved {
                    case .christmas:
                        drawChristmasLights(context: &context, width: size.width, t: t)
                    case .newYear:
                        drawNewYearLanterns(context: &context, width: size.width, t: t)
                    case .sakura:
                        drawSakuraBuds(context: &context, width: size.width, t: t)
                    case .fireflies:
                        drawDewSparkles(context: &context, width: size.width, t: t)
                    case .aurora:
                        drawAuroraCurtain(context: &context, size: size, t: t)
                    default:
                        break
                    }
                }
            }
            .allowsHitTesting(false)
        }
    }

    private func drawChristmasLights(context: inout GraphicsContext, width: CGFloat, t: Double) {
        let colors: [Color] = [
            Color(red: 1.0, green: 0.84, blue: 0.35), // warm gold
            Color(red: 0.96, green: 0.28, blue: 0.28), // festive red
            Color(red: 0.26, green: 0.84, blue: 0.48), // pine green
            Color(red: 0.48, green: 0.82, blue: 1.00), // ice blue
        ]
        let step: CGFloat = 58
        let count = max(6, Int((width - 80) / step))
        let startX = (width - CGFloat(count - 1) * step) / 2
        for i in 0..<count {
            let x = startX + CGFloat(i) * step
            let y = Layout.ropeY(x: x, width: width) + 3.5
            let pulse = 0.62 + 0.38 * sin(t * 2.4 + Double(i) * 1.15)
            let c = colors[i % colors.count]

            // Tiny wire socket
            var stem = Path()
            stem.move(to: CGPoint(x: x, y: y - 3.5))
            stem.addLine(to: CGPoint(x: x, y: y))
            context.stroke(stem, with: .color(Color(white: 0.28).opacity(0.7)), lineWidth: 1.1)

            // Soft outer halo
            let haloRadius: CGFloat = 11 + CGFloat(pulse) * 5
            let haloRect = CGRect(x: x - haloRadius, y: y + 3 - haloRadius, width: haloRadius * 2, height: haloRadius * 2)
            context.fill(
                Path(ellipseIn: haloRect),
                with: .radialGradient(
                    Gradient(colors: [c.opacity(0.42 * pulse), c.opacity(0.0)]),
                    center: CGPoint(x: x, y: y + 3),
                    startRadius: 1,
                    endRadius: haloRadius
                )
            )

            // Bulb body
            let bulbRect = CGRect(x: x - 2.8, y: y, width: 5.6, height: 7.2)
            context.fill(Path(ellipseIn: bulbRect), with: .color(c.opacity(0.75 + 0.25 * pulse)))
            context.fill(Path(ellipseIn: CGRect(x: x - 1.1, y: y + 1.2, width: 2.2, height: 2.6)),
                         with: .color(.white.opacity(0.85 * pulse)))
        }
    }

    private func drawNewYearLanterns(context: inout GraphicsContext, width: CGFloat, t: Double) {
        let step: CGFloat = 120
        let count = max(4, Int((width - 140) / step))
        let startX = (width - CGFloat(count - 1) * step) / 2
        for i in 0..<count {
            let x = startX + CGFloat(i) * step
            let sway = CGFloat(sin(t * 1.6 + Double(i) * 1.3) * 2.2)
            let baseY = Layout.ropeY(x: x, width: width)
            let cx = x + sway
            let cy = baseY + 12

            var cord = Path()
            cord.move(to: CGPoint(x: x, y: baseY))
            cord.addLine(to: CGPoint(x: cx, y: cy - 6))
            context.stroke(cord, with: .color(Color(red: 0.92, green: 0.72, blue: 0.25)), lineWidth: 1)

            let glow = 0.7 + 0.3 * sin(t * 2.1 + Double(i))
            let haloRect = CGRect(x: cx - 16, y: cy - 16, width: 32, height: 32)
            context.fill(Path(ellipseIn: haloRect),
                         with: .radialGradient(
                            Gradient(colors: [Color(red: 1.0, green: 0.35, blue: 0.15).opacity(0.32 * glow), .clear]),
                            center: CGPoint(x: cx, y: cy), startRadius: 2, endRadius: 16))

            let body = CGRect(x: cx - 6.5, y: cy - 5.5, width: 13, height: 11)
            context.fill(Path(roundedRect: body, cornerRadius: 5),
                         with: .color(Color(red: 0.88, green: 0.16, blue: 0.14)))
            context.stroke(Path(roundedRect: body, cornerRadius: 5),
                           with: .color(Color(red: 0.98, green: 0.80, blue: 0.32).opacity(0.75)), lineWidth: 0.8)

            // Gold caps & tassel
            context.fill(Path(CGRect(x: cx - 3.2, y: cy - 6.5, width: 6.4, height: 1.8)),
                         with: .color(Color(red: 0.96, green: 0.78, blue: 0.28)))
            context.fill(Path(CGRect(x: cx - 3.2, y: cy + 5.2, width: 6.4, height: 1.8)),
                         with: .color(Color(red: 0.96, green: 0.78, blue: 0.28)))
            var tassel = Path()
            tassel.move(to: CGPoint(x: cx, y: cy + 7))
            tassel.addLine(to: CGPoint(x: cx + sway * 0.4, y: cy + 13))
            context.stroke(tassel, with: .color(Color(red: 0.96, green: 0.76, blue: 0.25)), lineWidth: 1.2)
        }
    }

    private func drawSakuraBuds(context: inout GraphicsContext, width: CGFloat, t: Double) {
        let step: CGFloat = 95
        let count = max(5, Int((width - 100) / step))
        let startX = (width - CGFloat(count - 1) * step) / 2
        for i in 0..<count {
            let x = startX + CGFloat(i) * step
            let y = Layout.ropeY(x: x, width: width)
            let pulse = 0.75 + 0.25 * sin(t * 1.5 + Double(i))
            let r: CGFloat = 3.2
            context.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2)),
                         with: .color(Color(red: 1.0, green: 0.76, blue: 0.84).opacity(0.85 * pulse)))
            context.fill(Path(ellipseIn: CGRect(x: x - 1.2, y: y - 1.2, width: 2.4, height: 2.4)),
                         with: .color(.white.opacity(0.9)))
        }
    }

    private func drawDewSparkles(context: inout GraphicsContext, width: CGFloat, t: Double) {
        let step: CGFloat = 110
        let count = max(5, Int((width - 120) / step))
        let startX = (width - CGFloat(count - 1) * step) / 2
        for i in 0..<count {
            let x = startX + CGFloat(i) * step
            let y = Layout.ropeY(x: x, width: width)
            let glow = max(0, sin(t * 1.9 + Double(i) * 1.7))
            let halo = CGRect(x: x - 9, y: y - 9, width: 18, height: 18)
            context.fill(Path(ellipseIn: halo),
                         with: .radialGradient(
                            Gradient(colors: [Color(red: 0.85, green: 1.0, blue: 0.55).opacity(0.45 * glow), .clear]),
                            center: CGPoint(x: x, y: y), startRadius: 0.5, endRadius: 9))
        }
    }

    private func drawAuroraCurtain(context: inout GraphicsContext, size: CGSize, t: Double) {
        let bands: [(Color, Double, CGFloat)] = [
            (Color(red: 0.16, green: 0.90, blue: 0.68), 0.7, 0.22),
            (Color(red: 0.28, green: 0.62, blue: 0.98), 1.1, 0.18),
            (Color(red: 0.68, green: 0.38, blue: 0.96), 0.5, 0.14),
        ]
        for (idx, band) in bands.enumerated() {
            var p = Path()
            let baseY: CGFloat = 34 + CGFloat(idx) * 16
            p.move(to: CGPoint(x: 0, y: baseY))
            let steps = 28
            for s in 0...steps {
                let frac = CGFloat(s) / CGFloat(steps)
                let x = frac * size.width
                let wave = sin(Double(frac) * 5.2 + t * band.1 + Double(idx) * 1.4) * 18
                p.addLine(to: CGPoint(x: x, y: baseY + CGFloat(wave)))
            }
            p.addLine(to: CGPoint(x: size.width, y: 0))
            p.addLine(to: CGPoint(x: 0, y: 0))
            p.closeSubpath()
            context.fill(
                p,
                with: .linearGradient(
                    Gradient(colors: [band.0.opacity(band.2), band.0.opacity(0.0)]),
                    startPoint: CGPoint(x: size.width * 0.5, y: 0),
                    endPoint: CGPoint(x: size.width * 0.5, y: baseY + 40)
                )
            )
        }
    }
}

/// Full-panel lightweight GPU particle overlay (pauses automatically when rope hides).
struct AmbienceParticleOverlay: View {
    let mode: AmbienceMode
    let active: Bool
    let windBias: CGFloat

    private struct Seed {
        let xFrac: Double
        let yPhase: Double
        let speed: Double
        let size: Double
        let swayAmp: Double
        let swayFreq: Double
        let phase: Double
        let rotSpeed: Double
        let variant: Int
    }

    private static let seeds: [Seed] = (0..<56).map { i in
        var h = UInt64(i &* 2654435761) ^ 0x9E3779B97F4A7C15
        func next() -> Double {
            h = (h ^ (h >> 30)) &* 0xBF58476D1CE4E5B9
            h = (h ^ (h >> 27)) &* 0x94D049BB133111EB
            h ^= h >> 31
            return Double(h % 10_000) / 10_000.0
        }
        return Seed(
            xFrac: next(),
            yPhase: next(),
            speed: 0.45 + next() * 0.95,
            size: 0.45 + next() * 1.05,
            swayAmp: 8 + next() * 22,
            swayFreq: 0.7 + next() * 1.6,
            phase: next() * .pi * 2,
            rotSpeed: (next() - 0.5) * 3.2,
            variant: Int(next() * 4)
        )
    }

    var body: some View {
        let resolved = mode.resolved()
        if resolved != .none {
            TimelineView(.animation(minimumInterval: 1.0 / 60.0, paused: !active)) { timeline in
                let t = timeline.date.timeIntervalSinceReferenceDate
                Canvas { context, size in
                    guard size.width > 10, size.height > 10 else { return }
                    switch resolved {
                    case .christmas:
                        drawSnow(context: &context, size: size, t: t)
                    case .sakura:
                        drawSakura(context: &context, size: size, t: t)
                    case .fireflies:
                        drawFireflies(context: &context, size: size, t: t)
                    case .autumn:
                        drawAutumnLeaves(context: &context, size: size, t: t)
                    case .newYear:
                        drawGoldSparkles(context: &context, size: size, t: t)
                    case .aurora:
                        drawStarfield(context: &context, size: size, t: t)
                    default:
                        break
                    }
                }
            }
            .allowsHitTesting(false)
        }
    }

    private func wrapped(_ value: Double, span: Double) -> Double {
        let m = value.truncatingRemainder(dividingBy: span)
        return m < 0 ? m + span : m
    }

    private func drawSnow(context: inout GraphicsContext, size: CGSize, t: Double) {
        let spanH = Double(size.height) + 40
        let spanW = Double(size.width) + 40
        let windDrift = Double(windBias) * 1.8
        for seed in Self.seeds {
            let fall = wrapped((seed.yPhase * spanH) + t * (24 + seed.speed * 38), span: spanH) - 20
            let drift = seed.xFrac * Double(size.width)
                + sin(t * seed.swayFreq + seed.phase) * seed.swayAmp
                + t * (6 + windDrift) * (0.4 + seed.size * 0.4)
            let x = wrapped(drift + 20, span: spanW) - 20
            let fadeBottom = min(1.0, max(0.0, (Double(size.height) - fall) / 48.0))
            let alpha = (0.35 + 0.55 * (seed.size / 1.5)) * fadeBottom

            if seed.size > 1.18 && seed.variant == 0 {
                // Detailed 6-point crystal snowflake in foreground
                let r = CGFloat(seed.size * 4.4)
                let angle = t * seed.rotSpeed * 0.45 + seed.phase
                var flake = Path()
                for arm in 0..<6 {
                    let a = angle + Double(arm) * (.pi / 3.0)
                    let ex = x + cos(a) * Double(r)
                    let ey = fall + sin(a) * Double(r)
                    flake.move(to: CGPoint(x: x, y: fall))
                    flake.addLine(to: CGPoint(x: ex, y: ey))
                }
                context.stroke(flake, with: .color(.white.opacity(alpha * 0.92)), lineWidth: 1.05)
                context.fill(Path(ellipseIn: CGRect(x: x - 1.3, y: fall - 1.3, width: 2.6, height: 2.6)),
                             with: .color(.white.opacity(alpha)))
            } else {
                let r = CGFloat(1.4 + seed.size * 2.2)
                let rect = CGRect(x: x - Double(r), y: fall - Double(r), width: Double(r * 2), height: Double(r * 2))
                context.fill(
                    Path(ellipseIn: rect),
                    with: .radialGradient(
                        Gradient(colors: [.white.opacity(alpha), .white.opacity(alpha * 0.15)]),
                        center: CGPoint(x: x, y: fall),
                        startRadius: 0.2,
                        endRadius: r
                    )
                )
            }
        }
    }

    private func drawSakura(context: inout GraphicsContext, size: CGSize, t: Double) {
        let spanH = Double(size.height) + 40
        let spanW = Double(size.width) + 60
        let colors = [
            Color(red: 1.00, green: 0.77, blue: 0.85),
            Color(red: 1.00, green: 0.86, blue: 0.91),
            Color(red: 0.98, green: 0.68, blue: 0.79),
            Color(red: 1.00, green: 0.93, blue: 0.95),
        ]
        for seed in Self.seeds.prefix(34) {
            let y = wrapped(seed.yPhase * spanH + t * (22 + seed.speed * 30), span: spanH) - 20
            let x = wrapped(seed.xFrac * Double(size.width) + t * (22 + Double(windBias) * 2.2) + sin(t * seed.swayFreq + seed.phase) * seed.swayAmp, span: spanW) - 30
            let fadeBottom = min(1.0, max(0.0, (Double(size.height) - y) / 48.0))
            let rot = t * seed.rotSpeed + seed.phase
            let flutter = 0.55 + 0.45 * abs(sin(t * 2.4 + seed.phase))
            let pw = CGFloat(4.5 + seed.size * 3.2)
            let ph = pw * CGFloat(0.55 * flutter)

            var petal = Path()
            petal.move(to: CGPoint(x: -pw, y: 0))
            petal.addQuadCurve(to: CGPoint(x: pw, y: 0), control: CGPoint(x: 0, y: -ph * 1.4))
            petal.addQuadCurve(to: CGPoint(x: -pw, y: 0), control: CGPoint(x: 0, y: ph * 1.2))

            var ctx = context
            ctx.translateBy(x: x, y: y)
            ctx.rotate(by: .radians(rot))
            ctx.fill(petal, with: .color(colors[seed.variant % colors.count].opacity(0.82 * fadeBottom)))
        }
    }

    private func drawFireflies(context: inout GraphicsContext, size: CGSize, t: Double) {
        let colors = [
            Color(red: 1.0, green: 0.92, blue: 0.45),
            Color(red: 0.78, green: 1.0, blue: 0.52),
            Color(red: 1.0, green: 0.80, blue: 0.36),
        ]
        for seed in Self.seeds.prefix(28) {
            let bx = seed.xFrac * Double(size.width)
            let by = 24 + seed.yPhase * Double(max(40, size.height - 56))
            let x = bx + sin(t * (0.45 + seed.speed * 0.35) + seed.phase) * (seed.swayAmp * 1.8)
            let y = by + cos(t * (0.55 + seed.swayFreq * 0.28) + seed.phase * 1.3) * 18
            let glow = pow(0.5 + 0.5 * sin(t * (1.4 + seed.speed) + seed.phase * 2), 2.0)
            let c = colors[seed.variant % colors.count]
            let r = CGFloat(8 + seed.size * 7)
            let rect = CGRect(x: x - Double(r), y: y - Double(r), width: Double(r * 2), height: Double(r * 2))
            context.fill(
                Path(ellipseIn: rect),
                with: .radialGradient(
                    Gradient(colors: [c.opacity(0.75 * glow), c.opacity(0.0)]),
                    center: CGPoint(x: x, y: y),
                    startRadius: 0.5,
                    endRadius: r
                )
            )
            context.fill(Path(ellipseIn: CGRect(x: x - 1.5, y: y - 1.5, width: 3, height: 3)),
                         with: .color(.white.opacity(0.95 * glow)))
        }
    }

    private func drawAutumnLeaves(context: inout GraphicsContext, size: CGSize, t: Double) {
        let spanH = Double(size.height) + 40
        let spanW = Double(size.width) + 60
        let colors = [
            Color(red: 0.84, green: 0.27, blue: 0.16),
            Color(red: 0.92, green: 0.55, blue: 0.14),
            Color(red: 0.76, green: 0.19, blue: 0.16),
            Color(red: 0.94, green: 0.72, blue: 0.22),
        ]
        for seed in Self.seeds.prefix(28) {
            let y = wrapped(seed.yPhase * spanH + t * (20 + seed.speed * 26), span: spanH) - 20
            let x = wrapped(seed.xFrac * Double(size.width) + t * (16 + Double(windBias) * 1.8) + sin(t * seed.swayFreq + seed.phase) * (seed.swayAmp * 1.3), span: spanW) - 30
            let fadeBottom = min(1.0, max(0.0, (Double(size.height) - y) / 48.0))
            let rot = sin(t * seed.rotSpeed + seed.phase) * 1.2
            let s = CGFloat(5 + seed.size * 3.2)

            var leaf = Path()
            leaf.move(to: CGPoint(x: 0, y: -s))
            leaf.addQuadCurve(to: CGPoint(x: s * 0.75, y: 0), control: CGPoint(x: s * 0.65, y: -s * 0.6))
            leaf.addQuadCurve(to: CGPoint(x: 0, y: s), control: CGPoint(x: s * 0.55, y: s * 0.6))
            leaf.addQuadCurve(to: CGPoint(x: -s * 0.75, y: 0), control: CGPoint(x: -s * 0.55, y: s * 0.6))
            leaf.addQuadCurve(to: CGPoint(x: 0, y: -s), control: CGPoint(x: -s * 0.65, y: -s * 0.6))

            var ctx = context
            ctx.translateBy(x: x, y: y)
            ctx.rotate(by: .radians(rot))
            ctx.fill(leaf, with: .color(colors[seed.variant % colors.count].opacity(0.84 * fadeBottom)))
        }
    }

    private func drawGoldSparkles(context: inout GraphicsContext, size: CGSize, t: Double) {
        let spanH = Double(size.height) + 30
        let colors = [
            Color(red: 1.0, green: 0.85, blue: 0.35),
            Color(red: 1.0, green: 0.68, blue: 0.25),
            Color(red: 1.0, green: 0.95, blue: 0.70),
        ]
        for seed in Self.seeds.prefix(40) {
            // Float gently upward like warm lantern embers
            let rise = spanH - wrapped(seed.yPhase * spanH + t * (16 + seed.speed * 24), span: spanH) - 10
            let x = seed.xFrac * Double(size.width) + sin(t * seed.swayFreq + seed.phase) * (seed.swayAmp * 0.7)
            let twinkle = 0.35 + 0.65 * pow(0.5 + 0.5 * sin(t * 3.8 + seed.phase * 2), 2)
            let fadeTop = min(1.0, max(0.0, rise / 35.0))
            let r = CGFloat(1.6 + seed.size * 2.4)
            let c = colors[seed.variant % colors.count]

            var star = Path()
            star.move(to: CGPoint(x: x, y: rise - Double(r * 1.6)))
            star.addLine(to: CGPoint(x: x, y: rise + Double(r * 1.6)))
            star.move(to: CGPoint(x: x - Double(r * 1.6), y: rise))
            star.addLine(to: CGPoint(x: x + Double(r * 1.6), y: rise))
            context.stroke(star, with: .color(c.opacity(0.85 * twinkle * fadeTop)), lineWidth: 1.1)
            context.fill(Path(ellipseIn: CGRect(x: x - 1.5, y: rise - 1.5, width: 3, height: 3)),
                         with: .color(.white.opacity(0.9 * twinkle * fadeTop)))
        }
    }

    private func drawStarfield(context: inout GraphicsContext, size: CGSize, t: Double) {
        for seed in Self.seeds.prefix(42) {
            let x = seed.xFrac * Double(size.width)
            let y = 14 + seed.yPhase * Double(max(40, size.height - 40))
            let twinkle = 0.2 + 0.8 * pow(0.5 + 0.5 * sin(t * (1.5 + seed.speed * 2.2) + seed.phase), 3)
            let r = CGFloat(1.0 + seed.size * 1.5)
            context.fill(Path(ellipseIn: CGRect(x: x - Double(r), y: y - Double(r), width: Double(r * 2), height: Double(r * 2))),
                         with: .color(.white.opacity(0.85 * twinkle)))
        }
    }
}

/// Cute snow cap resting gently along the top lip of each bookmark in Christmas mode.
struct BookmarkSnowCap: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            Path { p in
                p.move(to: CGPoint(x: 5, y: 0))
                p.addLine(to: CGPoint(x: w - 5, y: 0))
                p.addQuadCurve(to: CGPoint(x: w - 1, y: 5), control: CGPoint(x: w - 1, y: 0))
                p.addCurve(to: CGPoint(x: w * 0.72, y: 6.5),
                           control1: CGPoint(x: w * 0.90, y: 9),
                           control2: CGPoint(x: w * 0.80, y: 3.5))
                p.addCurve(to: CGPoint(x: w * 0.48, y: 4.5),
                           control1: CGPoint(x: w * 0.64, y: 9.5),
                           control2: CGPoint(x: w * 0.56, y: 3.5))
                p.addCurve(to: CGPoint(x: w * 0.22, y: 7.2),
                           control1: CGPoint(x: w * 0.39, y: 5.5),
                           control2: CGPoint(x: w * 0.31, y: 10))
                p.addCurve(to: CGPoint(x: 1, y: 4.5),
                           control1: CGPoint(x: w * 0.12, y: 4.2),
                           control2: CGPoint(x: 6, y: 8))
                p.addQuadCurve(to: CGPoint(x: 5, y: 0), control: CGPoint(x: 1, y: 0))
                p.closeSubpath()
            }
            .fill(LinearGradient(
                colors: [.white.opacity(0.96), Color(red: 0.90, green: 0.96, blue: 1.0).opacity(0.88)],
                startPoint: .top, endPoint: .bottom))
            .shadow(color: Color(red: 0.55, green: 0.72, blue: 0.92).opacity(0.35), radius: 2, y: 1.5)
        }
        .frame(height: 11)
        .allowsHitTesting(false)
    }
}

/// Celebratory confetti / stardust burst when checking off a bookmark task!
struct CompletionCelebrationOverlay: View {
    let event: CelebrationEvent
    let mode: AmbienceMode

    private struct Piece {
        let angle: Double
        let speed: Double
        let size: CGFloat
        let spin: Double
        let colorIndex: Int
    }

    private let pieces: [Piece]

    init(event: CelebrationEvent, mode: AmbienceMode) {
        self.event = event
        self.mode = mode
        var h = UInt64(event.id.uuid.0) &* 0x9E3779B97F4A7C15 ^ UInt64(event.id.uuid.1) &* 0xBF58476D1CE4E5B9
        func next() -> Double {
            h = (h ^ (h >> 30)) &* 0xBF58476D1CE4E5B9
            h = (h ^ (h >> 27)) &* 0x94D049BB133111EB
            h ^= h >> 31
            return Double(h % 10_000) / 10_000.0
        }
        pieces = (0..<26).map { _ in
            Piece(
                angle: next() * .pi * 2,
                speed: 75 + next() * 140,
                size: CGFloat(3.5 + next() * 4.5),
                spin: (next() - 0.5) * 10,
                colorIndex: Int(next() * 4)
            )
        }
    }

    private var palette: [Color] {
        switch mode.resolved() {
        case .christmas:
            return [.white, Color(red: 1.0, green: 0.84, blue: 0.34), Color(red: 0.94, green: 0.30, blue: 0.28), Color(red: 0.32, green: 0.82, blue: 0.52)]
        case .sakura:
            return [Color(red: 1.0, green: 0.76, blue: 0.86), .white, Color(red: 0.98, green: 0.62, blue: 0.76), Color(red: 1.0, green: 0.88, blue: 0.62)]
        default:
            return [event.color, Color(red: 1.0, green: 0.82, blue: 0.30), Color(red: 0.35, green: 0.78, blue: 0.96), Color(red: 0.42, green: 0.86, blue: 0.58)]
        }
    }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
            let dt = timeline.date.timeIntervalSince(event.createdAt)
            Canvas { context, _ in
                guard dt >= 0, dt < 1.15 else { return }
                let progress = dt / 1.15
                let alpha = max(0, 1 - pow(progress, 1.7))
                let colors = palette
                for p in pieces {
                    let vx = cos(p.angle) * p.speed
                    let vy = sin(p.angle) * p.speed - 45
                    let x = event.origin.x + vx * dt * (1 - 0.32 * progress)
                    let y = event.origin.y + vy * dt + 145 * dt * dt
                    let c = colors[p.colorIndex % colors.count].opacity(alpha)
                    var ctx = context
                    ctx.translateBy(x: x, y: y)
                    ctx.rotate(by: .radians(p.spin * dt))
                    let rect = CGRect(x: -p.size / 2, y: -p.size * 0.35, width: p.size, height: p.size * 0.7)
                    ctx.fill(Path(roundedRect: rect, cornerRadius: 1.5), with: .color(c))
                }
            }
        }
        .allowsHitTesting(false)
    }
}
