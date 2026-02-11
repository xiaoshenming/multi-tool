import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Modules.DesktopWidgets
import qs.Widgets

DraggableDesktopWidget {
  id: root
  property var pluginApi: null

  property var mainInstance: pluginApi?.mainInstance
  readonly property real cpuTemp: mainInstance?.cpuTemp ?? 0
  readonly property real gpuTemp: mainInstance?.gpuTemp ?? 0
  readonly property int fan1Speed: mainInstance?.fan1Speed ?? 0
  readonly property int fan2Speed: mainInstance?.fan2Speed ?? 0

  implicitWidth: 200
  implicitHeight: 160

  ColumnLayout {
    anchors.fill: parent
    anchors.margins: Style.marginL
    spacing: Style.marginS

    NIcon {
      icon: "mode_fan"
      pointSize: Style.fontSizeXL
      color: Color.mPrimary
      Layout.alignment: Qt.AlignHCenter

      RotationAnimation on rotation {
        from: 0; to: 360
        duration: root.fan1Speed > 0 ? Math.max(200, 60000 / root.fan1Speed) : 0
        loops: Animation.Infinite
        running: root.fan1Speed > 0
      }
    }

    RowLayout {
      Layout.alignment: Qt.AlignHCenter
      spacing: Style.marginL

      ColumnLayout {
        spacing: 2
        NText {
          text: root.cpuTemp.toFixed(0) + "°C"
          font.pointSize: Style.fontSizeL
          font.weight: Font.Bold
          font.family: Settings.data.ui.fontFixed
          color: root.cpuTemp > 80 ? Color.mError : Color.mOnSurface
          Layout.alignment: Qt.AlignHCenter
        }
        NText {
          text: "CPU"
          font.pointSize: Style.fontSizeXS
          color: Color.mOnSurfaceVariant
          Layout.alignment: Qt.AlignHCenter
        }
      }

      ColumnLayout {
        spacing: 2
        NText {
          text: root.gpuTemp.toFixed(0) + "°C"
          font.pointSize: Style.fontSizeL
          font.weight: Font.Bold
          font.family: Settings.data.ui.fontFixed
          color: root.gpuTemp > 80 ? Color.mError : Color.mOnSurface
          Layout.alignment: Qt.AlignHCenter
        }
        NText {
          text: "GPU"
          font.pointSize: Style.fontSizeXS
          color: Color.mOnSurfaceVariant
          Layout.alignment: Qt.AlignHCenter
        }
      }
    }

    RowLayout {
      Layout.alignment: Qt.AlignHCenter
      spacing: Style.marginM

      NText {
        text: root.fan1Speed + " RPM"
        font.pointSize: Style.fontSizeXS
        font.family: Settings.data.ui.fontFixed
        color: Color.mOnSurfaceVariant
      }

      NText {
        text: root.fan2Speed + " RPM"
        font.pointSize: Style.fontSizeXS
        font.family: Settings.data.ui.fontFixed
        color: Color.mOnSurfaceVariant
      }
    }
  }
}
