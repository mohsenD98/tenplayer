import QtQuick 
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.Material

import "../Tools"
import "../Bars"

Page {
	id: page

	BackgroundImage {
		anchors.fill: parent
		parent: page.background
		source: backgroundImage.source
		opacity: appSettings.imageOpacity
	}

	contentItem: StackView {
		id: stack
		initialItem: pathView
		onCurrentItemChanged: applicationWindow.refresh()

		Component {
			id: pathView
			QueueView { }
		}

		Component {
			id: listView
			QueueListView { }
		}
	}

	header: MainSliderView { }

	footer: TabBar {
		id: tabbar
		position: TabBar.Footer
		Material.background: theme.primary

		Rectangle {
			height: 1
			opacity: .5
			width: parent.width
			color: theme.accent
			parent: tabbar.background
			anchors.bottom: parent.top
		}

		onCurrentIndexChanged: {
			stack.replace(currentIndex == 0 ? pathView:listView)
		}

		TabButton { text: "Path View" }
		TabButton { text: "List View" }
	}
}
