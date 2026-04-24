//
//  SelectBookingDateView.swift
//  InstaPlay
//
//  Created by Adham Raouf on 12/04/2026.
//


import SwiftUI
import FSCalendar


// MARK: - Main View

struct SelectBookingDateView: View {
    
    @State private var selectedDate: Date = Date()
    @State private var currentMonth: Date = Date()
    @State private var selectedTimeSlot: String? = nil
    @Binding var bookingPath: NavigationPath
    var venue: Venue

    // Mock venue response data
    let venueData = VenueResponse(
        MORNING: [
            TimeSlot(date: "00:00", isAvailable: true),
            TimeSlot(date: "00:30", isAvailable: true),
            TimeSlot(date: "01:00", isAvailable: true),
            TimeSlot(date: "01:30", isAvailable: true),
            TimeSlot(date: "02:00", isAvailable: true),
            TimeSlot(date: "02:30", isAvailable: true),
            TimeSlot(date: "03:00", isAvailable: true),
            TimeSlot(date: "03:30", isAvailable: true),
            TimeSlot(date: "04:00", isAvailable: true),
            TimeSlot(date: "04:30", isAvailable: true),
            TimeSlot(date: "05:00", isAvailable: true),
            TimeSlot(date: "05:30", isAvailable: true),
            TimeSlot(date: "06:00", isAvailable: true),
            TimeSlot(date: "06:30", isAvailable: true),
            TimeSlot(date: "07:00", isAvailable: true),
            TimeSlot(date: "07:30", isAvailable: true),
            TimeSlot(date: "08:00", isAvailable: true),
            TimeSlot(date: "08:30", isAvailable: true),
            TimeSlot(date: "09:00", isAvailable: false),
            TimeSlot(date: "09:30", isAvailable: false),
            TimeSlot(date: "10:00", isAvailable: false),
            TimeSlot(date: "10:30", isAvailable: true),
            TimeSlot(date: "11:00", isAvailable: true),
            TimeSlot(date: "11:30", isAvailable: true)
        ],
        NOON: [
            TimeSlot(date: "12:00", isAvailable: true),
            TimeSlot(date: "12:30", isAvailable: true),
            TimeSlot(date: "13:00", isAvailable: true),
            TimeSlot(date: "13:30", isAvailable: true),
            TimeSlot(date: "14:00", isAvailable: true),
            TimeSlot(date: "14:30", isAvailable: true),
            TimeSlot(date: "15:00", isAvailable: true),
            TimeSlot(date: "15:30", isAvailable: true),
            TimeSlot(date: "16:00", isAvailable: true),
            TimeSlot(date: "16:30", isAvailable: true),
            TimeSlot(date: "17:00", isAvailable: true),
            TimeSlot(date: "17:30", isAvailable: true)
        ],
        EVENING: [
            TimeSlot(date: "18:00", isAvailable: true),
            TimeSlot(date: "18:30", isAvailable: true),
            TimeSlot(date: "19:00", isAvailable: true),
            TimeSlot(date: "19:30", isAvailable: true),
            TimeSlot(date: "20:00", isAvailable: true),
            TimeSlot(date: "20:30", isAvailable: true),
            TimeSlot(date: "21:00", isAvailable: true),
            TimeSlot(date: "21:30", isAvailable: true),
            TimeSlot(date: "22:00", isAvailable: true),
            TimeSlot(date: "22:30", isAvailable: true),
            TimeSlot(date: "23:00", isAvailable: true),
            TimeSlot(date: "23:30", isAvailable: true)
        ]
    )
    
    
    
    private let monthFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "MMMM yyyy"
        return f
    }()
    
    private func changeMonth(by value: Int) {
        if let newDate = Calendar.current.date(byAdding: .month, value: value, to: currentMonth) {
            currentMonth = newDate
        }
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 0) {
                    
                    // MARK: Month Navigation Header
                    HStack {
                        Button(action: { changeMonth(by: -1) }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                        }
                        .frame(width: 36, height: 36)
                        
                        Spacer()
                        
                        Text(monthFormatter.string(from: currentMonth))
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 0.13, green: 0.18, blue: 0.13))
                        
                        Spacer()
                        
                        Button(action: { changeMonth(by: 1) }) {
                            Image(systemName: "chevron.right")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                        }
                        .frame(width: 36, height: 36)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 4)
                    
                    // MARK: FSCalendar
                    FSCalendarView(selectedDate: $selectedDate, currentMonth: $currentMonth)
                        .frame(height: 250)
                        .padding(.horizontal, 12)
                    
                    // MARK: Time Sections
                    VStack(alignment: .leading, spacing: 24) {
                        TimeSectionView(
                            title: "Morning",
                            slots: venueData.MORNING,
                            selectedSlot: $selectedTimeSlot
                        )
                        TimeSectionView(
                            title: "Noon",
                            slots: venueData.NOON,
                            selectedSlot: $selectedTimeSlot
                        )
                        TimeSectionView(
                            title: "Evening",
                            slots: venueData.EVENING,
                            selectedSlot: $selectedTimeSlot
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 170)
                }
                
                
                
                // MARK: Review Booking Button
                VStack {
                    Button {
                        bookingPath.append(BookingRoute.reviewBooking(venue))
                    } label: {
                        Text("REVIEW BOOKING")
                            .defultButton(geo: geo, isButtonEnabled: false, widthP: 1.2)
                            .textCase(.uppercase)
                    }                        .padding(.horizontal, 20)
                        .padding(.bottom, geo.safeAreaInsets.bottom > 0 ? geo.safeAreaInsets.bottom : 20)
                    
                    
                    
                    
                }
                .background(
                    Color.white
                        .ignoresSafeArea(edges: .bottom)
                )
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Select Date")
    }
}





// MARK: - FSCalendar UIViewRepresentable

struct FSCalendarView: UIViewRepresentable {
    @Binding var selectedDate: Date
    @Binding var currentMonth: Date
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> FSCalendar {
        let calendar = FSCalendar()
        calendar.delegate = context.coordinator
        calendar.dataSource = context.coordinator
        
        // Appearance
        calendar.appearance.headerTitleColor = UIColor(red: 0.13, green: 0.18, blue: 0.13, alpha: 1)
        calendar.appearance.headerTitleFont = UIFont.systemFont(ofSize: 17, weight: .semibold)
        calendar.appearance.weekdayTextColor = .black
        calendar.appearance.weekdayFont = UIFont.systemFont(ofSize: 14, weight: .medium)
        calendar.appearance.titleDefaultColor = .black
        calendar.appearance.titleFont = UIFont.systemFont(ofSize: 15, weight: .regular)
        calendar.appearance.selectionColor = constants.customGreenColor
        calendar.appearance.todayColor = .clear
        calendar.appearance.titleTodayColor = .red
        calendar.appearance.headerMinimumDissolvedAlpha = 0
        calendar.appearance.caseOptions = .weekdayUsesSingleUpperCase
        
        // Hide built-in header, we'll use custom
        calendar.headerHeight = 0
        calendar.weekdayHeight = 36
        calendar.rowHeight = 44
        calendar.scrollEnabled = false
        calendar.placeholderType = .fillHeadTail
        
        return calendar
    }
    
    func updateUIView(_ uiView: FSCalendar, context: Context) {
        uiView.select(selectedDate)
        uiView.setCurrentPage(currentMonth, animated: true)
    }
    
    class Coordinator: NSObject, FSCalendarDelegate, FSCalendarDataSource {
        var parent: FSCalendarView
        
        init(_ parent: FSCalendarView) {
            self.parent = parent
        }
        
        func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
            parent.selectedDate = date
        }
        
        func minimumDate(for calendar: FSCalendar) -> Date {
            Date()
        }
    }
}






// MARK: - Time Section View

struct TimeSectionView: View {
    let title: String
    let slots: [TimeSlot]
    @Binding var selectedSlot: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color(constants.customDarkGreenColor))
                .padding(.vertical, 13)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(slots, id: \.date) { slot in
                        TimeSlotChip(
                            time: slot.date,
                            isAvailable: slot.isAvailable,
                            isSelected: selectedSlot == slot.date,
                            onTap: {
                                if slot.isAvailable {
                                    selectedSlot = slot.date
                                }
                            }
                        )
                    }
                }
            }
        }
    }
}

// MARK: - Time Slot Chip

struct TimeSlotChip: View {
    let time: String
    let isAvailable: Bool
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(to12Hour(time))
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(
                    isAvailable ? (isSelected ? Color(constants.customDarkGreenColor) : Color(red: 0.2, green: 0.2, blue: 0.2))
                    : Color(red: 0.75, green: 0.75, blue: 0.75)
                )
                .frame(width: 90, height: 44)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            isSelected
                            ? Color(red: 0.10, green: 0.45, blue: 0.22)
                            : (isAvailable ? Color(red: 0.82, green: 0.82, blue: 0.82) : Color.clear),
                            lineWidth: isSelected ? 1.5 : 1
                        )
                )
        }
        .disabled(!isAvailable)
    }
    
    
    func to12Hour(_ time: String) -> String {
        let formatter24 = DateFormatter()
        formatter24.dateFormat = "HH:mm"
        let formatter12 = DateFormatter()
        formatter12.dateFormat = "h:mm a"
        guard let date = formatter24.date(from: time) else { return time }
        return formatter12.string(from: date)
    }
    
}

// MARK: - Preview

//#Preview {
//    NavigationStack {
//        SelectBookingDateView()
//    }
//}

// MARK: - Data Models

struct VenueResponse: Decodable {
    let MORNING: [TimeSlot]
    let NOON: [TimeSlot]
    let EVENING: [TimeSlot]
}

struct TimeSlot: Decodable {
    let date: String
    let isAvailable: Bool
}
