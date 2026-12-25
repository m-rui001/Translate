// 图 16.3 多层 PCB 的铜电镀边（Circuit GND）与内部平面示意
#import "./_kit.typ": *
#fig(313, 116, 11.0, u => {
  let blue = rgb("#2f6fb5")
  let gray = rgb("#b8b8b8")
  // PCB 截面（灰底）
  rect(u, 22, 34, 234, 84, fill: rgb("#d8d8d8"), stroke: 0.6pt + rgb("#8a8a8a"))
  // 内部水平铜层（多层）
  for i in range(0, 7) {
    let y = 40 + i * 6.4
    ln(u, (28, y), (176, y), stroke: 1.4pt + rgb("#8a8a8a"))
  }
  // 每层竖向连接小孔/短柱（交错）
  for i in range(0, 6) {
    let x = 48 + i * 22
    ln(u, (x, 40), (x, 78), stroke: 1.2pt + rgb("#8a8a8a"))
    let x2 = 60 + i * 22
    ln(u, (x2, 46), (x2, 72), stroke: 1.2pt + rgb("#8a8a8a"))
  }
  // 顶/底表面铜层
  ln(u, (22, 34), (234, 34), stroke: 1.6pt + rgb("#8a8a8a"))
  ln(u, (22, 84), (234, 84), stroke: 1.6pt + rgb("#8a8a8a"))
  // 右侧铜电镀边（蓝色 U 形）
  pl(u, ((234, 28), (242, 28), (242, 88), (234, 88)), stroke: 1.6pt + blue)
  // 文字与引线
  txt(u, 70, 14, "PCB", size: 7.5pt)
  arr(u, (84, 18), (104, 32), col: ink, t: 0.6pt, scale: 0.35)
  txt(u, 168, 12, "镀铜", size: 7.5pt)
  txt(u, 168, 24, "（电路接地）", size: 7.5pt)
  arr(u, (214, 28), (240, 44), col: ink, t: 0.6pt, scale: 0.35)
  // 地符号
  ln(u, (242, 58), (252, 58), stroke: 0.8pt + ink)
  ln(u, (244, 64), (250, 64), stroke: 0.8pt + ink)
})
