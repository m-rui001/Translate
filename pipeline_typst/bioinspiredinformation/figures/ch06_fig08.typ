// =====================================================================
//  图 ch06_fig08 —— 导电细丝断裂 (a–c) 与形成 (d–f) 的原子尺度形貌演化示意
//  （灰色球为原子，红圈标出断裂/连接的关键原子；粒子堆积为程序化示意近似）
//  原图：figures/ch06_fig08.png（685×788），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 788, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 788 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 3.7) * 43758.5453))

// 球体绘制：底色 + 高光 + 暗边，模拟原子球
#let sphere(x, y, r) = {
  circle(x, y, r, fill: rgb("#c9c9c9"), stroke: st(rgb("#4a4a4a"), 0.7pt))
  circle(x - r * 0.25, y - r * 0.25, r * 0.5, fill: rgb("#e6e6e6"), stroke: none)
  circle(x - r * 0.35, y - r * 0.35, r * 0.22, fill: rgb("#ffffff"), stroke: none)
}

// 生成一个面板的原子：上下电极平板 + 中间细丝柱
// cfg: (ox, oy, gap-y0, gap-y1, col-fn) ；col-fn(y) 返回柱中心 x（面板内局部）
#let panel-atoms(ox, oy, gap0, gap1, xcol: (y) => 105, width: 52, slab-h: 62, ph: 392, seed: 0) = {
  let rr = 7.3
  // 顶部平板（多层密堆）
  for layer in range(4) {
    let yy = oy + 10 + layer * 14
    for k in range(16) {
      let xx = ox + 8 + k * 13.5 + calc.rem(layer, 2) * 6.5 + (rnd(seed + layer * 31 + k) - 0.5) * 3
      sphere(xx, yy + (rnd(seed + layer * 17 + k) - 0.5) * 3, rr)
    }
  }
  // 底部平板
  for layer in range(4) {
    let yy = oy + ph - 12 - layer * 14
    for k in range(16) {
      let xx = ox + 8 + k * 13.5 + calc.rem(layer, 2) * 6.5 + (rnd(seed + 500 + layer * 31 + k) - 0.5) * 3
      sphere(xx, yy + (rnd(seed + 600 + layer * 17 + k) - 0.5) * 3, rr)
    }
  }
  // 细丝柱（在 gap 处断开）
  let y = oy + slab-h + 4
  let step = 13
  let nrow = 0
  while y < oy + ph - slab-h - 2 {
    if not (y > gap0 - 6 and y < gap1 + 6) {
      let cx = ox + xcol(y - oy)
      let ncol = calc.max(1, int(width / 15))
      for c in range(ncol) {
        let xx = cx + (c - (ncol - 1) / 2) * 14 + (rnd(seed + nrow * 37 + c * 13) - 0.5) * 4
        let yy = y + (rnd(seed + nrow * 53 + c * 7) - 0.5) * 4
        sphere(xx, yy, rr)
      }
    }
    y += step
    nrow += 1
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 788), fill: white, stroke: none)

  // 面板标签
  txt(12, 14, [a)], size: 15pt)
  txt(240, 14, [b)], size: 15pt)
  txt(468, 14, [c)], size: 15pt)
  txt(12, 408, [d)], size: 15pt)
  txt(240, 408, [e)], size: 15pt)
  txt(468, 408, [f)], size: 15pt)

  // 列中心形状（面板局部坐标，随高度弯曲）
  let path-a(y) = 92 + 12 * calc.sin(y / 60)
  let path-b(y) = 90 + 14 * calc.sin(y / 55)
  let path-c(y) = 88 + 12 * calc.sin(y / 50 + 0.6)
  let path-d(y) = 78 + 16 * calc.sin(y / 65 + 0.4)
  let path-e(y) = 74 + 14 * calc.sin(y / 58 + 0.8)

  // (a) 完全连通粗柱
  panel-atoms(0, 24, 0, 0, xcol: path-a, width: 54, ph: 372, seed: 1)
  // (b) 上下各有一个断点
  panel-atoms(228, 24, 84, 108, xcol: path-b, width: 42, ph: 372, seed: 21)
  panel-atoms(228, 24, 258, 288, xcol: path-b, width: 42, ph: 372, seed: 22)
  // (c) 下方断点
  panel-atoms(456, 24, 250, 278, xcol: path-c, width: 42, ph: 372, seed: 41)
  // (d) 连通
  panel-atoms(0, 404, 0, 0, xcol: path-d, width: 52, ph: 372, seed: 61)
  // (e) 底部单个断点
  panel-atoms(228, 404, 666, 690, xcol: path-e, width: 44, ph: 372, seed: 81)
  // (f) 悬挂团簇（断开位置高）
  panel-atoms(456, 404, 500, 708, xcol: (y) => 92, width: 56, ph: 372, seed: 101)

  // 红圈标注（关键原子）—— coordinate 以原图像素为准
  let redring(x, y, rx, ry) = { draw.circle(P(x, y), radius: (rx * u, ry * u), stroke: st(rgb("#e02020"), 3.2pt), fill: none) }
  redring(366, 94, 34, 24)
  redring(385, 286, 26, 22)
  redring(606, 274, 26, 20)
  redring(374, 678, 26, 22)
})
