// =====================================================================
// 图 7.32 —— 按组分类的 AM 工艺参数初步定义
// 原图：figures/fig7.32.jpg（779×462）
// 结构：左侧上下两个圆角框（工厂固定控制 / 原材料可变）经大括号指向
//       右侧三个圆角框（AM 加工材料 / 后处理 / 零件）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 779
#let H = 462
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#4f79b0")
#let lblue = rgb("#9db8d8")

// 圆角框 + 标题 + 条目
#let panel(x0, y0, x1, y1, title, items, fill: white, sz: 6.4pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.6pt + rgb("#2b4a70"), radius: 12pt)
  txt(x0 + 10, y0 + 16, title, size: 7.6pt, fill: rgb("#222222"), weight: "bold", anchor: "west")
  for (i, s) in items.enumerate() {
    let yy = y0 + 40 + i * 13
    txt(x0 + 14, yy, s, size: sz, fill: rgb("#333333"), anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左上：工厂固定控制（浅灰底）----
  panel(8, 8, 222, 150, [工厂控制（固定）], (
    [• 系统（含 Theme 版本）],
    [• 设施],
    [• 操作人员],
    [• 维护],
    [• 校准],
    [• 作业指导书],
  ), fill: rgb("#ededed"))
  // 小图：设备柜（黑色）
  rect(180, 46, 208, 96, fill: rgb("#3a3a3a"), stroke: 0.5pt + black)
  rect(185, 52, 194, 64, fill: rgb("#c8c8c8"), stroke: none)
  rect(185, 68, 194, 90, fill: rgb("#888888"), stroke: none)
  rect(198, 52, 204, 90, fill: rgb("#5a5a5a"), stroke: none)

  // ---- 左下：原材料（蓝色底）----
  panel(8, 172, 224, 454, [原材料（可变）], (
    [• 纯度（非专用设备）],
    [• 逐批粉料控制（新粉与混合粉）：],
    [   • 化学成分],
    [   • 粒径分布],
    [   • 流动性],
    [   • 振实密度],
    [   • 形貌 shape],
    [   • Entrapped porosity],
    [Dependencies:],
    [• Provider],
    [• Powder Batch],
  ), fill: blue, sz: 6.0pt)
  // 蓝底框内文字改为白色（重绘覆盖）
  draw.rect(P(10, 192), P(222, 450), fill: blue, stroke: none, radius: 10pt)
  txt(20, 192, [原材料（可变）], size: 7.6pt, fill: white, weight: "bold", anchor: "west")
  let ritems = (
    [• 纯度（非专用设备）], [• 逐批粉料控制（新粉与混合粉）：],
    [   • 化学成分], [   • 粒径分布], [   • 流动性], [   • 振实密度],
    [   • 形貌 shape], [   • Entrapped porosity], [Dependencies:], [• Provider], [• Powder Batch],
  )
  for (i, s) in ritems.enumerate() {
    txt(20, 214 + i * 17, s, size: 8.0pt, fill: white, anchor: "west")
  }
  // 小图：粉末颗粒
  rect(170, 306, 216, 352, fill: rgb("#f4f4f4"), stroke: none)
  for i in range(26) {
    circle(174 + calc.rem(i * 37, 40), 310 + calc.rem(i * 53, 38), 3.2, fill: rgb("#8a8a8a"), stroke: 0.3pt + black)
  }
  rect(170, 366, 216, 418, fill: rgb("#e8e8e8"), stroke: none)
  for i in range(12) {
    circle(176 + calc.rem(i * 41, 34), 372 + calc.rem(i * 29, 40), 4.5, fill: rgb("#b0b0b0"), stroke: 0.3pt + rgb("#666666"))
  }

  // ---- 大括号（左组 → 右组）----
  let bx = 238
  pl(((bx, 24), (bx + 8, 24), (bx + 8, 306), (bx + 16, 310), (bx + 8, 314), (bx + 8, 436), (bx, 436)), stroke: 1.2pt + rgb("#444444"))
  pl(((bx + 16, 310), (bx + 28, 310)), stroke: 1.2pt + rgb("#444444"))

  // ---- 右上：AM 加工材料 ----
  panel(300, 158, 466, 348, [AM PROCESSED MATERIAL\ (witness specimens)], (
    [• 化学成分], [• 微观组织], [• 抗拉 testing], [• Fatigue testing], [• Dimensions],
  ), sz: 6.0pt)
  // 小图：拉伸试样
  rect(420, 280, 464, 326, fill: rgb("#eeeeee"), stroke: 0.4pt + rgb("#777777"))
  for k in range(4) {
    let y = 288 + k * 10
    draw.line(P(424, y), P(460, y), stroke: st(rgb("#444444"), 2.0pt))
  }
  txt(310, 300, [Dependencies:], size: 6.4pt, fill: rgb("#222222"), weight: "bold", anchor: "west")
  txt(314, 316, [• Bed location (along X-Y\ axis and Z axis)], size: 5.8pt, fill: rgb("#333333"), anchor: "west")
  txt(314, 336, [• Build direction (X, Y and Z\ axis)], size: 5.8pt, fill: rgb("#333333"), anchor: "west")

  // ---- 中右：后处理 ----
  panel(478, 158, 608, 348, [POST PROCESSES\ (witness specimens)], (
    [• Roughness:], [   • As AM], [   • Machined], [• Heat treatments:], [   • Stress Relief], [   • HIP],
  ), sz: 6.0pt)
  // 小图：试样架
  rect(520, 288, 600, 336, fill: rgb("#dddddd"), stroke: 0.4pt + rgb("#777777"))
  for k in range(8) {
    let x = 526 + k * 9
    draw.line(P(x, 296), P(x + 2, 330), stroke: st(rgb("#333333"), 1.6pt))
  }

  // ---- 右侧：零件 ----
  panel(628, 158, 772, 452, [PART], (
    [• 化学成分], [• Dimensions], [• Visual inspection], [• NDT:], [   • Computerised\     Tomography Scan\     (CT)], [   • Dye-penetrant\     inspection], [• Qualification tests per\   demonstrator part], [• Visual inspection post\   testing], [• NDT post testing],
  ), sz: 6.0pt)
})
