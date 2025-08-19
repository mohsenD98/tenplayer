import QtQuick 
import QtQuick.Controls.Material
import QtQuick.Layouts

RowLayout {
	spacing: 0

	RecentlyAddedView {
		Layout.fillWidth: true
		Layout.fillHeight: true
	}

	Rectangle {
		width: 1
		Layout.fillHeight: true
		color: Material.accent
	}

	RecentlyPlayedView {
		Layout.fillWidth: true
		Layout.fillHeight: true
	}
}
