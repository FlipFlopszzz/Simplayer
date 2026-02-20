pragma Singleton
import QtQml
import Config

QtObject {
    function iconSource(fileName, addSuffix = true) {
        return Qt.resolvedUrl("icons/" + Config.iconName(fileName, addSuffix))
    }
}
