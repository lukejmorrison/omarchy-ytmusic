import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Ui

Item {
  id: root

  property url source: ""
  property real radius: Math.max(Style.space(14), Style.cornerRadius)
  property color foreground: Color.foreground
  property color accent: Color.accent
  property string altText: "Album artwork"
  property string placeholderText: "󰝚"
  property int sourceSize: 128

  readonly property bool ready: image.status === Image.Ready

  Accessible.role: Accessible.Graphic
  Accessible.name: root.altText

  Rectangle {
    id: mask
    anchors.fill: parent
    radius: root.radius
    visible: false
    color: "white"
    layer.enabled: true
    layer.smooth: true
  }

  Item {
    anchors.fill: parent
    layer.enabled: true
    layer.smooth: true
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: mask
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }

    Rectangle {
      anchors.fill: parent
      color: Style.normalFillFor(root.foreground, root.accent)
    }

    Image {
      id: image
      anchors.fill: parent
      source: root.source
      sourceSize.width: root.sourceSize
      sourceSize.height: root.sourceSize
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
      cache: true
      smooth: true
      visible: status === Image.Ready
    }

    Text {
      anchors.centerIn: parent
      visible: !root.ready
      text: root.placeholderText
      color: Qt.darker(root.foreground, 1.35)
      font.family: Style.font.family
      font.pixelSize: Style.font.iconLarge
    }
  }

  Rectangle {
    anchors.fill: parent
    radius: root.radius
    color: "transparent"
    border.width: Math.max(1, Style.normalBorderWidth)
    border.color: Style.controlBorder(false, false, root.foreground, root.accent)
  }
}
