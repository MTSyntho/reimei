pragma Singleton

import QtQml
import QtQuick

QtObject {
    property real projectTicks: 0
    property real currentTick: 0
    property real frameRate: 60
    property bool isPlaying: false

    readonly property real ticksPerFrame: Reimei.ticksPerSecond / frameRate

    // a lot of the project depends on time and i reallllly dont feel like adapting them so here you go.
    readonly property real currentTime: currentTick / Reimei.ticksPerSecond
    readonly property real projectLength: projectTicks / Reimei.ticksPerSecond
}