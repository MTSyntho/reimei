import QtQuick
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
				text: "Reimei Editor"
				font.pixelSize: 16
				// font.weight: Font.SemiBold
				color: "white"
				anchors.verticalCenter: parent.verticalCenter
			}
		}

		Column {
			width: parent.width
			Text {
				text: "Project Name"
				font.pixelSize: 16
				color: "white"
			}

			Text {
				text: "Rendering " + progress + "%"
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

}