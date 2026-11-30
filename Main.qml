import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import CppQmlSpriteEdit

ApplicationWindow {
    id: root
    width: 800
    height: 600
    visible: true
    title: "SpriteEdit"

    property bool fNewImagefromPopupMenu: false

    // 1. Menu Bar
    menuBar: MenuBar {
        Menu {
            title: qsTr("&File")
            Action {
                text: qsTr("&New")
                onTriggered: {
                    root.fNewImagefromPopupMenu = false  // Flag for onAccept of newImgDlg: for calling the appropriate sprite function
                    newImgDlg.open()
                }
            }
            MenuSeparator{}
            Action {
                text: qsTr("&Open")
                onTriggered:{
                    root.fNewImagefromPopupMenu = false  // Flag for onAccept of newImgDlg: for calling the appropriate sprite function
                    loadFileDlg.open()
                }
            }
            MenuSeparator{}
            Action {
                text: qsTr("&Save")
                onTriggered:{
                    mainForm.spr.saveSprite()
                }
            }
            Action {
                text: qsTr("Save &As...")
                onTriggered: {
                    saveFileDlg.open()
                }
            }
            MenuSeparator{}
            Action {
                text: qsTr("&Quit")
                onTriggered: Qt.quit()
            }
        }
        Menu {
            title: qsTr("&Edit")
            Action {
                text: qsTr("Undo")
                onTriggered: Qt.quit()
            }
            MenuSeparator{}
            Action {
                text: qsTr("Cut")
                shortcut: "Ctrl+X"
                onTriggered: mainForm.ea.onCutRectangle()
            }
            Action {
                text: qsTr("Copy")
                shortcut: "Ctrl+C"
                onTriggered: mainForm.ea.onCopyRectangle()
            }
            Action {
                text: qsTr("Paste")
                shortcut: "Ctrl+V"
                onTriggered: mainForm.ea.onPaste()
            }
        }
        Menu {
            title: qsTr("&Help")
            Action {
                text: qsTr("&About SpriteEdit")
                onTriggered: aboutDlg.open()
            }
        }
    }

    // 1. Create a non-visual ButtonGroup (exclusive by default)
    ButtonGroup {
        id: toolGroup
    }
    // Track the active tool globally in QML
    property string activeTool: "polyline"


    // Reusable custom ToolButton component for clean, consistent styling
    component DrawingToolButton: ToolButton {
        required property string toolId
        required property url iconPath

        icon.source: iconPath
        icon.width: 24
        icon.height: 24
        icon.color: "transparent"

        checkable: true
        ButtonGroup.group: toolGroup

        // 2. Custom highlight background when checked or hovered
        background: Rectangle {
            implicitWidth: 36
            implicitHeight: 36
            radius: 6
            color: parent.checked ? "#2196F333" : (parent.hovered ? "#80808022" : "transparent")
            border.color: parent.checked ? "#2196F3" : "transparent"
            border.width: 1.5
        }

        // Update activeTool the instant this button becomes checked
        onCheckedChanged: {
            if (checked) {
                root.activeTool = toolId
                console.log("Active tool is now:", root.activeTool)
            }
        }

    }

    // 2. Toolbar (assigned to the header property)
    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            DrawingToolButton {
                toolId: "rectangle_select"
                iconPath: "qrc:/icons/rectangle_select.png"
                onClicked: mainForm.ea.setSelectRectMode()
            }
            DrawingToolButton {
                toolId: "polyline"
                checked: true
                iconPath: "qrc:/icons/layer-shape-polyline.png"
                onClicked: mainForm.ea.setPencilMode()
            }
            DrawingToolButton {
                toolId: "rectangle"
                iconPath: "qrc:/icons/layer-shape.png"
                onClicked:  mainForm.ea.setRectangleMode()
            }
            DrawingToolButton {
                toolId: "ellipse"
                iconPath: "qrc:/icons/layer-shape-ellipse.png"
                onClicked: mainForm.ea.setEllipseMode()
            }
            DrawingToolButton {
                toolId: "flood_fill"
                iconPath: "qrc:/icons/flood-fill.png"
                onClicked: mainForm.ea.setFillMode()
            }
            Item { Layout.fillWidth: true } // Pushes remaining items to the right

        }
    }

    // 3. Main Form / Content Area (any direct child fills the remaining space)
    MainForm {
        id: mainForm
        anchors.fill: parent

        // Connections {
        //     target: mainForm.ea
        //     function onClicked() {
        //         console.log("Gauge clicked! New value:", mainForm.ea.value)
        //     }
        // }

        Connections {
            target: mainForm.pa
            // Answer to Signal colorPickerRequested from Palette Object
            function onColorPickerRequested() {
                // display ColorDialog
                coldlg.selectedColor = mainForm.pa.selectColor
                console.log("ColorPickerDialog request: ",mainForm.pa.selectColor)
                coldlg.open()
            }
        }


        // Open the context menu when Sprites emits your C++ signal
        Connections {
            target: mainForm.spr
            function onContextMenuRequested(x, y) {
                mainForm.sprMenu.popup(x, y)
            }
            function onSaveAsRequested() {
                saveFileDlg.open()
            }
        }

        // Connections {
        //     target: mainForm.spr
        // }

        // Handle "New Image" context menu item click -> Open NewImageDialog
        Connections {
            target: mainForm.newImageItem
            function onTriggered() {
                console.log("New Image clicked")
                root.fNewImagefromPopupMenu = true // Flag for onAccept of newImgDlg: for calling the appropriate sprite function
                newImgDlg.open()
            }
        }

        // Handle "Load Image" context menu item click -> Open FileDialog
        Connections {
            target: mainForm.loadImageItem
            function onTriggered() {
                console.log("Load image:")
                root.fNewImagefromPopupMenu = true  // Flag for onAccept of newImgDlg: for calling the appropriate sprite function
                loadFileDlg.open()
            }
        }

        // Handle FileDialog selection -> Pass URL/path to C++
        Connections {
            target: loadFileDlg
            function onAccepted() {
                console.log("Selected image:", loadFileDlg.selectedFile)
                if (root.fNewImagefromPopupMenu == true){
                    mainForm.spr.loadSpritePopupMenu(loadFileDlg.selectedFile);
                }else{
                    mainForm.spr.loadSprite(loadFileDlg.selectedFile);
                }
            }
        }

        // Handle FileDialog selection -> Pass URL/path to C++
        Connections {
            target: saveFileDlg
            function onAccepted() {
                console.log("Selected image:", saveFileDlg.selectedFile)
                mainForm.spr.saveAsSprite(saveFileDlg.selectedFile);
            }
        }

    }


    ColorDialog {
        id: coldlg
        title: "Choose Fill Color"
        onAccepted: {
            mainForm.pa.selectColor = coldlg.selectedColor
            console.log("Select Color request: ",mainForm.pa.selectColor)
        }

    }

    NewImageDialog {
        id: newImgDlg

        onAccepted: {
            // Pass the selected dimensions to C++ when OK is clicked
            var w = imgWidth
            var h = imgHeight
            console.log("Creating new image:", w, "x", h)
            if (root.fNewImagefromPopupMenu == true){
                mainForm.spr.newSpritePopupMenu(w, h)
            }else{
                mainForm.spr.newSprite(w, h)
            }
        }
    }

    AboutDialog {
        id: aboutDlg

    }

    FileDialog {
        id: loadFileDlg
        title: "Load Sprite Image"
        fileMode: FileDialog.OpenFile
        nameFilters: ["Image files (*.png *.jpg *.jpeg *.bmp *.gif)", "All files (*)"]
    }

    FileDialog {
        id: saveFileDlg
        title: "Load Sprite Image"
        fileMode: FileDialog.SaveFile
        nameFilters: ["Image files (*.png *.jpg *.jpeg *.bmp *.gif)", "All files (*)"]
    }

    // 4. Status Bar (assigned to the footer property)
    footer: StatusBar {
        id: statusBar
        defaultText: "Ready"

        Connections {
            target: mainForm.ea

            function onStatusMessageRequested(message, timeout) {
                statusBar.showMessage(message, timeout)
            }

            function onStatusClearRequested() {
                statusBar.clearMessage()
            }
        }

        // Extra items placed here automatically appear on the right side
        // ToolSeparator {}
        // Label {
        //     text: "UTF-8"
        // }
    }

    // Reusable DragHandler template for ANY dialog
    Component {
        id: dialogDragComponent
        DragHandler {
            property Dialog targetDialog
            property point startPos
            target: null

            onActiveChanged: {
                if (active && targetDialog) {
                    startPos = Qt.point(targetDialog.x, targetDialog.y)
                }
            }

            onTranslationChanged: {
                if (targetDialog) {
                    targetDialog.x = startPos.x + translation.x
                    targetDialog.y = startPos.y + translation.y
                }
            }
        }
    }


    // Helper function to attach dragging to any dialog
    function makeDraggable(dialog) {
        if (dialog && dialog.header) {
            // 1. Attach drag handler
            dialogDragComponent.createObject(dialog.header, { targetDialog: dialog })
        }
    }


    Component.onCompleted: {
        console.log("Window and children are instantiated")

        makeDraggable(newImgDlg)
        makeDraggable(aboutDlg)

        // Wiring Signal/Slots between Palette and Editarea
        //mainForm.pa.foregroundColorChanged.connect(mainForm.ea.onForegroundColorChanged)

        // Call your initialization functions or C++ backend methods here
        //mainForm.pa.load(".","myPalette.txt");
    }

    Component.onDestruction: {
        console.log("Window is being destroyed")

        // Backuo current Palette colors
        mainForm.pa.save(".","myPalette.txt");

    }

}
