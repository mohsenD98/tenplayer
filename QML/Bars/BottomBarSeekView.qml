import QtQuick 
import QtQuick.Layouts
import QtQuick.Controls

RowLayout {
	id: rowLayout

	TrackInfoView {
		Layout.minimumWidth: rowLayout.width/3
		Layout.maximumWidth: rowLayout.width/3
	}

	MainSliderView {
		Layout.fillWidth: true
	}

	BottomBarController {
		rightPadding: 12
		itemIndex: 0
		Layout.alignment: Qt.AlignVCenter
	}
}
