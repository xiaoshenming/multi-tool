import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.Commons
import qs.Services.UI
import qs.Widgets

Item {
  id: root

  property var pluginApi: null

  readonly property var geometryPlaceholder: panelContainer
  property real contentPreferredWidth: 680 * Style.uiScaleRatio
  property real contentPreferredHeight: 520 * Style.uiScaleRatio
  readonly property bool allowAttach: true

  property string activeTool: "hotkeys"

  property var mainInstance: pluginApi?.mainInstance

  anchors.fill: parent

  Rectangle {
    id: panelContainer
    anchors.fill: parent
    color: "transparent"

    RowLayout {
      anchors.fill: parent
      anchors.margins: Style.marginL
      spacing: 0

      // ========== 左侧菜单 ==========
      Rectangle {
        Layout.preferredWidth: 56 * Style.uiScaleRatio
        Layout.fillHeight: true
        color: Color.mSurfaceVariant
        radius: Style.radiusL

        ColumnLayout {
          anchors.fill: parent
          anchors.topMargin: Style.marginL
          anchors.bottomMargin: Style.marginL
          spacing: Style.marginM

          // 工具箱图标标题
          NIcon {
            icon: "handyman"
            pointSize: Style.fontSizeXL * Style.uiScaleRatio
            color: Color.mPrimary
            Layout.alignment: Qt.AlignHCenter
          }

          Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 1
            Layout.leftMargin: Style.marginM
            Layout.rightMargin: Style.marginM
            color: Color.mOutlineVariant
          }

          // 快捷键按钮
          Rectangle {
            Layout.preferredWidth: 40 * Style.uiScaleRatio
            Layout.preferredHeight: 40 * Style.uiScaleRatio
            Layout.alignment: Qt.AlignHCenter
            radius: Style.radiusM
            color: root.activeTool === "hotkeys" ? Color.mPrimaryContainer : "transparent"

            NIcon {
              anchors.centerIn: parent
              icon: "keyboard"
              pointSize: Style.fontSizeL * Style.uiScaleRatio
              color: root.activeTool === "hotkeys" ? Color.mOnPrimaryContainer : Color.mOnSurfaceVariant
            }

            MouseArea {
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: root.activeTool = "hotkeys"
              onEntered: TooltipService.show(parent, "快捷键速查", "right")
              onExited: TooltipService.hide()
            }
          }

          // 风扇控制按钮
          Rectangle {
            Layout.preferredWidth: 40 * Style.uiScaleRatio
            Layout.preferredHeight: 40 * Style.uiScaleRatio
            Layout.alignment: Qt.AlignHCenter
            radius: Style.radiusM
            color: root.activeTool === "fan" ? Color.mPrimaryContainer : "transparent"

            NIcon {
              anchors.centerIn: parent
              icon: "mode_fan"
              pointSize: Style.fontSizeL * Style.uiScaleRatio
              color: root.activeTool === "fan" ? Color.mOnPrimaryContainer : Color.mOnSurfaceVariant
            }

            MouseArea {
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: root.activeTool = "fan"
              onEntered: TooltipService.show(parent, "风扇控制", "right")
              onExited: TooltipService.hide()
            }
          }

          Item { Layout.fillHeight: true }
        }
      }

      Item { implicitWidth: Style.marginL }

      // ========== 右侧内容区 ==========
      StackLayout {
        Layout.fillWidth: true
        Layout.fillHeight: true
        currentIndex: root.activeTool === "hotkeys" ? 0 : 1

        // ===== 页面1: 快捷键速查 =====
        HotkeysPage {}

        // ===== 页面2: 风扇控制 =====
        FanControlPage {
          mainInstance: root.mainInstance
        }
      }
    }
  }
}
