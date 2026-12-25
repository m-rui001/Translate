// 图 16.2 双层 PCB（无电源/地平面）上的三个器件与去耦电容位置
#import "./_kit.typ": *
#fig(381, 185, 11.5, u => {
  let blue = rgb("#2f6fb5")
  // 浅灰色 PCB 板
  rect(u, 40, 18, 360, 172, fill: rgb("#eeeeee"), stroke: 0.8pt + blue)
  // 文本
  txt(u, 262, 40, "两层PCB。", size: 7.5pt)
  txt(u, 262, 56, "没有电源和", size: 7.5pt)
  txt(u, 262, 72, "GND 平面。", size: 7.5pt)
  // 器件块
  let dev(x0, y0, x1, y1, lines) = {
    rect(u, x0, y0, x1, y1, fill: blue, stroke: 0.5pt + ink)
    for (i, l) in lines.enumerate() {
      txt(u, (x0 + x1) / 2, (y0 + y1) / 2 - 6 + i * 12, l, size: 7.5pt, fill: white)
    }
  }
  dev(58, 28, 160, 82, ("微-", "控制器"))
  dev(252, 86, 344, 122, ("扩音器",))
  dev(58, 128, 146, 164, ("IO-", "扩展器"))
  // 右侧三组去耦电容与 GND/3.3V 线
  let cap(y) = {
    // 电容两块板
    rect(u, 180, y - 10, 196, y + 10, fill: white, stroke: 0.6pt + blue)
    rect(u, 184, y - 8, 192, y + 8, fill: rgb("#555555"), stroke: 0.4pt + ink)
    // 连线到 GND / 3.3V
    ln(u, (196, y - 5), (222, y - 5), stroke: 1.0pt + ink)
    ln(u, (196, y + 5), (222, y + 5), stroke: 1.0pt + ink)
    txt(u, 226, y - 5, "GND", size: 6.5pt, anchor: "left")
    txt(u, 226, y + 5, "3.3V", size: 6.5pt, anchor: "left")
  }
  cap(45)
  cap(104)
  cap(146)
  txt(u, 58, 112, "去耦电容", size: 7pt)
  arr(u, (110, 116), (150, 136), col: ink, t: 0.5pt, scale: 0.3)
})
