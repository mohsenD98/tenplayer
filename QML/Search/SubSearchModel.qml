import QtQuick 
import "../Tools"

DelegateModel {
	id: vdmodel
	model: loader == consts.albumLoader ? AlbumSearchModel:
			(loader == consts.artistLoader ? ArtistSearchModel:
				(loader == consts.songLoader ? SongSearchModel:null))

	property int loader

	signal menuRequested(real x, real y, int index)

	delegate: ListDelegate {
        width: ListView.view.width
		image: artworkRole ? "file://" + artworkRole:"qrc:/Images/Note.png"

		model: {
			loader == consts.albumLoader ? [albumRole]:
				(loader == consts.artistLoader ? [artistRole]:
					(loader == consts.songLoader ? [titleRole]:null))
		}

		onMenuRequested: vdmodel.menuRequested(xx+x, yy+y, index)

		onClicked: {
			MainManager.loaderSearchClicked(vdmodel.loader, index)

			if (vdmodel.loader == consts.albumLoader || vdmodel.loader == consts.artistLoader)
			{
				var tel = (vdmodel.loader == consts.albumLoader)

				openTrackView(artworkRole, tel ? albumRole:artistRole,
											tel ? albumartistRole:"",
												  tel ? genreRole:"",
														tel ? yearRole:"",
															  vdmodel.loader)
			}
		}
	}
}
