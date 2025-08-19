import QtQuick 
import QtQuick.Controls

import "../ViewMenu"

GridView {
	id: view

	property int type: stack.trackType
	property bool isAlbumType : type == consts.albumLoader

	ScrollBar.vertical: ScrollBar { }

	cellWidth: width/2
	cellHeight: (isAlbumType ? 48:80) + 20

	model: TrackViewModel {
        onMenuRequested: (x, y, index) => {
			menu.x = x-view.contentX
			menu.y = y-view.contentY
			menu.currentInd = index
			menu.open()
		}
	}

	property var menu: TrackMenu {
		id: menu
		type: view.type
	}
}
