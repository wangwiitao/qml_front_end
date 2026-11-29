import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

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

    Counter {
        id: counterId
    }

    Column {
        anchors.centerIn: parent
        spacing: 10

        Rectangle {
            width: 200
            height: 200
            radius: 20
            color: (counterId.count >= 0) ? "green" : "red"

            Text {
                id: mText
                text: counterId.count
                anchors.centerIn: parent
                font.pointSize: 40
                color: "white"
            }
        }

        Button {
            width: 200
            text: "Start"
            onClicked: {
                counterId.start();
            }
        }
        Button {
            width: 200
            text: "Stop"
            onClicked: {
                counterId.stop();
            }
        }

        Button {
            width: 200
            text: "Up"
            onClicked: {
                counterId.counting = Counting.UP;
            }
        }

        Button {
            width: 200
            text: "Down"
            onClicked: {
                counterId.counting = Counting.DOWN;
            }
        }
    }
}
