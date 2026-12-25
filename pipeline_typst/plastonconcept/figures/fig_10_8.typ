// =====================================================================
// 图 10.8 —— 四种高锰/高氮钢的试样尺寸、S-N 曲线与疲劳前后硬度比
// 原图：figures/fig_10_8.png（1015×812）
// (a)(b) 裂纹扩展/疲劳试样示意图；(c) 应力幅-失效循环次数；
// (d) 疲劳试验前硬度/硬度；(e) 疲劳试验后硬度/硬度 随循环次数变化
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1015
#let H = 812
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// ---------- 标记绘制辅助（坐标均为像素） ----------
#let mk-square(x, y, s: 5.5) = rect(x - s, y - s, x + s, y + s, fill: white, stroke: black + 1.0pt)
#let mk-tri(x, y, s: 6.5) = ln(((x, y - s), (x + s, y + s * 0.85), (x - s, y + s * 0.85)), fill: black, stroke: none)
#let mk-circ(x, y, s: 5.5) = circ(x, y, s, fill: white, stroke: black + 1.0pt)
#let mk-cross(x, y, s: 5) = {
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: black + 1.1pt)
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: black + 1.1pt)
}
#let run-arrow(x, y, dx: 26) = {
  draw.line(P(x + 6, y), P(x + dx, y), stroke: black + 1.0pt)
  draw.line(P(x + dx, y), P(x + dx - 6, y - 3), stroke: black + 1.0pt)
  draw.line(P(x + dx, y), P(x + dx - 6, y + 3), stroke: black + 1.0pt)
}

// 带图例的散点面板
#let legend(x, y, size: 8pt) = {
  mk-cross(x, y, s: 4)
  txt(x + 10, y, [Fe-30Mn-3Si-3Al（热轧钢）], size: size, anchor: "west")
  mk-tri(x, y + 21, s: 5)
  txt(x + 10, y + 21, [Fe-23Mn-0.5C], size: size, anchor: "west")
  mk-square(x, y + 42, s: 4.5)
  txt(x + 10, y + 42, [Fe-19Cr-8Ni-0.05C], size: size, anchor: "west")
  mk-circ(x, y + 63, s: 5)
  txt(x + 10, y + 63, [Fe-19Cr-8Ni-0.14C], size: size, anchor: "west")
}

#let axes(x0, x1, y0, y1, nmin: 1e4, nmax: 1e8, ymin: 0.0, ymax: 1.0, ystep: 0.5, ysize: 8pt) = {
  rect(x0, y0, x1, y1, fill: none, stroke: black + 0.9pt)
  let px(n) = x0 + calc.log(n / nmin, base: 10) / calc.log(nmax / nmin, base: 10) * (x1 - x0)
  let py(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  // x 轴：十进位 + 次刻度
  for d in range(0, 5) {
    let x = px(nmin * calc.pow(10, d))
    draw.line(P(x, y1), P(x, y1 + 6), stroke: black + 0.8pt)
    txt(x, y1 + 14, [$10^#(4 + d)$], size: 7.5pt)
  }
  for d in range(0, 4) {
    for m in range(2, 10) {
      let x = px(m * nmin * calc.pow(10, d))
      draw.line(P(x, y1), P(x, y1 + 3.5), stroke: black + 0.6pt)
    }
  }
  // y 轴刻度
  let n = int((ymax - ymin) / ystep) + 1
  for i in range(0, n) {
    let v = ymin + i * ystep
    let y = py(v)
    draw.line(P(x0, y), P(x0 - 6, y), stroke: black + 0.8pt)
    // 次刻度
    for j in range(1, 5) {
      let vv = v + j * ystep / 5
      if vv < ymax {
        draw.line(P(x0, py(vv)), P(x0 - 3, py(vv)), stroke: black + 0.6pt)
      }
    }
    txt(x0 - 8, y, if v == calc.round(v) { str(int(v)) } else if v < 1 { "0.5" } else { str(v).replace("0.", ".").replace(".0", "") }, size: ysize, anchor: "east")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 圆形截面试样 =================
  txt(88, 32, [(a)], size: 14pt, weight: "bold")
  // 中心线（点划线）
  let cl = (paint: black, thickness: 0.8pt, dash: "dash-dotted")
  draw.line(P(8, 218), P(318, 218), stroke: cl)
  draw.line(P(185, 48), P(185, 402), stroke: cl)
  // 圆形试样截面
  circ(185, 219, 71, fill: rgb("#9a9a9a"), stroke: rgb("#666666") + 0.9pt)
  // 中部 FIB 切割竖槽（斜线阴影）
  rect(177, 48, 193, 300, fill: rgb("#b8b8b8"), stroke: none)
  for i in range(0, 36) {
    let y = 48 + i * 7
    if y < 299 {
      draw.line(P(177, y), P(193, y + 6), stroke: rgb("#777777") + 0.5pt)
    }
  }
  draw.line(P(177, 48), P(177, 300), stroke: rgb("#555555") + 0.7pt)
  draw.line(P(193, 48), P(193, 300), stroke: rgb("#555555") + 0.7pt)
  // 顶部尺寸 100
  draw.line(P(114, 38), P(114, 150), stroke: black + 0.6pt)
  draw.line(P(256, 38), P(256, 150), stroke: black + 0.6pt)
  draw.line(P(114, 44), P(256, 44), stroke: black + 0.6pt)
  draw.line(P(114, 44), P(124, 40), stroke: black + 0.6pt)
  draw.line(P(114, 44), P(124, 48), stroke: black + 0.6pt)
  draw.line(P(256, 44), P(246, 40), stroke: black + 0.6pt)
  draw.line(P(256, 44), P(246, 48), stroke: black + 0.6pt)
  txt(185, 28, [100], size: 9.5pt)
  // 槽宽 6
  draw.line(P(177, 56), P(193, 56), stroke: black + 0.6pt)
  draw.line(P(177, 56), P(177, 70), stroke: black + 0.6pt)
  draw.line(P(193, 56), P(193, 70), stroke: black + 0.6pt)
  draw.line(P(193, 62), P(214, 78), stroke: black + 0.6pt)
  txt(211, 72, [6], size: 9.5pt)
  // 左侧尺寸 50 / 100
  draw.line(P(108, 44), P(85, 44), stroke: black + 0.6pt)
  draw.line(P(104, 150), P(85, 150), stroke: black + 0.6pt)
  draw.line(P(104, 300), P(85, 300), stroke: black + 0.6pt)
  draw.line(P(92, 48), P(92, 146), stroke: black + 0.6pt)
  draw.line(P(92, 48), P(88, 58), stroke: black + 0.6pt)
  draw.line(P(92, 48), P(96, 58), stroke: black + 0.6pt)
  draw.line(P(92, 146), P(88, 136), stroke: black + 0.6pt)
  draw.line(P(92, 146), P(96, 136), stroke: black + 0.6pt)
  txt(80, 97, [50], size: 9.5pt, rot: 90deg)
  draw.line(P(92, 154), P(92, 296), stroke: black + 0.6pt)
  draw.line(P(92, 154), P(88, 164), stroke: black + 0.6pt)
  draw.line(P(92, 154), P(96, 164), stroke: black + 0.6pt)
  draw.line(P(92, 296), P(88, 286), stroke: black + 0.6pt)
  draw.line(P(92, 296), P(96, 286), stroke: black + 0.6pt)
  txt(80, 226, [100], size: 9.5pt, rot: 90deg)
  // 图例：by FIB / by drill
  rect(55, 314, 84, 342, fill: rgb("#cccccc"), stroke: rgb("#555555") + 0.7pt)
  for i in range(0, 5) {
    draw.line(P(55, 318 + i * 6), P(84, 323 + i * 6), stroke: rgb("#777777") + 0.5pt)
  }
  txt(90, 329, [FIB 制样], size: 10.5pt, anchor: "west")
  rect(55, 349, 84, 374, fill: rgb("#9a9a9a"), stroke: rgb("#666666") + 0.7pt)
  txt(90, 361, [钻孔制样], size: 10.5pt, anchor: "west")
  // 轴向
  draw.line(P(240, 362), P(292, 362), stroke: black + 1.0pt)
  draw.line(P(240, 362), P(250, 358), stroke: black + 1.0pt)
  draw.line(P(240, 362), P(250, 366), stroke: black + 1.0pt)
  draw.line(P(292, 362), P(282, 358), stroke: black + 1.0pt)
  draw.line(P(292, 362), P(282, 366), stroke: black + 1.0pt)
  txt(254, 381, [轴向], size: 9.5pt)

  // ================= (b) 带 118° 缺口的板状试样 =================
  txt(292, 32, [(b)], size: 14pt, weight: "bold")
  draw.line(P(320, 249), P(482, 249), stroke: cl)
  draw.line(P(405, 40), P(405, 405), stroke: cl)
  // 上下夹持段（45° 斜线阴影，x 332–381）
  for (x0, y0, x1, y1) in ((332, 100, 381, 176), (332, 328, 381, 394)) {
    rect(x0, y0, x1, y1, fill: rgb("#eeeeee"), stroke: rgb("#666666") + 0.7pt)
    let n = int((x1 - x0 + y1 - y0) / 8) + 1
    for i in range(0, n) {
      let c = x0 + y0 + i * 8
      let xa = calc.max(x0, c - y1)
      let xb = calc.min(x1, c - y0)
      if xb > xa { draw.line(P(xa, c - xa), P(xb, c - xb), stroke: rgb("#777777") + 0.5pt) }
    }
  }
  // 中部灰色试样（右侧带 118° 缺口，尖点 x≈483）
  ln(((381, 176), (438, 176), (452, 187), (483, 238), (483, 258), (452, 300), (438, 322), (381, 322)), fill: rgb("#9a9a9a"), stroke: rgb("#666666") + 0.9pt)
  draw.line(P(381, 176), P(381, 322), stroke: rgb("#666666") + 0.9pt)
  // 顶部尺寸 100（原图横跨 x 332–482）
  draw.line(P(332, 46), P(332, 100), stroke: black + 0.6pt)
  draw.line(P(482, 46), P(482, 250), stroke: black + 0.6pt)
  draw.line(P(332, 52), P(482, 52), stroke: black + 0.6pt)
  draw.line(P(332, 52), P(342, 48), stroke: black + 0.6pt)
  draw.line(P(332, 52), P(342, 56), stroke: black + 0.6pt)
  draw.line(P(482, 52), P(472, 48), stroke: black + 0.6pt)
  draw.line(P(482, 52), P(472, 56), stroke: black + 0.6pt)
  txt(406, 36, [100], size: 10.5pt)
  // 缺口宽度 33（x 332–381）
  draw.line(P(332, 88), P(381, 88), stroke: black + 0.6pt)
  draw.line(P(332, 88), P(342, 84), stroke: black + 0.6pt)
  draw.line(P(332, 88), P(342, 92), stroke: black + 0.6pt)
  draw.line(P(381, 88), P(371, 84), stroke: black + 0.6pt)
  draw.line(P(381, 88), P(371, 92), stroke: black + 0.6pt)
  txt(356, 75, [33], size: 10.5pt)
  // 118° 角度弧与标注
  let arc118 = ()
  for k in range(0, 13) {
    let a = 121 + k * (243 - 121) / 12
    arc118.push((483 + 38 * calc.cos(a * 1deg), 248 + 38 * calc.sin(a * 1deg)))
  }
  draw.line(..arc118.map(q => P(q.at(0), q.at(1))), stroke: black + 0.8pt)
  txt(448, 250, [118°], size: 9.5pt, rot: 74deg)
  // 轴向符号（⊗）
  circ(438, 352, 12, fill: white, stroke: black + 1.0pt)
  draw.line(P(430, 344), P(446, 360), stroke: black + 1.0pt)
  draw.line(P(430, 360), P(446, 344), stroke: black + 1.0pt)
  txt(468, 382, [轴向], size: 9.5pt)

  // ================= (c) S-N 曲线 =================
  txt(524, 32, [(c)], size: 13pt, weight: "bold")
  axes(570, 994, 27, 350, nmax: 1e8, ymin: 150, ymax: 500, ystep: 50, ysize: 7.5pt)
  let pxc(n) = 570 + calc.log(n / 1e4, base: 10) / 4 * 424
  let pyc(s) = 350 - (s - 150) / 350 * 323
  txt(524, 192, [应力幅值（MPa）], size: 8.5pt, weight: "bold", rot: 90deg)
  txt(760, 384, [失效循环数 $N_f$], size: 8.5pt, weight: "bold")
  // 图例
  legend(742, 46, size: 6.4pt)
  // 数据点（直接按 log10 N 与应力录入，换算为像素）
  // 方块 Fe-19Cr-8Ni-0.05C
  for (n, s) in ((6.3e4, 480), (2.3e5, 428), (3.8e5, 379), (4.0e5, 348)) { mk-square(pxc(n), pyc(s)) }
  for (n, s) in ((2.6e7, 297), (2.6e7, 276)) { mk-square(pxc(n), pyc(s)); run-arrow(pxc(n), pyc(s)) }
  // 三角 Fe-23Mn-0.5C
  for (n, s) in ((1.1e5, 367), (1.8e5, 326), (2.6e5, 347), (8.0e5, 314), (2.0e6, 258)) { mk-tri(pxc(n), pyc(s)) }
  for (n, s) in ((1.1e7, 218), (2.5e7, 221), (3.1e7, 238)) { mk-tri(pxc(n), pyc(s)); run-arrow(pxc(n), pyc(s)) }
  // 圆 Fe-19Cr-8Ni-0.14C
  for (n, s) in ((3.3e4, 298), (6.8e4, 279), (5.5e5, 250), (1.05e7, 230)) { mk-circ(pxc(n), pyc(s)) }
  for (n, s) in ((2.3e7, 217), (2.3e7, 198)) { mk-circ(pxc(n), pyc(s)); run-arrow(pxc(n), pyc(s)) }
  // 叉 Fe-30Mn-3Si-3Al
  for (n, s) in ((3.9e5, 339), (5.0e5, 309), (7.7e5, 279)) { mk-cross(pxc(n), pyc(s)) }
  for (n, s) in ((8.2e6, 263), (1.05e7, 263), (1.3e7, 250)) { mk-cross(pxc(n), pyc(s)); run-arrow(pxc(n), pyc(s)) }
  // Run out 图例框与试验条件
  rect(608, 297, 718, 326, fill: white, stroke: black + 0.8pt)
  draw.line(P(618, 312), P(654, 312), stroke: black + 1.0pt)
  draw.line(P(654, 312), P(648, 309), stroke: black + 1.0pt)
  draw.line(P(654, 312), P(648, 315), stroke: black + 1.0pt)
  txt(664, 312, [未断], size: 8.5pt, anchor: "west")
  txt(666, 341, [R= -1, f = 30 Hz], size: 9pt, weight: "bold")

  // ================= (d) 疲劳前硬度比 =================
  txt(8, 418, [(d)], size: 13pt, weight: "bold")
  axes(82, 479, 425, 750, nmax: 1e8, ymin: 1.0, ymax: 4.0, ystep: 0.5, ysize: 7.5pt)
  let pxd(n) = 82 + calc.log(n / 1e4, base: 10) / 4 * 397
  let pyd(v) = 750 - (v - 1.0) / 3.0 * 325
  txt(28, 585, [试验前应力幅值 / HV], size: 8.5pt, weight: "bold", rot: 90deg)
  txt(280, 794, [失效循环数 $N_f$], size: 8.5pt, weight: "bold")
  legend(244, 448, size: 6.4pt)
  for (n, s) in ((6.7e4, 3.23), (2.3e5, 2.92), (4.5e5, 2.56), (4.5e5, 2.35)) { mk-square(pxd(n), pyd(s)) }
  for (n, s) in ((3.9e7, 2.02), (3.9e7, 1.89)) { mk-square(pxd(n), pyd(s)); run-arrow(pxd(n), pyd(s)) }
  for (n, s) in ((1.2e5, 2.28), (1.9e5, 2.03), (3.2e5, 2.17), (1.0e6, 1.95), (3.2e6, 1.60)) { mk-tri(pxd(n), pyd(s)) }
  for (n, s) in ((3.1e7, 1.33), (3.4e7, 1.52)) { mk-tri(pxd(n), pyd(s)); run-arrow(pxd(n), pyd(s)) }
  for (n, s) in ((3.3e4, 2.10), (6.5e4, 1.96), (5.6e5, 1.74), (1.5e7, 1.60)) { mk-circ(pxd(n), pyd(s)) }
  for (n, s) in ((3.8e7, 1.55), (3.9e7, 1.40)) { mk-circ(pxd(n), pyd(s)); run-arrow(pxd(n), pyd(s)) }
  for (n, s) in ((4.3e5, 1.76), (5.3e5, 1.62), (9.5e5, 1.46)) { mk-cross(pxd(n), pyd(s)) }
  for (n, s) in ((1.1e7, 1.38), (1.1e7, 1.31), (1.3e7, 1.36), (2.0e7, 1.38)) { mk-cross(pxd(n), pyd(s)); run-arrow(pxd(n), pyd(s), dx: 18) }

  // ================= (e) 疲劳后硬度比 =================
  txt(505, 418, [(e)], size: 13pt, weight: "bold")
  axes(576, 972, 424, 749, nmax: 1e8, ymin: 0.5, ymax: 2.5, ystep: 0.5, ysize: 7.5pt)
  let pxe(n) = 576 + calc.log(n / 1e4, base: 10) / 4 * 396
  let pye(v) = 749 - (v - 0.5) / 2.0 * 325
  txt(528, 585, [试验后应力幅值 / HV], size: 8.5pt, weight: "bold", rot: 90deg)
  txt(772, 794, [失效循环数 $N_f$], size: 8.5pt, weight: "bold")
  legend(738, 448, size: 6.4pt)
  for (n, s) in ((5.9e4, 1.68), (2.1e5, 1.50), (4.3e5, 1.32), (4.2e5, 1.23)) { mk-square(pxe(n), pye(s)) }
  for (n, s) in ((4.2e7, 0.97), (4.0e7, 1.05), (3.9e7, 1.13)) { mk-square(pxe(n), pye(s)); run-arrow(pxe(n), pye(s)) }
  for (n, s) in ((1.16e5, 2.125), (2.05e5, 1.90), (2.9e5, 2.01), (8.6e5, 1.81), (2.65e6, 1.49)) { mk-tri(pxe(n), pye(s)) }
  for (n, s) in ((3.0e7, 1.26), (5.1e7, 1.39)) { mk-tri(pxe(n), pye(s)); run-arrow(pxe(n), pye(s)) }
  for (n, s) in ((3.2e4, 1.58), (6.7e4, 1.47), (5.6e5, 1.32), (1.45e7, 1.23)) { mk-circ(pxe(n), pye(s)) }
  for (n, s) in ((3.9e7, 1.15), (3.9e7, 0.99)) { mk-circ(pxe(n), pye(s)); run-arrow(pxe(n), pye(s)) }
  for (n, s) in ((3.9e5, 1.39), (5.7e5, 1.27), (8.6e5, 1.14)) { mk-cross(pxe(n), pye(s)) }
  for (n, s) in ((1.15e7, 1.05), (1.1e7, 1.00), (2.0e7, 1.08)) { mk-cross(pxe(n), pye(s)); run-arrow(pxe(n), pye(s), dx: 18) }
})
