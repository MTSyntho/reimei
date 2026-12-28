import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Window
import QtQuick.Layouts
import Reimei

Row {
	spacing: 22
	height: 13
	anchors.horizontalCenter: parent.horizontalCenter

	Shortcut {
	    sequence: "Space"
	    onActivated: {
	        if (ProjectState.isPlaying) {
	            playbackProjectState.pause()
	        } else {
	            playbackProjectState.play()
	        }
	    }
	}

	Shortcut {
	    sequence: "Left"
	    onActivated: playbackProjectState.skipBack()
	}

	Shortcut {
	    sequence: "Right"
	    onActivated: playbackProjectState.skipForward()
	}

	Button {
		width: 16
		height: 10
		focusPolicy: Qt.NoFocus
		anchors.verticalCenter: parent.verticalCenter

		onPressed: {
			playbackProjectState.skipBack()
		}

		background: Rectangle {
			width: parent.width
			height: parent.height
			color: "#00ffffff"
		}

		Image {
            anchors.centerIn: parent
            width: parent.width
            height: parent.height
            source: "../../../assets/playbackControls/fastRewind.svg"
        }
	}
	
	Button {
		width: 15
		height: 13
		focusPolicy: Qt.NoFocus

		onPressed: {
			playbackProjectState.backFrame()
		}

		background: Rectangle {
			width: parent.width
			height: parent.height
			color: "#00ffffff"
		}

		Image {
            anchors.centerIn: parent
            width: parent.width
            height: parent.height
            source: "../../../assets/playbackControls/frameBack.svg"
        }
	}
	
	Button {
		width: 11
		height: 13
		focusPolicy: Qt.NoFocus
		checkable: true

		background: Rectangle {
			width: parent.width
			height: parent.height
			color: "#00ffffff"
		}

		onCheckedChanged: {
			if (checked) {
				playbackProjectState.play()
			} else {
				playbackProjectState.pause()
			}

		}

		Image {
            anchors.centerIn: parent
            width: parent.width
            height: parent.height
            source: ProjectState.isPlaying ? "../../../assets/playbackControls/pause.svg" : "../../../assets/playbackControls/play.svg" 
        }
	}
	
	Button {
		width: 15
		height: 13
		focusPolicy: Qt.NoFocus

		onPressed: {
			playbackProjectState.forwardFrame()
		}

		background: Rectangle {
			width: parent.width
			height: parent.height
			color: "#00ffffff"
		}

		Image {
            anchors.centerIn: parent
            width: parent.width
            height: parent.height
            source: "../../../assets/playbackControls/frameForward.svg"
        }
	}
	
	Button {
		width: 16
		height: 10
		focusPolicy: Qt.NoFocus
		anchors.verticalCenter: parent.verticalCenter

		onPressed: {
			playbackProjectState.skipForward()
		}

		background: Rectangle {
			width: parent.width
			height: parent.height
			color: "#00ffffff"
		}

		Image {
            anchors.centerIn: parent
            width: parent.width
            height: parent.height
            source: "../../../assets/playbackControls/fastForward.svg"
        }
	}
}