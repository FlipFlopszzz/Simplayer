import QtQuick
import QtQuick.Window
import QtQuick.Controls.Fusion
import QtMultimedia
import MediaControls
import Config
import QtQuick.Layouts

ApplicationWindow {
  id: root
  width: 1200
  height: 780
  minimumHeight: 460
  minimumWidth: 640
  visible: true
  visibility: Window.FullScreen
  color: Config.mainColor
  title: qsTr("Simplayer")
  required property url source

  Shortcut {
    sequence: "Space"
    autoRepeat: false
    onActivated: {
      if (mediaPlayer.playbackState === MediaPlayer.PlayingState) {
        mediaPlayer.pause()
      } else {
        mediaPlayer.play()
      }
    }
  }

  Shortcut {
    sequence: "Escape"
    autoRepeat: false
    onActivated: {
      if (videoOutput.fullScreen) {
        root.showNormal()
        videoOutput.fullScreen = false
      } else {
        root.close()
      }
    }
  }

  Shortcut {
    sequence: "Left"
    onActivated: {
      mediaPlayer.setPosition(mediaPlayer.position - 5000)
    }
  }

  Shortcut {
    sequence: "Right"
    onActivated: {
      mediaPlayer.setPosition(mediaPlayer.position + 5000)
    }
  }

  Shortcut {
    sequence: "Up"
    onActivated: {
      mediaPlayer.audioOutput.volume = Math.min(
            1.0, mediaPlayer.audioOutput.volume + 0.05)
      showVolumeIndicator()
    }
  }

  Shortcut {
    sequence: "Down"
    onActivated: {
      mediaPlayer.audioOutput.volume = Math.max(
            0.0, mediaPlayer.audioOutput.volume - 0.05)
      showVolumeIndicator()
    }
  }

  Shortcut {
    sequence: "="
    onActivated: {
      // 播放倍数增加
      const rates = [0.5, 1, 1.5, 2, 2.5, 3]
      let currentRate = mediaPlayer.playbackRate
      let currentIndex = rates.indexOf(currentRate)
      if (currentIndex === -1) {
        // 如果当前速率不在列表中，找到最接近的下一个
        for (var i = 0; i < rates.length; i++) {
          if (rates[i] > currentRate) {
            currentIndex = i - 1
            break
          }
        }
      }
      let nextIndex = Math.min(rates.length - 1, currentIndex + 1)
      mediaPlayer.playbackRate = rates[nextIndex]
      showRateIndicator()
    }
  }

  Shortcut {
    sequence: "-"
    onActivated: {
      // 播放倍数减小
      const rates = [0.5, 1, 1.5, 2, 2.5, 3]
      let currentRate = mediaPlayer.playbackRate
      let currentIndex = rates.indexOf(currentRate)
      if (currentIndex === -1) {
        // 如果当前速率不在列表中，找到最接近的上一个
        for (var i = rates.length - 1; i >= 0; i--) {
          if (rates[i] < currentRate) {
            currentIndex = i + 1
            break
          }
        }
      }
      let nextIndex = Math.max(0, currentIndex - 1)
      mediaPlayer.playbackRate = rates[nextIndex]
      showRateIndicator()
    }
  }

  function closeOverlays() {}

  function showOverlay(overlay) {
    closeOverlays()
    overlay.visible = true
  }

  function openFile(path) {
    mediaPlayer.source = path
    mediaPlayer.play()
  }

  MouseArea {
    id: mouseArea
    anchors.fill: parent
    hoverEnabled: true
    onPositionChanged: {
      if (!controlContainer.opacity) {
        showControls.start()
      } else {
        timer.restart()
      }
    }
  }

  Timer {
    id: timer
    interval: 2000
    onTriggered: {
      if (!seeker.isMediaSliderPressed) {
        hideControls.start()
      } else {
        timer.restart()
      }
    }
  }

  MediaDevices {
    id: mediaDevices
    onAudioOutputsChanged: {
      mediaPlayer.audioOutput.device = defaultAudioOutput
    }
  }

  MediaPlayer {
    id: mediaPlayer

    playbackRate: 1.0
    videoOutput: videoOutput
    audioOutput: AudioOutput {
      id: audio
      volume: 1.0
    }
    loops: MediaPlayer.Infinite
  }

  VideoOutput {
    id: videoOutput

    anchors.fill: parent
    visible: mediaPlayer.hasVideo

    property bool fullScreen: true

    TapHandler {
      onDoubleTapped: {
        if (parent.fullScreen) {
          root.showNormal()
        } else {
          root.showFullScreen()
        }
        parent.fullScreen = !parent.fullScreen
      }
      onTapped: {
        root.closeOverlays()
      }
    }
  }

  Rectangle {
    id: background
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.top: controlContainer.top
    color: Config.mainColor
    opacity: videoOutput.fullScreen ? 0.75 : 0.5
    z: 1
  }

  Item {
    id: controlContainer
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    height: seeker.height
    z: 3

    PlaybackSeekControl {
      id: seeker
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      mediaPlayer: mediaPlayer
    }
  }

  ParallelAnimation {
    id: hideControls

    NumberAnimation {
      targets: [controlContainer, background]
      property: "opacity"
      to: 0
      duration: 1000
      easing.type: Easing.InOutQuad
    }
    NumberAnimation {
      target: controlContainer
      property: "anchors.bottomMargin"
      to: -controlContainer.height
      duration: 1000
      easing.type: Easing.InOutQuad
    }
  }

  ParallelAnimation {
    id: showControls

    NumberAnimation {
      targets: [controlContainer]
      property: "opacity"
      to: 1
      duration: 1000
      easing.type: Easing.InOutQuad
    }
    NumberAnimation {
      target: background
      property: "opacity"
      to: 0.5
      duration: 1000
      easing.type: Easing.InOutQuad
    }
    NumberAnimation {
      target: controlContainer
      property: "anchors.bottomMargin"
      to: 0
      duration: 1000
      easing.type: Easing.InOutQuad
    }
  }

  // 调整指示弹窗
  Rectangle {
    id: indicatorPopup
    width: 100
    height: 50
    color: "#60000000"
    radius: 8
    anchors.centerIn: parent
    visible: false
    z: 10

    // 音量指示容器（横向排列）
    RowLayout {
      id: volumeContainer
      anchors.fill: parent
      visible: false
      spacing: 10

      // 音量图标
      Image {
        id: volumeIcon
        source: mediaPlayer.audioOutput.volume === 0 ? Images.iconSource(
                                                         "mute") : Images.iconSource(
                                                         "volume")
        width: 20
        height: 20
        Layout.alignment: Qt.AlignVCenter
        Layout.leftMargin: 10
      }

      // 音量文本
      Text {
        id: volumeText
        text: Math.round(mediaPlayer.audioOutput.volume * 100) + "%"
        color: "#ffffff"
        font.pixelSize: 18
        font.weight: Font.Bold
        Layout.alignment: Qt.AlignVCenter
        Layout.rightMargin: 10
      }
    }

    // 播放倍数文本
    Text {
      id: rateText
      text: mediaPlayer.playbackRate.toFixed(1) + "x"
      color: "#ffffff"
      font.pixelSize: 24
      font.weight: Font.Bold
      anchors.centerIn: parent
      visible: false
    }
  }

  // 淡出动画
  NumberAnimation {
    id: fadeOutAnimation
    target: indicatorPopup
    property: "opacity"
    to: 0
    duration: 500
    onFinished: {
      indicatorPopup.visible = false
      indicatorPopup.opacity = 1
      volumeContainer.visible = false
      rateText.visible = false
    }
  }

  // 淡出定时器
  Timer {
    id: fadeOutTimer
    interval: 1000
    onTriggered: {
      fadeOutAnimation.start()
    }
  }

  // 显示音量调整指示
  function showVolumeIndicator() {
    volumeContainer.visible = true
    rateText.visible = false
    indicatorPopup.visible = true
    indicatorPopup.opacity = 1

    // 重置淡出定时器
    fadeOutTimer.restart()
  }

  // 显示播放倍数调整指示
  function showRateIndicator() {
    volumeContainer.visible = false
    rateText.visible = true
    indicatorPopup.visible = true
    indicatorPopup.opacity = 1

    // 重置淡出定时器
    fadeOutTimer.restart()
  }

  Component.onCompleted: {
    if (source.toString().length > 0)
      openFile(source)
    else
      mediaPlayer.play()
  }
}
