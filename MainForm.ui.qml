import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import CppQmlSpriteEdit

ColumnLayout {

    id: root
    anchors.fill: parent
    spacing: 0

    property alias ea: editarea
    property alias pa: palette
    property alias spr: sprites
    // Aliases for contextMenu in Sprites
    property alias sprMenu: contextMenu
    property alias newImageItem: newImgMenuItem
    property alias loadImageItem: loadImgMenuItem

    RowLayout {
        Layout.fillHeight: true // Expands to take up all leftover space
        Layout.fillWidth: true

        EditArea {
            id: editarea
            objectName: "myeditarea" // Required so C++ can find it
            Layout.fillHeight: true // Expands to take up all leftover space
            Layout.fillWidth: true
        }
        Sprites {
            id: sprites
            objectName: "mysprites" // Required so C++ can find it
            Layout.fillHeight: true // Expands to take up all leftover space

            Menu {
                id: contextMenu
                width: Math.max(
                           110,
                           contentItem.implicitWidth + leftPadding + rightPadding)
                MenuItem {
                    id: newImgMenuItem
                    text: "New Image"
                    //onTriggered: canvasItem.performActionA()
                }
                MenuItem {
                    id: loadImgMenuItem
                    text: "Load Image"
                    //onTriggered: canvasItem.performActionB()
                }
            }
        }
    }

    Palette {
        id: palette
        objectName: "mypalette" // Required so C++ can find it
        Layout.fillWidth: true
        Layout.preferredHeight: 34 // Sets the fixed height
        // Optional: lock min/max so it never resizes even if space is tight
        Layout.minimumHeight: 34
        Layout.maximumHeight: 34
    }
}
