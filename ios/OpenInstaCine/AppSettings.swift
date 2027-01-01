import MonitorPresentation
import MonitorUI
import OpenCineAppKit
import OpenCineCameraControls
import OpenInstaViewCore
import SwiftUI
import UIKit

enum OpenInstaCineLinks {
    static let source = URL(string: "https://github.com/iLyktop/iLykInsta")
    static let support = URL(
        string: "https://github.com/iLyktop/iLykInsta/issues")
    static let reportProblem = URL(
        string: "https://github.com/iLyktop/iLykInsta/issues/new"
    )
    static let featureRequest = URL(
        string: "https://github.com/iLyktop/iLykInsta/issues/new")
    static let privacy = URL(string: "https://opencapture.org/openinstacine/privacy")
    static let terms = URL(string: "https://opencapture.org/openinstacine/terms")
}

typealias OperatorSettingsHaptics = OpenCineCameraControls.OperatorSettingsHaptics

extension OperatorHaptics {
    /// The operator's haptics switch, read at each tap.
    static let app = OperatorHaptics { OperatorPrefs.hapticsEnabled }
}
