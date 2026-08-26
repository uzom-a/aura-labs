import SwiftUI

// MARK: - PIE / DONUT CHART

struct EmojiPieChartView: View {

    let emojiCounts: [String: Int]

    let emojiOrder = [
        "😊",
        "😢",
        "😡",
        "😴",
        "😰"
    ]

    let colors: [Color] = [
        .yellow,
        .blue,
        .red,
        .purple,
        .orange
    ]

    var total: Int {
        emojiCounts.values.reduce(0, +)
    }

    var body: some View {

        GeometryReader { geometry in

            ZStack {

                if total == 0 {

                    Circle()
                        .stroke(
                            Color.gray.opacity(0.2),
                            lineWidth: 45
                        )

                } else {

                    chartSegments(
                        geometry: geometry
                    )

                }

                Circle()
                    .fill(Color.white)
                    .frame(
                        width: geometry.size.width * 0.42,
                        height: geometry.size.width * 0.42
                    )

                Image(
                    systemName: "person.3.sequence.fill"
                )
                .font(.system(size: 38))
                .foregroundColor(.primary)

            }
        }
    }

    // MARK: - CHART SEGMENTS

    @ViewBuilder
    func chartSegments(
        geometry: GeometryProxy
    ) -> some View {

        let center = CGPoint(
            x: geometry.size.width / 2,
            y: geometry.size.height / 2
        )

        let radius =
            min(
                geometry.size.width,
                geometry.size.height
            ) / 2

        let innerRadius =
            radius * 0.52

        var currentAngle =
            Angle.degrees(-90)

        ForEach(
            Array(emojiOrder.enumerated()),
            id: \.offset
        ) { index, emoji in

            let count =
                emojiCounts[emoji] ?? 0

            let percentage =
                Double(count) /
                Double(total)

            let degrees =
                percentage * 360

            let gap =
                count > 0 ? 2.0 : 0.0

            let startAngle =
                currentAngle +
                .degrees(gap / 2)

            let endAngle =
                currentAngle +
                .degrees(degrees) -
                .degrees(gap / 2)

            if count > 0 {

                DonutSegment(
                    center: center,
                    outerRadius: radius,
                    innerRadius: innerRadius,
                    startAngle: startAngle,
                    endAngle: endAngle
                )
                .fill(colors[index])

                percentageLabel(
                    center: center,
                    radius: radius,
                    innerRadius: innerRadius,
                    startAngle: currentAngle,
                    degrees: degrees,
                    percentage: percentage
                )

            }

            let _ =
                currentAngle =
                currentAngle +
                .degrees(degrees)
        }
    }

    // MARK: - PERCENT LABEL

    func percentageLabel(
        center: CGPoint,
        radius: CGFloat,
        innerRadius: CGFloat,
        startAngle: Angle,
        degrees: Double,
        percentage: Double
    ) -> some View {

        let middleAngle =
            startAngle +
            .degrees(degrees / 2)

        let labelRadius =
            (radius + innerRadius) / 2

        let x =
            center.x +
            cos(
                middleAngle.radians
            ) * labelRadius

        let y =
            center.y +
            sin(
                middleAngle.radians
            ) * labelRadius

        return Text(
            "\(Int(percentage * 100))%"
        )
        .font(.caption)
        .fontWeight(.bold)
        .foregroundColor(.white)
        .position(
            x: x,
            y: y
        )
    }
}

// MARK: - DONUT SEGMENT SHAPE

struct DonutSegment: Shape {

    let center: CGPoint
    let outerRadius: CGFloat
    let innerRadius: CGFloat

    let startAngle: Angle
    let endAngle: Angle

    func path(
        in rect: CGRect
    ) -> Path {

        var path = Path()

        let outerStart = CGPoint(
            x:
                center.x +
                cos(startAngle.radians) *
                outerRadius,

            y:
                center.y +
                sin(startAngle.radians) *
                outerRadius
        )

        path.move(
            to: outerStart
        )

        path.addArc(
            center: center,
            radius: outerRadius,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: false
        )

        let innerEnd = CGPoint(
            x:
                center.x +
                cos(endAngle.radians) *
                innerRadius,

            y:
                center.y +
                sin(endAngle.radians) *
                innerRadius
        )

        path.addLine(
            to: innerEnd
        )

        path.addArc(
            center: center,
            radius: innerRadius,
            startAngle: endAngle,
            endAngle: startAngle,
            clockwise: true
        )

        path.closeSubpath()

        return path
    }
}
