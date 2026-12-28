import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Window
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Reimei
import "AssetLibrary"


Window {
	id: window
	title: qsTr("Reimei Editor")
	visible: true
	width: 1280
	height: 700
	minimumWidth: 800
	color: Reimei.backgroundColor

	readonly property var dummyData: '
	    {
	        "name": "Dummy Project",  
	        "lastSave": "25:00",
	        "tracks": [
	            [
	                {
	                    "clipName": "Clip1.mp4",
	                    "clipPosition": 282240000,
	                    "clipDuration": 2116800000
	                },
	                {
	                    "clipName": "Clip the second coming.mp4",
	                    "clipPosition": 8467200000,
	                    "clipDuration": 4939200000
	                }
	            ],
	            [
	                {
	                    "clipName": "osszzu.mp4",
	                    "clipPosition": 2469600000,
	                    "clipDuration": 9172800000
	                }
	            ],
	            [
	                {
	                    "clipName": "osu.mp4",
	                    "clipPosition": 2469600000,
	                    "clipDuration": 9172800000
	                }
	            ]
	        ]
	    }'


	FontLoader { 
		id: instrumentSans
		source: "../../assets/fonts/InstrumentSans/InstrumentSans-VariableFont_wdth,wght.ttf" 
	}

	FontLoader { 
		id: plusJakarta
		source: "../../assets/fonts/PlusJakartaSans/PlusJakartaSans-VariableFont_wght.ttf" 
	}  

	Component {
		id: assetPreviewComponent
		AssetPreview {
			image: ""
		}
	}

	Item {
		id: playbackProjectState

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
			// ProjectState.currentTime -= 3
			ProjectState.currentTime = Math.max( 0, ProjectState.currentTime - 3 )
		}

		function skipForward() {
			// ProjectState.currentTime += 3
			ProjectState.currentTime = Math.min( ProjectState.projectLength, ProjectState.currentTime + 3 )
		}

		function getFormattedTime(seconds) {
			// return Math.floor(seconds / 60) + ":" + Math.floor(seconds % 60)
			return ("0" + Math.floor(seconds / 3600)).slice(-2) + ":" + ("0" + Math.floor( ( seconds % 3600 ) / 60 )).slice(-2) + ":" + ("0" + Math.floor(seconds % 60)).slice(-2)
		}

	}


	Rectangle {
		id: titlebar
		width: parent.width
		height: 35
		color: Reimei.titlebarColor
		border.width: 1
		border.color: Reimei.borderColor

		Row {
			width: 85 - 16
			height: parent.height
			spacing: 12
			x: 16

			Text {
				text: qsTr("Reimei")
				color: Reimei.textColor
				font.pixelSize: 12
				font.family: instrumentSans.name
				anchors.verticalCenter: parent.verticalCenter
			}
		}

		Rectangle {
			width: 1
			height: 12
			color: "#20ffffff"
			x: 93
			anchors.verticalCenter: parent.verticalCenter
		}

		Row {
			width: 123
			height: parent.height
			x: 98

			// Rectangle {
			// 	// width: 20 + text.width
			// 	width: 60 // bandaid solution to jp
			// 	height: parent.height
			// 	color: "#00ffffff"
			// 	// color: "#0Cffffff"

			// 	Text {
			// 		// id: text
			// 		text: qsTr("File")
			// 		color: Reimei.textColor
			// 		font.pixelSize: 12
			// 		font.family: plusJakarta.name
			// 		anchors.verticalCenter: parent.verticalCenter
			// 		anchors.horizontalCenter: parent.horizontalCenter
			// 	}
			// }

			Button {
				// minimumWidth: 37
				implicitWidth: Math.max( 37, implicitContentWidth + leftPadding + rightPadding )
				height: parent.height
				leftPadding: 10
				rightPadding: 10

				background: Rectangle {
					color: parent.down ? "#15000000" : parent.hovered ? "#0Cffffff" : "#00ffffff"
					Behavior on color {
						ColorAnimation {
							easing.type: Easing.OutQuart
							duration: 250
						}
					}
					// color: "#0Cffffff"
				}

				contentItem: Text {
    				text: qsTr("File")
					color: Reimei.textColor
					font.pixelSize: parent.hovered ? 13 : 12
					font.family: plusJakarta.name
					horizontalAlignment: Text.AlignHCenter
					verticalAlignment: Text.AlignVCenter
				}
			}

			Button {
				// minimumWidth: 37
				implicitWidth: Math.max( 37, implicitContentWidth + leftPadding + rightPadding )
				height: parent.height
				leftPadding: 10
				rightPadding: 10

				background: Rectangle {
					color: parent.down ? "#15000000" : parent.hovered ? "#0Cffffff" : "#00ffffff"
					Behavior on color {
						ColorAnimation {
							easing.type: Easing.OutQuart
							duration: 250
						}
					}
				}

				contentItem: Text {
    				text: qsTr("Edit")
					color: Reimei.textColor
					font.pixelSize: parent.hovered ? 13 : 12
					font.family: plusJakarta.name
					horizontalAlignment: Text.AlignHCenter
					verticalAlignment: Text.AlignVCenter
				}
			}

			Button {
				// minimumWidth: 37
				implicitWidth: Math.max( 37, implicitContentWidth + leftPadding + rightPadding )
				height: parent.height
				leftPadding: 10
				rightPadding: 10

				background: Rectangle {
					color: parent.down ? "#15000000" : parent.hovered ? "#0Cffffff" : "#00ffffff"
					Behavior on color {
						ColorAnimation {
							easing.type: Easing.OutQuart
							duration: 250
						}
					}
				}

				contentItem: Text {
    				text: qsTr("View")
					color: Reimei.textColor
					font.pixelSize: parent.hovered ? 13 : 12
					font.family: plusJakarta.name
					horizontalAlignment: Text.AlignHCenter
					verticalAlignment: Text.AlignVCenter
				}
			}
		}

		Text {
			text: qsTr("Project Name") // youll prolly never see this honestly, if you do then i think youre just doomed-
			color: Reimei.textColor
			font.pixelSize: 12
			font.family: instrumentSans.name
			anchors.verticalCenter: parent.verticalCenter
			anchors.horizontalCenter: parent.horizontalCenter

			Component.onCompleted: {
				var projectData = JSON.parse(dummyData);
				text = projectData.name;
			}	
		}

		Text {
			text: qsTr("Last save was @ 25:00")
			color: "#2Dffffff"
			font.pixelSize: 10
			font.family: plusJakarta.name
			font.weight: Font.ExtraLight
			font.italic: true
			horizontalAlignment: Text.AlignRight
			width: 170
			x: parent.width - width - 120
			anchors.verticalCenter: parent.verticalCenter

			Component.onCompleted: {
				var projectData = JSON.parse(dummyData);
				text = "Last save was @ " + projectData.lastSave ;
			}	
		}

		Button {
			// width: 90
			implicitWidth: Math.max( 60, implicitContentWidth + leftPadding + rightPadding )
			leftPadding: 15
			rightPadding: 15

			height: parent.height
			// color: "#0Cffffff"
			anchors.right: parent.right

			background: Rectangle {
				color: "#0Cffffff"
			}

			contentItem: Item {
				// anchors.fill: parent
				implicitWidth: exportBtnContent.implicitWidth
				implicitHeight: exportBtnContent.implicitHeight

				Row {
					id: exportBtnContent
					spacing: 4
					anchors.centerIn: parent

					Text {
						text: qsTr("Export")
						color: Reimei.textColor
						font.pixelSize: 12
						font.family: plusJakarta.name
					}

					Image {
						width: 16
						height: 16
						source: "../../assets/icons/export.svg"
					}
				}
			}
		}
	}

	// RowLayout {
	SplitView {
		width: parent.width
		height: parent.height - 35
		y: 35
		spacing: 0
		orientation: Qt.Vertical

		handle: Rectangle {
			implicitHeight: 5
			width: parent.width
			color: "#00000000"
		}

		SplitView {
			id: panelParent
			width: parent.width
				SplitView.fillHeight: true

			height: parent.height / 2 - 20
			// y: 35
			spacing: 0
			orientation: Qt.Horizontal

			handle: Rectangle {
				implicitWidth: 10
				height: parent.height
				color: "#00000000"
			}

			// Asset Library
			Rectangle {
				// SplitView.fillWidth: true
				SplitView.fillHeight: true
				SplitView.minimumWidth: 300
				color: "#00000000"

				AssetLibrary { id: assetLibrary }

				Rectangle { width: 1; height: parent.height; color: Reimei.borderColor; x: parent.width + 10 } 

			}

			// Player Viewport
			Rectangle {
				SplitView.fillWidth: true
				SplitView.fillHeight: true
				SplitView.preferredWidth: 2
				color: "#00000000"
				border.width: 1
				border.color: "#01ffffff"
				clip: true


				gradient: Gradient {
					GradientStop { position: 0.0; color: "#00000000" }
					GradientStop { position: 1.0; color: "#26000000" }
				}

				Viewport { id: viewport ; }
			}

			// Inspector
			Rectangle {
				// SplitView.fillWidth: true
				SplitView.fillHeight: true
				SplitView.minimumWidth: 300
				color: "#00000000"

				Rectangle { width: 1; height: parent.height; color: Reimei.borderColor; x: -10 } 

			}
		}

		Rectangle {
			SplitView.fillWidth: true
			SplitView.minimumHeight: 35

			color: "#00000000"

			Rectangle { width: parent.width; height: 1; color: Reimei.borderColor; y: -5 } 

			Timeline {}

		}
	}
onVisibleChanged: {
	console.warn("[Window] visible:", visible)
}

onClosing: {
	console.warn("[Window] closing")
}

Component.onDestruction: {
	console.warn("[Window] destroyed")
}

}