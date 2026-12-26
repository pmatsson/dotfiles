// amber crt login. background.png comes from ~/.config/scripts/mklockscreen login
import QtQuick

Rectangle {
    id: root
    width: 1920
    height: 1200
    color: "#0d0b07"

    readonly property color amber: "#ffb000"
    readonly property color dim: "#9a6a00"
    readonly property color faint: "#4a3300"
    readonly property color hot: "#ffd27a"
    readonly property color red: "#ff3b1f"

    // background.png is 3840x2400 and cropped to fill: map its pixels to the screen
    readonly property real s: Math.max(width / 3840, height / 2400)
    function ix(px) { return (width - 3840 * s) / 2 + px * s }
    function iy(px) { return (height - 2400 * s) / 2 + px * s }

    FontLoader { id: mono; source: "fonts/JetBrainsMonoNerdFontMono-Regular.ttf" }
    readonly property string family: mono.status === FontLoader.Ready ? mono.font.family : "JetBrainsMono Nerd Font Mono"
    readonly property real fontSize: 40 * s

    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0

    // sessionModel can't be indexed from QML, so mirror its names here
    Repeater {
        id: sessions
        model: sessionModel
        delegate: Item { required property string name; property string sname: name }
    }
    function sessionName() {
        if (sessions.count === 0) return "-"   // also makes bindings track the repeater
        var it = sessions.itemAt(sessionIndex)
        return it ? it.sname.toLowerCase() : "-"
    }

    function login() {
        if (user.text.length === 0) { user.forceActiveFocus(); return }
        status.text = "authenticating"
        status.color = dim
        sddm.login(user.text, password.text, sessionIndex)
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            password.text = ""
            status.text = "login incorrect"
            status.color = red
            password.forceActiveFocus()
        }
        function onLoginSucceeded() { status.text = "" }
    }

    Image {
        anchors.fill: parent
        source: config.background
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    // the form sits in the empty middle of the background, under the banner
    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: iy(1080)
        spacing: 36 * s

        component Field: Row {
            property var theme   // inline components can't see the root id: pass it in
            id: field
            property alias label: label.text
            property alias text: input.text
            property alias echoMode: input.echoMode
            property alias input: input
            property Item next
            property Item prev
            signal accepted()
            spacing: 24 * theme.s

            Text {
                id: label
                width: 200 * theme.s
                color: input.activeFocus ? theme.amber : theme.dim
                font.family: theme.family
                font.pixelSize: theme.fontSize
                horizontalAlignment: Text.AlignRight
            }
            Text {
                text: "›"
                color: input.activeFocus ? theme.amber : theme.faint
                font.family: theme.family
                font.pixelSize: theme.fontSize
            }
            Item {
                width: 760 * theme.s
                height: input.height + 14 * theme.s

                TextInput {
                    id: input
                    width: parent.width
                    color: theme.hot
                    selectionColor: theme.dim
                    selectedTextColor: "#0d0b07"
                    font.family: theme.family
                    font.pixelSize: theme.fontSize
                    clip: true
                    passwordCharacter: "*"
                    KeyNavigation.tab: field.next
                    KeyNavigation.backtab: field.prev
                    Keys.onReturnPressed: field.accepted()
                    Keys.onEnterPressed: field.accepted()
                    cursorDelegate: Rectangle {
                        width: theme.fontSize * 0.6
                        color: theme.amber
                        opacity: input.activeFocus ? 1 : 0   // visible is driven by the blink
                    }
                }
                Rectangle {
                    anchors.bottom: parent.bottom
                    width: parent.width
                    height: Math.max(1, 3 * theme.s)
                    color: input.activeFocus ? theme.amber : theme.faint
                }
            }
        }

        Field {
            theme: root
            id: userField
            label: "user"
            text: userModel.lastUser
            next: passField.input
            prev: powerButton
            onAccepted: passField.input.forceActiveFocus()
        }
        Field {
            theme: root
            id: passField
            label: "password"
            echoMode: TextInput.Password
            next: sessionButton
            prev: userField.input
            onAccepted: root.login()
        }
        Text {
            id: status
            x: (200 + 24) * s + root.fontSize
            color: root.red
            font.family: root.family
            font.pixelSize: root.fontSize * 0.8
        }
    }
    readonly property Item user: userField.input
    readonly property Item password: passField.input

    // session and power, inside the frame's bottom-right corner
    Row {
        x: ix(3840 - 170) - width
        y: iy(2400 - 90 - 70) - height
        spacing: 56 * s

        component Action: Text {
            property var theme
            id: action
            signal activated()
            color: activeFocus || area.containsMouse ? theme.amber : theme.dim
            font.family: theme.family
            font.pixelSize: theme.fontSize * 0.85
            Keys.onReturnPressed: activated()
            Keys.onEnterPressed: activated()
            Keys.onSpacePressed: activated()
            MouseArea {
                id: area
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: action.activated()
            }
        }

        Action {
            theme: root
            id: sessionButton
            text: "session: " + root.sessionName()
            KeyNavigation.backtab: password
            KeyNavigation.tab: rebootButton
            onActivated: root.sessionIndex = (root.sessionIndex + 1) % Math.max(1, sessions.count)
        }
        Action {
            theme: root
            id: rebootButton
            text: "reboot"
            visible: sddm.canReboot
            KeyNavigation.backtab: sessionButton
            KeyNavigation.tab: powerButton
            onActivated: sddm.reboot()
        }
        Action {
            theme: root
            id: powerButton
            text: "poweroff"
            visible: sddm.canPowerOff
            KeyNavigation.backtab: rebootButton
            KeyNavigation.tab: user
            onActivated: sddm.powerOff()
        }
    }

    Component.onCompleted: {
        if (user.text.length > 0) password.forceActiveFocus()
        else user.forceActiveFocus()
    }
}
