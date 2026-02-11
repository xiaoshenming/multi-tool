import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Widgets

Item {
  id: fanRoot

  property var mainInstance: null

  readonly property int fan1Speed: mainInstance?.fan1Speed ?? 0
  readonly property int fan2Speed: mainInstance?.fan2Speed ?? 0
  readonly property real fan1Percent: mainInstance?.fan1Percent ?? 0
  readonly property real fan2Percent: mainInstance?.fan2Percent ?? 0
  readonly property real cpuTemp: mainInstance?.cpuTemp ?? 0
  readonly property real gpuTemp: mainInstance?.gpuTemp ?? 0
  readonly property real gpuPower: mainInstance?.gpuPower ?? 0
  readonly property int gpuUtil: mainInstance?.gpuUtil ?? 0
  readonly property int gpuMemUsed: mainInstance?.gpuMemUsed ?? 0
  readonly property int gpuMemTotal: mainInstance?.gpuMemTotal ?? 0
  readonly property bool fanAutoMode: mainInstance?.fanAutoMode ?? false
  readonly property bool nbfcAvailable: mainInstance?.nbfcAvailable ?? false

  readonly property var fanPresets: [
    { label: "静音", icon: "volume_off", percent: 0, desc: "风扇停转" },
    { label: "安静", icon: "volume_down", percent: 15, desc: "低速运转" },
    { label: "平衡", icon: "tune", percent: 40, desc: "日常使用" },
    { label: "性能", icon: "speed", percent: 70, desc: "游戏负载" },
    { label: "全速", icon: "whatshot", percent: 100, desc: "极限散热" },
    { label: "自动", icon: "autorenew", percent: -1, desc: "自动调节" }
  ]

  property int sliderValue: mainInstance?.fanTargetPercent ?? 0

  Flickable {
    anchors.fill: parent
    contentHeight: mainCol.implicitHeight
    clip: true
    boundsBehavior: Flickable.StopAtBounds

    ColumnLayout {
      id: mainCol
      width: parent.width
      spacing: Style.marginM

      // ===== 温度大卡片 =====
      RowLayout {
        Layout.fillWidth: true
        spacing: Style.marginM

        // CPU 卡片
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: 120 * Style.uiScaleRatio
          radius: Style.radiusL
          color: Color.mSurface
          border.color: Color.mOutlineVariant
          border.width: 1

          ColumnLayout {
            anchors.centerIn: parent
            spacing: Style.marginS

            RowLayout {
              Layout.alignment: Qt.AlignHCenter
              spacing: Style.marginS

              NIcon {
                icon: "thermostat"
                pointSize: Style.fontSizeXL * Style.uiScaleRatio
                color: fanRoot.cpuTemp > 80 ? Color.mError : (fanRoot.cpuTemp > 60 ? Color.mTertiary : Color.mPrimary)
              }

              NText {
                text: fanRoot.cpuTemp.toFixed(0) + "°C"
                font.pointSize: 28 * Style.uiScaleRatio
                font.weight: Font.Bold
                font.family: Settings.data.ui.fontFixed
                color: Color.mOnSurface
              }
            }

            NText {
              text: "CPU 温度"
              font.pointSize: Style.fontSizeS * Style.uiScaleRatio
              color: Color.mOnSurfaceVariant
              Layout.alignment: Qt.AlignHCenter
            }
          }
        }

        // GPU 卡片
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: 120 * Style.uiScaleRatio
          radius: Style.radiusL
          color: Color.mSurface
          border.color: Color.mOutlineVariant
          border.width: 1

          ColumnLayout {
            anchors.centerIn: parent
            spacing: Style.marginS

            RowLayout {
              Layout.alignment: Qt.AlignHCenter
              spacing: Style.marginS

              NIcon {
                icon: "thermostat"
                pointSize: Style.fontSizeXL * Style.uiScaleRatio
                color: fanRoot.gpuTemp > 80 ? Color.mError : (fanRoot.gpuTemp > 60 ? Color.mTertiary : Color.mSecondary)
              }

              NText {
                text: fanRoot.gpuTemp.toFixed(0) + "°C"
                font.pointSize: 28 * Style.uiScaleRatio
                font.weight: Font.Bold
                font.family: Settings.data.ui.fontFixed
                color: Color.mOnSurface
              }
            }

            NText {
              text: "GPU 温度"
              font.pointSize: Style.fontSizeS * Style.uiScaleRatio
              color: Color.mOnSurfaceVariant
              Layout.alignment: Qt.AlignHCenter
            }
          }
        }
      }

      // ===== 风扇转速卡片 =====
      RowLayout {
        Layout.fillWidth: true
        spacing: Style.marginM

        // CPU 风扇
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: 90 * Style.uiScaleRatio
          radius: Style.radiusL
          color: Color.mSurface
          border.color: Color.mOutlineVariant
          border.width: 1

          RowLayout {
            anchors.centerIn: parent
            spacing: Style.marginM

            NIcon {
              icon: "mode_fan"
              pointSize: 24 * Style.uiScaleRatio
              color: Color.mPrimary

              RotationAnimation on rotation {
                from: 0; to: 360
                duration: fanRoot.fan1Speed > 0 ? Math.max(200, 60000 / fanRoot.fan1Speed) : 0
                loops: Animation.Infinite
                running: fanRoot.fan1Speed > 0
              }
            }

            ColumnLayout {
              spacing: 2

              NText {
                text: fanRoot.fan1Speed + " RPM"
                font.pointSize: Style.fontSizeXL * Style.uiScaleRatio
                font.weight: Font.Bold
                font.family: Settings.data.ui.fontFixed
                color: Color.mOnSurface
              }

              NText {
                text: "CPU 风扇 · " + fanRoot.fan1Percent.toFixed(0) + "%"
                font.pointSize: Style.fontSizeS * Style.uiScaleRatio
                color: Color.mOnSurfaceVariant
              }
            }
          }
        }

        // GPU 风扇
        Rectangle {
          Layout.fillWidth: true
          Layout.preferredHeight: 90 * Style.uiScaleRatio
          radius: Style.radiusL
          color: Color.mSurface
          border.color: Color.mOutlineVariant
          border.width: 1

          RowLayout {
            anchors.centerIn: parent
            spacing: Style.marginM

            NIcon {
              icon: "mode_fan"
              pointSize: 24 * Style.uiScaleRatio
              color: Color.mSecondary

              RotationAnimation on rotation {
                from: 0; to: 360
                duration: fanRoot.fan2Speed > 0 ? Math.max(200, 60000 / fanRoot.fan2Speed) : 0
                loops: Animation.Infinite
                running: fanRoot.fan2Speed > 0
              }
            }

            ColumnLayout {
              spacing: 2

              NText {
                text: fanRoot.fan2Speed + " RPM"
                font.pointSize: Style.fontSizeXL * Style.uiScaleRatio
                font.weight: Font.Bold
                font.family: Settings.data.ui.fontFixed
                color: Color.mOnSurface
              }

              NText {
                text: "GPU 风扇 · " + fanRoot.fan2Percent.toFixed(0) + "%"
                font.pointSize: Style.fontSizeS * Style.uiScaleRatio
                color: Color.mOnSurfaceVariant
              }
            }
          }
        }
      }

      // ===== GPU 信息条 =====
      Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 40 * Style.uiScaleRatio
        radius: Style.radiusM
        color: Color.mSurface
        border.color: Color.mOutlineVariant
        border.width: 1

        RowLayout {
          anchors.centerIn: parent
          spacing: Style.marginL

          RowLayout {
            spacing: Style.marginXS
            NIcon { icon: "bolt"; pointSize: Style.fontSizeM * Style.uiScaleRatio; color: Color.mTertiary }
            NText {
              text: fanRoot.gpuPower.toFixed(1) + " W"
              font.pointSize: Style.fontSizeM * Style.uiScaleRatio
              font.family: Settings.data.ui.fontFixed
              font.weight: Font.Medium
              color: Color.mOnSurface
            }
          }

          Rectangle { width: 1; Layout.fillHeight: true; Layout.topMargin: 8; Layout.bottomMargin: 8; color: Color.mOutlineVariant }

          RowLayout {
            spacing: Style.marginXS
            NIcon { icon: "speed"; pointSize: Style.fontSizeM * Style.uiScaleRatio; color: Color.mPrimary }
            NText {
              text: "GPU " + fanRoot.gpuUtil + "%"
              font.pointSize: Style.fontSizeM * Style.uiScaleRatio
              font.family: Settings.data.ui.fontFixed
              font.weight: Font.Medium
              color: Color.mOnSurface
            }
          }

          Rectangle { width: 1; Layout.fillHeight: true; Layout.topMargin: 8; Layout.bottomMargin: 8; color: Color.mOutlineVariant }

          RowLayout {
            spacing: Style.marginXS
            NIcon { icon: "memory"; pointSize: Style.fontSizeM * Style.uiScaleRatio; color: Color.mSecondary }
            NText {
              text: fanRoot.gpuMemUsed + " / " + fanRoot.gpuMemTotal + " MB"
              font.pointSize: Style.fontSizeM * Style.uiScaleRatio
              font.family: Settings.data.ui.fontFixed
              font.weight: Font.Medium
              color: Color.mOnSurface
            }
          }
        }
      }

      // ===== 分隔线 =====
      Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 1
        color: Color.mOutlineVariant
      }

      // ===== 当前模式 + 预设标题 =====
      RowLayout {
        Layout.fillWidth: true
        spacing: Style.marginS

        NIcon {
          icon: fanRoot.fanAutoMode ? "autorenew" : "tune"
          pointSize: Style.fontSizeS * Style.uiScaleRatio
          color: Color.mPrimary
        }

        NText {
          text: fanRoot.fanAutoMode ? "自动控制" : ("手动 " + (mainInstance?.fanTargetPercent ?? 0) + "%")
          font.pointSize: Style.fontSizeS * Style.uiScaleRatio
          font.weight: Font.Medium
          color: Color.mOnSurface
        }

        NText {
          visible: !fanRoot.nbfcAvailable
          text: "(nbfc 不可用)"
          font.pointSize: Style.fontSizeS * Style.uiScaleRatio
          color: Color.mError
        }

        Item { Layout.fillWidth: true }

        NText {
          text: "快速预设"
          font.pointSize: Style.fontSizeS * Style.uiScaleRatio
          font.weight: Font.Medium
          color: Color.mOnSurfaceVariant
        }
      }

      // ===== 预设按钮 =====
      GridLayout {
        Layout.fillWidth: true
        columns: 6
        columnSpacing: Style.marginS

        Repeater {
          model: fanRoot.fanPresets

          Rectangle {
            required property var modelData
            required property int index
            Layout.fillWidth: true
            Layout.preferredHeight: 64 * Style.uiScaleRatio
            radius: Style.radiusM

            property bool isActive: {
              if (modelData.percent === -1 && fanRoot.fanAutoMode) return true;
              if (modelData.percent >= 0 && !fanRoot.fanAutoMode && (mainInstance?.fanTargetPercent ?? -1) === modelData.percent) return true;
              return false;
            }

            color: isActive ? Color.mPrimaryContainer : (presetMa.containsMouse ? Color.mSurfaceVariant : Color.mSurface)
            border.color: isActive ? Color.mPrimary : Color.mOutlineVariant
            border.width: isActive ? 2 : 1

            ColumnLayout {
              anchors.centerIn: parent
              spacing: Style.marginXS

              NIcon {
                icon: modelData.icon
                pointSize: Style.fontSizeL * Style.uiScaleRatio
                color: isActive ? Color.mOnPrimaryContainer : Color.mOnSurfaceVariant
                Layout.alignment: Qt.AlignHCenter
              }

              NText {
                text: modelData.label
                font.pointSize: Style.fontSizeXS * Style.uiScaleRatio
                font.weight: Font.Medium
                color: isActive ? Color.mOnPrimaryContainer : Color.mOnSurface
                Layout.alignment: Qt.AlignHCenter
              }
            }

            MouseArea {
              id: presetMa
              anchors.fill: parent
              hoverEnabled: true
              cursorShape: Qt.PointingHandCursor
              onClicked: {
                if (!fanRoot.nbfcAvailable) return;
                if (modelData.percent === -1) {
                  mainInstance?.setFanAuto();
                } else {
                  mainInstance?.setFanSpeed(modelData.percent);
                }
              }
            }
          }
        }
      }

      // ===== 自定义速度滑块 =====
      RowLayout {
        Layout.fillWidth: true
        spacing: Style.marginM

        NText {
          text: "自定义"
          font.pointSize: Style.fontSizeS * Style.uiScaleRatio
          font.weight: Font.Medium
          color: Color.mOnSurfaceVariant
        }

        NSlider {
          id: fanSlider
          Layout.fillWidth: true
          from: 0
          to: 100
          stepSize: 5
          value: fanRoot.sliderValue
          onValueChanged: fanRoot.sliderValue = value
        }

        NText {
          text: fanRoot.sliderValue + "%"
          font.pointSize: Style.fontSizeM * Style.uiScaleRatio
          font.weight: Font.Bold
          font.family: Settings.data.ui.fontFixed
          color: Color.mPrimary
          Layout.preferredWidth: 48 * Style.uiScaleRatio
          horizontalAlignment: Text.AlignRight
        }

        Rectangle {
          Layout.preferredWidth: 56 * Style.uiScaleRatio
          Layout.preferredHeight: 28 * Style.uiScaleRatio
          radius: Style.radiusS
          color: applyMa.containsMouse ? Color.mPrimary : Color.mPrimaryContainer

          NText {
            anchors.centerIn: parent
            text: "应用"
            font.pointSize: Style.fontSizeS * Style.uiScaleRatio
            font.weight: Font.Medium
            color: applyMa.containsMouse ? Color.mOnPrimary : Color.mOnPrimaryContainer
          }

          MouseArea {
            id: applyMa
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
              if (fanRoot.nbfcAvailable && mainInstance) {
                mainInstance.setFanSpeed(fanRoot.sliderValue);
              }
            }
          }
        }
      }
    }
  }
}
