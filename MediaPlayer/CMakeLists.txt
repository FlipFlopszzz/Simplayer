qt_add_library(MediaPlayer STATIC)

set_source_files_properties(Images.qml
    PROPERTIES
        QT_QML_SINGLETON_TYPE true
)

qt_add_qml_module(MediaPlayer
    URI "MediaPlayer"
    QML_FILES
        "Main.qml"
        "Images.qml"
    RESOURCES
        "icons/mute.svg"
        "icons/volume.svg"
    DEPENDENCIES
        TARGET Config
        TARGET MediaControls
)
