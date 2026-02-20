import QtQuick
import QtQuick.Controls.Fusion
import Config

ToolTip {
    id: control
    x: parent ? (parent.width - implicitWidth) / 2 : 0
    y: -implicitHeight - 3
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    margins: 6
    padding: 6
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent | Popup.CloseOnReleaseOutsideParent
    contentItem: Text {
        text: control.text
        wrapMode: Text.Wrap
        color: Config.secondaryColor
    }
    background: Rectangle {
        color: Qt.rgba(50/255,49/255,48/255,1) 
        radius: 3
    }
}
