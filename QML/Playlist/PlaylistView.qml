import QtQuick 
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material

import "../Tools"
import "../ViewMenu"

SectionGridView {
	id: view
	emptyText: "Nothing Here"
	sectionTextIndex: 1
	cellHeight: cellWidth+6+consts.textSize

	cellWidth: {
		var DW = Screen.width
		var W = width
		return W/Math.max(Math.floor(W*7/DW), 5)
	}

	model: PlaylistViewModel {
        onMenuRequested: (x, y, index) => {
			menu.x = x-view.contentX
			menu.y = y-view.contentY
			menu.currentInd = index
			menu.open()
		}
	}

	ViewMenu {
		id: menu
		type: consts.playlistLoader
	}

	RoundButton {
		id: addButton
		icon.source: "qrc:/Images/Plus.png"
		Material.background: theme.primary
		Material.foreground: appSettings.iconFromAccent ? theme.accent:Material.foreground

		implicitWidth: 75
		implicitHeight: 75

		anchors.rightMargin: 45
		anchors.bottomMargin: 45
		anchors.right: parent.right
		anchors.bottom: parent.bottom

		onClicked: addPlaylistDialog.open()
	}
}
