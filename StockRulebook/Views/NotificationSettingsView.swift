//
//  NotificationSettingsView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import SwiftUI

struct NotificationSettingsView: View {
    @Environment(\.dismiss) var dismiss
    @State private var schedules: [NotificationSchedule] = []
    @State private var selectedSchedule: NotificationSchedule?
    @State private var showEditSchedule = false
    @State private var showAddNotification = false

    var body: some View {
        NavigationView {
            List {
                ForEach($schedules) { $schedule in
                    NotificationScheduleRow(
                        schedule: $schedule,
                        onTap: {
                            selectedSchedule = schedule
                            showEditSchedule = true
                        },
                        onDelete: {
                            schedules.removeAll { $0.id == schedule.id }
                        }
                    )
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle(NSLocalizedString("通知設定", comment: ""))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.gray)
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddNotification = true }) {
                        Image(systemName: "plus")
                            .foregroundColor(.blue)
                    }
                }
            }
            .onAppear {
                schedules = NotificationManager.shared.loadSchedules()
            }
            .onChange(of: schedules) { newSchedules in
                NotificationManager.shared.saveSchedules(newSchedules)
            }
            .sheet(item: $selectedSchedule) { schedule in
                if let index = schedules.firstIndex(where: { $0.id == schedule.id }) {
                    NotificationScheduleEditView(schedule: $schedules[index])
                }
            }
            .sheet(isPresented: $showAddNotification) {
                AddNotificationView { newSchedule in
                    schedules.append(newSchedule)
                }
            }
        }
    }
}

struct NotificationScheduleRow: View {
    @Binding var schedule: NotificationSchedule
    let onTap: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            Button(action: onTap) {
                HStack(spacing: 16) {
                    // Icon
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.1))
                            .frame(width: 48, height: 48)

                        if let type = schedule.notificationType {
                            Image(systemName: type.icon)
                                .font(.system(size: 20))
                                .foregroundColor(.blue)
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 8) {
                            Text(schedule.notificationType?.localizedName ?? schedule.type)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)

                            if schedule.isEnabled {
                                HStack(spacing: 4) {
                                    Image(systemName: "pin.fill")
                                        .font(.system(size: 10))
                                        .foregroundColor(.orange)

                                    Text(NSLocalizedString("重要ルール", comment: ""))
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(.orange)
                                }
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.1))
                                .cornerRadius(6)
                            }
                        }

                        HStack(spacing: 4) {
                            Text(schedule.timeString)
                                .font(.system(size: 14))
                                .foregroundColor(.gray)

                            Text("•")
                                .foregroundColor(.gray.opacity(0.5))

                            Text(schedule.notificationFrequency?.localizedName ?? schedule.frequency)
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }
                    }

                    Spacer()
                }
                .padding(.vertical, 8)
            }
            .buttonStyle(PlainButtonStyle())

            Button(action: onDelete) {
                Image(systemName: "trash")
                    .font(.system(size: 18))
                    .foregroundColor(.red)
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
}

struct NotificationScheduleEditView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var schedule: NotificationSchedule
    @State private var selectedHour: Int
    @State private var selectedMinute: Int
    @State private var selectedFrequency: NotificationFrequency
    @State private var customMessage: String
    @State private var selectedWeekday: Int
    @State private var selectedDayOfMonth: Int

    init(schedule: Binding<NotificationSchedule>) {
        self._schedule = schedule
        self._selectedHour = State(initialValue: schedule.wrappedValue.hour)
        self._selectedMinute = State(initialValue: schedule.wrappedValue.minute)
        self._selectedFrequency = State(initialValue: schedule.wrappedValue.notificationFrequency ?? .daily)
        self._customMessage = State(initialValue: schedule.wrappedValue.customMessage ?? "")
        self._selectedWeekday = State(initialValue: schedule.wrappedValue.weekday ?? 1)
        self._selectedDayOfMonth = State(initialValue: schedule.wrappedValue.dayOfMonth ?? 1)
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(NSLocalizedString("時間", comment: ""))) {
                    HStack {
                        Picker(NSLocalizedString("時", comment: ""), selection: $selectedHour) {
                            ForEach(0..<24, id: \.self) { hour in
                                Text("\(hour)").tag(hour)
                            }
                        }
                        .pickerStyle(.wheel)

                        Picker(NSLocalizedString("分", comment: ""), selection: $selectedMinute) {
                            ForEach([0, 15, 30, 45], id: \.self) { minute in
                                Text(String(format: "%02d", minute)).tag(minute)
                            }
                        }
                        .pickerStyle(.wheel)
                    }
                    .frame(height: 150)
                }

                Section(header: Text(NSLocalizedString("頻度", comment: ""))) {
                    Picker(NSLocalizedString("頻度", comment: ""), selection: $selectedFrequency) {
                        ForEach(NotificationFrequency.allCases, id: \.self) { frequency in
                            Text(frequency.localizedName).tag(frequency)
                        }
                    }
                    .pickerStyle(.segmented)

                    if selectedFrequency == .weekly {
                        Picker(NSLocalizedString("曜日", comment: ""), selection: $selectedWeekday) {
                            Text(NSLocalizedString("日曜日", comment: "")).tag(1)
                            Text(NSLocalizedString("月曜日", comment: "")).tag(2)
                            Text(NSLocalizedString("火曜日", comment: "")).tag(3)
                            Text(NSLocalizedString("水曜日", comment: "")).tag(4)
                            Text(NSLocalizedString("木曜日", comment: "")).tag(5)
                            Text(NSLocalizedString("金曜日", comment: "")).tag(6)
                            Text(NSLocalizedString("土曜日", comment: "")).tag(7)
                        }
                    }

                    if selectedFrequency == .monthly {
                        Picker(NSLocalizedString("日", comment: ""), selection: $selectedDayOfMonth) {
                            ForEach(1...31, id: \.self) { day in
                                Text(NSLocalizedString("\\(day)日", comment: "").replacingOccurrences(of: "\\(day)", with: "\(day)")).tag(day)
                            }
                        }
                    }
                }

                Section(header: Text(NSLocalizedString("通知メッセージ", comment: ""))) {
                    TextField(
                        schedule.notificationType?.defaultMessage ?? "",
                        text: $customMessage
                    )
                    .font(.system(size: 15))
                }
            }
            .navigationTitle(schedule.type)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(NSLocalizedString("キャンセル", comment: "")) {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(NSLocalizedString("保存", comment: "")) {
                        saveChanges()
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private func saveChanges() {
        schedule.hour = selectedHour
        schedule.minute = selectedMinute
        schedule.frequency = selectedFrequency.rawValue
        schedule.customMessage = customMessage.isEmpty ? nil : customMessage
        schedule.weekday = selectedFrequency == .weekly ? selectedWeekday : nil
        schedule.dayOfMonth = selectedFrequency == .monthly ? selectedDayOfMonth : nil
    }
}

struct AddNotificationView: View {
    @Environment(\.dismiss) var dismiss
    let onAdd: (NotificationSchedule) -> Void

    var body: some View {
        NavigationView {
            List {
                ForEach(NotificationType.allCases, id: \.self) { type in
                    Button(action: {
                        let newSchedule = NotificationSchedule(
                            type: type.rawValue,
                            isEnabled: false,
                            frequency: NotificationFrequency.daily.rawValue,
                            hour: 19,
                            minute: 0
                        )
                        onAdd(newSchedule)
                        dismiss()
                    }) {
                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(Color.blue.opacity(0.1))
                                    .frame(width: 48, height: 48)

                                Image(systemName: type.icon)
                                    .font(.system(size: 20))
                                    .foregroundColor(.blue)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(type.localizedName)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)

                                Text(type.defaultMessage)
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                                .foregroundColor(.gray.opacity(0.4))
                        }
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle(NSLocalizedString("通知を追加", comment: ""))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(NSLocalizedString("キャンセル", comment: "")) {
                        dismiss()
                    }
                }
            }
        }
    }
}
