import SwiftUI

// MARK: - CALENDAR VIEW

struct CalendarView: View {

    let entryDates: Set<Int>

    let weekdayHeaders = [
        "Su",
        "M",
        "T",
        "W",
        "Th",
        "F",
        "S"
    ]

    var calendar: Calendar {
        Calendar.current
    }

    var currentDate: Date {
        Date()
    }

    var monthName: String {

        let formatter =
            DateFormatter()

        formatter.dateFormat =
            "MMMM yyyy"

        return formatter.string(
            from: currentDate
        )
    }

    var numberOfDays: Int {

        guard let range =
            calendar.range(
                of: .day,
                in: .month,
                for: currentDate
            )
        else {
            return 30
        }

        return range.count
    }

    var firstWeekday: Int {

        let components =
            calendar.dateComponents(
                [.year, .month],
                from: currentDate
            )

        guard let firstDay =
            calendar.date(
                from: components
            )
        else {
            return 1
        }

        return calendar.component(
            .weekday,
            from: firstDay
        )
    }

    var body: some View {

        VStack(spacing: 18) {

            Text(monthName)
                .font(.headline)

            HStack(spacing: 0) {

                ForEach(
                    weekdayHeaders,
                    id: \.self
                ) { day in

                    Text(day)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(
                            maxWidth: .infinity
                        )

                }
            }

            let columns =
                Array(
                    repeating:
                        GridItem(
                            .flexible(),
                            spacing: 30
                        ),
                    count: 7
                )

            LazyVGrid(
                columns: columns,
                spacing: 10
            ) {

                ForEach(
                    0..<(firstWeekday - 1),
                    id: \.self
                ) { _ in

                    Color.clear
                        .frame(height: 50)

                }

                ForEach(
                    1...numberOfDays,
                    id: \.self
                ) { day in

                    VStack(spacing: 4) {

                        Text("\(day)")
                            .font(.subheadline)

                        if entryDates.contains(day) {

                            Circle()
                                .fill(Color.black)
                                .frame(
                                    width: 6,
                                    height: 6
                                )

                        } else {

                            Circle()
                                .fill(Color.clear)
                                .frame(
                                    width: 6,
                                    height: 6
                                )
                        }

                    }
                    .frame(height: 50)
                }
            }
        }
        .padding()
    }
}
