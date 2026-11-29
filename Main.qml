import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import context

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

    ListView {
        id: mListView
        anchors.fill: parent
        model: myModel
        delegate: Rectangle {
            height: 90
            radius: 10
            color: "gray"
            border.color: "cyan"
            width: parent.width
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
                        Wrapper.setNames(index, text);
                    }
                }
                SpinBox {
                    editable: true
                    value: age
                    Layout.fillWidth: true
                    background: Rectangle {
                        color: "white"
                    }

                    onValueChanged: {
                        if (value === model.age) {} else {
                            Wrapper.setAge(index, value);
                        }
                    }
                }
                Rectangle {
                    width: 50
                    height: 50
                    color: favoriteColor
                }
            }
        }
    }

    Button {
        id: mButton
        width: parent.width
        anchors.bottom: parent.bottom
        height: 50
        text: "Add Person"
        onClicked: {
            Wrapper.addPerson();
        }
    }
}
