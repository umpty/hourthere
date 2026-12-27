package import AppKit

/// The menus that give the windows their shortcuts, and the one behind the right button.
package enum Menus {
  package static func main(settings target: AnyObject, _ settings: Selector) -> NSMenu {
    let main = NSMenu()
    let application = submenu("Hourthere", in: main)
    add("Settings…", settings, ",", to: application).target = target
    application.addItem(.separator())
    add("Quit Hourthere", #selector(NSApplication.terminate), "q", to: application)
    let edit = submenu("Edit", in: main)
    add("Undo", Selector(("undo:")), "z", to: edit)
    add("Redo", Selector(("redo:")), "Z", to: edit)
    edit.addItem(.separator())
    add("Cut", #selector(NSText.cut), "x", to: edit)
    add("Copy", #selector(NSText.copy(_:)), "c", to: edit)
    add("Paste", #selector(NSText.paste), "v", to: edit)
    add("Select All", #selector(NSText.selectAll), "a", to: edit)
    let window = submenu("Window", in: main)
    add("Close", #selector(NSWindow.performClose), "w", to: window)
    return main
  }

  package static func symbol(settings target: AnyObject, _ settings: Selector) -> NSMenu {
    let menu = NSMenu()
    add("Settings…", settings, ",", to: menu).target = target
    menu.addItem(.separator())
    add("Quit Hourthere", #selector(NSApplication.terminate), "q", to: menu)
    return menu
  }

  private static func submenu(_ title: String, in main: NSMenu) -> NSMenu {
    let item = NSMenuItem(title: title, action: nil, keyEquivalent: "")
    let menu = NSMenu(title: title)
    item.submenu = menu
    main.addItem(item)
    return menu
  }

  @discardableResult
  private static func add(_ title: String, _ action: Selector, _ key: String, to menu: NSMenu)
    -> NSMenuItem
  {
    let item = NSMenuItem(title: title, action: action, keyEquivalent: key)
    menu.addItem(item)
    return item
  }
}
