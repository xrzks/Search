import Foundation

// History forgotten at every launch, as Forget.swift forgets sites: before
// any window, tab or history is made, so nothing reads it first, and at
// launch rather than at quit, so quitting stays instant and a crash or a
// force quit forgets just the same. What goes is the record of where you
// have been: every profile's history and every space's own (history*.json,
// a quarantined one among them), the tabs Search closed by itself
// (archive*.json), and the searches learned from sites visited
// (search-sites.json). The hosts on the downloads' rows go once the app has
// launched (Links.applicationDidFinishLaunching), as Loot reads its file
// then. Not what Clear History also takes that is a choice rather than a
// record — hidden elements, permission answers, where links go — nor the
// sites' icons, which pins and bookmarks draw with.
//
// No setting: always, but in a test run, whose suites keep their history
// from one launch to the next.

enum ForgetHistory {
    static var on: Bool { !Store.testing }

    static func atLaunch() {
        guard on else { return }
        let files = FileManager.default
        guard let names = try? files.contentsOfDirectory(atPath: Store.folder.path) else { return }
        for name in names where gone(name) {
            try? files.removeItem(at: Store.file(name))
        }
    }

    static func gone(_ name: String) -> Bool {
        guard name.hasSuffix(".json") else { return false }
        return name.hasPrefix("history") || name.hasPrefix("archive") || name == "search-sites.json"
    }
}
