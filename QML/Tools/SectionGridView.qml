import QtQuick 
import QtQuick.Controls.Material

import "../STools" as M

M.SectionGridView {
	sectionBackgroundColor: theme.primary
	emptyText: "Nothing Here!"
	property int sectionTextIndex: 0
	onUpdateSectionText: sectionText = item ? item.model[sectionTextIndex][0]:""
}
