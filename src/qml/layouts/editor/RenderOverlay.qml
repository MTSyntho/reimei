import QtQuick
import QtQuick3D
import Lunaria.UI
import Lunaria.PanelKit

ActivityOverlay {
	id: root
	activityPath: ""
	metadata: ({})
	activityColor: "#550000"

	property int progress: 20

	Column {
		spacing: 8
		width: parent.width
		Row {
			spacing: 12

			Rectangle {
				width: 30
				height: 30
			}

			Text {
				text: qsTr("Reimei Editor")
				font.pixelSize: 16
				// font.weight: Font.SemiBold
				color: "white"
				anchors.verticalCenter: parent.verticalCenter
			}
		}

		Column {
			width: parent.width
			Text {
				text: qsTr("Project Name")
				font.pixelSize: 16
				color: "white"
			}

			Text {
				text: qsTr("Rendering %n", "", progress) + "%"
				// text: "Rendering " + progress + "%"
				font.pixelSize: 12
				color: "white"
			}

		}	
	}

	Slider {
		anchors.bottom: parent.bottom
		anchors.horizontalCenter: parent.horizontalCenter
		width: parent.width
		value: progress
		from: 0
		to: 100
		stepSize: 1
		mainColor: Theme.accentOf("red")
	}	

	View3D {
		width: 96
		height: 96
		anchors.right: parent.right

		environment: SceneEnvironment {
			backgroundMode: SceneEnvironment.Transparent
			antialiasingMode: SceneEnvironment.MSAA
		}

		PerspectiveCamera {
			position: Qt.vector3d( 0, 0, 250 )
			lookAtNode: cube
		}

		DirectionalLight {
			eulerRotation.x: 0
			eulerRotation.y: 35
			brightness: 1.2
			ambientColor: Qt.rgba(0.45, 0.45, 0.45, 1.0)
		}


		Model {
			id: cube
			source: "#Cube"
			materials: PrincipledMaterial {
				baseColor: "#cc0000"
				roughness: 0.35
			}

			NumberAnimation on eulerRotation.x {
				from: 0
				to: 360
				duration: 6000
				loops: Animation.Infinite
			}

			NumberAnimation on eulerRotation.y {
				from: 0
				to: 360
				duration: 6000
				loops: Animation.Infinite
			}

			NumberAnimation on eulerRotation.z {
				from: 0
				to: 360
				duration: 6000
				loops: Animation.Infinite
			}
		}
	}

}