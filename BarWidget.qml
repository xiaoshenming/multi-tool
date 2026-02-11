import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.Commons
import qs.Services.UI
import qs.Widgets

NIconButton {
  id: root

  property var pluginApi: null
  property ShellScreen screen
  property string widgetId: ""
  property string section: ""

  property var cfg: pluginApi?.pluginSettings || ({})
  property var defaults: pluginApi?.manifest?.metadata?.defaultSettings || ({})
  property var mainInstance: pluginApi?.mainInstance

  readonly property string iconColorKey: cfg.iconColor ?? defaults.iconColor
  readonly property real cpuTemp: mainInstance?.cpuTemp ?? 0
  readonly property real gpuTemp: mainInstance?.gpuTemp ?? 0
  readonly property int fan1Speed: mainInstance?.fan1Speed ?? 0

  icon: "handyman"
  tooltipText: "工具箱 | CPU " + cpuTemp.toFixed(0) + "°C | GPU " + gpuTemp.toFixed(0) + "°C | 风扇 " + fan1Speed + " RPM"
  tooltipDirection: BarService.getTooltipDirection(screen?.name)
  baseSize: Style.getCapsuleHeightForScreen(screen?.name)
  applyUiScale: false
  customRadius: Style.radiusL
  colorBg: Style.capsuleColor
  colorFg: Color.resolveColorKey(iconColorKey)

  border.color: Style.capsuleBorderColor
  border.width: Style.capsuleBorderWidth

  onClicked: {
    if (pluginApi) {
      pluginApi.openPanel(root.screen, this);
    }
  }

  NPopupContextMenu {
    id: contextMenu

    model: [
      {
        "label": "快捷键速查",
        "action": "hotkeys",
        "icon": "keyboard"
      },
      {
        "label": "风扇控制",
        "action": "fan",
        "icon": "mode_fan"
      },
      {
        "label": "设置",
        "action": "settings",
        "icon": "settings"
      }
    ]

    onTriggered: function (action) {
      contextMenu.close();
      PanelService.closeContextMenu(screen);
      if (action === "settings") {
        BarService.openPluginSettings(root.screen, pluginApi.manifest);
      } else {
        pluginApi.openPanel(root.screen, root);
      }
    }
  }

  onRightClicked: {
    PanelService.showContextMenu(contextMenu, root, screen);
  }
}
