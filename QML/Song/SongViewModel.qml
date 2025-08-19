import QtQuick 
import "../Tools"

DelegateModel {
	id: vdmodel
	model: SongModel

	signal menuRequested(real x, real y, int index)

	delegate: ListDelegate {
		id: del
		spacing: 10
		width: cellWidth
		model: [titleRole, albumRole, artistRole]
		image: artworkRole ? "file://"+artworkRole:"qrc:/Images/Note.png"

		contentItem.implicitHeight: 80
		playingNow: ActiveInfo.idInfo == idRole

        onMenuRequested: (xx , yy) => vdmodel.menuRequested(xx+x, yy+y, index)
		onClicked: MainManager.loaderClicked(consts.songLoader, index)
	}
}
