import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import Qt5Compat.GraphicalEffects
import QtCore

import "../Bars"
import "../Menu"
import "../Tools"

Page {
    id: page

    background: BackgroundImage {
        id: backgroundImage
        anchors.fill: parent
        opacity: appSettings.imageOpacity

        source: appSettings.backgroundFromArtwork && ActiveInfo.artworkInfo ?
                    "file://"+ActiveInfo.artworkInfo:
                    appSettings.backgroundSource
    }

	contentItem: MainContents {	}

	MenuDialog {
		id: mainMenu
	}

	LibraryDialog {
		id: libraryDialog
	}

	AboutDialog {
		id: aboutDialog
	}

    FolderDialog {
        id: folderDialog
        currentFolder: StandardPaths.writableLocation(StandardPaths.HomeLocation)
        onAccepted: {
          PathManager.addDir(folderDialog.currentFolder.toString())
        }
    }

	FileDialog {
		id: fileDialog
        fileMode: FileDialog.OpenFiles

		onAccepted: {
            console.log(selectedFiles)
            PathManager.addFiles(selectedFiles)
		}
	}

	LoadDialog {
		id: loadDialog
	}

	DetailsDialog {
		id: detailsDialog
	}

	PlaylistDialog {
		id: playlistDialog
	}

	AddPlaylistDialog {
		id: addPlaylistDialog
	}

//	SettingsDialog {
//		id: settingsDialog
//	}

    ZSettingsDialog {
        id: settingsDialog
    }

	ZThemeDialog {
		id: themeDialog
	}
}
