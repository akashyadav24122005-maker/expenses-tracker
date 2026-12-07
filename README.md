# Expenses Tracker 💸

A clean Flutter application for logging daily expenses, organizing them by category, and visualizing spending with per-user local storage and Firebase Authentication.

## 🚀 Features

### 🔐 Authentication & User Isolation
* **Email & Password Auth:** Sign up, log in, and reset forgotten passwords via Firebase Authentication.
* **Per-User Storage:** Each signed-in user gets an isolated local Hive box keyed by their hex-encoded Firebase UID, so records are never shared or exposed across accounts.
* **Session Management:** `AuthGate` and `UserSession` automatically open the active user's storage box on login and close it safely on logout or account switch.

### 🏠 Home (Expense Report)
* **Add Expense Screen:** Tap **Add Expense** to open a dedicated full-screen form and log an expense with title, amount (`₹`), date, and category.
* **Input Validation:** Empty titles, invalid or non-positive amounts, and missing dates are caught with a custom rounded validation dialog before saving.
* **Swipe to Delete + Undo:** Swipe an expense card left or right to delete it and restore it immediately from the snackbar **Undo** action.
* **Live List:** Updates automatically (newest first) whenever expenses change, with no manual refresh.
* **Empty State:** Displays a friendly prompt and illustration when no expenses exist yet.

### 📊 Manager Dashboard
* **Donut Chart Overview:** Custom-painted donut chart displaying total spend alongside percentage shares for each category.
* **Category Breakdown:** Summary cards for **Total Amount**, **Food Amount**, **Work Amount**, **Travel Amount**, and **Other Amount**.

### ⚙️ Settings
* **Account Profile Card:** Displays the signed-in user's name and email, with a rounded **Account** details dialog.
* **Help & About:** Built-in `HelpScreen` and `AboutScreen` pages explaining how to use the app and its features.
* **Logout Confirmation:** Custom rounded confirmation dialog to safely sign out of Firebase Auth.
* **Light & Dark Themes:** Automatically follows the system theme (`ThemeMode.system`, Material 3).

## 🛠️ Tech Stack

* **Framework:** Flutter (Dart `^3.11.0`), Material 3
* **Authentication:** [firebase_core](https://pub.dev/packages/firebase_core), [firebase_auth](https://pub.dev/packages/firebase_auth)
* **Local Database:** [Hive](https://pub.dev/packages/hive) via [hive_flutter](https://pub.dev/packages/hive_flutter) & [path_provider](https://pub.dev/packages/path_provider)
* **Date Formatting:** [intl](https://pub.dev/packages/intl)
* **Unique IDs:** [uuid](https://pub.dev/packages/uuid)
* **Code Generation & Tooling:** `hive_generator`, `build_runner`, `flutter_launcher_icons`, `flutter_lints`

## 🧠 Core Architecture Highlights

### Isolated Repository & Reactive UI
`ExpenseRepository` encapsulates all Hive operations for a single user (`expenses_<hex-uid>`), serializing `open` and `close` calls through an internal async queue. The Home and Manager tabs wrap `repository.listenable` in a `ValueListenableBuilder`, so adding, deleting, or restoring an expense rebuilds the UI automatically without an external state-management library.

### Typed Local Storage
`Expense` extends `HiveObject` and `Category` is a Hive-registered enum, each with a fixed `typeId` and `@HiveField` indexes. Adapters are registered once in `main()` before `AuthGate` opens the user's box.
* **Safe Schema Changes:** Never reuse or renumber an existing `@HiveField` index, or previously saved data will break. Always add new fields with a new index.

### Undo Without Data Loss
On delete, the expense's Hive key and object are kept in memory, and tapping **Undo** in the snackbar calls `repository.restore(key, expense)` (`put(key, expense)`), restoring the record under its original key.

## 📁 Project Structure

```text
lib/
├── main.dart                               # Entry point, Firebase & Hive init, light/dark themes
├── firebase_options.dart                   # Generated Firebase configuration
├── data/
│   └── expense_repository.dart             # Per-user Hive box management & CRUD operations
├── models/
│   ├── expense.dart                        # Expense model + Category enum
│   └── expense.g.dart                      # Generated Hive type adapters
├── pages/
│   ├── auth_page/
│   │   ├── auth_gate.dart                  # Auth state listener & UserSession lifecycle
│   │   ├── auth_widgets.dart               # Shared auth UI components & validators
│   │   ├── login_screen.dart               # Email/password login
│   │   ├── signup_screen.dart              # Account registration
│   │   └── forget_password_screen.dart     # Password reset flow
│   ├── dashboard_screen/
│   │   └── expenses.dart                   # Main scaffold, bottom nav, Home tab
│   ├── manager_page/
│   │   └── details_screen.dart             # Manager tab: donut chart & category totals
│   └── setting_page/
│       └── setting_screen.dart             # Settings tab
├── setting_inside/
│   ├── help.dart                           # Help guide screen
│   └── about.dart                          # About screen
├── dialogs_box/
│   ├── expense_dialogs/
│   │   └── invalid_input_dialog.dart       # Add-expense validation dialog
│   └── setting_dialogs/
│       ├── account_dialog.dart             # Account details dialog
│       └── logout_dialog.dart              # Logout confirmation dialog
└── widget/
    ├── new_expense.dart                    # Full-screen Add Expense form
    ├── expenses_list.dart                  # Swipeable expense list
    ├── expenses_item.dart                  # Single expense card
    └── setting_widgets/
        ├── profile_card.dart               # User profile card
        ├── setting_menu_tile.dart          # Settings option card
        └── rounded_action_dialog.dart      # Shared rounded dialog container
```

## 💻 Getting Started

### Prerequisites
* Flutter SDK (Latest Stable)
* Android Studio / VS Code
* Configured Firebase project (`lib/firebase_options.dart`)
* An emulator or physical device

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/akashyadav24122005-maker/expenses-tracker.git
   cd expenses-tracker
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## 🐛 Regenerating Hive Adapters
If you edit `lib/models/expense.dart` (add a field or category), regenerate the adapters:
```bash
dart run build_runner build --delete-conflicting-outputs
```
This rewrites `expense.g.dart`. If the app crashes on launch after a model change, clear the app's data or uninstall it to remove outdated local Hive boxes.

## 👤 Author
**Akash Yadav**
