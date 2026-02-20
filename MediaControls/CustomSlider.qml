import QtQuick
import QtQuick.Controls.Fusion
import Config
import MediaControls

Slider {
    property var backgroundColor: Config.highlightColor
    property double backgroundOpacity: 0.2

    property bool tooltipEnabled: true
    property string text: control.value.toFixed(1)
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitHandleWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitHandleHeight + topPadding + bottomPadding)
    padding: 6
    handle: Item {
        x: control.leftPadding + (control.horizontal ? control.visualPosition * (control.availableWidth - width) : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal ? (control.availableHeight - height) / 2 : control.visualPosition * (control.availableHeight - height))
        implicitWidth: 20
        implicitHeight: 20
        width: implicitWidth
        height: implicitHeight

        Rectangle {
            anchors.fill: parent
            radius: 10
            color: Qt.rgba(69/255, 69/255, 69/255, 1)
        }

        Rectangle {
            width: 10
            height: 10
            radius: 5
            color: Config.highlightColor
            anchors.centerIn: parent

            Behavior on scale {
                NumberAnimation {
                    duration: 167
                    easing.type: Easing.OutCubic
                }
            }

            scale: {
                if (control.pressed) {
                    return 0.9
                }
                return control.hovered ? 1.2 : 1
            }
        }
    }
    background: Item {
        x: control.leftPadding + (control.horizontal ? 0 : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal ? (control.availableHeight - height) / 2 : 0)
        implicitWidth: control.horizontal ? 180 : 6
        implicitHeight: control.horizontal ? 6 : 180
        width: control.horizontal ? control.availableWidth : implicitWidth
        height: control.horizontal ? implicitHeight : control.availableHeight
        Rectangle{
            anchors.fill: parent
            anchors.margins: 1
            radius: 2
            color: Qt.rgba(162/255,162/255,162/255,1) 
        }
        scale: control.horizontal && control.mirrored ? -1 : 1
        Rectangle {
            y: control.horizontal ? 0 : control.visualPosition * parent.height
            width: control.horizontal ? control.position * parent.width : 6
            height: control.horizontal ? 6 : control.position * parent.height
            radius: 3
            color: Config.highlightColor
        }
    }
    CustomTooltip {
        parent: control.handle
        visible: control.tooltipEnabled && (control.pressed || control.hovered)
        text:control.text
    }
}
