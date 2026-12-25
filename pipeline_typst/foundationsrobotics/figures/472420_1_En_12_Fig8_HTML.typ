// 图 12.8  Fusion 360 中的腿部爆炸装配（原图 1358×825）
// 语义：Autodesk Fusion 360 教育版窗口（LegAssembly exploded v6）：左侧 BROWSER 列出
//       连接件、六角隔离柱、脚垫、4 个舵机组件、机身连接件及螺钉垫圈；
//       右侧白色视口为沿斜线展开的腿部爆炸视图（舵机、支架、轴承、螺钉）。
#import "_kit.typ": *

#fig(1358, 825, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 825, fill: white)
  let sans = "Arial"
  let inkc = rgb("#1f1f1f")
  let greyc = rgb("#d9d8d2")
  let greyd = rgb("#a8a79f")
  let blk = rgb("#1c1c1c")

  // 标题栏与工具带
  rect(0, 0, 1358, 30, fill: rgb("#2f6db5"))
  txt(10, 15, [Autodesk Fusion 360 (Education License)], size: 7.5pt, fill: white, anchor: "west", font: sans)
  txt(680, 15, [LegAssembly exploded v6], size: 8.5pt, fill: white, anchor: "center", font: sans)
  rect(0, 30, 1358, 84, fill: rgb("#f2f4f6"), stroke: st(rgb("#c9d0d6"), 0.8pt))
  rect(10, 38, 60, 74, fill: white, stroke: st(rgb("#c0c8ce"), 0.8pt))
  txt(35, 52, [设计], size: 6.2pt, fill: rgb("#333333"), font: sans)
  let tools = ((90, "SOLID"), (170, "SURFACE"), (262, "MESH"), (330, "SHEET METAL"), (428, "TOOLS"),
               (510, "CREATE"), (610, "MODIFY"), (700, "ASSEMBLE"), (790, "CONSTRUCT"),
               (880, "INSPECT"), (956, "INSERT"), (1020, "SELECT"), (1080, "POSITION"), (1170, "ADJUST"))
  for (x, t) in tools {
    rect(x - 20, 48, x + 20, 68, fill: rgb("#dde6ee"), stroke: st(rgb("#a8b8c4"), 0.7pt), radius: 2pt)
    txt(x, 76, t, size: 5.2pt, fill: rgb("#333333"), anchor: "center", font: sans)
  }

  // 左侧 BROWSER 列表
  rect(0, 84, 270, 800, fill: rgb("#fbfbfb"), stroke: st(rgb("#d0d0d0"), 0.8pt))
  txt(36, 100, [浏览器], size: 6.4pt, fill: rgb("#333333"), anchor: "west", font: sans, weight: "bold")
  let entries = (
    "LegAssembly exploded v6:1", "Connector_Standard:...", "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...",
    "Hex Spacer FF M3 L10...", "Hex Spacer FF M3 L10...", "Foot pt1 v15:1", "Hex Spacer FF M3 L10...",
    "Hex Spacer FF M3 L10...", "Foot pt2 v1:1", "RubberFoot v1:1", "Connector_Standard:...",
    "Connector_Standard:...", "ServoAssembly v18:1", "ServoAssembly v18:2", "ServoAssembly v18:3",
    "ServoAssembly v18:4", "BodyConnector_Assembly...", "BodyConnector_v2 v4...", "M6 60mm v2:1",
    "M6 Washer v2:1", "M6 Washer v2 (1):1", "M6 Washer v2:1", "M6 Washer v2:2", "M6 20mm v2:1",
    "M6 20mm v2:2", "CentrePiece_Spacers...", "Connector_Rotation...", "Connector_Rotation...",
    "Connector_Rotation...", "Connector_Rotation...",
  )
  for (i, e) in entries.enumerate() {
    let y = 118 + i * 15.4
    // 小复选框与图标
    rect(14, y - 4, 26, y + 4, fill: rgb("#eef2f4"), stroke: st(rgb("#b0b8be"), 0.5pt))
    if i > 0 and i < 18 {
      // 展开三角
      pl(((28, y - 3), (38, y - 3), (33, y + 3)), fill: rgb("#555555"), stroke: none, close: true)
    }
    rect(42, y - 4, 54, y + 4, fill: if calc.rem(i, 5) == 0 { rgb("#e8d48a") } else { rgb("#cfd8de") }, stroke: st(rgb("#7f8c94"), 0.5pt))
    txt(60, y - 4, e, size: 5.2pt, fill: inkc, anchor: "west", font: sans)
  }

  // ---------- 右侧爆炸视图（白底） ----------
  // 斜向轴线（从左上到右下）
  let dir = (1, 1.02)
  let base = (1100, 220)
  let step = 132
  // 重复的组件：白色 U 形支架 + 黑色舵机 + 圆形轴承
  let bracket(x, y, ang) = {
    pl(((x, y), (x + 96, y + 14), (x + 92, y + 96), (x + 24, y + 92), (x - 6, y + 46)), fill: greyc, stroke: st(inkc, 1.6pt), close: true)
    circle(x + 58, y + 28, 12, fill: rgb("#cfcfcf"), stroke: st(inkc, 1.4pt))
    circle(x + 58, y + 28, 5, fill: rgb("#8a8a8a"), stroke: none)
  }
  let servo(x, y, s) = {
    pl(((x, y), (x + 76 * s, y + 10 * s), (x + 78 * s, y + 64 * s), (x + 6 * s, y + 56 * s)), fill: blk, stroke: st(inkc, 1.6pt), close: true)
    circle(x + 10 * s, y + 18 * s, 10 * s, fill: rgb("#444444"), stroke: st(inkc, 1pt))
  }
  let bearing(x, y, r) = {
    circle(x, y, r, fill: rgb("#cfcfcf"), stroke: st(inkc, 1.4pt))
    circle(x, y, r * 0.6, fill: rgb("#f4f4f4"), stroke: st(inkc, 1pt))
    circle(x, y, r * 0.28, fill: rgb("#5a5a5a"), stroke: st(inkc, 0.8pt))
  }
  // 沿斜线排布 4 组「支架-舵机」
  for i in range(0, 4) {
    let x = 1010 - i * 155
    let y = 250 + i * 135
    bracket(x, y, 0deg)
    servo(x + 70, y + 26, 0.92)
    bearing(x - 30, y + 40, 26)
    // 拆出的螺钉
    for k in range(0, 4) {
      ln((x + 34 + k * 18, y - 30), (x + 34 + k * 18, y - 8), stroke: st(rgb("#8a8a86"), 2.4pt))
    }
    // 金色铜柱
    for k in range(0, 2) {
      rect(x + 10 + k * 30, y + 100, x + 20 + k * 30, y + 118, fill: rgb("#c9a23a"), stroke: st(rgb("#7d651e"), 0.8pt))
    }
  }
  // 左下角小脚件与横杆
  pl(((256, 700), (360, 690), (400, 730), (380, 790), (280, 788), (240, 746)), fill: rgb("#d8d6cc"), stroke: st(inkc, 1.6pt), close: true)
  circle(320, 738, 22, fill: rgb("#c6c4ba"), stroke: st(inkc, 1.4pt))
  ln((240, 770), (150, 800), stroke: st(rgb("#b98a3a"), 14pt))
  circle(150, 800, 12, fill: rgb("#d9a84a"), stroke: st(rgb("#7d651e"), 1pt))

  // 右上视角立方
  pl(((1256, 92), (1310, 104), (1310, 154), (1256, 142)), fill: rgb("#e9e9e9"), stroke: st(rgb("#555555"), 1pt), close: true)
  pl(((1310, 104), (1344, 90), (1344, 140), (1310, 154)), fill: rgb("#d2d2d2"), stroke: st(rgb("#555555"), 1pt), close: true)
  txt(1264, 122, [前视], size: 4.6pt, fill: rgb("#333333"), font: sans)
  txt(1320, 118, [右视], size: 4.2pt, fill: rgb("#333333"), font: sans)

  // 底部导航条
  for i in range(0, 7) {
    circle(660 + i * 28, 802, 8, fill: rgb("#e2e2e2"), stroke: st(rgb("#aaaaaa"), 0.6pt))
  }
  // 左下方选项卡
  txt(14, 790, [评论], size: 5.2pt, fill: rgb("#555555"), font: sans)
})
