import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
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

    Person {
        name: "Johnson"
        age: 20

        Timer.running: false
        Timer.interval: 1000
        Timer.onTimerOut: function () {
            console.log("Timeout for person object");
        }
    }

    Rectangle {
        id: rectId
        width: 200
        height: 200
        color: "lightgray"

        Timer.running: true
        Timer.interval: 500
        Timer.onTimerOut: function () {
            console.log("Timer out for rect");
        }
    }
}
