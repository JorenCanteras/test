// This line imports Flutter's main building blocks (widgets, colors, etc.)
import 'package:flutter/material.dart';

// This line imports the calendar widget package so we can show a calendar
import 'package:table_calendar/table_calendar.dart';
import 'orientation_scheduled_screen.dart';
import 'package:get/get.dart';

// This creates our screen class. "StatefulWidget" means the screen can change (like when you click something)
class ScheduleOrientationScreen extends StatefulWidget {
  @override
  // This creates the state (the changing part) of our screen
  State<ScheduleOrientationScreen> createState() =>
      _ScheduleOrientationScreenState();
}

// This is the state class - it holds all the data and behavior for our screen
class _ScheduleOrientationScreenState extends State<ScheduleOrientationScreen> {
  // This stores which day the calendar is currently showing (starts with today)
  DateTime _focusedDay = DateTime.now();

  // This stores which day the user clicked on (starts empty with ?)
  DateTime? _selectedDay;

  // This stores the schedule for the day the user clicked (starts empty)
  dynamic _selectedSchedule = {};

  // This stores which time slot the user selected (F2F or GMeet) (starts empty)
  dynamic _selectedAvailableSchedule = {};

  // This is a list (like a shopping list) of all available schedules
  // Each item in the list has a date and available times
  final List<dynamic> availableSchedules = [
    // First schedule: October 17, 2025
    {
      "date": "17/10/2025", // The date for this schedule
      "availableF2F": [
        // F2F means "Face-to-Face" (meeting in person)
        {
          "time": "10:00 AM - 12:00 PM", // Morning time slot
          "location": "Pacific Century Tower", // Where the meeting will be
        },
        {
          "time": "02:00 PM - 04:00 PM", // Afternoon time slot
          "location": "Pacific Century Tower",
        },
        {
          "time": "04:00 PM - 06:00 PM", // Evening time slot
          "location": "Pacific Century Tower",
        },
      ],
      "availableGMeet": [
        // GMeet means "Google Meet" (online video call)
        {
          "time": "12:00 PM - 01:00 AM", // Time slot for online meeting
        },
      ]
    },
    // Second schedule: October 18, 2025
    {
      "date": "18/10/2025",
      "availableF2F": [
        {
          "time": "10:00 AM - 12:00 PM",
          "location": "Pacific Century Tower",
        },
      ],
    },
    // Third schedule: October 19, 2025
    {
      "date": "19/10/2025",
      "availableF2F": [
        {
          "time": "10:00 AM - 12:00 PM",
          "location": "Pacific Century Tower",
        },
      ],
    },
    // Fourth schedule: October 20, 2025 (has both F2F and GMeet options)
    {
      "date": "20/10/2025",
      "availableF2F": [
        {
          "time": "10:00 AM - 12:00 PM",
          "location": "Pacific Century Tower",
        },
      ],
      "availableGMeet": [
        {
          "time": "12:00 PM - 01:00 AM",
        },
      ]
    },
    // Fifth schedule: October 21, 2025
    {
      "date": "21/10/2025",
      "availableF2F": [
        {
          "time": "10:00 AM - 12:00 PM",
          "location": "Pacific Century Tower",
        },
      ],
      "availableGMeet": [
        {
          "time": "12:00 PM - 01:00 AM",
        },
      ]
    },
    // Sixth schedule: October 22, 2025 (only online meetings)
    {
      "date": "22/10/2025",
      "availableGMeet": [
        {
          "time": "12:00 PM - 01:00 AM",
        },
        {
          "time": "02:00 PM - 04:00 PM",
        },
        {
          "time": "04:00 PM - 06:00 PM",
        },
      ]
    },
    // Seventh schedule: October 29, 2025 (many F2F time slots)
    {
      "date": "29/10/2025",
      "availableF2F": [
        {
          "time": "07:00 AM - 09:00 AM",
          "location": "Pacific Century Tower",
        },
        {
          "time": "09:00 AM - 11:00 AM",
          "location": "Pacific Century Tower",
        },
        {
          "time": "11:00 AM - 01:00 PM",
          "location": "Pacific Century Tower",
        },
        {
          "time": "01:00 PM - 03:00 PM",
          "location": "Pacific Century Tower",
        },
        {
          "time": "03:00 PM - 05:00 PM",
          "location": "Pacific Century Tower",
        },
      ],
    }
  ];

  // This is a sample list of events that will show dots on the calendar
  // (Not really used in the main functionality, just for example)
  // Map<DateTime, List> events = {
  //   DateTime(2025, 10, 2): ['Event 1'], // September 2nd has Event 1
  //   DateTime(2025, 10, 3): ['Event 2'], // September 3rd has Event 2
  //   DateTime(2025, 10, 8): ['Event 3'], // September 8th has Event 3
  //   DateTime(2025, 10, 10): ['Event 4'], // September 10th has Event 4
  //   DateTime(2025, 10, 22): ['Event 5'], // September 22nd has Event 5
  // };

  // This function gets the events for a specific day
  // It returns a list (can be empty if no events)
  //   // Look up the day in the events map, if not found return empty list []
  // List _getEventsForDay(DateTime day) {
  //   return events[DateTime(day.year, day.month, day.day)] ?? [];
  // }

  // This function converts a month number (like 1) into a month name (like "January")
  String _getMonthName(int month) {
    // This is a list of all 12 month names
    const months = [
      'January', // 1
      'February', // 2
      'March', // 3
      'April', // 4
      'May', // 5
      'June', // 6
      'July', // 7
      'August', // 8
      'September', // 9
      'October', // 10
      'November', // 11
      'December' // 12
    ];
    // Get the month name by using month number - 1 (because lists start at 0)
    return months[month - 1];
  }

  // This function finds and returns the schedule for a specific date
  // It returns null if no schedule is found for that date
  Map<String, dynamic>? _getScheduleForDate(DateTime date) {
    // Convert the date to a string format like "17/10/2025"
    String dateStr = '${date.day}/${date.month}/${date.year}';
    try {
      // Search through all availableSchedules to find one that matches this date
      return availableSchedules.firstWhere(
        (schedule) => schedule['date'] == dateStr, // Check if the dates match
        orElse: () => null, // If not found, return null
      );
    } catch (e) {
      // If there's an error, return null
      return null;
    }
  }

  // This function shows a popup dialog when you want to see schedules for a date
  // (Note: This function is not currently being used in the code, but it's here for future use)
  void _showScheduleDialog(DateTime selectedDate) {
    // Get the schedule for the selected date
    final schedule = _getScheduleForDate(selectedDate);

    // Show a dialog (popup window) on the screen
    showDialog(
      context: context, // context is like the "location" in your app
      builder: (BuildContext context) {
        // Return a Dialog widget (the popup box)
        return Dialog(
          // Make the dialog have rounded corners
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          // The content inside the dialog
          child: Container(
            // Set maximum height to 70% of screen height
            constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.7),
            padding: EdgeInsets.all(20), // Add space around the content
            child: Column(
              mainAxisSize: MainAxisSize.min, // Use minimum space needed
              crossAxisAlignment: CrossAxisAlignment.start, // Align left
              children: [
                // Header section with title and close button
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // Space between items
                  children: [
                    // Title text
                    Text(
                      'Available Schedule',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Close button (X)
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () =>
                          Navigator.pop(context), // Close the dialog
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                    ),
                  ],
                ),
                SizedBox(height: 8), // Add vertical space
                // Show the selected date
                Text(
                  '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600], // Gray color
                  ),
                ),
                SizedBox(height: 20), // Add more vertical space

                // Schedule content section
                // If there's no schedule for this date, show a message
                if (schedule == null)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No schedules available for this date',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  )
                // Otherwise, show the schedule
                else
                  // Flexible allows the content to shrink or grow as needed
                  Flexible(
                    // SingleChildScrollView allows scrolling if content is too long
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Show Face-to-face schedules if they exist
                          if (schedule['availableF2F'] != null) ...[
                            // Loop through all F2F schedules and create a card for each
                            ...List.generate(
                              schedule['availableF2F']
                                  .length, // How many F2F schedules
                              (index) {
                                final f2f = schedule['availableF2F']
                                    [index]; // Get this F2F schedule
                                return Padding(
                                  padding: EdgeInsets.only(
                                      bottom: 12), // Space below each card
                                  child: _buildScheduleCard(
                                    icon:
                                        Icons.location_on, // Location pin icon
                                    label: f2f['location'] ??
                                        'Location', // Location name
                                    time: f2f['time'] ?? '', // Time slot
                                    isF2F:
                                        true, // This is a face-to-face meeting
                                  ),
                                );
                              },
                            ),
                          ],

                          // Show Google Meet schedules if they exist
                          if (schedule['availableGMeet'] != null) ...[
                            // Loop through all GMeet schedules and create a card for each
                            ...List.generate(
                              schedule['availableGMeet']
                                  .length, // How many GMeet schedules
                              (index) {
                                final gmeet = schedule['availableGMeet']
                                    [index]; // Get this GMeet schedule
                                return Padding(
                                  padding: EdgeInsets.only(
                                      bottom: 12), // Space below each card
                                  child: _buildScheduleCard(
                                    icon: Icons.videocam, // Video camera icon
                                    label:
                                        'via Google Meet', // Label for online meeting
                                    time: gmeet['time'] ?? '', // Time slot
                                    isF2F:
                                        false, // This is NOT a face-to-face meeting
                                  ),
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // This function builds a schedule card (a box showing schedule information)
  // It needs: an icon, a label (text), time, and whether it's F2F or online
  Widget _buildScheduleCard({
    required IconData icon, // The icon to show
    required String label, // The location or meeting type
    required String time, // The time slot
    required bool isF2F, // true = face-to-face, false = online
  }) {
    return Container(
      // Decoration makes the card look nice
      decoration: BoxDecoration(
        // Add a border around the card
        border: Border.all(
          // If F2F, use yellow border. If online, use gray border
          color: isF2F ? Color(0xFFffc914) : Colors.grey[300]!,
          // If F2F, border is thicker (2), if online, thinner (1)
          width: isF2F ? 2 : 1,
        ),
        // Rounded corners
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(16), // Space inside the card
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Align content to left
        children: [
          // Row showing icon and label (location or "via Google Meet")
          Row(
            children: [
              // The icon (location pin or video camera)
              Icon(
                icon,
                color: Color(0xFF00BCD4), // Cyan/turquoise color
                size: 20,
              ),
              SizedBox(width: 8), // Space between icon and text
              // The label text
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
          SizedBox(height: 8), // Vertical space
          // Show the time slot in big bold text
          Text(
            time,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8), // Vertical space
          // Show "Available" in green
          Text(
            'Available',
            style: TextStyle(
              color: Colors.green,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12), // Vertical space
          // Confirm button that takes full width
          SizedBox(
            width: double.infinity, // Full width
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => OrientationScheduledScreen(
                      time: _selectedAvailableSchedule[
                          'schedule'], // ← Sending time
                      date: _selectedSchedule['date'], // ← Sending date
                      location: _selectedAvailableSchedule['location'] ??
                          'via Google Meet',
                      type:
                          _selectedAvailableSchedule['type'], // ← Sending type
                    ));
              },
              // Style the button
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFffc914), // Yellow background
                foregroundColor: Colors.black, // Black text
                padding:
                    EdgeInsets.symmetric(vertical: 12), // Top/bottom padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Rounded corners
                ),
                elevation: 0, // No shadow
              ),
              child: Text(
                'CONFIRM SCHEDULE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // @override means this is the main build function that creates the screen
  @override
  Widget build(BuildContext context) {
    // Scaffold is the basic structure of a screen (has appBar, body, etc.)
    return Scaffold(
      // AppBar is the top bar of the screen
      appBar: AppBar(
        // Title text shown in the app bar
        title: Text(
          'Schedule Orientation',
          style: TextStyle(
            fontWeight: FontWeight.bold, // Make text bold
          ),
        ),
        backgroundColor: Color(0xFFffc914), // Yellow background
        centerTitle: true, // Put title in the center
        // Style for the back button icon
        iconTheme: IconThemeData(
          size: 30, // Icon size
        ),
        // Make the app bar have rounded bottom corners
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20), // Round bottom-left corner
            bottomRight: Radius.circular(20), // Round bottom-right corner
          ),
        ),
        toolbarHeight: 70, // Make app bar taller
      ),
      // Body is the main content of the screen
      body: SingleChildScrollView(
        // Allows scrolling
        padding: const EdgeInsets.all(16.0), // Space around the content
        child: Column(
          children: [
            // Container holds the calendar
            Container(
              decoration: BoxDecoration(
                // color: Colors.white, (This is commented out, so no background color)
                borderRadius: BorderRadius.circular(16), // Rounded corners
              ),
              // TableCalendar is the calendar widget
              child: TableCalendar(
                // The earliest date you can go back to in the calendar
                firstDay: DateTime.utc(2020, 1, 1),
                // The latest date you can go forward to in the calendar
                lastDay: DateTime.utc(2030, 12, 31),
                // The month/day currently being shown
                focusedDay: _focusedDay,
                // This function tells the calendar which day is selected
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                // This function disables past dates (you can only select today or future)
                enabledDayPredicate: (day) {
                  final today = DateTime.now(); // Get today's date
                  final dateOnly = DateTime(
                      day.year, day.month, day.day); // Remove time part
                  final todayOnly = DateTime(
                      today.year, today.month, today.day); // Remove time part
                  // Return true only if date is today or in the future
                  return dateOnly.isAfter(todayOnly) ||
                      dateOnly.isAtSameMomentAs(todayOnly);
                },
                // This loads events (dots) for each day
                // eventLoader: _getEventsForDay,
                // This function runs when user clicks on a day
                onDaySelected: (selectedDay, focusedDay) {
                  print(
                      'Date clicked: ${selectedDay.day}/${selectedDay.month}/${selectedDay.year}');
                  // Convert the clicked date to a string like "17/10/2025"
                  String clickedDate =
                      '${selectedDay.day}/${selectedDay.month}/${selectedDay.year}';
                  // Find the schedule for the clicked date
                  final selectedSchedule = availableSchedules.firstWhere(
                    (schedule) => schedule["date"] == clickedDate,
                    // If no schedule found, return an empty one
                    orElse: () => {
                      "date": clickedDate,
                      "availableF2F": [],
                      "availableGMeet": []
                    },
                  );
                  // setState tells Flutter to redraw the screen with new data
                  setState(() {
                    _selectedDay = selectedDay; // Update selected day
                    _focusedDay = focusedDay; // Update focused day
                    _selectedSchedule =
                        selectedSchedule; // Update selected schedule
                    _selectedAvailableSchedule =
                        {}; // Clear any previously selected time slot
                  });
                },
                // Show month view (not week view)
                calendarFormat: CalendarFormat.month,
                // Start weeks on Monday (not Sunday)
                startingDayOfWeek: StartingDayOfWeek.monday,

                // Custom calendar builders to customize how things look
                calendarBuilders: CalendarBuilders(
                  // This builds the custom header title (month and year)
                  headerTitleBuilder: (context, day) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Show month name (like "October")
                        Text(
                          '${_getMonthName(day.month)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold, // Bold
                            color: Colors.black,
                          ),
                        ),
                        // Show year (like "2025")
                        Text(
                          '${day.year}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal, // Not bold
                            color: Colors.grey[400], // Light gray
                          ),
                        ),
                      ],
                    );
                  },
                ),
                // Style for the calendar header (top part with arrows)
                headerStyle: HeaderStyle(
                  formatButtonVisible: false, // Hide the format button
                  titleCentered: true, // Center the title
                  // Style for left arrow (previous month button)
                  leftChevronIcon: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey[300]!, // Gray border
                        width: 1.5,
                      ),
                      borderRadius:
                          BorderRadius.circular(12), // Rounded corners
                    ),
                    padding: EdgeInsets.all(8), // Space inside
                    child: Icon(
                      Icons.chevron_left, // Left arrow icon
                      color: Colors.black87,
                      size: 24,
                    ),
                  ),
                  // Style for right arrow (next month button)
                  rightChevronIcon: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey[300]!, // Gray border
                        width: 1.5,
                      ),
                      borderRadius:
                          BorderRadius.circular(12), // Rounded corners
                    ),
                    padding: EdgeInsets.all(8), // Space inside
                    child: Icon(
                      Icons.chevron_right, // Right arrow icon
                      color: Colors.black87,
                      size: 24,
                    ),
                  ),
                  headerPadding:
                      EdgeInsets.symmetric(vertical: 16), // Top/bottom space
                ),

                // Style for day labels at the top (Mon, Tue, Wed, etc.)
                daysOfWeekStyle: DaysOfWeekStyle(
                  // Style for weekday labels (Mon-Fri)
                  weekdayStyle: TextStyle(
                    color: Colors.grey[600], // Gray color
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  // Style for weekend labels (Sat-Sun)
                  weekendStyle: TextStyle(
                    color: Colors.grey[600], // Gray color (same as weekdays)
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                // Style for the calendar day cells (the date numbers)
                calendarStyle: CalendarStyle(
                  // Style for today's date
                  todayDecoration: BoxDecoration(
                    color: Colors.transparent, // No background color
                    shape: BoxShape.circle, // Circle shape
                  ),
                  todayTextStyle: TextStyle(
                    color: Colors.black, // Black text
                    fontSize: 16,
                  ),

                  // Style for the selected date (when user clicks a day)
                  selectedDecoration: BoxDecoration(
                    color: Color(0xFF3ca8ff), // Blue background
                    shape: BoxShape.circle, // Circle shape
                  ),
                  selectedTextStyle: TextStyle(
                    color: Colors.white, // White text
                    fontWeight: FontWeight.bold, // Bold
                    fontSize: 16,
                  ),

                  // Style for regular days
                  defaultTextStyle: TextStyle(
                    color: Colors.black87, // Almost black
                    fontSize: 16,
                  ),
                  // Style for weekend days (Sat-Sun)
                  weekendTextStyle: TextStyle(
                    color: Colors.black87, // Same as regular days
                    fontSize: 16,
                  ),

                  // Style for days from other months (grayed out)
                  outsideTextStyle: TextStyle(
                    color: Colors.grey[400], // Light gray
                    fontSize: 16,
                  ),

                  // Style for event markers (the dots below dates that have events)
                  markerDecoration: BoxDecoration(
                    color: Color(0xFF00BCD4), // Cyan/turquoise dots
                    shape: BoxShape.circle, // Circle dots
                  ),
                  markerSize: 6, // Size of dots
                  markerMargin:
                      EdgeInsets.symmetric(horizontal: 1), // Space between dots
                  markersMaxCount: 3, // Maximum 3 dots per day

                  // Space around each day cell
                  cellMargin: EdgeInsets.all(6),
                  cellPadding: EdgeInsets.all(0),
                ),
              ),
            ),
            SizedBox(height: 20), // Space between calendar and schedule section

            // Available Schedule Section (below the calendar)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Align to left
              children: [
                // "Available Schedule" header text
                Text(
                  'Available Schedule',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8), // Vertical space

                // Show the selected date or "Select a date"
                Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Align(
                    alignment:
                        Alignment.centerLeft, // Align to the start (left)
                    child: Text(
                      _selectedSchedule.isNotEmpty
                          ? '${_selectedSchedule['date']} ' // Show the date
                          : 'Select a date', // Show this if no date selected
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                // Only show schedule cards if a date is selected
                if (_selectedSchedule.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Check if there are Face-to-Face schedules available
                      if (_selectedSchedule['availableF2F']?.isNotEmpty ??
                          false)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 8), // Vertical space
                            // Loop through all F2F schedules and create clickable cards
                            ..._selectedSchedule['availableF2F']
                                .asMap() // Convert to map to get index
                                .entries // Get key-value pairs (index and schedule)
                                .map<Widget>((entry) {
                              final int index =
                                  entry.key; // The index (0, 1, 2, etc.)
                              final schedule = entry.value; // The schedule data
                              // GestureDetector makes the card clickable
                              return GestureDetector(
                                onTap: () {
                                  print('index: $index');
                                  // When user taps, update the selected schedule
                                  setState(() {
                                    _selectedAvailableSchedule = {
                                      'index': index, // Which card was clicked
                                      'schedule': schedule['time'], // The time
                                      'location':
                                          schedule['location'], // The location
                                      'type': 'F2F', // Face-to-face type
                                    };
                                  });
                                },
                                // Container is the card itself
                                child: Container(
                                  margin: EdgeInsets.only(
                                      bottom: 10), // Space below card
                                  // Card border
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      // If this card is selected, yellow border. Otherwise gray
                                      color:
                                          _selectedAvailableSchedule['type'] ==
                                                      'F2F' &&
                                                  _selectedAvailableSchedule[
                                                          'index'] ==
                                                      index
                                              ? Color(0xFFffc914) // Yellow
                                              : Color.fromARGB(
                                                  255, 103, 109, 109), // Gray
                                      width: 2, // Border thickness
                                    ),
                                    borderRadius: BorderRadius.circular(
                                        12), // Rounded corners
                                  ),
                                  padding:
                                      EdgeInsets.all(16), // Space inside card
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start, // Align left
                                    children: [
                                      // Row with location icon and text
                                      Row(
                                        children: [
                                          Icon(
                                            Icons
                                                .location_on, // Location pin icon
                                            color:
                                                Color(0xFF00BCD4), // Cyan color
                                            size: 20,
                                          ),
                                          SizedBox(
                                              width:
                                                  8), // Space between icon and text
                                          Text(
                                            schedule[
                                                'location'], // Location name
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8), // Vertical space
                                      // Show the time in big bold text
                                      Text(
                                        schedule['time'],
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 8), // Vertical space
                                      // Show "Available" in green
                                      Text(
                                        'Available',
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 12), // Vertical space
                                      // Only show button if THIS card is selected
                                      if (_selectedAvailableSchedule['type'] ==
                                              'F2F' &&
                                          _selectedAvailableSchedule['index'] ==
                                              index)
                                        SizedBox(
                                          width: double
                                              .infinity, // Full width button
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          OrientationScheduledScreen(
                                                            time: _selectedAvailableSchedule[
                                                                    'schedule'] ??
                                                                "",
                                                            date: _selectedSchedule[
                                                                    'date'] ??
                                                                "",
                                                            location: _selectedAvailableSchedule[
                                                                    'location'] ??
                                                                'via Google Meet',
                                                            type: _selectedAvailableSchedule[
                                                                    'type'] ??
                                                                "",
                                                          )));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Color(
                                                  0xFFffc914), // Yellow background
                                              foregroundColor:
                                                  Colors.black, // Black text
                                              padding: EdgeInsets.symmetric(
                                                  vertical:
                                                      14), // Top/bottom padding
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8), // Rounded corners
                                              ),
                                              elevation: 0, // No shadow
                                            ),
                                            child: Text(
                                              'CONFIRM SCHEDULE',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(), // Convert to list
                            SizedBox(height: 16), // Vertical space
                          ],
                        ),
                      // Check if there are Google Meet (online) schedules available
                      if (_selectedSchedule['availableGMeet']?.isNotEmpty ??
                          false)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // "Google Meet" section header
                            Text(
                              'Google Meet',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8), // Vertical space
                            // Loop through all Google Meet schedules and create clickable cards
                            ..._selectedSchedule['availableGMeet']
                                .asMap() // Convert to map to get index
                                .entries // Get key-value pairs (index and schedule)
                                .map<Widget>((entry) {
                              final int index =
                                  entry.key; // The index (0, 1, 2, etc.)
                              final schedule = entry.value; // The schedule data
                              // GestureDetector makes the card clickable
                              return GestureDetector(
                                onTap: () {
                                  // When user taps, update the selected schedule
                                  setState(() {
                                    _selectedAvailableSchedule = {
                                      'index': index, // Which card was clicked
                                      'schedule': schedule['time'], // The time
                                      'type': 'GMeet', // Google Meet type
                                    };
                                  });
                                },
                                // Container is the card itself
                                child: Container(
                                  margin: EdgeInsets.only(
                                      bottom: 10), // Space below card
                                  // Card border
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      // If this card is selected, yellow border. Otherwise gray
                                      color:
                                          _selectedAvailableSchedule['type'] ==
                                                      'GMeet' &&
                                                  _selectedAvailableSchedule[
                                                          'index'] ==
                                                      index
                                              ? Color(0xFFffc914) // Yellow
                                              : Color.fromARGB(
                                                  255, 103, 109, 109), // Gray
                                      width: 2, // Border thickness
                                    ),
                                    borderRadius: BorderRadius.circular(
                                        12), // Rounded corners
                                  ),
                                  padding:
                                      EdgeInsets.all(16), // Space inside card
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start, // Align left
                                    children: [
                                      // Row with icon and "via Google Meet" text
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.location_on, // Icon
                                            color:
                                                Color(0xFF00BCD4), // Cyan color
                                            size: 20,
                                          ),
                                          SizedBox(
                                              width:
                                                  8), // Space between icon and text
                                          Text(
                                            'via Google Meet', // Label for online meeting
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8), // Vertical space
                                      // Show the time in big bold text
                                      Text(
                                        schedule['time'],
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 8), // Vertical space
                                      // Show "Available" in green
                                      Text(
                                        'Available',
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 12), // Vertical space
                                      // Only show button if THIS card is selected
                                      if (_selectedAvailableSchedule['type'] ==
                                              'GMeet' &&
                                          _selectedAvailableSchedule['index'] ==
                                              index)
                                        SizedBox(
                                          width: double
                                              .infinity, // Full width button
                                          child: ElevatedButton(
                                            onPressed: () {
                                              // Handle confirm schedule - you can add logic here
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          OrientationScheduledScreen(
                                                            time: _selectedAvailableSchedule[
                                                                    'schedule'] ??
                                                                "",
                                                            date: _selectedSchedule[
                                                                    'date'] ??
                                                                "",
                                                            location: _selectedAvailableSchedule[
                                                                    'location'] ??
                                                                'via Google Meet',
                                                            type: _selectedAvailableSchedule[
                                                                    'type'] ??
                                                                "",
                                                          )));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Color(
                                                  0xFFffc914), // Yellow background
                                              foregroundColor:
                                                  Colors.black, // Black text
                                              padding: EdgeInsets.symmetric(
                                                  vertical:
                                                      14), // Top/bottom padding
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8), // Rounded corners
                                              ),
                                              elevation: 0, // No shadow
                                            ),
                                            child: Text(
                                              'CONFIRM SCHEDULE',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(), // Convert to list
                            SizedBox(height: 16), // Vertical space
                          ],
                        ),
                      // Add extra space at bottom so content doesn't get cut off
                      const SizedBox(height: 100),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// End of file - This completes the ScheduleOrientationScreen!
