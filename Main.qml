import QtQuick
import Quickshell
import Quickshell.Io
import qs.Services.UI

Item {
  id: root
  property var pluginApi: null

  // === 风扇数据 ===
  property int fan1Speed: 0
  property int fan2Speed: 0
  property real fan1Percent: 0
  property real fan2Percent: 0
  property real cpuTemp: 0
  property real gpuTemp: 0
  property real gpuPower: 0
  property int gpuUtil: 0
  property int gpuMemUsed: 0
  property int gpuMemTotal: 0
  property bool fanAutoMode: false
  property int fanTargetPercent: 0
  property bool nbfcAvailable: false

  // === 定时刷新 ===
  Timer {
    id: refreshTimer
    interval: (pluginApi?.pluginSettings?.fanRefreshInterval ?? 3) * 1000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      fanStatusProcess.running = true;
      fanHwmonProcess.running = true;
      gpuProcess.running = true;
    }
  }

  // 读取 nbfc 状态（风扇百分比、自动模式）
  Process {
    id: fanStatusProcess
    running: false
    command: ["nbfc", "status"]
    stdout: SplitParser {
      onRead: data => {
        var lines = data.toString();
        if (lines.indexOf("Auto Control Enabled") !== -1) {
          if (lines.indexOf("true") !== -1) {
            if (!root._parsedFirstFanAuto) {
              root._fan1Auto = true;
              root._parsedFirstFanAuto = true;
            } else {
              root._fan2Auto = true;
            }
          } else {
            if (!root._parsedFirstFanAuto) {
              root._fan1Auto = false;
              root._parsedFirstFanAuto = true;
            }
          }
        }
        if (lines.indexOf("Current Fan Speed") !== -1) {
          var match = lines.match(/:\s*([\d.]+)/);
          if (match) {
            if (!root._parsedFirstFan) {
              root.fan1Percent = parseFloat(match[1]);
              root._parsedFirstFan = true;
            } else {
              root.fan2Percent = parseFloat(match[1]);
            }
          }
        }
        if (lines.indexOf("Target Fan Speed") !== -1) {
          var m2 = lines.match(/:\s*([\d.]+)/);
          if (m2) {
            root.fanTargetPercent = parseFloat(m2[1]);
          }
        }
      }
    }
    onExited: (code, status) => {
      root.nbfcAvailable = (code === 0);
      if (root._fan1Auto && root._fan2Auto) {
        root.fanAutoMode = true;
      } else {
        root.fanAutoMode = false;
      }
      root._parsedFirstFan = false;
      root._parsedFirstFanAuto = false;
      root._fan1Auto = false;
      root._fan2Auto = false;
    }
  }
  property bool _parsedFirstFan: false
  property bool _parsedFirstFanAuto: false
  property bool _fan1Auto: false
  property bool _fan2Auto: false

  // 动态查找 hwmon 路径并读取风扇转速 + CPU 温度
  Process {
    id: fanHwmonProcess
    running: false
    command: ["bash", "-c", "ACER=''; CORETEMP=''; for d in /sys/class/hwmon/hwmon*/; do n=$(cat \"$d/name\" 2>/dev/null); [ \"$n\" = acer ] && ACER=$d; [ \"$n\" = coretemp ] && CORETEMP=$d; done; cat \"${ACER}fan1_input\" 2>/dev/null || echo 0; echo '|'; cat \"${ACER}fan2_input\" 2>/dev/null || echo 0; echo '|'; cat \"${CORETEMP}temp1_input\" 2>/dev/null || echo 0; echo '|'; cat \"${ACER}temp2_input\" 2>/dev/null || echo 0"]
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => {
        var text = data.toString().trim();
        var parts = text.split("|");
        if (parts.length >= 4) {
          root.fan1Speed = parseInt(parts[0].trim()) || 0;
          root.fan2Speed = parseInt(parts[1].trim()) || 0;
          root.cpuTemp = (parseInt(parts[2].trim()) || 0) / 1000.0;
          root.gpuTemp = (parseInt(parts[3].trim()) || 0) / 1000.0;
        }
      }
    }
  }

  // 读取 GPU 信息 (nvidia-smi)
  Process {
    id: gpuProcess
    running: false
    command: ["nvidia-smi", "--query-gpu=power.draw,utilization.gpu,memory.used,memory.total", "--format=csv,noheader,nounits"]
    stdout: SplitParser {
      splitMarker: ""
      onRead: data => {
        var parts = data.toString().trim().split(",");
        if (parts.length >= 4) {
          root.gpuPower = parseFloat(parts[0].trim()) || 0;
          root.gpuUtil = parseInt(parts[1].trim()) || 0;
          root.gpuMemUsed = parseInt(parts[2].trim()) || 0;
          root.gpuMemTotal = parseInt(parts[3].trim()) || 0;
        }
      }
    }
  }

  // === 风扇控制命令 ===
  Process {
    id: fanSetProcess
    running: false
    stdout: SplitParser {
      onRead: data => {}
    }
    onExited: (code, status) => {
      if (code === 0) {
        ToastService.showNotice("风扇速度已更新");
      } else {
        ToastService.showNotice("风扇控制失败，请检查 nbfc 服务");
      }
      // 刷新状态
      fanStatusProcess.running = true;
      fanHwmonProcess.running = true;
    }
  }

  function setFanSpeed(percent) {
    fanSetProcess.command = ["nbfc", "set", "-s", percent.toString()];
    fanSetProcess.running = true;
  }

  function setFanAuto() {
    fanSetProcess.command = ["nbfc", "set", "-a"];
    fanSetProcess.running = true;
  }

  // === IPC 处理 ===
  IpcHandler {
    target: "plugin:multi-tool"

    function openPanel() {
      if (pluginApi) {
        pluginApi.withCurrentScreen(screen => {
          pluginApi.openPanel(screen);
        });
      }
    }

    function setFan(speed: string) {
      if (speed === "auto") {
        root.setFanAuto();
      } else {
        root.setFanSpeed(parseInt(speed));
      }
    }
  }
}
