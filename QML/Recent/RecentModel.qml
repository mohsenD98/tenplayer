import QtQuick 
import "../Tools"

DelegateModel {
	id: vdmodel
	property bool modelType // true: added, false: played
	model: modelType ? RecentlyAddedModel:RecentlyPlayedModel

	signal menuRequested(real x, real y, int index)

	delegate: ListDelegate {
        width: ListView.view.width
		model: [titleRole, artistRole, albumRole]
		image: artworkRole ? "file://" + artworkRole:"qrc:/Images/Note.png"

		contentItem.implicitHeight: 80

		playingNow: ActiveInfo.idInfo == idRole

		onMenuRequested: vdmodel.menuRequested(xx+x, yy+y, index)
		onClicked: MainManager.loaderClicked(
					   modelType ? consts.recentlyAddedLoader:consts.recentlyPlayedLoader, index)
	}
}
