package import HourthereCore
package import SwiftUI

/// The changes of the list of places. Each can be undone.
package final class PlacesModel {
  package let clock: ClockModel
  package let undo = UndoManager()

  package init(clock: ClockModel) { self.clock = clock }

  package var places: [Place] { clock.preferences.places }
  package var isFull: Bool { places.count >= PreferencesStore.mostPlaces }

  package func add(_ entry: CityCatalog.Entry) {
    guard !isFull else { return }
    change("Add Place") { $0.append(entry.place) }
  }

  package func remove(_ ids: Set<Place.ID>) {
    change("Remove Place") { $0.removeAll { ids.contains($0.id) } }
  }

  package func lead(_ id: Place.ID, with lead: Place.Lead) {
    change("Change Label") { places in
      guard let index = places.firstIndex(where: { $0.id == id }) else { return }
      places[index] = places[index].leading(with: lead)
    }
  }

  package func label(_ id: Place.ID, _ text: String) {
    change("Change Label") { places in
      guard let index = places.firstIndex(where: { $0.id == id }) else { return }
      places[index] = places[index].labelled(text)
    }
  }

  package func setInMenuBar(_ id: Place.ID, _ isIn: Bool) {
    change("Change Menu Bar") { places in
      guard let index = places.firstIndex(where: { $0.id == id }) else { return }
      places[index].isInMenuBar = isIn
    }
  }

  package func move(_ id: Place.ID, to target: Int) {
    change("Move Place") { places in
      guard let index = places.firstIndex(where: { $0.id == id }) else { return }
      places.move(fromOffsets: [index], toOffset: min(max(target, 0), places.count))
    }
  }

  package func moveUp(_ id: Place.ID) {
    guard let index = places.firstIndex(where: { $0.id == id }), index > 0 else { return }
    move(id, to: index - 1)
  }

  package func moveDown(_ id: Place.ID) {
    guard let index = places.firstIndex(where: { $0.id == id }) else { return }
    move(id, to: index + 2)
  }

  private func change(_ name: String, _ body: (inout [Place]) -> Void) {
    var next = places
    body(&next)
    set(next, name)
  }

  private func set(_ next: [Place], _ name: String) {
    let before = places
    guard next != before else { return }
    clock.store.update { $0.places = next }
    undo.registerUndo(withTarget: self) { target in
      MainActor.assumeIsolated { target.set(before, name) }
    }
    undo.setActionName(name)
  }
}

/// Whether the search for a new place is open.
@Observable
package final class Adding {
  package var isOpen = false
  package init() {}
}

package struct PlacesView: View {
  private let model: PlacesModel
  @Bindable private var adding: Adding
  @State private var selection: Set<Place.ID> = []

  package init(model: PlacesModel, adding: Adding) {
    self.model = model
    self.adding = adding
  }

  package var body: some View {
    VStack(spacing: 0) {
      Table(of: Place.self, selection: $selection) {
        TableColumn("Place") { place in
          Text(place.zone == nil ? "\(place.fullName): unknown time zone" : place.fullName)
            .lineLimit(1).truncationMode(.tail).help(place.zoneName)
        }
        TableColumn("Label") { place in LeadPicker(place: place, model: model) }
          .width(Theme.Size.leadColumn)
        TableColumn("Own Text") { place in
          if place.lead == .own { LabelField(place: place, model: model) }
        }
        .width(Theme.Size.labelColumn)
        TableColumn("Menu Bar") { place in
          Toggle(
            "\(place.title) in menu bar",
            isOn: Binding(
              get: { place.isInMenuBar }, set: { model.setInMenuBar(place.id, $0) })
          )
          .labelsHidden().toggleStyle(.checkbox)
        }
        .width(Theme.Size.switchColumn)
      } rows: {
        ForEach(model.places) { place in TableRow(place).draggable(place.id.uuidString) }
          .dropDestination(for: String.self) { offset, items in
            if let id = items.first.flatMap(UUID.init) { model.move(id, to: offset) }
          }
      }
      .contextMenu(forSelectionType: Place.ID.self) { ids in
        if ids.count == 1, let id = ids.first {
          Button("Move Up") { model.moveUp(id) }
          Button("Move Down") { model.moveDown(id) }
        }
        if !ids.isEmpty { Button("Remove") { remove(ids) } }
      }
      .onDeleteCommand { remove(selection) }
      Divider()
      bar
    }
    .frame(width: Theme.Size.settings.width, height: Theme.Size.settings.height)
  }

  private var only: Place.ID? { selection.count == 1 ? selection.first : nil }

  private var bar: some View {
    HStack(spacing: Theme.Space.tiny) {
      button("Add Place", "plus") { adding.isOpen = true }
        .disabled(model.isFull)
        .keyboardShortcut("n")
        .popover(isPresented: $adding.isOpen, arrowEdge: .top) {
          AddView(clock: model.clock) { entry in
            model.add(entry)
            adding.isOpen = false
          }
        }
      button("Remove", "minus") { remove(selection) }.disabled(selection.isEmpty)
      Spacer()
      button("Move Up", "chevron.up") { if let only { model.moveUp(only) } }
        .disabled(only == nil || only == model.places.first?.id)
        .keyboardShortcut(.upArrow, modifiers: [.command, .option])
      button("Move Down", "chevron.down") { if let only { model.moveDown(only) } }
        .disabled(only == nil || only == model.places.last?.id)
        .keyboardShortcut(.downArrow, modifiers: [.command, .option])
    }
    .buttonStyle(.borderless)
    .padding(.horizontal, Theme.Space.small)
    .padding(.vertical, Theme.Space.tiny)
  }

  private func button(
    _ label: String, _ symbol: String, _ action: @escaping () -> Void
  ) -> some View {
    Button(action: action) {
      Image(systemName: symbol).frame(width: Theme.Size.control, height: Theme.Size.control)
        .contentShape(.rect)
    }
    .accessibilityLabel(label).help(label)
  }

  private func remove(_ ids: Set<Place.ID>) {
    model.remove(ids)
    selection.subtract(ids)
  }
}

/// What stands before the time in the menu bar.
private struct LeadPicker: View {
  let place: Place
  let model: PlacesModel

  var body: some View {
    Picker(
      "Label of \(place.city)",
      selection: Binding(get: { place.lead }, set: { model.lead(place.id, with: $0) })
    ) {
      Text("Place Name").tag(Place.Lead.name)
      Text("Own Text").tag(Place.Lead.own)
      Text("None").tag(Place.Lead.nothing)
    }
    .labelsHidden().pickerStyle(.menu).controlSize(.small)
  }
}

/// Keeps what is typed until the field is left, so that one label is one step to undo.
private struct LabelField: View {
  let place: Place
  let model: PlacesModel
  @State private var text = ""
  @FocusState private var isFocused: Bool

  var body: some View {
    TextField("Own text of \(place.city)", text: $text)
      .labelsHidden().textFieldStyle(.roundedBorder).controlSize(.small).focused($isFocused)
      .onSubmit(save)
      .onChange(of: isFocused) { if !isFocused { save() } }
      .onChange(of: place.label, initial: true) { text = place.label }
      .onDisappear(perform: save)
  }

  private func save() {
    // The field also goes away when something else is chosen, and that choice stays.
    let isOwn = model.places.first { $0.id == place.id }?.lead == .own
    if text != place.label, isOwn { model.label(place.id, text) }
    text = place.labelled(text).label
  }
}
