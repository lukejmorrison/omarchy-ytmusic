import QtQuick
import qs.Commons
import qs.Ui

Item {
  id: root

  property var service: null
  property color foreground: Color.foreground
  property color accent: Color.accent
  property real areaRadius: Math.max(Style.space(14), Style.cornerRadius)
  property int activeBand: -1
  property bool compact: false

  readonly property var bands: root.service ? root.service.eqBands : []
  readonly property string presetName: root.service ? root.service.eqPreset : "Flat"
  readonly property var labels: root.service ? root.service.eqLabels : []

  implicitHeight: root.compact ? Style.space(56) : Style.space(72)
  implicitWidth: bandRow.implicitWidth + presetButton.implicitWidth + Style.space(12)

  function bandGain(index) {
    if (!root.bands || index < 0 || index >= root.bands.length) return 0
    return Number(root.bands[index]) || 0
  }

  function bandLabel(index) {
    if (root.labels && index >= 0 && index < root.labels.length)
      return String(root.labels[index])
    return ""
  }

  function formatGain(value) {
    var gain = Number(value) || 0
    if (Math.abs(gain) < 0.05) return "0"
    return (gain > 0 ? "+" : "") + Math.round(gain)
  }

  Row {
    id: bandRow
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    spacing: root.compact ? Style.space(2) : Style.space(4)

    Repeater {
      model: 10
      delegate: Item {
        required property int index
        width: root.compact ? Style.space(18) : Style.space(22)
        height: root.compact ? Style.space(48) : Style.space(60)

        readonly property real gain: root.bandGain(index)
        readonly property bool hot: root.activeBand === index

        Rectangle {
          anchors.bottom: label.top
          anchors.bottomMargin: Style.space(3)
          anchors.horizontalCenter: parent.horizontalCenter
          width: parent.width - Style.space(4)
          height: parent.height - label.implicitHeight - Style.space(6)
          radius: Style.space(4)
          color: Style.normalFillFor(root.foreground, root.accent)
          border.width: 1
          border.color: hot
            ? Style.controlBorder(true, true, root.foreground, root.accent)
            : Qt.rgba(root.foreground.r, root.foreground.g, root.foreground.b, 0.12)

          Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.margins: Style.space(2)
            width: parent.width - Style.space(4)
            height: Math.max(Style.space(4), (parent.height - Style.space(4))
              * ((gain + 12) / 24))
            radius: Style.space(3)
            color: hot || Math.abs(gain) >= 0.05
              ? Style.selectedFillFor(root.foreground, root.accent)
              : Qt.rgba(root.foreground.r, root.foreground.g, root.foreground.b, 0.18)
          }
        }

        Text {
          id: label
          anchors.bottom: parent.bottom
          anchors.horizontalCenter: parent.horizontalCenter
          width: parent.width
          horizontalAlignment: Text.AlignHCenter
          text: hot || Math.abs(gain) >= 0.05
            ? ((gain > 0 ? "+" : "") + (Math.abs(gain) < 0.05 ? "0" : String(Math.round(gain))))
            : root.bandLabel(index)
          color: hot
            ? Style.selectedStateColor(root.foreground, root.accent)
            : Qt.darker(root.foreground, 1.35)
          font.family: Style.font.family
          font.pixelSize: root.compact ? Style.font.caption : Style.font.bodySmall
          font.bold: hot
        }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          acceptedButtons: Qt.LeftButton
          cursorShape: Qt.PointingHandCursor
          onPressed: function(mouse) {
            root.activeBand = index
            adjustGain(mouse.y)
          }
          onPositionChanged: function(mouse) {
            if (pressed) adjustGain(mouse.y)
          }
          onReleased: root.activeBand = -1
          onExited: if (!pressed) root.activeBand = -1

          function adjustGain(y) {
            if (!root.service) return
            var trackTop = Style.space(6)
            var trackBottom = parent.height - label.implicitHeight - Style.space(8)
            var span = Math.max(1, trackBottom - trackTop)
            var ratio = 1 - Math.max(0, Math.min(1, (y - trackTop) / span))
            var next = Math.round((ratio * 24 - 12) * 2) / 2
            root.service.setEqBand(index, next)
          }
        }

        PanelToolTip {
          visible: hot
          text: root.bandLabel(index) + " Hz · "
            + ((gain > 0 ? "+" : "") + gain.toFixed(1) + " dB")
        }
      }
    }
  }

  Button {
    id: presetButton
    anchors.left: bandRow.right
    anchors.leftMargin: Style.space(8)
    anchors.verticalCenter: parent.verticalCenter
    text: root.presetName
    iconText: "󰓃"
    foreground: root.foreground
    tooltipText: "Cycle EQ preset · E"
    Accessible.name: "EQ preset " + root.presetName
    onClicked: if (root.service) root.service.cycleEqPreset()
  }
}
