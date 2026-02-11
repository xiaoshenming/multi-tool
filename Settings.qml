import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Widgets

ColumnLayout {
  id: root

  property var pluginApi: null

  property var cfg: pluginApi?.pluginSettings || ({})
  property var defaults: pluginApi?.manifest?.metadata?.defaultSettings || ({})

  property string valueIconColor: cfg.iconColor ?? defaults.iconColor
  property int valueFanInterval: cfg.fanRefreshInterval ?? defaults.fanRefreshInterval

  spacing: Style.marginL

  Component.onCompleted: {
    Logger.d("MultiTool", "Settings UI loaded");
  }

  ColumnLayout {
    spacing: Style.marginM
    Layout.fillWidth: true

    NComboBox {
      label: "图标颜色"
      description: "状态栏图标的颜色主题"
      model: Color.colorKeyModel
      currentKey: root.valueIconColor
      onSelected: key => root.valueIconColor = key
    }

    NComboBox {
      label: "风扇刷新间隔"
      description: "风扇数据的刷新频率（秒）"
      model: ListModel {
        ListElement { key: "1"; label: "1 秒" }
        ListElement { key: "2"; label: "2 秒" }
        ListElement { key: "3"; label: "3 秒" }
        ListElement { key: "5"; label: "5 秒" }
        ListElement { key: "10"; label: "10 秒" }
      }
      currentKey: root.valueFanInterval.toString()
      onSelected: key => root.valueFanInterval = parseInt(key)
    }
  }

  function saveSettings() {
    if (!pluginApi) {
      Logger.e("MultiTool", "Cannot save settings: pluginApi is null");
      return;
    }

    pluginApi.pluginSettings.iconColor = root.valueIconColor;
    pluginApi.pluginSettings.fanRefreshInterval = root.valueFanInterval;
    pluginApi.saveSettings();

    Logger.d("MultiTool", "Settings saved successfully");
  }
}
