import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
    id: root
    //title: "About SpriteEdit"
    modal: true
    x: (parent.width - width) / 2
    y: (parent.height - height) / 2
    //anchors.centerIn: Overlay.overlay
    standardButtons: Dialog.Ok

    header: Rectangle {
        height: 32
        color: "#2c3e50"
        topLeftRadius: 8
        topRightRadius: 8

        Label {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 12
            text: "About SpriteEdit"
            color: "white"
            font.bold: true
        }
    }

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

