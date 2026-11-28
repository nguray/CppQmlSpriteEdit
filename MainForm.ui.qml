import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import CppQmlSpriteEdit

ColumnLayout {

    id: rectangle
    anchors.fill: parent
    spacing: 0

    property alias ea: editarea
    property alias pa: palette
    property alias coldlg: colorDialog
    property alias fileDlg: loadFileDialog
    property alias spr: sprites
    // Aliases for contextMenu in Sprites
    property alias sprMenu: contextMenu
    property alias newImageItem: newImgMenuItem
    property alias loadImageItem: loadImgMenuItem
    // Aliases for the New Image dialog:
    property alias newImgDlg: newImageDialog
    property alias newImgWidth: widthSpinBox
    property alias newImgHeight: heightSpinBox
    property alias linkSizeCheck: linkDimensionsCheckBox
    property alias aboutDlg: aboutDialog // <--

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

    ColorDialog {
        id: colorDialog
        title: "Choose Fill Color"
    }

    FileDialog {
        id: loadFileDialog
        title: "Load Sprite Image"
        fileMode: FileDialog.OpenFile
        nameFilters: ["Image files (*.png *.jpg *.jpeg *.bmp *.gif)", "All files (*)"]
    }

    Dialog {
        id: newImageDialog
        title: "New Sprite Image"
        modal: true
        anchors.centerIn: Overlay.overlay
        standardButtons: Dialog.Ok | Dialog.Cancel

        GridLayout {
            columns: 2
            rowSpacing: 10
            columnSpacing: 12

            Label {
                text: "Width (px):"
            }
            SpinBox {
                id: widthSpinBox
                from: 1
                to: 1024
                value: 32
                editable: true
                wheelEnabled: true // <-- Enables mouse wheel scrolling
            }

            Label {
                text: "Height (px):"
            }
            SpinBox {
                id: heightSpinBox
                from: 1
                to: 1024
                value: 32
                editable: true
                wheelEnabled: true // <-- Enables mouse wheel scrolling
            }

            // <-- Add CheckBox spanning both columns
            CheckBox {
                id: linkDimensionsCheckBox
                text: "Link Width & Height (1:1)"
                checked: true
                Layout.columnSpan: 2
            }
        }
    }

    Dialog {
        id: aboutDialog
        title: "About SpriteEdit"
        modal: true
        anchors.centerIn: Overlay.overlay
        standardButtons: Dialog.Ok

        ColumnLayout {
            spacing: 8
            width: 280

            Label {
                text: "SpriteEdit"
                font.bold: true
                font.pixelSize: 18
                Layout.alignment: Qt.AlignHCenter
            }
            Label {
                text: "Version 1.0.0"
                Layout.alignment: Qt.AlignHCenter
            }
            Label {
                text: "A lightweight C++ / Qt Quick pixel art and sprite editor."
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
                Layout.fillWidth: true
            }
            Label {
                text: "Built with Qt 6"
                font.pixelSize: 11
                opacity: 0.7
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }
}
