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

    function play() {
        ProjectState.isPlaying = true;
    }

    function pause() {
        ProjectState.isPlaying = false;
    }

    function backFrame() {
        ProjectState.currentTick = Math.max( 0, ProjectState.currentTick - ProjectState.ticksPerFrame )
    }

    function forwardFrame() {
        ProjectState.currentTick = Math.min( ProjectState.projectTicks, ProjectState.currentTick + ProjectState.ticksPerFrame )
    }

    function skipBack() {
        ProjectState.currentTick = Math.max( 0, ProjectState.currentTick - ( Reimei.ticksPerSecond * 3 ) )
    }

    function skipForward() {
        ProjectState.currentTick = Math.min( ProjectState.projectTicks, ProjectState.currentTick + ( Reimei.ticksPerSecond * 3 ) )
    }

    function getFormattedTime(seconds) {
        // return Math.floor(seconds / 60) + ":" + Math.floor(seconds % 60)
        return ("0" + Math.floor(seconds / 3600)).slice(-2) + ":" + ("0" + Math.floor( ( seconds % 3600 ) / 60 )).slice(-2) + ":" + ("0" + Math.floor(seconds % 60)).slice(-2)
    }
}