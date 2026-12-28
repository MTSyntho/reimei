import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Window
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Reimei 
// import "." 1.0
import "editor"

Window {
	id: mainWindow
	title: qsTr("Reimei Editor")
	visible: true
	width: 960
	height: 720
	color: Reimei.backgroundColor

	// apparently the editor crashed during playback due to the timestamp. somehow its because a reference to the editor is
	// never stored since the main window gets nuked... smth along those lines. qt group you will have to pay bro.
	// ( i didnt even know qml had a garbage collector.. does it really?? )
	// whatever man, as tsoding said probably. "if it works, it's a good code"... maybe excl. my codebase actually-
	property var editorWindowInstance: null


	CreateProjectDialog {
		id: createProjectDialog
	}


	// LoadFonts {}

	Component {
		id: editorWindow
		EditorWindow {}
	}

    FontLoader { 
        id: instrumentSans
        source: "../assets/fonts/InstrumentSans/InstrumentSans-VariableFont_wdth,wght.ttf" 
    }

    FontLoader { 
        id: plusJakarta
        source: "../assets/fonts/PlusJakartaSans/PlusJakartaSans-VariableFont_wght.ttf" 
    }  

    Rectangle {
    	width: parent.width
    	height: parent.height
	    gradient: Gradient {
	        GradientStop { position: 0.0; color: "#00000000" }
	        GradientStop { position: 1.0; color: "#33000000" }
	    }

		Rectangle {
			id: titlebar
			width: parent.width
			height: 35
			color: Reimei.titlebarColor
			border.width: 1
			border.color: "#0fffffff"



			Text {
				text: qsTr("Reimei")
				color: Reimei.textColor
				font.pixelSize: 12
				font.family: instrumentSans.name
				anchors.verticalCenter: parent.verticalCenter
				anchors.horizontalCenter: parent.horizontalCenter
			}
		}

		Item {
			x: 42
			y: 72
			width: parent.width - 84
			height: 32

			Text {
				text: qsTr("My Projects")
				color: Reimei.textColor
				font.pixelSize: 32
				font.weight: Font.Bold
				font.family: plusJakarta.name
			}

			Button {
				width: 100
				height: 22	

				anchors.right: parent.right
				anchors.verticalCenter: parent.verticalCenter	
				scale: down ? 0.95 : hovered ? 1.05 : 1

				Behavior on scale {
					NumberAnimation {
						easing.type: Easing.OutQuart
						duration: 250
					}
				}

				onClicked: {
					createProjectDialog.opacity = 1
				}
				
				background: Rectangle {
					border.width: 1
					border.color: "#20ffffff"
					color: parent.down ? "#15000000" : parent.hovered ? "#0Cffffff" : "transparent"
					radius: 6

					Behavior on color {
						ColorAnimation {
							easing.type: Easing.OutQuart
							duration: 250
						}
					}

					Text {
						text: qsTr("Create New  +")
						color: Reimei.textColor
						font.pixelSize: 10
						font.family: plusJakarta.name
						anchors.centerIn: parent

					}
				}	
			}

		}

		Rectangle {
			width: parent.width - 40
			height: 2
			anchors.horizontalCenter: parent.horizontalCenter
			y: 136
			color: "#20ffffff"
		}

	ListModel {
		id: testProject

	    ListElement {
	        projectName: "osu! gaeming!1!!"
	        projectSaveDate: "17:39"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "pjsk project"
	        projectSaveDate: "25:00"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "Untitled"
	        projectSaveDate: "03:37"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "Agarishou Cover アガリ..."
	        projectSaveDate: "Yesterday 13:58"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "friends pink sheep ig"
	        projectSaveDate: "October 2024"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "doroc!!1!"
	        projectSaveDate: "April 2024"
	        projectPreview: ""
	    }
		
	    ListElement {
	        projectName: "i literally have no idea a..."
	        projectSaveDate: "200 B.C"
	        projectPreview: ""
	    }
	}

		GridView {
			model: testProject
			x: 22 + 32
			y: 162 + 20
			width: parent.width - ( x * 2 )
			height: parent.height - y
			clip: true

			cellWidth: 221.75
			cellHeight: 240.67

			delegate: ProjectEntry { name: projectName ; time: projectSaveDate ; preview: projectPreview; }

			ScrollBar.vertical: ScrollBar {
				policy: ScrollBar.AsNeeded
			}
		}
		// ProjectEntry { name: "hi" }
	}


}