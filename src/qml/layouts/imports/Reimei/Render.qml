pragma Singleton

import QtQml
import QtQuick

QtObject {
    readonly property int renderState: 0 // 0: inactive - 1: rendering - 2: finished - other values fallback to inactive
    readonly property int renderProgress: 27
}