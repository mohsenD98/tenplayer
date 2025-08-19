import QtQuick 
import QtQuick.Layouts
import QtQuick.Controls

import "../Tools"

RowLayout {
	id: root
	spacing: 6

	TextField {
		id: searchField
		implicitWidth: width
		Layout.leftMargin: 10
		Layout.fillWidth: true
        Layout.maximumHeight: 35
        placeholderText: "Enter Title, Album Or Artist To Search"

		onTextChanged: MainManager.search(text)
	}


	ImageButton {
		source: "qrc:/Images/Close.png"
		onClicked: searchField.clear()
	}

	ImageButton {
		Layout.rightMargin: 5
		source: "qrc:/Images/Back.png"

		onClicked: {
			openMusicView()
			MainManager.search("")
		}
	}
}
