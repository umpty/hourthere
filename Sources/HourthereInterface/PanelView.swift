import HourthereCore
package import SwiftUI

/// The time at home and in all places, now or at another moment.
package struct PanelView: View {
  @Bindable private var model: ClockModel
  private let actions: PanelActions

  package init(model: ClockModel, actions: PanelActions) {
    self.model = model
    self.actions = actions
  }

  package var body: some View {
    VStack(spacing: 0) {
      RowView(row: model.homeRow, model: model)
      Divider()
      places
      Divider()
      if !model.rows.isEmpty {
        planner
        Divider()
      }
      footer
    }
    .frame(width: model.hasLongTimes ? Theme.Size.widePanel : Theme.Size.panel)
    .onChange(of: model.copied) {
      if model.copied != nil { AccessibilityNotification.Announcement("Copied").post() }
    }
    .environment(\.locale, model.style.locale)
    .environment(\.timeZone, model.home)
  }

  @ViewBuilder private var places: some View {
    let rows = model.rows
    if rows.isEmpty {
      Button("Add Place…", action: actions.add).keyboardShortcut(.defaultAction)
        .padding(Theme.Space.large)
    } else if rows.count > Theme.Size.mostRows {
      ScrollView { list(rows) }
        .frame(height: CGFloat(Theme.Size.mostRows) * Theme.Size.row)
    } else {
      list(rows)
    }
  }

  private func list(_ rows: [ClockModel.Row]) -> some View {
    VStack(spacing: 0) { ForEach(rows) { RowView(row: $0, model: model) } }
      .padding(.vertical, Theme.Space.tiny)
  }

  private var planner: some View {
    VStack(spacing: Theme.Space.small) {
      HStack(spacing: Theme.Space.small) {
        DatePicker(
          "Time here", selection: Binding(get: { model.moment }, set: model.choose),
          in: ClockModel.choices, displayedComponents: [.date, .hourAndMinute]
        )
        .datePickerStyle(.stepperField).labelsHidden().fixedSize()
        Spacer(minLength: 0)
        Button("Now", action: model.returnToNow).disabled(model.chosen == nil)
      }
      .frame(height: Theme.Size.control)
      QuarterSlider(
        value: $model.quarter, last: model.day.lastQuarter,
        spoken: model.style.time(model.moment, in: model.home), move: model.move(byQuarters:)
      )
      .frame(height: Theme.Size.control)
    }
    .padding(.horizontal, Theme.Space.large)
    .padding(.vertical, Theme.Space.medium)
  }

  private var footer: some View {
    HStack(spacing: Theme.Space.small) {
      Button(action: model.copyAll) {
        // Both labels take their room, so that the button keeps its width.
        ZStack {
          Text("Copy All").opacity(model.copied == "" ? 0 : 1)
          Text("Copied").opacity(model.copied == "" ? 1 : 0)
        }
      }
      .accessibilityLabel(model.copied == "" ? "Copied" : "Copy All")
      .disabled(model.rows.isEmpty)
      Spacer(minLength: 0)
      Button("Settings…", action: actions.settings)
      Button("Quit", action: actions.quit)
    }
    .frame(height: Theme.Size.control)
    .padding(.horizontal, Theme.Space.large)
    .padding(.vertical, Theme.Space.medium)
  }
}

/// What the panel asks of the application.
package struct PanelActions {
  let add: () -> Void
  let settings: () -> Void
  let quit: () -> Void

  package init(
    add: @escaping () -> Void, settings: @escaping () -> Void, quit: @escaping () -> Void
  ) {
    self.add = add
    self.settings = settings
    self.quit = quit
  }
}

private struct RowView: View {
  let row: ClockModel.Row
  let model: ClockModel

  private var isCopied: Bool { model.copied == row.id }
  private var note: String? {
    row.isHome ? "Here" : row.place.hasOwnLabel ? row.place.city : nil
  }

  var body: some View {
    HStack(spacing: Theme.Space.small) {
      VStack(alignment: .leading, spacing: 2) {
        // A long label leaves no room for the city, and half a name says nothing.
        ViewThatFits(in: .horizontal) {
          if let note {
            HStack(alignment: .firstTextBaseline, spacing: Theme.Space.small) {
              Text(row.place.title).font(Theme.Face.title)
              Text(note).font(Theme.Face.detail).foregroundStyle(.secondary)
            }
          }
          Text(row.place.title).font(Theme.Face.title)
        }
        Text(row.detail).font(Theme.Face.detail).foregroundStyle(.secondary)
        if let shift = row.shift {
          Text(shift).font(Theme.Face.detail).foregroundStyle(.secondary)
        }
      }
      .lineLimit(1)
      .help(row.place.fullName)
      Spacer(minLength: Theme.Space.small)
      // The day has a column of its own, so that all times end on one line.
      HStack(alignment: .top, spacing: 2) {
        Text(row.time).font(Theme.Face.time).fixedSize()
        Text(Words.dayMark(row.days))
          .font(Theme.Face.detail).foregroundStyle(.secondary)
          .frame(width: Theme.Size.dayColumn, alignment: .leading)
          .accessibilityLabel(Words.spokenDay(row.days) ?? "")
      }
      Button("Copy", systemImage: isCopied ? "checkmark" : "doc.on.doc") { model.copy(row) }
        .labelStyle(.iconOnly).buttonStyle(.borderless)
        .frame(width: Theme.Size.control, height: Theme.Size.control)
        .disabled(row.message == nil)
        .help("Copy")
        .accessibilityLabel(isCopied ? "Copied" : "Copy \(row.place.title)")
    }
    .padding(.leading, Theme.Space.large)
    .padding(.trailing, Theme.Space.medium)
    .padding(.vertical, Theme.Space.tiny)
    .frame(minHeight: Theme.Size.row)
    .contextMenu { Button("Copy") { model.copy(row) }.disabled(row.message == nil) }
    .accessibilityElement(children: .contain)
  }
}
