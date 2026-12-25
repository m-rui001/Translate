// =====================================================================
// 图 8.1 —— 功能梯度材料（FGM）常规加工方法概览
// 原图：figures/fig8.1.jpg（778×559）
// 结构：三列对比：均匀复合材料（均质复合材料）、层状复合
//       材料（层状复合材料）、功能梯度材料（FGM）。每列自上而下
//       为：层结构示意、颗粒分布、热膨胀系数/热应力曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 559
#let PI = 3.141592653589793
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 竖条纹 / 横条纹矩形
#let vstripes(x0, y0, x1, y1, n, col: luma(60)) = {
  rect(x0, y0, x1, y1, fill: white, stroke: 0.8pt + luma(40))
  for i in range(1, n) {
    let x = x0 + (x1 - x0) * i / n
    ln((x, y0), (x, y1), stroke: st(col, 0.6pt))
  }
}
#let hstripes(x0, y0, x1, y1, n, col: luma(60)) = {
  rect(x0, y0, x1, y1, fill: white, stroke: 0.8pt + luma(40))
  for i in range(1, n) {
    let y = y0 + (y1 - y0) * i / n
    ln((x0, y), (x1, y), stroke: st(col, 0.6pt))
  }
}
// 颗粒方格：dark 概率函数
#let particleGrid(x0, y0, cols, rows, cell, dark) = {
  rect(x0, y0, x0 + cols * cell, y0 + rows * cell, fill: white, stroke: 0.7pt + luma(50))
  for r in range(rows) {
    for c in range(cols) {
      let cx = x0 + (c + 0.5) * cell
      let cy = y0 + (r + 0.5) * cell
      let filled = dark(r, c)
      circle(cx, cy, cell * 0.32, fill: if filled == 1 { luma(20) } else if filled == 2 { luma(230) } else { luma(255) }, stroke: st(if filled == 2 { luma(220) } else { luma(60) }, 0.5pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三列中心 x
  let cx = (110, 380, 640)

  // ================= 上排：标题 =================
  txt(92, 18, [均质复合材料], size: 11pt, fill: black, anchor: "west")
  txt(312, 18, [层状复合材料], size: 11pt, fill: black, anchor: "west")
  txt(590, 18, [FGM], size: 11pt, fill: black, anchor: "west")

  // ---- 第 1 列：均匀 ---- 
  vstripes(26, 40, 214, 172, 12)
  txt(120, 104, [AB], size: 12pt, fill: black)
  particleGrid(20, 196, 6, 6, 30, (r, c) => { if calc.rem(r * 3 + c * 5, 7) < 3 { 1 } else if calc.rem(r + c, 3) == 0 { 0 } else { 1 } })
  // 大括号与说明
  txt(300, 250, [均质], size: 8.5pt, anchor: "west")
  txt(280, 268, [混合], size: 8.5pt, anchor: "west")
  pl(((214, 198), (222, 198), (222, 240), (230, 250), (222, 260), (222, 292), (214, 292)), stroke: st(luma(40), 0.9pt))
  // 图例
  circle(34, 392, 7, fill: luma(20), stroke: none)
  txt(46, 392, [A], size: 11pt, anchor: "west")
  circle(92, 392, 7, fill: white, stroke: 0.7pt + luma(40))
  txt(104, 392, [B], size: 11pt, anchor: "west")

  // ---- 第 2 列：层状 ----
  hstripes(304, 38, 470, 90, 6)
  txt(380, 68, [A], size: 12pt, fill: black)
  vstripes(304, 96, 470, 172, 9)
  txt(380, 138, [B], size: 12pt, fill: black)
  particleGrid(304, 196, 6, 6, 30, (r, c) => { if r < 3 { 1 } else { 2 } })
  pl(((490, 236), (498, 236), (498, 270), (506, 280), (498, 290), (498, 316), (490, 316)), stroke: st(luma(40), 0.9pt))
  txt(512, 276, [宏观], size: 8.5pt, anchor: "west")
  txt(512, 296, [界面], size: 8.5pt, anchor: "west")

  // ---- 第 3 列：FGM ----
  hstripes(566, 38, 716, 78, 5)
  txt(636, 58, [A], size: 12pt, fill: black)
  // 斜线混合层
  rect(566, 86, 716, 132, fill: white, stroke: 0.8pt + luma(40))
  for k in range(-4, 12) {
    ln((566 + k * 16, 132), (566 + k * 16 + 44, 86), stroke: st(luma(60), 0.7pt))
  }
  txt(640, 112, [A+B], size: 12pt, fill: black)
  vstripes(566, 140, 716, 172, 7)
  txt(636, 158, [B], size: 12pt, fill: black)
  particleGrid(566, 196, 6, 6, 30, (r, c) => { let p = (r + c) / 10.0; if calc.rem(r * 5 + c * 3, 9) < 3 + r { 1 } else { 2 } })
  pl(((736, 200), (744, 200), (744, 240), (752, 250), (744, 260), (744, 296), (736, 296)), stroke: st(luma(40), 0.9pt))
  txt(756, 246, [无宏观], size: 8.5pt, anchor: "west")
  txt(756, 266, [界面], size: 8.5pt, anchor: "west")

  // ================= 下排：曲线 =================
  let box1 = (12, 420, 214, 545)
  let box2 = (404, 420, 706, 545)
  // 第 1 列曲线框
  rect(12, 420, 214, 545, fill: white, stroke: 0.9pt + luma(40))
  ln((20, 471), (210, 471), stroke: st(luma(40), 1.2pt))
  ln((20, 500), (210, 500), stroke: st(luma(100), 1.2pt))
  txt(218, 464, [Coefficient of Thermal], size: 5.8pt, anchor: "west")
  txt(218, 478, [Expansion], size: 5.8pt, anchor: "west")
  txt(218, 512, [热应力], size: 5.8pt, anchor: "west")
  txt(108, 556, [恒定], size: 8pt, fill: black)

  // 第 2 列曲线框（尖峰型）
  rect(404, 420, 706, 545, fill: white, stroke: 0.9pt + luma(40))
  // CTE 曲线：左高平、尖峰、右低平
  pl(((412, 456), (520, 456), (536, 426), (552, 492), (568, 480), (700, 480)), stroke: st(luma(40), 1.4pt))
  // 热应力曲线：左低平、尖峰、右高平
  pl(((412, 500), (520, 500), (536, 530), (552, 464), (568, 476), (700, 476)), stroke: st(luma(100), 1.4pt))
  txt(672, 464, [Coefficient of Thermal], size: 5.0pt, anchor: "west")
  txt(672, 477, [Expansion], size: 5.0pt, anchor: "west")
  txt(672, 512, [热应力], size: 5.0pt, anchor: "west")
  txt(480, 556, [突变], size: 8pt, fill: black)

  // 第 3 列曲线框（连续渐变）
  rect(540, 420, 760, 545, fill: white, stroke: 0.9pt + luma(40))
  let cte = ()
  let ts = ()
  for i in range(0, 41) {
    let t = i / 40
    let x = 548 + t * 204
    cte.push((x, 482 - 30 * t * t))
    ts.push((x, 500 - 6 * calc.sin(t * 2 * PI) + 4 * t))
  }
  pl(cte, stroke: st(luma(40), 1.4pt))
  pl(ts, stroke: st(luma(100), 1.4pt))
  txt(744, 456, [Coefficient of Thermal], size: 5.0pt, anchor: "west")
  txt(744, 469, [Expansion], size: 5.0pt, anchor: "west")
  txt(744, 504, [热应力], size: 5.0pt, anchor: "west")
  txt(650, 556, [连续], size: 8pt, fill: black)
})
