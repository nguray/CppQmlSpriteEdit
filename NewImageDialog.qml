import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: root
    //title: "New Sprite Image"
    modal: true
    x: (parent.width - width) / 2
    y: (parent.height - height) / 2
    //anchors.centerIn: Overlay.overlay
    standardButtons: Dialog.Ok | Dialog.Cancel

    property alias imgWidth: widthSpinBox.value
    property alias imgHeight: heightSpinBox.value

    header: Rectangle {
        height: 32
        color: "#2c3e50"
        topLeftRadius: 8
        topRightRadius: 8

        Label {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 12
            text: "New Sprite Image"
            color: "white"
            font.bold: true
        }
    }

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
            onValueModified: {
                if (linkDimensionsCheckBox.checked) {
                    heightSpinBox.value = value
                }
            }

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
            onValueModified: {
                if (linkDimensionsCheckBox.checked) {
                    heightSpinBox.value = value
                }
            }
        }

        // <-- Add CheckBox spanning both columns
        CheckBox {
            id: linkDimensionsCheckBox
            text: "Link Width & Height (1:1)"
            checked: true
            Layout.columnSpan: 2
            onToggled: {
                if (linkDimensionsCheckBox.checked) {
                    heightSpinBox.value = widthSpinBox.value
                }
            }
        }
    }
}
