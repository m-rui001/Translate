// =====================================================================
// 图 4.6 —— 压电式加速度计的结构与实物（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_6.png（937×371 px）
//
// 左：剖面（Connector 接头、Retaining Ring 压环、Piezotronic Element
// 压电元件、Base 基座）；中：实物照片（灰阶示意近似）；右：剖面（Connector、
// Mass 质量块、Base 基座；右侧标注在原图中被裁切）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 937
#let H = 371
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)
#let thin = stroke(paint: ink, thickness: 0.9pt)

// 左侧壳体轮廓（带螺纹接头）
#let housing(cx, body-x0, body-x1, y0, y1) = {
  // 主体外形（阶梯 + 顶部螺纹接头）
  let pts = (
    (body-x0 + 8, y0), (body-x1 - 8, y0),
    (body-x1, y0 + 16), (body-x1, y0 + 40),
    (body-x1 - 10, y0 + 40), (body-x1 - 10, y0 + 64),
    (body-x1, y0 + 64), (body-x1, y1 - 30),
    (body-x1 - 12, y1), (body-x0 + 12, y1),
    (body-x0, y1 - 30), (body-x0, y0 + 50),
    (body-x0 + 10, y0 + 50), (body-x0 + 10, y0 + 30),
    (body-x0, y0 + 30), (body-x0, y0 + 16),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  // 螺纹斜槽（顶部接头两侧）
  for i in range(0, 8) {
    let yy = y0 + 4 + i * 8
    draw.line(P(body-x0 + 14, yy), P(body-x0 + 22, yy - 5), stroke: thin)
    draw.line(P(body-x1 - 14, yy), P(body-x1 - 22, yy - 5), stroke: thin)
  }
  // 剖面斜线（壳体区域用稀疏斜线示意）
  for i in range(0, 20) {
    let yy = y0 + 45 + i * 13
    draw.line(P(body-x0 + 6, yy), P(body-x0 + 28, yy - 18), stroke: thin)
    draw.line(P(body-x1 - 28, yy), P(body-x1 - 6, yy - 18), stroke: thin)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：剖面 =================
  housing(100, 25, 175, 8, 345)
  // 内腔
  draw.rect(P(48, 122), P(152, 268), stroke: st, fill: white)
  // 两个压电元件（点纹矩形）
  draw.rect(P(55, 145), P(78, 238), stroke: st, fill: white)
  draw.rect(P(88, 145), P(111, 238), stroke: st, fill: white)
  // 点纹
  for i in range(0, 28) {
    let px = 58 + calc.rem(i * 17, 18)
    let py = 150 + calc.rem(i * 23, 82)
    draw.circle(P(px, py), radius: 1.4 * u, fill: ink, stroke: none)
    draw.circle(P(px + 32, py), radius: 1.4 * u, fill: ink, stroke: none)
  }
  // 压环（黑色竖条）
  draw.rect(P(113, 140), P(119, 242), fill: rgb("#555555"), stroke: none)
  // 标注文字与引线
  draw.content(P(0, 62), text(size: 8pt, fill: ink, font: ("Arial",))[Connector], anchor: "west")
  draw.line(P(52, 66), P(75, 90), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(210, 152), text(size: 8pt, fill: ink, font: ("Arial",))[Retaining], anchor: "west")
  draw.content(P(232, 172), text(size: 8pt, fill: ink, font: ("Arial",))[Ring], anchor: "west")
  draw.line(P(206, 160), P(180, 168), P(120, 168), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(205, 240), text(size: 8pt, fill: ink, font: ("Arial",))[Piezotronic], anchor: "west")
  draw.content(P(232, 260), text(size: 8pt, fill: ink, font: ("Arial",))[Element], anchor: "west")
  draw.line(P(200, 244), P(175, 240), P(115, 215), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(210, 352), text(size: 8pt, fill: ink, font: ("Arial",))[Base], anchor: "west")
  draw.line(P(206, 358), P(165, 352), stroke: thin, mark: (end: "stealth", scale: 0.6))

  // ================= 中：实物照片（灰阶示意） =================
  // 底座（斜放圆柱体）
  for i in range(0, 18) {
    let t = i / 17
    let g = 80 + 120 * t
    let yy = 120 + t * 220
    draw.rect(P(352, yy), P(612, yy + 14), fill: rgb(int(g), int(g), int(g)), stroke: none)
  }
  // 侧边圆弧底缘
  let base-ell = ()
  for i in range(0, 40) {
    let a = 2 * calc.pi * i / 40
    base-ell.push(P(482 + 130 * calc.cos(a), 320 + 42 * calc.sin(a)))
  }
  draw.line(..base-ell, close: true, fill: rgb("#555555"), stroke: none)
  // 顶部六角/三角壳（白色 + 黑色内圈）
  draw.rect(P(388, 62), P(576, 118), fill: rgb("#e8e8e8"), stroke: stroke(paint: rgb("#555555"), thickness: 1.2pt))
  let cap = ()
  for i in range(0, 6) {
    let a = (i * 60 + 30) * 1deg
    cap.push((482 + 88 * calc.cos(a), 95 + 36 * calc.sin(a)))
  }
  draw.line(..cap.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#1e1e1e"), stroke: none)
  draw.circle(P(482, 90), radius: 28 * u, fill: rgb("#c8b070"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
  // 白色三角标记
  draw.line(P(470, 84), P(482, 72), P(494, 84), stroke: stroke(paint: white, thickness: 2.5pt))
  // 侧面 BNC 接头
  draw.rect(P(580, 250), P(635, 288), fill: rgb("#888888"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
  draw.rect(P(630, 258), P(668, 280), fill: rgb("#c8c8c8"), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
  draw.circle(P(660, 268), radius: 8 * u, fill: rgb("#555555"), stroke: stroke(paint: rgb("#222222"), thickness: 1pt))

  // ================= 右：剖面 =================
  housing(760, 690, 845, 8, 345)
  // 内腔
  draw.rect(P(712, 122), P(824, 268), stroke: st, fill: white)
  // 质量块（黑色横条）
  draw.rect(P(725, 160), P(815, 188), fill: rgb("#1a1a1a"), stroke: st)
  // 中央灰色柱（压电元件）
  draw.rect(P(755, 188), P(785, 245), fill: rgb("#9a9a9a"), stroke: thin)
  // 标注
  draw.content(P(665, 66), text(size: 8pt, fill: ink, font: ("Arial",))[Connector], anchor: "west")
  draw.line(P(735, 72), P(755, 90), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(665, 192), text(size: 8pt, fill: ink, font: ("Arial",))[Mass], anchor: "west")
  draw.line(P(710, 198), P(730, 198), stroke: thin, mark: (end: "stealth", scale: 0.6))
  // 右缘裁切残留的标注首字母
  draw.content(P(924, 188), text(size: 8pt, fill: ink, font: ("Arial",))[R], anchor: "west")
  draw.content(P(924, 252), text(size: 8pt, fill: ink, font: ("Arial",))[P], anchor: "west")
  draw.content(P(905, 352), text(size: 8pt, fill: ink, font: ("Arial",))[Base], anchor: "west")
  draw.line(P(832, 356), P(860, 346), stroke: thin)
})
