import QtQuick
import QtQuick.Controls
import Reimei

Rectangle {
	id: dialogRoot
	anchors.fill: parent
	z: 10
	color: "#50000000"
	opacity: 0

	Behavior on opacity {
		NumberAnimation {
			easing.type: Easing.InOutQuart
			duration: 300
		}
	}

	MouseArea {
		anchors.fill: parent
		acceptedButtons: Qt.AllButtons
		enabled: parent.opacity == 1 ? true : false 
	}

	Rectangle {
		color: Reimei.backgroundColor
		width: parent.width * 0.6
		height: 450
		border.width: 1
		border.color: "#20ffffff"
		anchors.centerIn: parent
		opacity: parent.opacity == 1 ? 1 : 0
		scale: parent.opacity == 1 ? 1 : 0


		Behavior on opacity {
			NumberAnimation {
				easing.type: Easing.OutQuart
				duration: 350
			}
		}

		Behavior on scale {
			NumberAnimation {
				easing.type: Easing.OutQuart
				duration: 500
			}
		}

		Item {
			id: content
			anchors.fill: parent

			Column {
				anchors.fill: parent
				padding: 20
				spacing: 4

				Text {
					text: qsTr("Create a New Project")
					color: Reimei.textColor
					font.pixelSize: 24
				}

				Text {
					text: qsTr("Project Name")
					color: Reimei.textColor
				}

				TextField {
					placeholderText: qsTr("Enter a project name")
					width: ( parent.width - 40 ) / 2
					height: 24
					placeholderTextColor: "#40ffffff"
					color: Reimei.textColor


					background: Rectangle {
						color: "#25000000"
						border.color: "#20ffffff"
						border.width: 1
						radius: 4
					}
				}

				Button {
					text: "Close"
					// anchors.bottom: parent.bottom

					onClicked: {
						dialogRoot.opacity = 0
					}
				}
			}
		}
	}
}