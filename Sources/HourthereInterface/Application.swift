import AppKit
package import HourthereCore

/// Connects the parts.
package final class Application {
  package let clock: ClockModel
  package private(set) lazy var settings = SettingsWindow(
    clock: clock, login: login, shortcut: shortcut,
    presenceChanged: { [weak self] in self?.presenceChanged($0) },
    askForFront: { [weak self] in self?.askForFront() })
  /// Whether there is a window, which gives the application a place in the Dock and the menus above.
  package var presenceChanged: (Bool) -> Void = { _ in }
  package var askForFront: () -> Void = {}
  package private(set) lazy var panel = Panel(model: clock, actions: actions)
  private let store: PreferencesStore
  private let login: LoginModel
  private let key: GlobalKey
  private let shortcut: ShortcutModel
  /// The shortcut was pressed, in whatever program.
  package var panelRequested: () -> Void = {}

  package init(storage: any PreferencesStorage, around: Surroundings) {
    store = PreferencesStore(storage: storage)
    clock = ClockModel(store: store, around: around)
    login = LoginModel(item: around.login)
    key = GlobalKey(hotKeys: around.hotKeys, store: store)
    shortcut = ShortcutModel(key: key, store: store, character: around.character)
    key.pressed = { [weak self] in self?.panelRequested() }
  }

  private var actions: PanelActions {
    PanelActions(
      add: { [weak self] in self?.showSettings(.places, addsPlace: true) },
      settings: { [weak self] in self?.showSettings(nil) },
      quit: { NSApp.terminate(nil) })
  }

  /// The first time there is nothing to see yet, so it asks for a place.
  package func start() {
    let isNew = store.isNew
    clock.refresh()
    key.register()
    if isNew { showSettings(.places, addsPlace: true) }
  }

  package func showSettings(_ page: SettingsPage?, addsPlace: Bool = false) {
    if panel.isShown { panel.close() }
    settings.show(page, addsPlace: addsPlace)
  }
}
