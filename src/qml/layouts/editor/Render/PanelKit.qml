import QtQuick
import Lunaria.PanelKit
import Reimei

Item {	
	id: root
	property var activity: null

	Component.onCompleted: {
		root.activity = Activities.registerActivity(
			"Reimei",
			"reimei-render",
			"Video Rendering Progress",
			Qt.resolvedUrl("RenderOverlay.qml"),
			"#AA0000",
			{ title: "Reimei", progress: RenderState.renderProgress }
		)

		// root.activity.image
	}
}