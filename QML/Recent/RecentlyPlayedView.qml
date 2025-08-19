import QtQuick 
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.Material
import "../STools"

import "../ViewMenu"

Page {
	id: page
	Layout.fillWidth: true
	Layout.fillHeight: true

	title: "Recently Played"

	background: Item { }

	header: Label {
		padding: 10
		text: title
		elide: Text.ElideRight
		horizontalAlignment: Text.AlignHCenter
		font.pointSize: consts.mediumFont

		background: Rectangle {
			color: Material.primary
		}
	}

	ListView {
		id: view
		anchors.fill: parent
		emptyText: "Nothing Played Recently!"

		model: RecentModel {
			modelType: false

			onMenuRequested: {
				menu.x = x-view.contentX
				menu.y = y-view.contentY
				menu.currentInd = index
				menu.open()
			}
		}
	}

	ViewMenu {
		id: menu
		type: consts.recentlyPlayedLoader
	}
}
