// 图 1.9 —— 价值引导的建构概率与参与者觉察评分（原图 1040×482）
// (a) 13×13 网格迷宫（蓝块=障碍，黑十字=目标/墙，绿虚线=路径，黄点=起点/终点）；
// (b) 上下两排各 3 个热图。
#import "_kit.typ": *
#let W = 1040
#let H = 482
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let blue = rgb("#2f3d9e")
    let bx0 = 28; let by0 = 46; let cs = 24.5
    // (a) 迷宫 13×13
    rect(bx0, by0, bx0 + 13 * cs, by0 + 13 * cs, fill: white, stroke: st(ink, 0.8pt))
    for i in range(1, 13) {
      ln((bx0 + i * cs, by0), (bx0 + i * cs, by0 + 13 * cs), stroke: st(rgb("#b8b8b8"), 0.5pt))
      ln((bx0, by0 + i * cs), (bx0 + 13 * cs, by0 + i * cs), stroke: st(rgb("#b8b8b8"), 0.5pt))
    }
    let cell(r, c, col) = rect(bx0 + c * cs + 1, by0 + r * cs + 1, bx0 + (c + 1) * cs - 1, by0 + (r + 1) * cs - 1, fill: col, stroke: none)
    // 蓝色障碍块（按原图稀疏分布示意）
    let blocks = ((0,2),(0,3),(0,4),(1,3),(2,1),(2,2),(2,3),(2,9),(3,4),(3,5),(3,6),(3,7),(3,9),(4,4),(4,9),(5,4),(5,9),(6,3),(6,4),(6,5),(6,6),(6,7),(8,5),(8,6),(8,7),(8,8),(8,9),(10,4),(10,11),(10,12),(12,9),(12,10),(13,12))
    // 黑十字
    let black = ((5,5),(5,6),(5,7),(6,5),(6,6),(6,7),(7,5),(7,6),(7,7),(8,6))
    for (r, c) in blocks { if r < 13 and c < 13 { cell(r, c, blue) } }
    for (r, c) in black { cell(r, c, rgb("#202020")) }
    // 蓝色竖条与块
    cell(0, 11, blue); cell(1, 11, blue); cell(2, 11, blue); cell(3, 11, blue); cell(4, 11, blue)
    cell(0, 2, blue); cell(0, 3, blue); cell(0, 4, blue)
    cell(4, 4, blue); cell(4, 5, blue); cell(4, 6, blue); cell(4, 7, blue); cell(4, 8, blue)
    cell(8, 4, blue); cell(9, 4, blue); cell(10, 4, blue); cell(11, 4, blue); cell(12, 4, blue)
    cell(9, 12, blue); cell(10, 12, blue); cell(11, 12, blue); cell(12, 12, blue)
    cell(11, 9, blue); cell(12, 9, blue); cell(12, 10, blue)
    // 起点（绿点）与终点（黄绿块）
    cell(0, 12, rgb("#f2e91d"))
    rect(bx0 + 12 * cs + 6, by0 + 0 * cs + 6, bx0 + 13 * cs - 6, by0 + cs - 6, fill: rgb("#1f9a6a"), stroke: none)
    rect(bx0 + 12 * cs + 9, by0 + 0 * cs + 9, bx0 + 13 * cs - 9, by0 + cs - 9, fill: rgb("#f2e91d"), stroke: none)
    // 绿色虚线路径（从左上绕行到左上角起点）
    let path = ((12, 0.5), (11, 0.5), (10, 0.5), (10, 1.8), (9, 1.8), (8, 1.8), (7, 1.8), (6, 1.8), (5, 1.8), (4, 1.8), (3, 1.8), (2, 1.8), (1, 1.8), (1, 0.5))
    let pp = path.map(p => (bx0 + p.at(1) * cs, by0 + p.at(0) * cs))
    draw.line(..pp.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: rgb("#1f8a4c"), thickness: 1.6pt, dash: (4pt, 3pt)))
    draw.circle((K.P)(bx0 + 0.5 * cs, by0 + 12.5 * cs), radius: 4 * K.u, fill: white, stroke: st(rgb("#1f8a4c"), 1.3pt))
    draw.circle((K.P)(bx0 + 0.5 * cs, by0 + 12.5 * cs), radius: 2 * K.u, fill: rgb("#1f8a4c"), stroke: none)
    txt(20, 26, [(一只)], size: 9.5pt)
    // (b) 六个热图 13×13
    let heat(x0, y0, vals, title: none) = {
      let cs2 = 13.2
      for r in range(13) { for c in range(13) {
        let v = vals.at(r * 13 + c) / 100.0
        let col = rgb("#2f3d9e").lighten(100% - v * 100%)
        rect(x0 + c * cs2, y0 + r * cs2, x0 + (c + 1) * cs2, y0 + (r + 1) * cs2, fill: col, stroke: st(rgb("#d0d0d0"), 0.3pt))
      }}
    }
    let base = (0,0,0,0,0,0,0,0,0,0,0,0,0,
      0,0,0,0,0,0,0,0,0,0,0,0,0)
    // 用简化图样：中央十字 + 分布障碍
    let pat = ((0,0,100,100,100,0,0,0,0,0,0,0,100),
      (0,0,0,0,100,0,0,0,0,0,0,0,100),
      (0,100,0,0,100,0,0,0,0,0,0,0,100),
      (0,100,100,0,0,0,0,0,0,0,0,0,100),
      (0,0,100,100,100,0,100,100,100,0,0,0,100),
      (0,0,0,0,0,0,0,0,0,0,0,0,100),
      (0,0,100,0,0,0,0,0,0,0,0,0,100),
      (0,0,100,0,0,0,0,0,0,0,0,0,100),
      (0,0,100,0,0,0,100,100,100,0,0,0,100),
      (0,0,0,0,0,0,0,100,100,0,0,0,100),
      (0,0,0,0,0,0,0,100,0,0,0,0,100),
      (0,0,0,0,0,0,0,100,100,0,0,0,100),
      (0,0,100,100,100,0,0,0,0,0,0,0,100))
    let flat = range(0, 169).map(i => {
      let r = calc.quo(i, 13); let c = calc.rem(i, 13)
      pat.at(r).at(c)
    })
    for p in range(6) {
      let x0 = 492 + calc.rem(p, 3) * 178; let y0 = 48 + calc.quo(p, 3) * 175
      heat(x0, y0, flat)
      rect(x0, y0, x0 + 13 * 13.2, y0 + 13 * 13.2, fill: none, stroke: st(ink, 0.8pt))
    }
    txt(478, 26, [(b)  价值-guided construal 概率 (预测的)], size: 8.6pt, anchor: "west")
    txt(478, 235, [被试均值 awareness 反应 (实验)], size: 8.6pt, anchor: "west")
    // 色标
    let cx0 = 1002; let cy0 = 130; let ch = 210
    for i in range(20) {
      rect(cx0, cy0 + i * ch / 20, cx0 + 12, cy0 + (i + 1) * ch / 20, fill: rgb("#2f3d9e").lighten(100% - (1 - i / 19) * 100%), stroke: none)
    }
    rect(cx0, cy0, cx0 + 12, cy0 + ch, fill: none, stroke: st(ink, 0.6pt))
    txt(cx0 + 18, cy0, [1.0], size: 7.5pt, anchor: "west")
    txt(cx0 + 18, cy0 + ch / 2, [0.5], size: 7.5pt, anchor: "west")
    txt(cx0 + 18, cy0 + ch, [0.0], size: 7.5pt, anchor: "west")
  })
}
