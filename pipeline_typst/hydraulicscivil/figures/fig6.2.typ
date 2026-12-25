// =====================================================================
// 图 6.2 —— 雷诺染料实验（三幅照片示意）+ 图注 + Marienplatz/Stachus 水位差
// 原图：figures/fig6.2.png（1204×896）
// 上方三幅玻璃管照片以灰度渐变 + 绿色染料线近似；下方为两地水位简图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1204
#let H = 896
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let green = rgb("#23c03a")

#let wtri(x, y) = {
  draw.line(P(x - 14, y - 4), P(x + 14, y - 4), P(x, y + 15), close: true,
    stroke: st(blue, 2.0pt))
  draw.line(P(x - 10, y + 22), P(x + 10, y + 22), stroke: st(blue, 1.8pt))
  draw.line(P(x - 10, y + 20), P(x - 19, y + 20), stroke: st(blue, 1.8pt))
  draw.line(P(x + 10, y + 20), P(x + 19, y + 20), stroke: st(blue, 1.8pt))
}

// 单幅玻璃管照片示意
#let tube(x0, x1, dye: "straight") = {
  draw.rect(P(x0, 0), P(x1, 530), fill: rgb("#3a3a3a"), stroke: none)
  let cx = (x0 + x1) / 2
  // 玻璃管亮带
  draw.rect(P(cx - 88, 5), P(cx + 88, 525), fill: rgb("#b8b8b8"), stroke: none)
  draw.rect(P(cx - 62, 8), P(cx + 62, 522), fill: rgb("#e4e4e4"), stroke: none)
  draw.line(P(cx - 62, 8), P(cx - 62, 522), stroke: st(rgb("#888888"), 1.4pt))
  draw.line(P(cx + 62, 8), P(cx + 62, 522), stroke: st(rgb("#888888"), 1.4pt))
  // 绿色染料线
  if dye == "straight" {
    draw.line(P(cx - 4, 8), P(cx - 2, 520), stroke: st(green, 3.0pt))
  } else if dye == "wavy" {
    draw.line(..range(40).map(i => {
      let t = i / 39
      P(cx - 2 + 14 * calc.sin(t * 6 * calc.pi), 8 + t * 512)
    }), stroke: st(green, 3.2pt))
  } else {
    // 湍流扩散
    draw.line(..range(30).map(i => {
      let t = i / 29
      P(cx + 8 * calc.sin(t * 4 * calc.pi), 8 + t * 512)
    }), stroke: st(green, 2.6pt))
    for (dx, dy, rr) in ((10, 220, 18), (22, 300, 22), (4, 380, 26), (-14, 430, 20),
      (18, 470, 24), (0, 505, 26)) {
      draw.circle(P(cx + dx, dy), radius: rr * u, fill: rgb("#23c03a").transparentize(55%),
        stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 三幅照片 ============
  tube(0, 305, dye: "straight")
  tube(315, 615, dye: "wavy")
  tube(625, 1010, dye: "turb")
  // 间隔白线
  for x in (307, 617) {
    draw.line(P(x, 0), P(x, 530), stroke: st(white, 5.0pt))
  }

  // ============ 图注 ============
  txt(12, 562, [图 6.1：雷诺染料实验再现，展示层流（左）与湍流（右）。], size: 10.5pt, anchor: "west", weight: "bold")
  txt(12, 590, [层流与湍流之间的过渡显示在中间。], size: 10.5pt, anchor: "west", weight: "bold")

  // ============ 下部水位简图 ============
  // 左：Marienplatz
  draw.rect(P(120, 660), P(256, 800), stroke: st(ink, 2.0pt))
  draw.line(P(120, 675), P(256, 675), stroke: st(blue, 2.4pt))
  wtri(205, 670)
  txt(188, 738, [玛利亚广场], size: 7.5pt)
  // 右：Stachus
  draw.rect(P(630, 740), P(738, 868), stroke: st(ink, 2.0pt))
  draw.line(P(630, 755), P(738, 755), stroke: st(blue, 2.4pt))
  wtri(695, 750)
  txt(684, 810, [斯塔胡斯], size: 9pt)
  // 基准虚线与 Δℓ
  draw.line(P(265, 690), P(610, 690), stroke: st(ink, 1.6pt, dash: (5pt, 4pt)))
  draw.line(P(616, 690), P(616, 755), stroke: st(ink, 2.0pt),
    mark: (start: "triangle", end: "triangle", scale: 0.7, fill: ink))
  txt(632, 724, [$Delta ell$], size: 14pt)
  // 两地连线
  draw.line(P(256, 752), P(630, 822), stroke: st(ink, 2.0pt))
})
