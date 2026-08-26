import SwiftUI

// MARK: - CALENDAR

extension ContentView {

    var calendarSection: some View {

        VStack(spacing: 20) {

            Text("Journal Calendar")
                .font(.title2)
                .fontWeight(.bold)

            CalendarView(
                entryDates: entryDates
            )

        }
    }
}
