import QtQuick 2.0
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#0d1117"
    property int sessionIndex: session.index

    Connections {
        target: sddm
        function onLoginFailed() { txtMessage.text = "Incorrect password"; passwordBox.text = ""; }
    }

    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.45
    }

    Rectangle {
        width: 380
        height: 410
        anchors.centerIn: parent
        radius: 18
        color: "#cc12141c"
        border.color: "#409dd2ff"
        border.width: 1

        Column {
            anchors.centerIn: parent
            spacing: 16
            width: 300

            Image {
                source: "logo.png"
                width: 84
                height: 84
                fillMode: Image.PreserveAspectFit
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Text {
                text: "Daaman OS"
                color: "#e6edf3"
                font.pixelSize: 20
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }

            ComboBox {
                id: session
                width: 300
                height: 36
                model: sessionModel
                index: sessionModel.lastIndex
            }

            TextBox {
                id: userBox
                width: 300
                height: 38
                text: userModel.lastUser
                color: "#1e222e"
                textColor: "#e6edf3"
                borderColor: "#409dd2ff"
                font.pixelSize: 14
            }

            PasswordBox {
                id: passwordBox
                width: 300
                height: 38
                color: "#1e222e"
                textColor: "#e6edf3"
                borderColor: "#409dd2ff"
                font.pixelSize: 14
                focus: true
                Keys.onReturnPressed: sddm.login(userBox.text, passwordBox.text, session.index)
            }

            Button {
                width: 300
                height: 38
                text: "Sign In"
                color: "#3186ff"
                textColor: "#ffffff"
                onClicked: sddm.login(userBox.text, passwordBox.text, session.index)
            }

            Text {
                id: txtMessage
                text: ""
                color: "#ff6b6b"
                font.pixelSize: 12
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
