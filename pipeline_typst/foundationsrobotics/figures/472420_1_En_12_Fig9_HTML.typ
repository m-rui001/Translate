// 图 12.9  Fusion 360 中的腿部爆炸装配（另一视角，原图 1351×858）
// 语义：Autodesk Fusion 360 教育版窗口（LegAssembly exploded v6）：左侧 BROWSER 展开
//       LegAssembly exploded v6:1 以及连接件、隔离柱、脚垫、4 个舵机组件、机身连接件、
//       M6 螺栓与垫圈；右侧白色视口为沿左上—右下斜线展开的腿部装配爆炸图。
#import "_kit.typ": *

#fig(1351, 858, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1351, 858, fill: white)
  let sans = "Arial"
  let inkc = rgb("#1f1f1f")
  let greyc = rgb("#dcdad2")
  let blk = rgb("#1c1c1c")
  let gold = rgb("#c9a23a")

  // 标题栏与功能区
  rect(0, 0, 1351, 28, fill: rgb("#2f6db5"))
  txt(10, 14, [Autodesk Fusion 360 (Education License)], size: 7.4pt, fill: white, anchor: "west", font: sans)
  txt(680, 14, [LegAssembly exploded v6], size: 8.4pt, fill: white, anchor: "center", font: sans)
  rect(0, 28, 1351, 82, fill: rgb("#f2f4f6"), stroke: st(rgb("#c9d0d6"), 0.8pt))
  rect(10, 34, 58, 68, fill: white, stroke: st(rgb("#c0c8ce"), 0.8pt))
  txt(34, 50, [设计], size: 6pt, fill: rgb("#333333"), font: sans)
  let tools = ((90, "SOLID"), (170, "SURFACE"), (262, "MESH"), (330, "SHEET METAL"), (428, "TOOLS"),
               (510, "CREATE"), (610, "MODIFY"), (700, "ASSEMBLE"), (790, "CONSTRUCT"),
               (880, "INSPECT"), (956, "INSERT"), (1020, "SELECT"), (1080, "POSITION"), (1160, "ADJUST"))
  for (x, t) in tools {
    rect(x - 20, 44, x + 20, 64, fill: rgb("#dde6ee"), stroke: st(rgb("#a8b8c4"), 0.7pt), radius: 2pt)
    txt(x, 72, t, size: 5.2pt, fill: rgb("#333333"), anchor: "center", font: sans)
  }

  // 左侧 BROWSER
  rect(0, 82, 300, 838, fill: rgb("#fbfbfb"), stroke: st(rgb("#d0d0d0"), 0.8pt))
  txt(42, 96, [浏览器], size: 6.2pt, fill: rgb("#333333"), anchor: "west", font: sans, weight: "bold")
  txt(14, 114, [▾] + [ ⬚  LegAssembly exploded v6:1], size: 5.4pt, fill: inkc, anchor: "west", font: sans)
  let entries = (
    "Connector_Standard:...", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...",
    "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...",
    "Foot pt1 v15:1", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...", "Foot pt2 v1:1",
    "RubberFoot v1:1", "Connector_Standard:...", "Connector_Standard:...", "Connector_Standard:...",
    "Connector_Standard:...", "ServoAssembly v18:1", "ServoAssembly v18:2", "ServoAssembly v18:3",
    "ServoAssembly v18:4", "BodyConnector_Assembly...", "BodyConnector_v2 v4...", "M6 60mm v2:1",
    "M6 Washer v2:1", "M6 Washer v2 (1):1", "M6 Washer v2:1", "M6 Washer v2:2", "M6 20mm v2:1",
    "M6 20mm v2:2", "CentrePiece_Spacers...", "Connector_Rotation...", "Connector_Rotation...",
    "Connector_Rotation...", "Connector_Rotation...",
  )
  for (i, e) in entries.enumerate() {
    let y = 134 + i * 14.6
    rect(28, y - 4, 40, y + 4, fill: rgb("#eef2f4"), stroke: st(rgb("#b0b8be"), 0.5pt))
    if i >= 17 and i <= 21 {
      pl(((32, y - 3), (42, y - 3), (37, y + 3)), fill: rgb("#555555"), stroke: none, close: true)
    }
    rect(46, y - 4, 58, y + 4, fill: if calc.rem(i, 6) == 5 { rgb("#e8d48a") } else { rgb("#cfd8de") }, stroke: st(rgb("#7f8c94"), 0.5pt))
    txt(64, y - 4, e, size: 5.1pt, fill: inkc, anchor: "west", font: sans)
  }
  txt(14, 820, [评论], size: 5.2pt, fill: rgb("#555555"), font: sans)

  // ---------- 右侧视口：沿斜线展开的腿部组件 ----------
  // 从左下到右上的 4 组 舵机+支架，斜向排布（与图 12.8 相反方向）
  let servo(x, y, s) = {
    pl(((x, y), (x + 82 * s, y + 14 * s), (x + 86 * s, y + 68 * s), (x + 8 * s, y + 62 * s)), fill: blk, stroke: st(inkc, 1.6pt), close: true)
    circle(x + 12 * s, y + 20 * s, 10 * s, fill: rgb("#444444"), stroke: st(inkc, 1pt))
    // 顶部散落螺钉
    for k in range(0, 4) {
      ln((x + 20 + k * 16, y - 34), (x + 20 + k * 16, y - 8), stroke: st(rgb("#8a8a86"), 2.4pt))
    }
  }
  let bracket(x, y) = {
    pl(((x, y), (x + 92, y + 16), (x + 86, y + 98), (x + 20, y + 90), (x - 8, y + 44)), fill: greyc, stroke: st(inkc, 1.6pt), close: true)
    circle(x + 54, y + 30, 12, fill: rgb("#cfcfcf"), stroke: st(inkc, 1.4pt))
    circle(x + 54, y + 30, 5, fill: rgb("#8a8a8a"), stroke: none)
  }
  let bearing(x, y, r) = {
    circle(x, y, r, fill: rgb("#cfcfcf"), stroke: st(inkc, 1.4pt))
    circle(x, y, r * 0.6, fill: rgb("#f4f4f4"), stroke: st(inkc, 1pt))
    circle(x, y, r * 0.28, fill: rgb("#5a5a5a"), stroke: st(inkc, 0.8pt))
  }
  for i in range(0, 4) {
    let x = 420 + i * 180
    let y = 610 - i * 132
    bracket(x, y)
    servo(x + 70, y + 18, 0.92)
    bearing(x - 36, y + 30, 26)
    bearing(x + 150, y + 94, 24)
    // 金色铜柱
    for k in range(0, 2) {
      rect(x + 6 + k * 32, y + 96, x + 16 + k * 32, y + 114, fill: gold, stroke: st(rgb("#7d651e"), 0.8pt))
    }
  }
  // 左下角脚件与金色长螺杆
  pl(((250, 720), (344, 706), (386, 742), (366, 820), (268, 822), (236, 776)), fill: rgb("#d8d6cc"), stroke: st(inkc, 1.6pt), close: true)
  circle(306, 764, 22, fill: rgb("#c6c4ba"), stroke: st(inkc, 1.4pt))
  ln((238, 770), (120, 806), stroke: st(gold, 14pt))
  circle(120, 806, 12, fill: rgb("#d9a84a"), stroke: st(rgb("#7d651e"), 1pt))
  // 右上：视角立方
  pl(((1240, 130), (1292, 142), (1292, 194), (1240, 182)), fill: rgb("#e9e9e9"), stroke: st(rgb("#555555"), 1pt), close: true)
  pl(((1292, 142), (1326, 128), (1326, 178), (1292, 194)), fill: rgb("#d2d2d2"), stroke: st(rgb("#555555"), 1pt), close: true)
  txt(1248, 160, [前视], size: 4.6pt, fill: rgb("#333333"), font: sans)
  txt(1302, 156, [右视], size: 4.2pt, fill: rgb("#333333"), font: sans)

  // 底部导航与时间轴
  for i in range(0, 7) {
    circle(620 + i * 28, 834, 8, fill: rgb("#e2e2e2"), stroke: st(rgb("#aaaaaa"), 0.6pt))
  }
  txt(14, 852, [动画时间轴], size: 5.2pt, fill: rgb("#555555"), font: sans)
})
