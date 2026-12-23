// =====================================================================
// 图 3.64 —— 三种溶剂配比下各物种的活化系数 γ_i^c 与表观速率常数 k^c 对比
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_64.png（953×805 px）
//
// 画面构成：
//   (a) 60 wt% 癸烷 + 40 wt% DMF（参考体系，灰色柱）；
//   (b) 80 wt% 癸烷 + 20 wt% DMF（橙色柱）；
//   (c) 100 wt% DMF（蓝色柱）。
//   每个面板：左轴 γ_i^c / L mol⁻¹（0~2.0），右轴 k / L² mol⁻² min⁻¹（0~1.5×10⁵），
//   粗横线标示 Y=1.0；虚线 k 柱与 γ 柱分隔；左上角小烧杯示意溶剂组成。
// 坐标：原图像素（左上原点、y 向下）→ P(x, y)。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 953
#set page(width: 24cm, height: 805 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-orange = rgb("#FDBD29") // 癸烷相（橙黄）
#let c-blue   = rgb("#1BA9E1") // DMF 相 / 100% DMF（蓝）
#let c-gray   = rgb("#8C8C8C") // 参考体系柱（灰）
#let c-ink    = rgb("#1A1A1A")
#let c-cyan   = rgb("#29ABE2") // “Reference system” 文字

#let frame-stroke = stroke(paint: c-ink, thickness: 1.2pt)

// ---------------------------------------------------------------------
// 面板通用绘制：坐标框、双 y 轴刻度、Y=1 粗线、虚线与四个柱
//   x0：左框线；y1：底框线（350 或 757）；bars：四个 (左x, 右x, 柱顶y)；
//   col：柱填充色；numbers：柱内竖排数字（可缺省）
// ---------------------------------------------------------------------
#let panel(x0, y1, bars, col, numbers: none, inner-nums: true) = {
  let w = 258       // 面板宽
  let h = 276       // 面板高（对应 Y: 0~2.0）
  let yt = y1 - h
  // 顶边、底边、左边框
  draw.rect(P(x0, yt), P(x0 + w, y1), fill: none, stroke: frame-stroke)
  // 柱体（黑边）
  for (bx0, bx1, by) in bars {
    draw.rect(P(bx0, by), P(bx1, y1), fill: col, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  }
  // Y=1.0 的粗横线（贯穿整个面板）
  draw.line(P(x0, y1 - h / 2), P(x0 + w, y1 - h / 2), stroke: stroke(paint: c-ink, thickness: 3pt))
  // 左轴刻度与标签：0.0, 0.5, 1.0, 1.5, 2.0
  for i in range(0, 5) {
    let yy = y1 - i * h / 4
    draw.line(P(x0, yy), P(x0 - 4, yy), stroke: frame-stroke)
    // 保留一位小数（0.0 / 0.5 / 1.0 / 1.5 / 2.0），与原图一致
    let ylab = ("0.0", "0.5", "1.0", "1.5", "2.0").at(i)
    draw.content(P(x0 - 12, yy), text(font: "Arial", size: 14pt)[#ylab], anchor: "east")
    // 右轴（每 0.2 网格对应 0.3×10⁵）
    draw.line(P(x0 + w, yy), P(x0 + w + 4, yy), stroke: frame-stroke)
    let rx = i * 0.375
    let lab = if i == 0 { "0.0" } else if i == 4 { "1.5×10⁵" } else { none }
    if lab != none {
      draw.content(P(x0 + w + 10, yy), text(font: "Arial", size: 14pt)[#lab], anchor: "west")
    }
  }
  // 右轴中间刻度（3.0×10⁴、6.0×10⁴、9.0×10⁴、1.2×10⁵）
  for (i, lab) in ((1, "3.0×10⁴"), (2, "6.0×10⁴"), (3, "9.0×10⁴"), (4, "1.2×10⁵")) {
    let yy = y1 - i * h / 5
    draw.line(P(x0 + w, yy), P(x0 + w + 4, yy), stroke: frame-stroke)
    draw.content(P(x0 + w + 10, yy), text(font: "Arial", size: 14pt)[#lab], anchor: "west")
  }
  // 每个 0.1 的小刻度（左右轴）
  for i in range(1, 20) {
    if calc.rem(i, 2) != 0 {
      let yy = y1 - i * h / 20
      draw.line(P(x0, yy), P(x0 - 3, yy), stroke: frame-stroke)
      draw.line(P(x0 + w, yy), P(x0 + w + 3, yy), stroke: frame-stroke)
    }
  }
  // 柱内竖排数字（仅面板 a）
  if numbers != none {
    for (i, t) in numbers.enumerate() {
      let (bx0, bx1, by) = bars.at(i)
      draw.content(
        P((bx0 + bx1) / 2, (by + y1) / 2),
        rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 13pt)[#t]],
        anchor: "center",
      )
    }
  }
  // 虚线分隔线（第三条柱与第四条柱之间）
  let dx = x0 + 193
  draw.line(P(dx, yt), P(dx, y1), stroke: stroke(paint: rgb("#555555"), thickness: 1.4pt, dash: (10pt, 6pt)))
  // 轴标题
  draw.content(
    P(x0 - 56, (yt + y1) / 2),
    rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 14pt)[γ#sub[i]#super[c] / L mol⁻¹]],
    anchor: "center",
  )
  draw.content(
    P(x0 + w + 92, (yt + y1) / 2),
    rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 14pt)[k / L² mol⁻² min⁻¹]],
    anchor: "center",
  )
  // x 轴四组标签
  let labs = ($gamma_("CO")^c$, $gamma_(H_2)^c$, $gamma_("1D")^c$, $k_("nHYFO")^c$)
  for (i, (bx0, bx1, by)) in bars.enumerate() {
    draw.content(P((bx0 + bx1) / 2, y1 + 34), text(font: "Arial", size: 14pt)[#labs.at(i)], anchor: "center")
  }
}

// 实心椭圆（由 48 段折线逼近）：中心 (cx,cy)、水平半径 rx、垂直半径 ry（像素）
#let ell(cx, cy, rx, ry, fill) = {
  let pts = ()
  for i in range(0, 48) {
    let a = i * 7.5deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 面板编号圆圈
#let tag(x, y, label) = {
  draw.circle(P(x, y), radius: 14 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(x, y), text(font: "Times New Roman", style: "italic", weight: "bold", size: 13pt)[#label], anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(953, 805), fill: white, stroke: none)

  // ---------------- (a) 60 wt% 癸烷 / 40 wt% DMF（参考体系） ----------------
  panel(94, 350, ((102, 151, 216), (166, 215, 216), (231, 280, 216), (296, 344, 216)), c-gray, numbers: ("3.96", "7.08", "0.18"))
  tag(36, 33, "a")
  // 烧杯：上橙下蓝
  {
    let cx = 156
    // 橙色层（60 wt% decane）：y 57~105
    ell(cx, 57, 53, 10, c-orange)
    draw.rect(P(cx - 53, 57), P(cx + 53, 104), fill: c-orange, stroke: none)
    // 蓝色层（40 wt% DMF）：y 109~134
    draw.rect(P(cx - 53, 109), P(cx + 53, 134), fill: c-blue, stroke: none)
    ell(cx, 134, 53, 11, c-blue)
    // 液层间的白色分隔线
    draw.line(P(cx - 53, 104), P(cx + 53, 104), stroke: stroke(paint: white, thickness: 3pt))
    draw.line(P(cx - 53, 109), P(cx + 53, 109), stroke: stroke(paint: white, thickness: 1.5pt))
    draw.content(P(cx, 93), text(font: "Arial", weight: "bold", size: 14pt)[60 wt%], anchor: "center")
    draw.content(P(cx, 124), text(font: "Arial", weight: "bold", size: 14pt, fill: white)[40 wt%], anchor: "center")
    draw.content(P(198, 93), text(font: "Arial", weight: "bold", size: 15pt)[decane], anchor: "west")
    draw.content(P(198, 125), text(font: "Arial", weight: "bold", size: 15pt)[DMF], anchor: "west")
    draw.content(P(190, 184), text(font: "Arial", weight: "bold", size: 15pt, fill: c-cyan)[Reference system], anchor: "center")
  }

  // ---------------- (b) 80 wt% 癸烷 / 20 wt% DMF ----------------
  panel(582, 350, ((590, 638, 216), (654, 702, 218), (718, 766, 219), (782, 830, 221)), c-orange)
  tag(522, 33, "b")
  {
    let cx = 645
    // 橙色层（80 wt%）：y 57~112；蓝色层（20 wt%）：y 117~140
    ell(cx, 57, 53, 10, c-orange)
    draw.rect(P(cx - 53, 57), P(cx + 53, 112), fill: c-orange, stroke: none)
    draw.rect(P(cx - 53, 117), P(cx + 53, 140), fill: c-blue, stroke: none)
    ell(cx, 140, 53, 10, c-blue)
    draw.line(P(cx - 53, 112), P(cx + 53, 112), stroke: stroke(paint: white, thickness: 3pt))
    draw.line(P(cx - 53, 117), P(cx + 53, 117), stroke: stroke(paint: white, thickness: 1.5pt))
    draw.content(P(cx, 93), text(font: "Arial", weight: "bold", size: 14pt)[80 wt%], anchor: "center")
    draw.content(P(cx, 130), text(font: "Arial", weight: "bold", size: 14pt, fill: white)[20 wt%], anchor: "center")
    draw.content(P(702, 93), text(font: "Arial", weight: "bold", size: 15pt)[decane], anchor: "west")
    draw.content(P(702, 125), text(font: "Arial", weight: "bold", size: 15pt)[DMF], anchor: "west")
  }

  // ---------------- (c) 100 wt% DMF ----------------
  panel(94, 757, ((102, 151, 624), (166, 215, 618), (231, 280, 514), (296, 344, 505)), c-blue)
  tag(52, 442, "c")
  {
    let cx = 163
    // 单一蓝色圆柱：顶部椭圆中心 y=450，底部椭圆中心 y=530
    ell(cx, 450, 54, 10, c-blue)
    draw.rect(P(cx - 54, 450), P(cx + 54, 530), fill: c-blue, stroke: none)
    ell(cx, 530, 54, 10, c-blue)
    draw.content(P(cx, 490), text(font: "Arial", weight: "bold", size: 14pt, fill: white)[100 wt%], anchor: "center")
    draw.content(P(224, 494), text(font: "Arial", weight: "bold", size: 15pt)[DMF], anchor: "west")
  }
})
