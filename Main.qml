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

    FootBallTeam {
        id: team1Id
        title: "Rayon Sports"
        coatch: "Raul Shung"
        captain: Player {
            name: "Captain"
            position: "Middle Field"
            playing: true
        }

        players: [
            Player {
                name: "Player1"
                position: "Striker"
                playing: true
            },
            Player {
                name: "Player2"
                position: "Middle Field"
                playing: true
            },
            Player {
                name: "Player3"
                position: "Middle Field"
                playing: true
            },
            Player {
                name: "Daniel"
                position: "None"
                playing: false
            }
        ]
    }

    ListView {
        anchors.fill: parent
        model: team1Id.players
        delegate: Rectangle {
            width: parent.width
            height: 50
            border.width: 1
            border.color: "yellowgreen"
            color: "beige"

            Text {
                anchors.centerIn: parent
                text: name
                font.pointSize: 20
            }
        }
    }

    Component.onCompleted: function () {
        console.log("We have " + team1Id.players.length + " players in team " + team1Id.title);
    }
}
