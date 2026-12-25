// =====================================================================
// 图 11.12 —— Mn 卟啉基 SOD 模拟物（MnPs）对正常细胞与癌细胞的
// 双向作用：保护正常细胞、增强癌细胞放疗效果；下部通路列表。
// 原图：fig_11.12.png（933×750 px）
// 纯 CeTZ：顶部标题与要点、正常/癌细胞示意、两条箭头、两个框与
// 下部两个列表（上下箭头表示变化方向）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 750
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#6a3d8c")
#let pink = rgb("#d07a8a")
#let ltpurple = rgb("#d8c8e8")

// 箭头（粗，紫色/粉色）
#let arrow(x1, y1, x2, y2, color: purple, th: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - ux * 14 - uy * 7, y2 - uy * 14 + ux * 7), stroke: (paint: color, thickness: th))
  draw.line(P(x2, y2), P(x2 - ux * 14 + uy * 7, y2 - uy * 14 - ux * 7), stroke: (paint: color, thickness: th))
}
// 竖直方向小箭头
#let varrow(x, y, up: true) = {
  if up {
    draw.line(P(x, y + 14), P(x, y - 14), stroke: (paint: black, thickness: 2pt))
    draw.line(P(x, y - 14), P(x - 5, y - 5), stroke: 2pt)
    draw.line(P(x, y - 14), P(x + 5, y - 5), stroke: 2pt)
  } else {
    draw.line(P(x, y - 14), P(x, y + 14), stroke: (paint: black, thickness: 2pt))
    draw.line(P(x, y + 14), P(x - 5, y + 5), stroke: 2pt)
    draw.line(P(x, y + 14), P(x + 5, y + 5), stroke: 2pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标题与要点 =================
  draw.rect(P(315, 8), P(680, 68), fill: rgb("#f5e9b8"), stroke: none)
  T(497, 22, [锰卟啉类], size: 11.5pt, weight: "bold", fill: rgb("#7a6a2a"))
  T(497, 52, [SOD 模拟物（MnPs）], size: 11.5pt, weight: "bold", fill: rgb("#7a6a2a"))
  // 要点
  T(25, 105, [•], size: 16pt)
  T(42, 105, [可与超氧及其他自由基物种（氧、氮和硫）反应], size: 15pt, anchor: "west")
  T(25, 140, [•], size: 16pt)
  T(42, 140, [可具有 CAT 与 GPx 样活性及过氧亚硝酸盐还原活性], size: 15pt, anchor: "west")

  // ================= 正常细胞 =================
  draw.circle(P(340, 285), radius: 85 * u, fill: ltpurple, stroke: (paint: rgb("#9a7ab8"), thickness: 2pt))
  draw.circle(P(340, 285), radius: 45 * u, fill: rgb("#c8b0dc"), stroke: none)
  T(340, 285, [正常细胞], size: 16pt, weight: "bold")
  // 曲线箭头（右上到左下）
  let prev = P(460, 170)
  for i in range(1, 16) {
    let t = i / 15
    let x = 460 - t * 150
    let y = 170 + t * 140 + 30 * calc.sin(t * calc.pi)
    draw.line(prev, P(x, y), stroke: (paint: rgb("#8a6ab0"), thickness: 3pt))
    prev = P(x, y)
  }
  // 箭头尖
  draw.line(P(310, 310), P(330, 290), stroke: (paint: rgb("#8a6ab0"), thickness: 3pt))
  draw.line(P(310, 310), P(320, 330), stroke: (paint: rgb("#8a6ab0"), thickness: 3pt))

  // ================= 癌细胞 =================
  draw.circle(P(720, 285), radius: 75 * u, fill: rgb("#f2d0d0"), stroke: (paint: rgb("#d09a9a"), thickness: 2pt))
  // 不规则凸起
  for i in range(8) {
    let a = (i * 45 + 15) * 1deg
    draw.circle(P(720 + 76 * calc.cos(a), 285 + 76 * calc.sin(a)), radius: 14 * u, fill: rgb("#f2d0d0"), stroke: (paint: rgb("#d09a9a"), thickness: 1.6pt))
  }
  draw.circle(P(720, 285), radius: 42 * u, fill: rgb("#e8b8b8"), stroke: none)
  T(720, 285, [癌细胞], size: 16pt, weight: "bold")
  // 曲线箭头
  let prev2 = P(680, 160)
  for i in range(1, 16) {
    let t = i / 15
    let x = 680 + t * 60
    let y = 160 + t * 120 + 25 * calc.sin(t * calc.pi)
    draw.line(prev2, P(x, y), stroke: (paint: rgb("#d08a9a"), thickness: 3pt))
    prev2 = P(x, y)
  }
  draw.line(P(770, 310), P(755, 292), stroke: (paint: rgb("#d08a9a"), thickness: 3pt))
  draw.line(P(770, 310), P(748, 314), stroke: (paint: rgb("#d08a9a"), thickness: 3pt))

  // ================= 两个功能框 =================
  draw.rect(P(65, 330), P(505, 400), fill: white, stroke: (paint: purple, thickness: 1.8pt))
  T(285, 365, [防护辐射诱导的毒性], size: 14.5pt, fill: purple, weight: "bold")
  draw.rect(P(520, 330), P(905, 400), fill: white, stroke: (paint: pink, thickness: 1.8pt))
  T(712, 365, [增强癌细胞的放疗疗效], size: 14.5pt, fill: pink, weight: "bold")
  // 淡色三角连接
  for i in range(20) {
    let t = i / 19
    let yy = 410 + t * 30
    let half = 110 + t * 70
    draw.line(P(360 - half, yy), P(360 + half, yy), stroke: (paint: rgb("#e8e0f2"), thickness: 1.0pt))
    draw.line(P(780 - half, yy), P(780 + half, yy), stroke: (paint: rgb("#f5e0e4"), thickness: 1.0pt))
  }

  // ================= 下部两个框 =================
  draw.rect(P(65, 445), P(505, 712), fill: white, stroke: (paint: black, thickness: 1.8pt))
  T(285, 470, [氧化应激], size: 14pt)
  varrow(440, 470, up: false)
  T(260, 528, [NF-κB/TGF-β], size: 14pt)
  T(275, 560, [信号通路], size: 14pt)
  varrow(430, 545, up: false)
  T(285, 628, [Nrf2 通路], size: 14pt)
  varrow(440, 628, up: true)

  draw.rect(P(520, 445), P(905, 712), fill: white, stroke: (paint: black, thickness: 1.8pt))
  T(665, 470, [氧化应激], size: 14pt)
  varrow(810, 470, up: true)
  T(640, 528, [NF-κB/HIF-1α,], size: 14pt)
  T(665, 560, [下游], size: 14pt)
  T(670, 592, [信号通路], size: 14pt)
  varrow(810, 558, up: false)
  T(665, 650, [凋亡], size: 14pt)
  varrow(760, 650, up: true)
})
