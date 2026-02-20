# Simplayer

[简体中文](./README_zh.md)

Simplayer is a simple media player based on Qml. Referencing the official Qt MediaPlayer example, it implements basic media playback functionality.

## Features

- **Video Playback**: Supports various video formats through Qt Multimedia framework
- **Keyboard Shortcuts**: Convenient keyboard controls for common operations
- **Fullscreen Mode**: Toggle between fullscreen and windowed mode
- **Playback Controls**: Play/pause, seek, and adjust volume
- **Playback Speed**: Adjustable playback rates (0.5x, 1x, 1.5x, 2x, 2.5x, 3x)
- **File Format Support**: Automatically detects and filters supported media formats

## Keyboard Shortcuts

| Shortcut | Function |
|----------|----------|
| Space    | Play/Pause |
| Escape   | Exit fullscreen / Close player |
| Left     | Seek backward 5 seconds |
| Right    | Seek forward 5 seconds |
| Up       | Increase volume |
| Down     | Decrease volume |
| +        | Increase playback speed |
| -        | Decrease playback speed |
| Double-click | Toggle fullscreen |

### Environment

- Windows 11 25H2
- Qt 6.10.2
- CMake 3.16 or later
- C++ compiler supporting C++17

## References

- Based on Qt Quick MediaPlayer example
- Built with Qt 6 framework
