// =====================================================================
// 图 9.14 —— 管中振荡流的速度剖面（双向箭头）与壁面黏性边界层 δv
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_14.png（796×435 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 435
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)
#let yc = 218

// 双向水平箭头（中心 x，长度 2*half，在 y 处）
#let darrow(xc, y, half, stroke: 1.5pt + ink) = {
  draw.line(P(xc - half, y), P(xc + half, y), stroke: stroke)
  let h = calc.min(11, half * 0.9)
  draw.line(P(xc - half, y), P(xc - half + h, y - 4.5), stroke: stroke)
  draw.line(P(xc - half, y), P(xc - half + h, y + 4.5), stroke: stroke)
  draw.line(P(xc + half, y), P(xc + half - h, y - 4.5), stroke: stroke)
  draw.line(P(xc + half, y), P(xc + half - h, y + 4.5), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 上下管壁
  draw.line(P(140, 40), P(700, 40), stroke: 3.6pt + ink)
  draw.line(P(140, 398), P(700, 398), stroke: 3.6pt + ink)
  // 中心点划线
  draw.line(P(0, yc), P(796, yc), stroke: (paint: ink, thickness: 0.7pt, dash: (9pt, 4pt, 1.5pt, 4pt)))

  // 2a 直径标注
  draw.line(P(58, 40), P(58, 398), stroke: 0.9pt + ink)
  draw.line(P(42, 40), P(74, 40), stroke: 0.9pt + ink)
  draw.line(P(42, 398), P(74, 398), stroke: 0.9pt + ink)
  draw.line(P(58, 40), P(48, 62), stroke: 0.9pt + ink)
  draw.line(P(58, 40), P(68, 62), stroke: 0.9pt + ink)
  draw.line(P(58, 398), P(48, 376), stroke: 0.9pt + ink)
  draw.line(P(58, 398), P(68, 376), stroke: 0.9pt + ink)
  draw.content(P(32, 214), text(size: 16pt)[$2 a$], anchor: "center")

  // 边界层 δv 标注（上下各一条细线，指示边界层厚度）
  draw.line(P(260, 98), P(370, 98), stroke: 0.8pt + ink)
  draw.line(P(260, 40), P(370, 40), stroke: 0.8pt + ink)
  // 上方尺寸箭头（向下指到壁面，另一箭头向上指到 δ 线）
  draw.line(P(300, 8), P(300, 36), stroke: 0.9pt + ink)
  draw.line(P(300, 36), P(294, 24), stroke: 0.9pt + ink)
  draw.line(P(300, 36), P(306, 24), stroke: 0.9pt + ink)
  draw.line(P(300, 132), P(300, 102), stroke: 0.9pt + ink)
  draw.line(P(300, 102), P(294, 114), stroke: 0.9pt + ink)
  draw.line(P(300, 102), P(306, 114), stroke: 0.9pt + ink)
  draw.content(P(328, 90), text(size: 15pt)[$delta_v$], anchor: "west")

  // 振荡速度剖面（双向箭头，关于中心线对称）
  let xc = 430
  let n = 19
  for i in range(0, n) {
    let t = -1 + 2 * i / (n - 1)
    let y = yc + t * 154
    let half = 245 * calc.pow(calc.max(0.0, 1 - t * t), 1.05)
    if half > 4 {
      darrow(xc, y, half)
    }
  }
})
