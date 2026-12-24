import SwiftUI

struct BookmarkShape: Shape {
    var cornerRadius: CGFloat = 11
    var notchDepth: CGFloat = 15

    func path(in rect: CGRect) -> Path {
        let r = min(cornerRadius, rect.width / 2, rect.height / 4)
        let notch = min(notchDepth, rect.height / 4)
        var p = Path()
        p.move(to: CGPoint(x: rect.minX, y: rect.minY + r))
        p.addQuadCurve(to: CGPoint(x: rect.minX + r, y: rect.minY),
                       control: CGPoint(x: rect.minX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX - r, y: rect.minY))
        p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY + r),
                       control: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - 2))
        p.addQuadCurve(to: CGPoint(x: rect.maxX - 3, y: rect.maxY),
                       control: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.midX + 1.5, y: rect.maxY - notch))
        p.addQuadCurve(to: CGPoint(x: rect.midX - 1.5, y: rect.maxY - notch),
                       control: CGPoint(x: rect.midX, y: rect.maxY - notch - 1.5))
        p.addLine(to: CGPoint(x: rect.minX + 3, y: rect.maxY))
        p.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.maxY - 2),
                       control: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

struct PeggedView: View {
    static let bookmarkTailExtra: CGFloat = 34
    static let hangerHeightExtra: CGFloat = 18

    let task: TodoTask
    @ObservedObject var store: TaskStore
    @ObservedObject var line: Line
    @ObservedObject private var preferences = AppPreferences.shared
    var onEdit: () -> Void
    var onDelete: () -> Void
    @State private var hovering = false
    @State private var swing: Double = 0
    @State private var windKick: Double = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme

    private var tilt: Double { (Double(task.id.uuid.0 % 5) - 2) * 0.65 }
    private var metrics: TaskCardMetrics {
        line.cardMetrics[task.id] ?? .measure(task, width: Layout.cardWidth, scale: Layout.size.scale, maximumHeight: 500)
    }
    private var cardHeight: CGFloat { metrics.height + Self.bookmarkTailExtra }
    private var sways: Bool { line.revealed && !reduceMotion && line.draggingID == nil }

    var body: some View {
        VStack(spacing: -11) {
            BookmarkHanger(color: task.quadrant.color).zIndex(1)
            card
        }
        .frame(width: Layout.cardWidth, height: cardHeight + Self.hangerHeightExtra)
        .rotationEffect(.degrees(reduceMotion ? 0 : tilt + swing + windKick), anchor: .top)
        .task(id: sways) {
            guard sways else { swing = 0; return }
            let motion = CardMotionProfile(id: task.id)
            do {
                try await Task.sleep(for: .seconds(motion.initialDelay))
                while !Task.isCancelled {
                    withAnimation(.easeOut(duration: 0.25)) { swing = motion.amplitude }
                    try await Task.sleep(for: .seconds(0.25))
                    withAnimation(.interpolatingSpring(stiffness: motion.stiffness, damping: motion.damping)) { swing = 0 }
                    try await Task.sleep(for: .seconds(motion.interval))
                }
            } catch { swing = 0 }
        }
    }

    private var card: some View {
        let shape = BookmarkShape(cornerRadius: 11, notchDepth: 15)
        let paperTint = colorScheme == .dark
            ? Color(red: 0.20, green: 0.19, blue: 0.17).opacity(0.65)
            : Color(red: 0.995, green: 0.978, blue: 0.940).opacity(0.84)

        return VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 7) {
                Button {
                    let willComplete = !task.isCompleted
                    if willComplete, !reduceMotion, preferences.ambience.resolved() != .none {
                        let rect = line.hitRects[task.id]
                        let origin = rect.map { CGPoint(x: $0.midX, y: $0.minY + 28) } ?? CGPoint(x: Layout.cardWidth / 2, y: 120)
                        line.triggerCelebration(at: origin, color: task.quadrant.color)
                    }
                    store.setCompleted(task.id, willComplete)
                } label: {
                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundStyle(task.isCompleted ? Color.secondary : task.quadrant.color)
                        .frame(width: 26, height: 26)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(F("%@：%@", L(task.isCompleted ? "重新打开" : "完成"), task.title))
                .help(task.isCompleted ? L("重新打开，回到原分类和象限") : L("标记完成，随后可以撤销"))

                Text(task.title)
                    .font(.system(size: 13.5 * Layout.size.scale, weight: .semibold))
                    .foregroundStyle(task.isCompleted ? .secondary : .primary)
                    .strikethrough(task.isCompleted, color: .secondary.opacity(0.5))
                    .lineLimit(3).multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: 26, alignment: .leading)
                    .help(task.quadrant.title)

                Menu {
                    Button(L("编辑…"), action: onEdit)
                    Button(task.isCompleted ? L("重新打开") : L("标记完成")) { store.setCompleted(task.id, !task.isCompleted) }
                    Menu(L("修改象限")) {
                        ForEach(Quadrant.allCases) { quadrant in
                            Button(quadrant.title) { change(quadrant: quadrant) }
                        }
                    }
                    Menu(L("移动到分类")) {
                        ForEach(store.categories) { category in
                            Button(store.categoryName(category.id)) { change(categoryID: category.id) }
                        }
                    }
                    Divider()
                    Button(L("删除任务…"), role: .destructive, action: onDelete)
                } label: {
                    Image(systemName: "ellipsis").frame(width: 24, height: 24)
                }
                .menuIndicator(.hidden)
                .accessibilityLabel(F("任务操作：%@", task.title))
            }

            if metrics.noteLines > 0 {
                Rectangle()
                    .fill(task.quadrant.color.opacity(0.18))
                    .frame(height: 0.75)

                Text(task.notes.trimmingCharacters(in: .whitespacesAndNewlines))
                    .font(.system(size: 11 * Layout.size.scale))
                    .foregroundStyle(.secondary)
                    .lineLimit(metrics.noteLines)
                    .fixedSize(horizontal: false, vertical: true)
                    .help(metrics.notesTruncated ? L("点击查看完整备注") : task.notes)

                HStack(spacing: 6) {
                    Label(store.categoryName(task.categoryID), systemImage: "bookmark.fill")
                        .foregroundStyle(task.quadrant.color.opacity(0.85))
                        .lineLimit(1)
                    Spacer(minLength: 4)
                    if let completed = task.completedAt {
                        Text(completed, format: .dateTime.month().day()).lineLimit(1)
                    } else {
                        Text(task.createdAt, format: .dateTime.month().day()).lineLimit(1)
                    }
                }
                .font(.system(size: 10, weight: .medium)).foregroundStyle(.secondary)
            } else {
                HStack(spacing: 6) {
                    Label(store.categoryName(task.categoryID), systemImage: "bookmark.fill")
                        .foregroundStyle(task.quadrant.color.opacity(0.85))
                        .lineLimit(1)
                    Spacer(minLength: 4)
                    Text(task.completedAt ?? task.createdAt, format: .dateTime.month().day()).lineLimit(1)
                }
                .font(.system(size: 10, weight: .medium)).foregroundStyle(.secondary)
            }
        }
        .buttonStyle(.plain)
        .padding(.top, 12)
        .padding(.leading, 14)
        .padding(.trailing, 11)
        .padding(.bottom, 22)
        .frame(width: Layout.cardWidth, height: cardHeight, alignment: .top)
        .background(.regularMaterial, in: shape)
        .background(paperTint, in: shape)
        .overlay(alignment: .leading) {
            // Left silk ribbon spine accent
            Rectangle()
                .fill(LinearGradient(
                    colors: [task.quadrant.color.opacity(0.92), task.quadrant.color.opacity(0.62)],
                    startPoint: .top, endPoint: .bottom))
                .frame(width: 4.5)
        }
        .clipShape(shape)
        .overlay(
            BookmarkShape(cornerRadius: 9, notchDepth: 12)
                .stroke(task.quadrant.color.opacity(colorScheme == .dark ? 0.25 : 0.20),
                        style: StrokeStyle(lineWidth: 0.75, dash: [3, 3]))
                .padding(.top, 4).padding(.bottom, 4).padding(.leading, 8).padding(.trailing, 4)
        )
        .overlay(alignment: .top) {
            if preferences.ambience.resolved() == .christmas {
                BookmarkSnowCap()
            }
        }
        .overlay(shape.stroke(Color.white.opacity(colorScheme == .dark ? 0.22 : 0.65), lineWidth: 0.8))
        .overlay(shape.stroke(Color.black.opacity(0.14), lineWidth: 0.55))
        .shadow(color: .black.opacity(hovering ? 0.25 : 0.16), radius: hovering ? 13 : 8, y: 6)
        .scaleEffect(hovering && !reduceMotion ? 1.018 : 1, anchor: .top)
        .animation(reduceMotion ? nil : .easeOut(duration: 0.18), value: hovering)
        .onHover { isHover in
            hovering = isHover
            if isHover, preferences.windSwayEnabled, !reduceMotion, line.draggingID == nil {
                let raw = Double(line.windVelocity)
                let impulse: Double
                if abs(raw) > 0.8 {
                    impulse = max(-9.5, min(9.5, -raw * 0.72))
                } else {
                    impulse = (task.id.uuid.1 % 2 == 0 ? 1 : -1) * 2.8
                }
                withAnimation(.easeOut(duration: 0.14)) { windKick = impulse }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
                    withAnimation(.interpolatingSpring(stiffness: 42, damping: 3.3)) { windKick = 0 }
                }
            }
        }
        .overlay(TaskDragArea(task: task, line: line, onEdit: onEdit))
        .opacity(line.draggingID == task.id ? 0.4 : (task.isCompleted ? 0.86 : 1))
        .overlay(alignment: line.insertBefore ? .leading : .trailing) {
            if line.dragDestination == .task(task.id) {
                Capsule().fill(Color.accentColor).frame(width: 3, height: cardHeight - 28)
                    .offset(x: line.insertBefore ? -10 : 10)
            }
        }
        .reportHitRect(task.id)
    }

    private func change(categoryID: UUID? = nil, quadrant: Quadrant? = nil) {
        store.updateTask(task.id, title: task.title, notes: task.notes,
                         categoryID: categoryID ?? task.categoryID, quadrant: quadrant ?? task.quadrant)
    }
}

extension View {
    func glassFrame(cornerRadius: CGFloat) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        return background(.regularMaterial, in: shape)
            .overlay(shape.stroke(Color.white.opacity(0.5), lineWidth: 0.75))
            .overlay(shape.stroke(Color.black.opacity(0.10), lineWidth: 0.5).padding(-0.5))
    }
}

/// Bookmark hanging cord loop + brass grommet eyelet + ribbon knot
struct BookmarkHanger: View {
    var color: Color
    var body: some View {
        ZStack(alignment: .top) {
            // Vertical silk hanging loop hooking around the main rope
            Capsule()
                .stroke(
                    LinearGradient(
                        colors: [Color(red: 0.76, green: 0.62, blue: 0.44), color.opacity(0.88)],
                        startPoint: .top, endPoint: .bottom),
                    lineWidth: 2.2
                )
                .frame(width: 7, height: 22)
                .shadow(color: .black.opacity(0.25), radius: 1.5, y: 1)

            // Knot bead wrapping around the rope
            Capsule()
                .fill(color)
                .frame(width: 10, height: 4.5)
                .offset(y: 6.5)
                .shadow(color: .black.opacity(0.25), radius: 1, y: 1)

            // Brass grommet eyelet punched on top edge of the bookmark
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        colors: [Color(red: 0.90, green: 0.76, blue: 0.46), Color(red: 0.66, green: 0.51, blue: 0.25)],
                        startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 12, height: 12)
                    .shadow(color: .black.opacity(0.28), radius: 1.5, y: 1)
                Circle()
                    .fill(Color.black.opacity(0.55))
                    .frame(width: 5.5, height: 5.5)
            }
            .offset(y: 16)
        }
        .frame(width: 18, height: 29)
        .allowsHitTesting(false)
    }
}
