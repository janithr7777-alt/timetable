# App Blueprint

## App: MyTimeTable7

### Overview
A modern Android timetable application with a dark theme and liquid-glass UI. The app helps users manage their weekly class schedules with smooth animations, soft shadows, and rounded corners for a premium feel.

### Navigation
The app uses a bottom navigation bar for the main sections:
- **Weekly View (Home):** The main screen for viewing the weekly schedule.
- **Teachers:** A directory of all teachers.
- **Subjects:** A list of all subjects.
- **Alarms:** Manage alarms for classes.
- **Notes:** A section for special notes.
- **Settings:** App configuration and customization.

### Features

#### Weekly View (Main Screen)
- **Sticky Liquid-Glass Header:** Contains year and month selectors.
- **Week Selector Bar:** A rounded oval bar divided into five segments (Week 1 to Week 5), with the selected week highlighted.
- **Scrollable Day Cards:**
    - Each day of the week is displayed in its own rounded, curved container with a glass blur effect.
    - Each card shows the day name and date.
- **Class Cards:**
    - Inside each day card, individual classes are shown in rounded sub-boxes.
    - Displays time range, teacher name, and class title.
    - **Action Buttons:** Tick (✔) and wrong (✖) buttons to mark class status.
    - **Persistence:** Class status is saved automatically.

#### Floating Action Button (+)
- Opens a bottom sheet menu with a liquid-glass style and animated expansion.
- **Menu Options:**
    - New Class
    - New Homework
    - New Alarm
    - New Note
    - New Teacher
    - New Subject
- **New Class Form:**
    - A clean form to add a new class.
    - **Fields:** Select subject, select teacher, start/end time.
    - **Frequency:** Choose between a one-time class (with date selection) or a weekly recurring class (selecting days of the week).

#### Teachers Page
- Displays a grid or list of teacher profile cards.
- **Teacher Card:** Shows a circular profile image placeholder, teacher name, subject, and contact notes.
- **Detailed Profile:** Tapping a teacher opens a detailed page with their class history and weekly schedule.

#### Alarms Page
- Shows a list of upcoming alarms linked to classes.
- Alarms integrate with the device’s system alarm service.
- Displays the active/inactive status for each alarm.

#### Settings Page
- **Card-Based Layout:** Settings are organized into sections on liquid-glass cards.
- **Options:**
    - **Background Color Selector:** A color wheel to customize the app's background.
    - **Notification Settings:** Configure app notifications.
    - **Dark Mode Toggle:** Switch between dark and light themes.
    - **Data Reset:** Option to reset all app data.

### Design and Style
- **Theme:** Dark theme with a liquid-glass UI (blur and transparency).
- **Layout:** Mobile-first, responsive, and visually consistent with clean spacing.
- **Components:** Curved cards, soft shadows, rounded corners, and smooth transitions.
- **Typography:** Modern, readable font (e.g., 'Inter' or similar).
- **Iconography:** Minimalist and consistent icons.
- **Overall Feel:** Modern, premium, and intuitive.

## Current Plan
1.  **Update Navigation:** Switch from a hamburger menu to a bottom navigation bar.
2.  **Implement Liquid-Glass UI:** Integrate a glassmorphism package and apply the effect to headers, cards, and menus.
3.  **Redesign Weekly View:**
    - Create the sticky glass header.
    - Implement the new segmented week selector.
    - Group classes by day and display them in nested day/class cards.
4.  **Implement FAB and Bottom Sheet:** Create the floating action button that opens the styled bottom sheet with new options.
5.  **Develop New Pages:** Build the structure for the Teachers, Subjects, Alarms, Notes, and Settings pages with the new design.
6.  **Refine UI/UX:** Add animations, shadows, and ensure the layout is responsive and polished.
