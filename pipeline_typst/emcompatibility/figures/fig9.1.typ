// 图 9.1 EMC 测量常用天线（矢量示意近似照片）
#import "./_kit.typ": *
#fig(805, 175, 14.0, u => {
  let gc = rgb("#8a8a8a")
  // 1) 双锥天线（左一）：三脚架 + 两片锥形振子
  let cx = 88.0
  // 三脚架
  ln(u, (cx, 124), (cx - 34, 168), stroke: 2.2pt + rgb("#c79a3c"))
  ln(u, (cx, 124), (cx + 34, 168), stroke: 2.2pt + rgb("#c79a3c"))
  ln(u, (cx, 124), (cx, 168), stroke: 2.2pt + rgb("#c79a3c"))
  rect(u, cx - 16, 88, cx + 16, 128, fill: rgb("#9a9a9a"), stroke: 0.5pt + gc)
  // 双锥
  pl(u, ((cx - 8, 88), (cx - 22, 58), (cx + 22, 58), (cx + 8, 88)), close: true, fill: rgb("#c9c9c9"), stroke: 0.5pt + gc)
  txt(u, cx, 166, "(a) 双锥体", size: 6pt)

  // 2) 对数周期偶极子天线（左二）：斜向展开的振子阵列
  let ox = 230.0
  ln(u, (ox, 86), (ox + 150, 140), stroke: 1.2pt + gc)
  for i in range(0, 13) {
    let t = i / 12.0
    let x = ox + t * 140
    let y = 86 + t * 51
    let len = 19 + (1 - t) * 32
    ln(u, (x - len * 0.5, y - len * 0.35), (x + len * 0.5, y + len * 0.35), stroke: 0.8pt + dgray)
    ln(u, (x - len * 0.5, y + len * 0.35), (x + len * 0.5, y - len * 0.35), stroke: 0.8pt + dgray)
  }
  txt(u, ox + 75, 166, "(b) 对数周期", size: 6pt)

  // 3) 双脊喇叭天线（中右）：两个喇叭口相对
  let hx = 420.0
  let hc = 78.0
  // 左喇叭
  pl(u, ((hx - 60, hc - 26), (hx - 8, hc - 8), (hx - 8, hc + 8), (hx - 60, hc + 26)), stroke: 0.8pt + dgray)
  ln(u, (hx - 60, hc - 26), (hx - 8, hc - 8), stroke: 0.8pt + dgray)
  ln(u, (hx - 60, hc + 26), (hx - 8, hc + 8), stroke: 0.8pt + dgray)
  // 右喇叭（镜像）
  pl(u, ((hx + 60, hc - 26), (hx + 8, hc - 8), (hx + 8, hc + 8), (hx + 60, hc + 26)), stroke: 0.8pt + dgray)
  ln(u, (hx + 60, hc - 26), (hx + 8, hc - 8), stroke: 0.8pt + dgray)
  ln(u, (hx + 60, hc + 26), (hx + 8, hc + 8), stroke: 0.8pt + dgray)
  // 中间黑色喇叭口
  pl(u, ((hx - 10, hc - 8), (hx + 10, hc - 8), (hx + 10, hc + 8), (hx - 10, hc + 8)), close: true, fill: rgb("#333333"), stroke: 0.5pt + ink)
  // 支撑杆
  ln(u, (hx, hc + 8), (hx, 155), stroke: 1.0pt + gc)
  txt(u, hx, 166, "(c) 双脊号角", size: 6pt)

  // 4) 对数周期/喇叭天线（右一）：展开的扇形振子
  let fx = 660.0
  ln(u, (fx - 100, 106), (fx + 80, 70), stroke: 1.0pt + gc)
  for i in range(0, 11) {
    let t = i / 10.0
    let x = fx - 90 + t * 160
    let y = 100 - t * 30
    let len = 42 - t * 12
    ln(u, (x, y - len), (x, y + len), stroke: 0.8pt + dgray)
  }
  // 外轮廓喇叭
  pl(u, ((fx - 110, 160), (fx - 92, 40), (fx + 88, 34), (fx + 70, 156)), stroke: 0.8pt + dgray)
  txt(u, fx - 10, 166, "(d) 对数周期（宽带）", size: 6pt)
})
