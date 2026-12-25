// ============================================================
//  图：嗅觉编码——受体与气味分子的组合匹配（FoN_OER_33-4_Olfaction-Coding，1281x~620）
//  4 列（不同嗅觉受体）与 4 行（不同气味分子）的矩阵：
//  绿色对勾表示该气味分子可与该受体结合。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 对勾（绿色圆 + 白勾）
#let check(cx, cy) = {
  draw.circle(P(cx, cy), radius: 0.17, fill: rgb("#3ab54a"), stroke: 1.2pt + black)
  draw.line(P(cx - 9, cy + 1), P(cx - 2, cy + 9), P(cx + 11, cy - 9), stroke: 2.4pt + white)
}
// 受体形状
#let receptor(x, y, kind) = {
  if kind == 0 {
    // 蓝色方形带顶部小凸起
    draw.rect(P(x - 20, y - 22), P(x + 20, y + 22), fill: rgb("#2a3ad0"), stroke: 1.6pt + black)
    draw.rect(P(x - 8, y - 34), P(x + 8, y - 20), fill: rgb("#2a3ad0"), stroke: 1.6pt + black)
    draw.line(P(x - 20, y - 20), P(x - 8, y - 20), stroke: 1.6pt + black)
    draw.line(P(x + 8, y - 20), P(x + 20, y - 20), stroke: 1.6pt + black)
  } else if kind == 1 {
    // 橙黄色带尖刺
    draw.rect(P(x - 24, y - 22), P(x + 24, y + 22), fill: rgb("#e8a030"), stroke: 1.6pt + black)
    draw.line(P(x - 14, y - 22), P(x - 8, y - 36), P(x - 2, y - 22), stroke: 1.6pt + black)
    draw.line(P(x + 2, y - 22), P(x + 8, y - 40), P(x + 14, y - 22), stroke: 1.6pt + black)
    draw.line(P(x - 4, y - 22), P(x, y - 34), P(x + 4, y - 22), stroke: 1.6pt + black)
  } else if kind == 2 {
    // 青色圆角拱
    draw.rect(P(x - 24, y - 22), P(x + 24, y + 22), radius: 0.1, fill: rgb("#3ad0d0"), stroke: 1.6pt + black)
    draw.bezier(P(x - 12, y - 22), P(x, y - 40), P(x - 8, y - 36), P(x - 2, y - 40), stroke: 1.6pt + black)
    draw.bezier(P(x, y - 40), P(x + 12, y - 22), P(x + 2, y - 40), P(x + 8, y - 36), stroke: 1.6pt + black)
  } else {
    // 棕色五边形
    draw.line(..(P(x - 22, y + 18), P(x - 22, y - 14), P(x, y - 40), P(x + 22, y - 14), P(x + 22, y + 18)), close: true, fill: rgb("#a87040"), stroke: 1.6pt + black)
  }
}
// 气味分子形状
#let odorant(x, y, kind) = {
  let col = (rgb("#e830d0"), rgb("#8ac040"), rgb("#9a9a9a"), rgb("#8a3a9a")).at(kind)
  // 基本六边形/倒梯形轮廓
  draw.line(..(P(x - 55, y - 15), P(x - 45, y - 35), P(x - 15, y - 40), P(x + 15, y - 40), P(x + 45, y - 35), P(x + 55, y - 15), P(x + 40, y + 30), P(x - 40, y + 30)), close: true, fill: col, stroke: 1.6pt + black)
  // 顶部不同凸起
  if kind == 0 {
    draw.line(P(x - 30, y - 40), P(x - 30, y - 55), P(x - 18, y - 55), P(x - 18, y - 40), stroke: 1.6pt + black)
    draw.line(P(x + 18, y - 40), P(x + 18, y - 55), P(x + 30, y - 55), P(x + 30, y - 40), stroke: 1.6pt + black)
    draw.line(P(x - 30, y - 40), P(x + 30, y - 40), stroke: 1.6pt + black)
  } else if kind == 1 {
    draw.line(P(x - 20, y - 40), P(x - 15, y - 55), P(x - 8, y - 42), stroke: 1.6pt + black)
    draw.line(P(x + 10, y - 40), P(x + 16, y - 55), P(x + 24, y - 40), stroke: 1.6pt + black)
  } else if kind == 2 {
    draw.line(P(x - 30, y - 40), P(x - 30, y - 52), P(x - 18, y - 52), P(x - 18, y - 40), stroke: 1.6pt + black)
    draw.line(P(x + 10, y - 40), P(x + 10, y - 52), P(x + 22, y - 52), P(x + 22, y - 40), stroke: 1.6pt + black)
    draw.line(P(x - 6, y - 40), P(x - 6, y - 52), P(x + 4, y - 52), P(x + 4, y - 40), stroke: 1.6pt + black)
  } else {
    draw.line(P(x - 30, y - 40), P(x - 30, y - 55), P(x - 18, y - 55), P(x - 18, y - 40), stroke: 1.6pt + black)
    draw.line(P(x + 5, y - 40), P(x + 5, y - 52), P(x + 15, y - 52), P(x + 15, y - 40), stroke: 1.6pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  let gx0 = 320
  let gy0 = 70
  let cw = 138
  let rh = 120
  // 表头
  T(P(620, 40), [嗅觉受体], size: 18pt)
  // 受体图标（表头行）
  for c in range(4) { receptor(gx0 + cw * (c + 0.5), gy0 - 40, c) }
  // 网格线
  draw.line(P(gx0, gy0 - 5), P(gx0 + cw * 4, gy0 - 5), stroke: 1.8pt + black)
  for r in range(1, 4) {
    draw.line(P(gx0, gy0 + rh * r), P(gx0 + cw * 4, gy0 + rh * r), stroke: 1.8pt + black)
  }
  draw.line(P(gx0, gy0 - 5), P(gx0, gy0 + rh * 4), stroke: 1.8pt + black)
  for c in range(1, 4) {
    draw.line(P(gx0 + cw * c, gy0 - 5), P(gx0 + cw * c, gy0 + rh * 4), stroke: 1.8pt + black)
  }
  draw.line(P(gx0 + cw * 4, gy0 - 5), P(gx0 + cw * 4, gy0 + rh * 4), stroke: 1.8pt + black)
  // 气味分子（行图标）
  for r in range(4) { odorant(200, gy0 + rh * (r + 0.5) - 5, r) }
  // 侧标签（竖排）
  draw.content(P(110, gy0 + rh * 2), stack(dir: ttb, .."Odorants".clusters().map(c => text(size: 15pt, c))))
  // 对勾（按原图组合）
  let marks = ((0, (0, 2, 3)), (1, (1, 2)), (2, (1, 2, 3)), (3, (0, 1)))
  for (r, cs) in marks {
    for c in cs {
      check(gx0 + cw * (c + 0.5), gy0 + rh * (r + 0.5) - 5)
    }
  }
})
