import QtQuick 
import QtQuick.Controls
import QtQuick.Controls.Material
import "../STools" as E

E.ImageButton {
	id: control
	padding: 8
	color: appSettings.iconFromAccent ? theme.accent:Material.foreground
}
