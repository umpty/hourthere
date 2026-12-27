import HourthereCore
import Observation
package import SwiftUI

@Observable
package final class LoginModel {
  @ObservationIgnored private let item: any LoginItem
  package private(set) var state: LoginState
  package private(set) var hasFailed = false

  package init(item: any LoginItem) {
    self.item = item
    state = item.state
  }

  package func refresh() { state = item.state }

  package func set(_ isOn: Bool) {
    hasFailed = false
    do { try item.setEnabled(isOn) } catch { hasFailed = true }
    refresh()
    // The answer counts, not the absence of an error.
    if isOn, state == .off { hasFailed = true }
    if isOn, state == .refused { hasFailed = false }
  }

  package func openSettings() { item.openSettings() }
}

package struct GeneralView: View {
  private let clock: ClockModel
  private let login: LoginModel
  private let shortcut: ShortcutModel

  package init(clock: ClockModel, login: LoginModel, shortcut: ShortcutModel) {
    self.clock = clock
    self.shortcut = shortcut
    self.login = login
  }

  package var body: some View {
    Form {
      Section {
        Picker("Hours", selection: binding(\.hours)) {
          Text("As in macOS").tag(Hours.system)
          Text("12 hours").tag(Hours.twelve)
          Text("24 hours").tag(Hours.twentyFour)
        }
        Toggle("Seconds", isOn: binding(\.showsSeconds))
        Picker("Date in menu bar", selection: binding(\.date)) {
          Text("Off").tag(DateDetail.off)
          Text("Weekday").tag(DateDetail.weekday)
          Text("Weekday and date").tag(DateDetail.full)
        }
      }
      Section {
        LabeledContent("Open the panel") {
          ShortcutField(model: shortcut).frame(width: Theme.Size.shortcut)
        }
        if let problem = shortcut.problem { Text(problem).foregroundStyle(.red) }
        Toggle(
          "Open at login", isOn: Binding(get: { login.state == .on }, set: { login.set($0) }))
        if login.state == .refused {
          LabeledContent("Off in System Settings") {
            Button("Open System Settings", action: login.openSettings)
          }
        } else if login.hasFailed {
          Text("Not allowed by macOS").foregroundStyle(.red)
        }
      }
    }
    .formStyle(.grouped)
    .frame(width: Theme.Size.settings.width, height: Theme.Size.settings.height)
    .onAppear(perform: login.refresh)
  }

  private func binding<Value>(_ path: WritableKeyPath<Preferences, Value>) -> Binding<Value> {
    Binding {
      clock.preferences[keyPath: path]
    } set: { value in
      clock.store.update { $0[keyPath: path] = value }
    }
  }
}
