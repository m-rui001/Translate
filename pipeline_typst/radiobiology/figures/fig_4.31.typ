// =====================================================================
// 图 4.31 —— 晚反应组织与早反应组织（肿瘤）的存活曲线及 α/β 区间
// 原图：pipeline_typst/radiobiology/figures/fig_4.31.png（617×519 px）
// 蓝实线：晚反应组织（α/β 小，曲线弯曲明显）；紫实线：肿瘤及早反应
// 组织；两色虚线示不同分次剂量下的等效切线；(α/β)late 与 (α/β)early
// 由竖直虚线与括号标出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 519 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 95, 170)
#let c-purp = rgb(140, 55, 145)

#context canvas({
  draw.rect(P(0, 0), P(617, 519), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(68, 470), P(68, 15), stroke: 2pt + black)
  draw.line(P(68, 15), P(60, 30), stroke: 2pt + black)
  draw.line(P(68, 15), P(76, 30), stroke: 2pt + black)
  draw.line(P(68, 470), P(612, 470), stroke: 2pt + black)
  draw.line(P(612, 470), P(597, 462), stroke: 2pt + black)
  draw.line(P(612, 470), P(597, 478), stroke: 2pt + black)
  draw.content(P(335, 500), text(size: 12pt)[剂量], anchor: "center")
  draw.content(P(22, 242), rotate(-90deg, reflow: true, text(size: 12pt)[存活分数（对数刻度）]), anchor: "center")

  // ---------- 起点与线条 ----------
  let ox = 68
  let oy = 68
  // 顶部水平虚线
  draw.line(P(66, 66), P(612, 66), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // 蓝色虚线（浅斜率的切线）
  draw.line(P(ox, oy), P(525, 200), stroke: (paint: c-blue, thickness: 2.2pt, dash: "dashed"))
  // 紫色虚线
  draw.line(P(ox, oy), P(612, 285), stroke: (paint: c-purp, thickness: 2.2pt, dash: "dashed"))

  // 蓝色实线（晚反应组织，陡降）
  let bp = ()
  for i in range(31) {
    let t = i / 30
    let d = t * 3.4
    let v = calc.exp(-0.55 * d - 0.28 * d * d)
    // 映射：剂量 d → x 68..320；存活对数 → y
    bp.push(P(ox + d / 3.4 * 255, 68 + (1 - v) * 390))
  }
  draw.line(..bp, stroke: 2.6pt + c-blue)

  // 紫色实线（肿瘤/早反应组织，较平）
  let pp = ()
  for i in range(31) {
    let t = i / 30
    let d = t * 9.5
    let v = calc.exp(-0.12 * d - 0.012 * d * d)
    pp.push(P(ox + d / 9.5 * 535, 68 + (1 - v) * 405))
  }
  draw.line(..pp, stroke: 2.8pt + c-purp)

  // ---------- (α/β) 竖虚线 ----------
  draw.line(P(70, 66), P(70, 470), stroke: (paint: c-blue, thickness: 1.8pt, dash: "dashed"))
  draw.line(P(568, 66), P(568, 470), stroke: (paint: c-purp, thickness: 1.8pt, dash: "dashed"))
  draw.content(P(100, 500), text(size: 11pt)[(α/β)#sub[late]], anchor: "center")
  draw.content(P(475, 500), text(size: 11pt)[(α/β)#sub[early]], anchor: "center")

  // ---------- 右侧大括号 ----------
  // 上括号（水平虚线与紫线之间）
  draw.line(P(585, 68), P(598, 68), P(606, 110), P(598, 180), P(602, 230), P(598, 235),
    P(592, 170), P(598, 110), P(590, 70), stroke: 1.4pt + black)
  draw.line(P(585, 285), P(598, 290), P(602, 340), P(596, 390), P(600, 440), P(594, 470),
    P(588, 400), P(596, 340), P(590, 295), stroke: 1.4pt + black)

  // ---------- 文字与箭头 ----------
  draw.content(P(150, 440), text(size: 11pt)[晚反应组织], anchor: "center")
  draw.line(P(190, 420), P(240, 350), stroke: 1.4pt + black)
  draw.line(P(240, 350), P(229, 360), stroke: 1.4pt + black)
  draw.line(P(240, 350), P(233, 361), stroke: 1.4pt + black)

  draw.content(P(450, 424), text(size: 11pt)[肿瘤与], anchor: "center")
  draw.content(P(450, 440), text(size: 11pt)[早反应组织], anchor: "center")
  draw.line(P(450, 405), P(430, 375), stroke: 1.4pt + black)
  draw.line(P(430, 375), P(441, 383), stroke: 1.4pt + black)
  draw.line(P(430, 375), P(439, 386), stroke: 1.4pt + black)
})
