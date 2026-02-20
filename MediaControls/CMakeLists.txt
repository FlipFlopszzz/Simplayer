qt_add_library(MediaControls STATIC)

target_link_libraries(MediaControls PRIVATE Qt6::Quick)

qt_add_qml_module(MediaControls
    URI "MediaControls"
    OUTPUT_DIRECTORY MediaControls
    QML_FILES
        "PlaybackSeekControl.qml"
        "CustomSlider.qml"
        "CustomTooltip.qml"
    DEPENDENCIES TARGET Config
)
