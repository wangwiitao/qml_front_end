import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs

// import context

ApplicationWindow {
    id: root
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")
    property bool lightMode: Application.styleHints.colorScheme === Qt.Light
    property color reallyDark: "#1f1f1f"
    property color dark: "#262626"
    property color reallyLight: "#e7e7e7"
    property color light: "#e0e0e0"

    ColumnLayout {
        anchors.fill: parent
        PersonModel {
            id: modelId
        }

        ListView {
            id: mListView
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: modelId
            delegate: Rectangle {
                height: 90
                radius: 10
                color: "gray"
                border.color: "cyan"
                width: root.width
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 20

                    TextField {
                        text: names
                        Layout.fillWidth: true
                        background: Rectangle {
                            color: "white"
                        }

                        onEditingFinished: {
                            console.log("Editing finished, new text is :" + text + " at index :" + index);
                            model.names = text; //The roles here are defined in model class

                        }
                    }

                    SpinBox {
                        id: mSpinbox
                        editable: true
                        Layout.fillWidth: true
                        background: Rectangle {
                            color: "white"
                        }

                        onValueChanged: {
                            model.age = value;
                        }
                        Component.onCompleted: {
                            mSpinbox.value = age;
                        }
                    }
                    Rectangle {
                        width: 50
                        height: 50
                        color: favoriteColor
                        MouseArea {
                            anchors.fill: parent
                            ColorDialog {
                                id: colorDialog
                                title: "Please choose a color"
                                onAccepted: {
                                    console.log("You chose: " + colorDialog.selectedColor);
                                    model.favoriteColor = colorDialog.selectedColor;
                                }
                                onRejected: {
                                    console.log("Canceled");
                                }
                            }

                            onClicked: {
                                colorDialog.open();
                            }
                        }
                    }
                }
            }
        }

        RowLayout {
            width: parent.width
            Button {
                Layout.fillWidth: true
                height: 50
                text: "Add Person"
                onClicked: {
                    input.openDialog();
                }
                InputDialog {
                    id: input
                    onInputDialogAccepted: {
                        console.log("Here in main, dialog accepted");
                        console.log(" names : " + personNames + " age :" + personAge);
                        modelId.addPerson(personNames, personAge, "yellowgreen");
                    }
                }
            }
            Button {
                Layout.fillWidth: true
                height: 50
                text: "Remove Last"
                onClicked: {
                    modelId.removeLastItem();
                }
            }
        }
    }
}
