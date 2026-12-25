// =====================================================================
// 图 7.31 —— 工艺合格评定程序的总体方法及其在生产中的应用
// 原图：figures/fig7.31.jpg（778×503）
// 结构：上方框“PROCESS QUALIFICATION”经弯箭头指向 4 条蓝色阶梯条，
//       各条右端嵌小型示意图；第 4 条经右侧弯箭头连至下方框“PRODUCTION”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 503
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#5b84ba")
#let dblue = rgb("#35557f")
#let lblue = rgb("#c9d7ea")

// 弯箭头（竖直向下）：用折线加粗近似
#let v箭头(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(dblue, 7pt))
  pl(((x - 13, y1 - 8), (x + 13, y1 - 8), (x, y1 + 10)), close: true, fill: dblue, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部：PROCESS QUALIFICATION 框 ----
  rect(12, 10, 448, 108, fill: white, stroke: 1.4pt + blue)
  txt(230, 28, [工艺认证：], size: 10pt, fill: blue, weight: "bold")
  txt(230, 52, [确定保证以下要求的关键因素：], size: 10pt, fill: blue)
  txt(230, 72, [技术要求与可重复性], size: 10pt, fill: blue)
  // 向右弯折的大箭头
  pl(((468, 55), (510, 55), (510, 100), (500, 100), (500, 70), (468, 70)), close: true, fill: dblue, stroke: none)
  pl(((490, 96), (510, 96), (500, 118)), close: true, fill: dblue, stroke: none)

  // ---- 四条蓝色阶梯条 ----
  let bars = (
    (x: 120, y: 132, w: 440, h: 46, text: [1. 工艺规范制定与供应链界定], kind: "ring"),
    (x: 197, y: 192, w: 440, h: 46, text: [2. 识别供应链各步骤的全部关键参数], kind: "pics"),
    (x: 264, y: 254, w: 440, h: 46, text: [3. 开展研究以确定部分参数], kind: "lab"),
    (x: 336, y: 314, w: 440, h: 46, text: [4. 控制关键变量的取值], kind: "charts"),
  )
  for (i, b) in bars.enumerate() {
    // 左侧斜切、右侧矩形
    pl(((b.x + 14, b.y), (b.x + b.w, b.y), (b.x + b.w, b.y + b.h), (b.x + 14, b.y + b.h), (b.x, b.y + b.h / 2)), close: true, fill: blue, stroke: 1.0pt + dblue)
    draw.content(P(b.x + 24, b.y + b.h / 2), anchor: "west", text(size: 9pt, fill: white, b.text))
    // 右端嵌入小图
    let ix = b.x + b.w - 48
    let iy = b.y + 6
    rect(ix, iy, ix + 40, iy + 34, fill: white, stroke: 0.6pt + dblue)
    if b.kind == "ring" {
      // 环形关系图
      for k in range(6) {
        let a = k * 60deg
        circle(ix + 20 + 11 * calc.cos(a), iy + 17 + 11 * calc.sin(a), 3.2, fill: rgb("#e8a33a"), stroke: none)
      }
      circle(ix + 20, iy + 17, 4, fill: rgb("#8db05a"), stroke: none)
    } else if b.kind == "pics" {
      rect(ix + 2, iy + 2, ix + 19, iy + 32, fill: lblue, stroke: none)
      rect(ix + 21, iy + 2, ix + 38, iy + 32, fill: rgb("#c9a36a"), stroke: none)
    } else if b.kind == "lab" {
      rect(ix + 2, iy + 2, ix + 16, iy + 32, fill: rgb("#d8c8a8"), stroke: none)
      rect(ix + 18, iy + 2, ix + 30, iy + 32, fill: rgb("#a8c0d8"), stroke: none)
      rect(ix + 31, iy + 2, ix + 38, iy + 32, fill: rgb("#4a4a4a"), stroke: none)
    } else if b.kind == "charts" {
      rect(ix + 2, iy + 2, ix + 18, iy + 32, fill: white, stroke: 0.4pt + rgb("#888888"))
      // 小折线
      pl(((ix + 4, iy + 26), (ix + 8, iy + 16), (ix + 12, iy + 20), (ix + 16, iy + 8)), stroke: st(dblue, 0.6pt))
      rect(ix + 21, iy + 2, ix + 38, iy + 32, fill: white, stroke: 0.4pt + rgb("#888888"))
      pl(((ix + 23, iy + 24), (ix + 28, iy + 14), (ix + 32, iy + 18), (ix + 36, iy + 8)), stroke: st(dblue, 0.6pt))
    }
    // 阶梯之间的向下箭头
    if i < 3 {
      let ax = b.x + b.w - 12
      v箭头(ax, b.y + b.h + 2, b.y + b.h + 16)
    }
  }

  // 顶部框 → 第 1 条
  v箭头(400, 120, 132)

  // ---- 右侧弯箭头 → PRODUCTION ----
  pl(((650, 336), (700, 336), (700, 368), (680, 368), (680, 350), (650, 350)), close: true, fill: dblue, stroke: none)
  pl(((680, 365), (700, 365), (690, 388)), close: true, fill: dblue, stroke: none)

  // ---- 底部：PRODUCTION 框 ----
  rect(448, 400, 765, 496, fill: white, stroke: 1.4pt + blue)
  txt(606, 420, [生产：], size: 10pt, fill: blue, weight: "bold")
  txt(606, 443, [验证工艺是否受控，以确保], size: 9.6pt, fill: blue)
  txt(606, 463, [技术要求、], size: 9.6pt, fill: blue)
  txt(606, 482, [可重复性与可追溯性], size: 9.6pt, fill: blue)
})
