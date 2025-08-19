import QtQuick
import "../STools"
import QtQuick.Controls
import QtQuick.Layouts

import "../Queue"

SwipeView {
	id: swipeView

	MinSubView {
	}

//	QueueView {
//		minView: true
//	}

	QueueListView {
		cellWidth: width
	}
}
