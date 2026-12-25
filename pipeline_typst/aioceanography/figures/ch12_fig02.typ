// =====================================================================
// 图 ch12_fig02 —— 海冰 SAR 影像块（图像 切片 a~h）与标签（标签 i~p）
// 原图 924×294：上排 8 幅 256×256 灰度 SAR 影像，下排对应海冰/开放水体二值标签
// 注：SAR 纹理与海冰边界以矢量纹理示意近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 294
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let rnd(state) = calc.rem(state * 1103515245 + 12345, 2147483648)

// 灰度 SAR 影像块
#let chip(x0, y0, s, seed, kind) = {
  rect(x0, y0, x0 + s, y0 + s, fill: rgb("#4a4a4a"), stroke: 0.6pt)
  for i in range(24) {
    for j in range(24) {
      let r = calc.rem((i * 37 + j * 91 + seed * 17) * 1103515245 + 12345, 1000) / 1000
      // kind: 0 均匀暗,1 亮块,2 纹理,3 暗带
      let g = 0.28 + r * 0.12
      if kind == 1 and i > 5 and i < 18 and j > 4 and j < 19 { g = 0.42 + r * 0.2 }
      if kind == 1 and (i < 5 or j < 4) { g = 0.15 }
      if kind == 2 { g = 0.30 + 0.25 * calc.sin(i * 0.6) * calc.sin(j * 0.5) + r * 0.18 }
      if kind == 3 and (j > 9 + 3 * calc.sin(i * 0.7) and j < 16 + 2 * calc.sin(i * 0.5)) { g = 0.14 + r * 0.06 }
      if kind == 3 and i > 20 and j < 3 { g = 0.14 }
      if kind == 4 and j > 10 and j < 14 { g = 0.17 + r * 0.05 }
      if kind == 4 { g = 0.28 + r * 0.1 }
      if kind == 5 { g = 0.36 + r * 0.28 }
      if kind == 6 { g = 0.25 + 0.2 * calc.sin(j * 0.6 + seed) + r * 0.1 }
      if kind == 7 { g = 0.22 + r * 0.08; if j < 8 and i > 4 and i < 20 { g = 0.16 } }
      let c = rgb(g * 100%, g * 100%, g * 100%)
      rect(x0 + i * s / 24, y0 + j * s / 24, x0 + (i + 1) * s / 24 + 0.4, y0 + (j + 1) * s / 24 + 0.4, fill: c, stroke: none)
    }
  }
}

// 标签图：白=海冰，黑=开放水体
#let 标签-chip(x0, y0, s, kind) = {
  rect(x0, y0, x0 + s, y0 + s, fill: white, stroke: 0.6pt)
  if kind == 0 {
    // 左下角黑色水体
    poly(((x0, y0 + s * 0.62), (x0 + s * 0.38, y0 + s), (x0, y0 + s)), fill: black, stroke: none)
  } else if kind == 1 {
    // 中部黑色不规则冰间水道
    poly(((x0 + s * 0.19, y0), (x0 + s * 0.42, y0), (x0 + s * 0.38, y0 + s * 0.2), (x0 + s * 0.5, y0 + s * 0.45), (x0 + s * 0.52, y0 + s * 0.68), (x0 + s * 0.42, y0 + s * 0.9), (x0 + s * 0.3, y0 + s), (x0 + s * 0.4, y0 + s * 0.6), (x0 + s * 0.32, y0 + s * 0.32), (x0 + s * 0.12, y0 + s * 0.1)), fill: black, stroke: none)
  } else if kind == 2 {
    // 全海冰白
  } else if kind == 3 {
    // 两条黑色带（冰间湖）
    poly(((x0, y0 + s * 0.22), (x0 + s * 0.45, y0 + s * 0.1), (x0 + s * 0.72, y0 + s * 0.34), (x0 + s * 0.68, y0 + s * 0.52), (x0 + s * 0.34, y0 + s * 0.36), (x0, y0 + s * 0.46)), fill: black, stroke: none)
    poly(((x0 + s * 0.6, y0 + s * 0.62), (x0 + s * 0.85, y0 + s * 0.52), (x0 + s, y0 + s * 0.62), (x0 + s, y0 + s * 0.9), (x0 + s * 0.74, y0 + s * 0.96), (x0 + s * 0.54, y0 + s * 0.82)), fill: black, stroke: none)
  } else if kind == 4 or kind == 5 or kind == 6 {
    // 全海冰白
  } else {
    // 全开放水体黑
    rect(x0, y0, x0 + s, y0 + s, fill: black, stroke: 0.6pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let s = 86
  let gap = 27
  let ox = 74
  let oy = 18
  let kinds = (0, 1, 2, 3, 4, 5, 6, 7)
  let letters-top = ("a", "b", "c", "d", "e", "f", "g", "h")
  let letters-bot = ("i", "j", "k", "l", "m", "n", "o", "p")

  // 左侧行标题与尺寸标注
  txt(8, 44, [图像], size: 8pt, anchor: "west")
  txt(4, 58, [切片], size: 8pt, anchor: "west")
  txt(8, 168, [标签], size: 8pt, anchor: "west")
  // 尺寸箭头（上方）
  txt(26, 12, [256 像素], size: 6.5pt)
  ln(((12, 22), (38, 22)), stroke: 0.6pt)
  ln(((12, 18), (12, 26)), stroke: 0.6pt)
  ln(((38, 18), (38, 26)), stroke: 0.6pt)
  // 尺寸箭头（左侧）
  draw.content(P(64, 60), anchor: "center", text(size: 6.5pt, rotate(-90deg, reflow: true)[256 像素]))

  for i in range(8) {
    let x = ox + i * (s + gap)
    chip(x, oy, s, i + 1, kinds.at(i))
    txt(x + s / 2, oy + s + 12, letters-top.at(i), size: 7pt)
    标签-chip(x, 144, s, kinds.at(i))
    txt(x + s / 2, 144 + s + 12, letters-bot.at(i), size: 7pt)
  }
  // 图例（右下）
  rect(640, 266, 700, 286, fill: white, stroke: 0.6pt)
  txt(664, 276, [海冰], size: 7pt)
  rect(760, 266, 820, 286, fill: black, stroke: 0.6pt)
  txt(784, 276, [开阔水域], size: 7pt, fill: white)
})
