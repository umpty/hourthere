package import HourthereCore
package import SwiftUI

/// Finds a place by its name and gives it to `add`.
package struct AddView: View {
  private let clock: ClockModel
  private let add: (CityCatalog.Entry) -> Void
  @State private var catalog: CityCatalog?
  @State private var text: String
  @State private var results: [CityCatalog.Entry] = []
  @State private var selection: CityCatalog.Entry.ID?
  @FocusState private var isFocused: Bool

  package init(
    clock: ClockModel, catalog: CityCatalog? = nil, text: String = "",
    add: @escaping (CityCatalog.Entry) -> Void
  ) {
    self.clock = clock
    self.add = add
    _catalog = State(initialValue: catalog)
    _text = State(initialValue: text)
  }

  package var body: some View {
    VStack(spacing: 0) {
      TextField("City, country or time zone", text: $text)
        .textFieldStyle(.roundedBorder).focused($isFocused)
        .onSubmit(addSelected)
        .onKeyPress(.downArrow) { select(1) }
        .onKeyPress(.upArrow) { select(-1) }
        .padding(Theme.Space.medium)
      Divider()
      if results.isEmpty {
        Text(text.isEmpty || catalog == nil ? "" : "No results").foregroundStyle(.secondary)
          .frame(maxWidth: .infinity, maxHeight: .infinity)
      } else {
        list
      }
    }
    .frame(width: Theme.Size.adder.width, height: Theme.Size.adder.height)
    .onAppear { isFocused = true }
    .task {
      if catalog == nil { catalog = await CityCatalog.load(locale: clock.style.locale) }
      search()
    }
    .onChange(of: text) { search() }
  }

  private var list: some View {
    ScrollViewReader { reader in
      List(results, selection: $selection) { entry in
        ResultView(entry: entry, clock: clock)
          .frame(height: Theme.Size.result)
          .contentShape(.rect)
          .onTapGesture { add(entry) }
          .accessibilityAddTraits(.isButton)
          .accessibilityAction { add(entry) }
      }
      .listStyle(.plain)
      .onChange(of: selection) { if let selection { reader.scrollTo(selection) } }
    }
  }

  private func search() {
    results = catalog?.search(text) ?? []
    selection = results.first?.id
  }

  private func select(_ step: Int) -> KeyPress.Result {
    guard let index = results.firstIndex(where: { $0.id == selection }) else { return .ignored }
    selection = results[min(max(index + step, 0), results.count - 1)].id
    return .handled
  }

  private func addSelected() {
    if let entry = results.first(where: { $0.id == selection }) { add(entry) }
  }
}

private struct ResultView: View {
  let entry: CityCatalog.Entry
  let clock: ClockModel

  var body: some View {
    HStack(spacing: Theme.Space.small) {
      VStack(alignment: .leading, spacing: 2) {
        Text(entry.city).font(Theme.Face.title)
        if !entry.area.isEmpty {
          Text(entry.area).font(Theme.Face.detail).foregroundStyle(.secondary)
        }
      }
      .lineLimit(1)
      Spacer(minLength: 0)
      if let zone = entry.place.zone {
        Text(clock.style.time(clock.now, in: zone)).font(Theme.Face.small)
          .foregroundStyle(.secondary)
      }
    }
  }
}
