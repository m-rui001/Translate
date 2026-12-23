// =====================================================================
// 图 4.54 —— 分液漏斗中四相共存照片示意（手绘矢量版）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_54.png（735×545 px）
//
// 内容：含水的 1-十二烯 / Marlipal 24/70 / PADA 体系在 85 °C 静置 240 min 后
//       分成四层：org. phase（上层乳白）、bic. phase（双连续相，灰白）、
//       high viscous layer（高黏层，薄灰带）、aq. phase（下层黄色水相）；
//       玻璃瓶旁竖立刻度尺，左上角为配方/条件文本框，右侧为括弧标注。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 735
#let H = 545
#let u = 17 / W
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-bg    = rgb("#CFCBC3") // 照片背景
#let c-bg2   = rgb("#BEB9B0")
#let c-cream = rgb("#EFEADD") // org. phase 乳白
#let c-bic   = rgb("#CBD4DB") // bic. phase 蓝灰
#let c-visc  = rgb("#C4C3BC") // 高黏层
#let c-aq    = rgb("#E2C24C") // aq. phase 黄
#let c-glass = rgb("#8C8D88")
#let c-ink   = rgb("#1A1A1A")
#let c-ruler = rgb("#8A8D8E")
#let c-clamp = rgb("#9C9C98")

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 照片背景 ----------
  draw.rect(P(20, 18), P(488, 512), fill: c-bg, stroke: none)
  draw.rect(P(20, 430), P(488, 512), fill: c-bg2, stroke: none)
  // 下方黑色底座
  draw.rect(P(20, 497), P(488, 512), fill: rgb("#3A3A38"), stroke: none)

  // ---------- 玻璃瓶主体 ----------
  let vx0 = 68
  let vx1 = 452
  let vy0 = 20
  let vy1 = 486
  // 瓶内四相色带
  draw.rect(P(vx0, vy0), P(vx1, 255), fill: c-cream, stroke: none)
  draw.rect(P(vx0, 255), P(vx1, 377), fill: c-bic, stroke: none)
  draw.rect(P(vx0, 377), P(vx1, 412), fill: c-visc, stroke: none)
  draw.rect(P(vx0, 412), P(vx1, vy1), fill: c-aq, stroke: none)
  // 各界面细线（与右侧括弧分段一致：255 / 377 / 412）
  draw.line(P(vx0, 255), P(vx1, 255), stroke: stroke(paint: rgb("#B9B4A8"), thickness: 0.9pt))
  draw.line(P(vx0, 377), P(vx1, 377), stroke: stroke(paint: rgb("#A9A8A2"), thickness: 0.9pt))
  draw.line(P(vx0, 412), P(vx1, 412), stroke: stroke(paint: rgb("#B9A85E"), thickness: 0.9pt))
  // 玻璃瓶轮廓（圆角矩形，半透明高光）
  draw.rect(P(vx0, vy0), P(vx1, vy1), fill: none, stroke: stroke(paint: c-glass, thickness: 2.4pt), radius: 26 * u)
  draw.rect(P(vx0 + 10, vy0 + 10), P(vx1 - 10, vy1 - 10), fill: none, stroke: stroke(paint: rgb("#DDDDD6"), thickness: 1.2pt), radius: 20 * u)

  // ---------- 右侧夹具（灰色金属块） ----------
  draw.rect(P(335, 132), P(448, 202), fill: c-clamp, stroke: stroke(paint: rgb("#6E6E6A"), thickness: 1.2pt), radius: 4 * u)
  draw.line(P(340, 140), P(443, 140), stroke: stroke(paint: rgb("#C9C9C4"), thickness: 1.4pt))
  draw.line(P(340, 194), P(443, 194), stroke: stroke(paint: rgb("#77776F"), thickness: 1.4pt))
  draw.rect(P(395, 120), P(415, 134), fill: rgb("#7C7C78"), stroke: none)

  // ---------- 中部竖直刻度尺 ----------
  draw.rect(P(284, 36), P(334, 482), fill: c-ruler, stroke: stroke(paint: rgb("#5E6162"), thickness: 1.2pt))
  // 刻度线（每 1 cm 一条短刻度，每 10 cm 一条长刻度并配旋转数字 10–90 与 cm）
  for i in range(0, 96) {
    let yy = 40 + i * 4.65
    let long = calc.rem(i, 10) == 0
    draw.line(
      P(296, yy), P(if long { 322 } else { 306 }, yy),
      stroke: stroke(paint: rgb("#3E4142"), thickness: if long { 1.1pt } else { 0.6pt }),
    )
    if long and i > 0 and i < 100 {
      draw.content(
        P(312, yy + 2),
        rotate(90deg, text(size: 5pt, fill: rgb("#3E4142"))[#str(i)]),
        anchor: "center",
      )
    }
  }
  draw.content(P(312, 470), rotate(90deg, text(size: 5pt, fill: rgb("#3E4142"))[cm]), anchor: "center")

  // ---------- 左上角条件文本框 ----------
  draw.rect(P(24, 30), P(250, 240), fill: white, stroke: none, radius: 8 * u)
  let L(y, body) = draw.content(P(36, y), text(size: 14pt, fill: c-ink, body), anchor: "west")
  L(50, [water/1-dodecene])
  L(76, [Marlipal24/70])
  L(101, [PADA])
  L(132, [α = 0.5])
  L(158, [γ = 0.075])
  L(184, [T = 85 °C])
  L(212, [T#sub[sep] = 240 min.])

  // ---------- 右侧括弧与相标签 ----------
  let brx = 512
  let dash(y, x0, x1) = {
    let x = x0
    while x < x1 {
      draw.line(P(x, y), P(calc.min(x + 9, x1), y), stroke: stroke(paint: c-ink, thickness: 1.2pt))
      x += 15
    }
  }
  // 引线（自瓶壁水平指向括弧）
  dash(132, 442, brx)
  dash(255, 442, brx)
  dash(377, 424, brx)
  dash(412, 424, brx)
  dash(448, 424, brx)
  // 竖直括弧与分段刻度
  draw.line(P(brx, 132), P(brx, 448), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  for y in (132, 255, 377, 412, 448) {
    draw.line(P(brx, y), P(brx + 9, y), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  }
  // 四相名称
  draw.content(P(545, 190), text(size: 13pt)[org. phase], anchor: "west")
  draw.content(P(545, 310), text(size: 13pt)[bic. phase], anchor: "west")
  draw.content(P(545, 388), text(size: 13pt)[high viscous layer], anchor: "west")
  draw.content(P(545, 427), text(size: 13pt)[aq. phase], anchor: "west")
})
