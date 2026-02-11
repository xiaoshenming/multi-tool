import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Widgets

Item {
  id: hotkeysRoot

  property string searchText: ""
  property string activeCategory: "all"

  // 快捷键数据模型
  readonly property var categories: [
    { key: "all", label: "全部", icon: "apps" },
    { key: "system", label: "系统", icon: "settings" },
    { key: "volume", label: "音量", icon: "volume_up" },
    { key: "brightness", label: "亮度", icon: "brightness_6" },
    { key: "media", label: "媒体", icon: "music_note" },
    { key: "window", label: "窗口", icon: "web_asset" },
    { key: "workspace", label: "工作区", icon: "grid_view" },
    { key: "layout", label: "布局", icon: "view_quilt" },
    { key: "screenshot", label: "截图", icon: "screenshot_monitor" },
    { key: "network", label: "网络", icon: "wifi" }
  ]

  readonly property var hotkeys: [
    // 系统控制
    { cat: "system", keys: "Mod + F1", desc: "应用程序启动器" },
    { cat: "system", keys: "Mod + F2", desc: "剪贴板历史" },
    { cat: "system", keys: "Mod + F3", desc: "计算器" },
    { cat: "system", keys: "Mod + F4", desc: "表情符号" },
    { cat: "system", keys: "Mod + /", desc: "快捷键面板" },
    { cat: "system", keys: "Super + Alt + L", desc: "锁定屏幕" },
    { cat: "system", keys: "Mod + Shift + F1", desc: "控制中心" },
    { cat: "system", keys: "Mod + Shift + F2", desc: "设置面板" },
    { cat: "system", keys: "Mod + Shift + F3", desc: "通知历史" },
    { cat: "system", keys: "Mod + Shift + F4", desc: "切换暗黑模式" },
    { cat: "system", keys: "Mod + Shift + F5", desc: "随机壁纸" },
    { cat: "system", keys: "Mod + Shift + F12", desc: "会话菜单" },
    { cat: "system", keys: "Mod + Escape", desc: "禁用快捷键" },
    { cat: "system", keys: "Mod + Shift + E", desc: "退出 Niri" },
    { cat: "system", keys: "Mod + T", desc: "打开终端" },
    { cat: "system", keys: "Mod + O", desc: "打开概览" },
    // 音量
    { cat: "volume", keys: "Mod + F9", desc: "音量增加" },
    { cat: "volume", keys: "Mod + F10", desc: "音量减少" },
    { cat: "volume", keys: "Mod + F11", desc: "静音切换" },
    // 亮度
    { cat: "brightness", keys: "Mod + F5", desc: "增加亮度" },
    { cat: "brightness", keys: "Mod + F6", desc: "减少亮度" },
    // 媒体
    { cat: "media", keys: "Mod + F7", desc: "播放 / 暂停" },
    { cat: "media", keys: "Mod + F8", desc: "下一首" },
    { cat: "media", keys: "Mod + F12", desc: "上一首" },
    // 窗口管理
    { cat: "window", keys: "Mod + Q", desc: "关闭窗口" },
    { cat: "window", keys: "Mod + Left / H", desc: "聚焦左侧窗口" },
    { cat: "window", keys: "Mod + Down / J", desc: "聚焦下方窗口" },
    { cat: "window", keys: "Mod + Up / K", desc: "聚焦上方窗口" },
    { cat: "window", keys: "Mod + Right / L", desc: "聚焦右侧窗口" },
    { cat: "window", keys: "Mod + Ctrl + H", desc: "移动列到左侧" },
    { cat: "window", keys: "Mod + Ctrl + J", desc: "移动窗口到下方" },
    { cat: "window", keys: "Mod + Ctrl + K", desc: "移动窗口到上方" },
    { cat: "window", keys: "Mod + Ctrl + L", desc: "移动列到右侧" },
    { cat: "window", keys: "Mod + V", desc: "切换浮窗 / 平铺" },
    { cat: "window", keys: "Mod + W", desc: "标签式列显示" },
    { cat: "window", keys: "Mod + F", desc: "全屏窗口" },
    { cat: "window", keys: "Mod + M", desc: "最大化到边缘" },
    // 工作区
    { cat: "workspace", keys: "Mod + Page_Down / U", desc: "下方工作区" },
    { cat: "workspace", keys: "Mod + Page_Up / I", desc: "上方工作区" },
    { cat: "workspace", keys: "Mod + 1 ~ 9", desc: "切换到工作区 1-9" },
    { cat: "workspace", keys: "Mod + Ctrl + 1 ~ 9", desc: "移动列到工作区 1-9" },
    // 布局
    { cat: "layout", keys: "Mod + R", desc: "切换预设列宽" },
    { cat: "layout", keys: "Mod + Shift + R", desc: "切换预设窗口高度" },
    { cat: "layout", keys: "Mod + Ctrl + F", desc: "扩展列到可用宽度" },
    { cat: "layout", keys: "Mod + C", desc: "居中列" },
    { cat: "layout", keys: "Mod + -", desc: "减小列宽 10%" },
    { cat: "layout", keys: "Mod + =", desc: "增加列宽 10%" },
    { cat: "layout", keys: "Mod + Shift + -", desc: "减小窗口高度 10%" },
    { cat: "layout", keys: "Mod + Shift + =", desc: "增加窗口高度 10%" },
    // 截图
    { cat: "screenshot", keys: "Print", desc: "截取整个屏幕" },
    { cat: "screenshot", keys: "Ctrl + Print", desc: "截取单个屏幕" },
    { cat: "screenshot", keys: "Alt + Print", desc: "截取窗口" },
    // 网络
    { cat: "network", keys: "Mod + Shift + F7", desc: "WiFi 切换" },
    { cat: "network", keys: "Mod + Shift + F8", desc: "蓝牙切换" }
  ]

  // 过滤后的快捷键列表
  property var filteredHotkeys: {
    var result = [];
    var search = searchText.toLowerCase();
    for (var i = 0; i < hotkeys.length; i++) {
      var item = hotkeys[i];
      var matchCat = (activeCategory === "all" || item.cat === activeCategory);
      var matchSearch = (search === "" ||
        item.keys.toLowerCase().indexOf(search) !== -1 ||
        item.desc.toLowerCase().indexOf(search) !== -1);
      if (matchCat && matchSearch) {
        result.push(item);
      }
    }
    return result;
  }

  ColumnLayout {
    anchors.fill: parent
    spacing: Style.marginM

    // 搜索栏
    Rectangle {
      Layout.fillWidth: true
      Layout.preferredHeight: 36 * Style.uiScaleRatio
      color: Color.mSurface
      radius: Style.radiusM
      border.color: Color.mOutlineVariant
      border.width: 1

      RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Style.marginM
        anchors.rightMargin: Style.marginM
        spacing: Style.marginS

        NIcon {
          icon: "search"
          pointSize: Style.fontSizeM * Style.uiScaleRatio
          color: Color.mOnSurfaceVariant
        }

        TextInput {
          id: searchInput
          Layout.fillWidth: true
          font.pointSize: Style.fontSizeS * Style.uiScaleRatio
          font.family: Settings.data.ui.font
          color: Color.mOnSurface
          clip: true
          selectByMouse: true
          onTextChanged: hotkeysRoot.searchText = text

          NText {
            anchors.verticalCenter: parent.verticalCenter
            text: "搜索快捷键..."
            font.pointSize: Style.fontSizeS * Style.uiScaleRatio
            color: Color.mOnSurfaceVariant
            visible: !searchInput.text && !searchInput.activeFocus
          }
        }

        // 清除按钮
        Rectangle {
          visible: searchInput.text !== ""
          Layout.preferredWidth: 20 * Style.uiScaleRatio
          Layout.preferredHeight: 20 * Style.uiScaleRatio
          radius: width / 2
          color: clearMa.containsMouse ? Color.mSurfaceContainerHighest : "transparent"

          NIcon {
            anchors.centerIn: parent
            icon: "close"
            pointSize: Style.fontSizeS * Style.uiScaleRatio
            color: Color.mOnSurfaceVariant
          }

          MouseArea {
            id: clearMa
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: { searchInput.text = ""; searchInput.forceActiveFocus(); }
          }
        }
      }
    }

    // 分类标签栏
    Flickable {
      Layout.fillWidth: true
      Layout.preferredHeight: 30 * Style.uiScaleRatio
      contentWidth: catRow.implicitWidth
      clip: true
      flickableDirection: Flickable.HorizontalFlick
      boundsBehavior: Flickable.StopAtBounds

      RowLayout {
        id: catRow
        spacing: Style.marginS

        Repeater {
          model: hotkeysRoot.categories

          Rectangle {
            required property var modelData
            required property int index
            Layout.preferredHeight: 28 * Style.uiScaleRatio
            Layout.preferredWidth: catLabel.implicitWidth + catIcon.implicitWidth + Style.marginM * 3
            radius: Style.radiusM
            color: hotkeysRoot.activeCategory === modelData.key ? Color.mPrimaryContainer : Color.mSurface

            RowLayout {
              anchors.centerIn: parent
              spacing: Style.marginXS

              NIcon {
                id: catIcon
                icon: modelData.icon
                pointSize: Style.fontSizeXS * Style.uiScaleRatio
                color: hotkeysRoot.activeCategory === modelData.key ? Color.mOnPrimaryContainer : Color.mOnSurfaceVariant
              }

              NText {
                id: catLabel
                text: modelData.label
                font.pointSize: Style.fontSizeXS * Style.uiScaleRatio
                font.weight: Font.Medium
                color: hotkeysRoot.activeCategory === modelData.key ? Color.mOnPrimaryContainer : Color.mOnSurfaceVariant
              }
            }

            MouseArea {
              anchors.fill: parent
              cursorShape: Qt.PointingHandCursor
              onClicked: hotkeysRoot.activeCategory = modelData.key
            }
          }
        }
      }
    }

    // 快捷键列表
    ListView {
      id: hotkeysList
      Layout.fillWidth: true
      Layout.fillHeight: true
      clip: true
      spacing: 2
      model: hotkeysRoot.filteredHotkeys
      boundsBehavior: Flickable.StopAtBounds

      delegate: Rectangle {
        required property var modelData
        required property int index
        width: hotkeysList.width
        height: 38 * Style.uiScaleRatio
        radius: Style.radiusS
        color: hkMa.containsMouse ? Color.mSurfaceContainerHigh : "transparent"

        RowLayout {
          anchors.fill: parent
          anchors.leftMargin: Style.marginM
          anchors.rightMargin: Style.marginM
          spacing: Style.marginM

          // 快捷键标签
          Row {
            spacing: Style.marginXS
            Layout.preferredWidth: parent.width * 0.48

            Repeater {
              model: modelData.keys.split(" + ")

              Rectangle {
                required property var modelData
                width: keyText.implicitWidth + Style.marginM * 1.5
                height: 24 * Style.uiScaleRatio
                radius: Style.radiusS
                color: Color.mSurfaceVariant
                border.color: Color.mOutlineVariant
                border.width: 1

                NText {
                  id: keyText
                  anchors.centerIn: parent
                  text: modelData.trim()
                  font.pointSize: Style.fontSizeXS * Style.uiScaleRatio
                  font.family: Settings.data.ui.fontFixed
                  font.weight: Font.Medium
                  color: Color.mOnSurface
                }
              }
            }
          }

          // 功能描述
          NText {
            Layout.fillWidth: true
            text: modelData.desc
            font.pointSize: Style.fontSizeS * Style.uiScaleRatio
            color: Color.mOnSurface
            elide: Text.ElideRight
          }
        }

        MouseArea {
          id: hkMa
          anchors.fill: parent
          hoverEnabled: true
        }
      }

      // 空状态
      NText {
        anchors.centerIn: parent
        visible: hotkeysList.count === 0
        text: "没有找到匹配的快捷键"
        font.pointSize: Style.fontSizeM * Style.uiScaleRatio
        color: Color.mOnSurfaceVariant
      }
    }

    // 底部提示
    NText {
      Layout.fillWidth: true
      Layout.alignment: Qt.AlignHCenter
      horizontalAlignment: Text.AlignHCenter
      text: "共 " + hotkeysRoot.filteredHotkeys.length + " 个快捷键  |  Mod = Super (Win)"
      font.pointSize: Style.fontSizeXS * Style.uiScaleRatio
      color: Color.mOnSurfaceVariant
    }
  }
}
