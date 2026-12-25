// =====================================================================
// 图 5.21 —— 点阵（点阵）优化设置对话框与优化前后支架对比
// 原图：figures/fig5.21.jpg（778×404）。左：灰色支架与载荷标记；
// 中：运行优化 对话框（Name/Type/目标/点阵/Stress/
// Frequency/Speed-Accuracy/Contacts/Gravity/Load cases 及底部按钮）；
// 右：点阵填充后的支架；底部蓝色弯箭头连接左右；右下 Altair 标识。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 404
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#c0392b")
#let dgrey = rgb("#7e7e7e")
#let mgrey = rgb("#a2a2a2")
#let lgrey = rgb("#c6c6c6")
#let panelc = rgb("#ececec")
#let txtc = rgb("#2c2c2c")
#let blue = rgb("#2f5d8a")

// 支架外形（灰色三角镂空件）：cx, cy 为中心，s 为缩放
#let bracket(cx, cy, s, mesh: false) = {
  // 左端两脚
  let bl = (cx - 42 * s, cy - 8 * s)
  let tl = (cx - 44 * s, cy - 44 * s)
  let tr = (cx + 24 * s, cy - 34 * s)
  let br = (cx + 40 * s, cy + 6 * s)
  let ml = (cx - 24 * s, cy + 40 * s)
  let mr = (cx + 30 * s, cy + 28 * s)
  // 外轮廓
  pl((tl, tr, br, mr, ml, bl), close: true, fill: mgrey, stroke: st(dgrey, 0.8pt))
  // 中央大镂空
  pl(((cx - 14 * s, cy - 18 * s), (cx + 20 * s, cy - 14 * s), (cx + 26 * s, cy + 14 * s), (cx - 12 * s, cy + 22 * s)), close: true, fill: rgb("#f4f4f4"), stroke: st(dgrey, 0.8pt))
  // 左上小镂空
  pl(((cx - 32 * s, cy - 28 * s), (cx - 12 * s, cy - 24 * s), (cx - 18 * s, cy - 6 * s), (cx - 34 * s, cy - 4 * s)), close: true, fill: rgb("#f4f4f4"), stroke: st(dgrey, 0.8pt))
  // 点阵纹理：在实体区域画斜向交叉网格
  if mesh {
    for k in range(9) {
      let t = k / 8
      ln((cx - 40 * s + t * 30 * s, cy - 40 * s + t * 6 * s), (cx - 26 * s + t * 30 * s, cy + 34 * s - t * 6 * s), stroke: st(rgb("#5a5a5a"), 0.45pt))
      ln((cx + 18 * s + t * 8 * s, cy - 36 * s + t * 8 * s), (cx - 20 * s + t * 34 * s, cy + 34 * s - t * 10 * s), stroke: st(rgb("#5a5a5a"), 0.45pt))
    }
    for k in range(7) {
      let yy = cy - 36 * s + k * 11 * s
      ln((cx - 40 * s, yy), (cx + 32 * s, yy + 4 * s), stroke: st(rgb("#5a5a5a"), 0.35pt))
    }
  }
}

// 载荷标记（浅绿圆 + 红心）
#let loadmark(x, y, r: 11) = {
  circle(x, y, r, fill: rgb("#b8d8a8"), stroke: st(rgb("#8ab878"), 0.6pt))
  circle(x, y, r * 0.45, fill: rgb("#d04040"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f5f5f5"), stroke: none)

  // ================= 左：优化前支架 =================
  bracket(55, 200, 1.85, mesh: false)
  loadmark(24, 106)
  loadmark(24, 210)
  loadmark(160, 212)

  // ================= 右：点阵填充支架 =================
  // 浅灰底框（软件视口）
  rect(460, 74, 770, 260, fill: rgb("#e9e9e9"), stroke: none)
  bracket(648, 168, 2.0, mesh: true)
  loadmark(500, 96, r: 14)
  loadmark(500, 212, r: 14)
  loadmark(740, 176, r: 14)

  // ================= 中：运行优化 对话框 =================
  rect(248, 4, 512, 356, fill: panelc, stroke: st(rgb("#b8b8b8"), 0.8pt))
  // 标题栏
  rect(248, 4, 512, 22, fill: rgb("#d8d8d8"), stroke: none)
  txt(380, 13, [运行优化], size: 7.4pt, fill: txtc)

  // 表单辅助：左侧标签 + 右侧控件框
  let field(y, label, value, kind: "组合") = {
    txt(254, y, label, size: 5.0pt, fill: txtc, anchor: "west")
    rect(336, y - 6, 504, y + 6, fill: if kind == "组合" { white } else { rgb("#f8f8f8") }, stroke: st(rgb("#b0b0b0"), 0.4pt))
    txt(340, y, value, size: 4.9pt, fill: rgb("#444444"), anchor: "west")
    if kind == "组合" {
      pl(((496, y - 2), (500, y + 2), (504, y - 2)), close: true, fill: rgb("#555555"), stroke: none)
    }
  }
  field(33, [名称], [点阵优化], kind: "文本")
  field(51, [类型], [点阵])
  field(69, [目标], [最小化质量])

  // 点阵 分组
  rect(290, 84, 506, 144, fill: none, stroke: st(rgb("#c0c0c0"), 0.5pt))
  txt(294, 78, [点阵], size: 5.2pt, fill: txtc, anchor: "west")
  // 左侧小图标（晶格示意）
  pl(((292, 102), (312, 94), (326, 110), (306, 122)), close: true, fill: rgb("#6a8a5a"), stroke: none)
  // 参数行：标签 + 数值框 + 单位
  txt(340, 102, [目标长度], size: 4.8pt, fill: txtc, anchor: "west")
  rect(420, 96, 480, 108, fill: white, stroke: st(rgb("#b0b0b0"), 0.4pt))
  txt(424, 102, [6 mm], size: 4.8pt, fill: rgb("#444444"), anchor: "west")
  txt(340, 116, [最小直径], size: 4.8pt, fill: txtc, anchor: "west")
  rect(420, 110, 480, 122, fill: white, stroke: st(rgb("#b0b0b0"), 0.4pt))
  txt(424, 116, [1 mm], size: 4.8pt, fill: rgb("#444444"), anchor: "west")
  txt(340, 130, [最大直径], size: 4.8pt, fill: txtc, anchor: "west")
  rect(420, 124, 480, 136, fill: white, stroke: st(rgb("#b0b0b0"), 0.4pt))
  txt(424, 130, [3 mm], size: 4.8pt, fill: rgb("#444444"), anchor: "west")
  txt(340, 142, [填充], size: 4.8pt, fill: txtc, anchor: "west")
  rect(420, 136, 480, 148, fill: white, stroke: st(rgb("#b0b0b0"), 0.4pt))
  txt(424, 142, [100% 点阵], size: 4.8pt, fill: rgb("#444444"), anchor: "west")

  // Stress constraints 分组
  txt(290, 162, [Stress constraints], size: 5.0pt, fill: txtc, anchor: "west")
  pl(((292, 176), (312, 170), (320, 188), (298, 194)), close: true, fill: rgb("#8a6a5a"), stroke: none)
  txt(332, 180, [最小安全系数], size: 4.8pt, fill: txtc, anchor: "west")
  rect(430, 174, 480, 186, fill: white, stroke: st(rgb("#b0b0b0"), 0.4pt))
  txt(434, 180, [1.0], size: 4.8pt, fill: rgb("#444444"), anchor: "west")

  // Frequency constraints 分组
  txt(290, 202, [Frequency constraints], size: 5.0pt, fill: txtc, anchor: "west")
  // 单选：None（选中）/ Maximize frequencies
  circle(294, 214, 3.2, fill: rgb("#4a7a3a"), stroke: st(rgb("#4a7a3a"), 0.6pt))
  txt(300, 214, [None], size: 4.8pt, fill: txtc, anchor: "west")
  circle(294, 226, 3.0, fill: white, stroke: st(rgb("#888888"), 0.5pt))
  txt(300, 226, [Maximize frequencies], size: 4.8pt, fill: rgb("#888888"), anchor: "west")
  txt(336, 238, [最小值], size: 4.8pt, fill: rgb("#888888"), anchor: "west")
  rect(376, 232, 424, 244, fill: rgb("#f4f4f4"), stroke: st(rgb("#cccccc"), 0.4pt))
  txt(380, 238, [20 Hz], size: 4.8pt, fill: rgb("#999999"), anchor: "west")
  txt(432, 238, [Apply to lowest 10 modes], size: 4.6pt, fill: rgb("#888888"), anchor: "west")
  txt(336, 252, [Use supports from load case], size: 4.6pt, fill: rgb("#888888"), anchor: "west")
  rect(430, 246, 486, 258, fill: rgb("#f4f4f4"), stroke: st(rgb("#cccccc"), 0.4pt))
  txt(434, 252, [No Supports], size: 4.6pt, fill: rgb("#999999"), anchor: "west")

  // Speed/Accuracy 滑块
  txt(290, 266, [Speed/Accuracy], size: 5.0pt, fill: txtc, anchor: "west")
  ln((350, 268), (480, 268), stroke: st(rgb("#b0b0b0"), 0.8pt))
  ell(400, 268, 4, 6, fill: rgb("#f0f0f0"), stroke: st(rgb("#3a6a3a"), 0.8pt))

  // Contacts 分组
  txt(290, 284, [Contacts], size: 5.0pt, fill: txtc, anchor: "west")
  pl(((292, 296), (312, 292), (318, 310), (298, 314)), close: true, fill: rgb("#8a6a5a"), stroke: none)
  circle(342, 296, 3.2, fill: rgb("#4a7a3a"), stroke: st(rgb("#4a7a3a"), 0.6pt))
  txt(348, 296, [Sliding only], size: 4.8pt, fill: txtc, anchor: "west")
  circle(342, 308, 3.0, fill: white, stroke: st(rgb("#888888"), 0.5pt))
  txt(348, 308, [Sliding with separation], size: 4.8pt, fill: rgb("#888888"), anchor: "west")

  // Gravity / Load cases
  txt(290, 324, [Gravity], size: 5.0pt, fill: txtc, anchor: "west")
  txt(290, 338, [Load cases], size: 5.0pt, fill: txtc, anchor: "west")

  // 底部按钮
  rect(254, 346, 296, 360, fill: rgb("#e0e0e0"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  txt(275, 353, [Restore], size: 4.8pt, fill: txtc)
  rect(328, 346, 366, 360, fill: rgb("#e0e0e0"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  txt(347, 353, [Export], size: 4.8pt, fill: txtc)
  rect(384, 346, 424, 360, fill: rgb("#e0e0e0"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  txt(404, 353, [运行], size: 4.8pt, fill: txtc)
  rect(432, 346, 470, 360, fill: rgb("#e0e0e0"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  txt(451, 353, [Close], size: 4.8pt, fill: txtc)

  // ================= 底部蓝色弯箭头 =================
  // 粗弧线：自左下弯向右下，箭头指向右上（右侧支架）
  let pts = ()
  for i in range(41) {
    let t = i / 40
    let ang = calc.pi * (1.0 - t * 0.82)
    let cx = 370
    let cy = 190
    pts.push((cx + 205 * calc.cos(ang), cy + 160 * calc.sin(ang)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#3a5a7a"), 9pt))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 7pt))
  // 箭头头部
  let (ax, ay) = pts.at(40)
  pl(((ax + 44, ay - 16), (ax - 8, ay - 4), (ax + 34, ay + 26)), close: true, fill: rgb("#3a5a7a"), stroke: none)
  pl(((ax + 38, ay - 10), (ax - 2, ay - 2), (ax + 30, ay + 20)), close: true, fill: blue, stroke: none)

  // 右下品牌标识
  txt(590, 342, [Altair#super[®] Inspire#super[™]], size: 13pt, fill: rgb("#1a1a1a"), anchor: "west", weight: "bold")
})
