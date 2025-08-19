import QtQuick 
import QtQuick.Controls
import QtQuick.Controls.Material

Popup {
    id: popup
	modal: true
	padding: 20

	x: (parent.width-width)/2
	y: (parent.height-height)/2

	implicitWidth: mv.implicitWidth + leftPadding + rightPadding
	implicitHeight: mv.implicitHeight + topPadding + bottomPadding

	MenuView {
		id: mv
		expand: popup.visible

    onItemClicked: (index) => {
			popup.close()

			if (index == 0)
				libraryDialog.open()
			else if (index == 1)
				settingsDialog.open()
			else if (index == 2)
				aboutDialog.open()
			else if (index == 3)
				Qt.quit()
		}
	}
}
