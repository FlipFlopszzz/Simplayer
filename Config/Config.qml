pragma Singleton
import QtQuick

QtObject {
    enum Theme {
        Light,
        Dark
    }

    property int activeTheme : Config.Theme.Dark

    readonly property bool isMobileTarget : Qt.platform.os === "android" || Qt.platform.os === "ios"
    readonly property color mainColor : activeTheme ? "#000000" : "#FFFFFF"
    readonly property color secondaryColor : activeTheme ? "#FFFFFF" : "#000000"
    readonly property color highlightColor : activeTheme ? "#4CA0E0" : "#4CA0E0"

    function iconName(fileName, addSuffix = true) {
        return `${fileName}${".svg"}`
    }
}
