// =====================================================================
//  图 ch02_fig09 —— 存内计算神经网络：Learning data（MNIST）→ Stochastic / Digital
//  encoding → 784 输入神经元网络 → 9 输出感知机；突触权重 ε{0,1}；
//  右嵌图：输出激活 f_out 随 A_out 的响应曲线（k=2..5）
//  原图：figures/ch02_fig09.png（685×631），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 631, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 631 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let maroon = rgb("#8f1d2e")

#context canvas({
  draw.rect(P(0, 0), P(W, 631), fill: white, stroke: none)

  // 圆角框助手
  let rbox(x0, y0, x1, y1, r: 12pt) = { rect(x0, y0, x1, y1, fill: white, stroke: st(maroon, 1.6pt), radius: r) }

  // ---------------- 左侧：Learning data ----------------
  rbox(8, 10, 208, 162, r: 14pt)
  txt(108, 30, [学习数据], size: 10.5pt, fill: maroon)
  // 2×5 数字图块
  let digit-tile(x, y, w, h, d, sz: 15pt, rot: 0deg) = {
    draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#101010"), stroke: st(rgb("#555555"), 0.5pt))
    txt(x + w / 2, y + h / 2 + 1, d, size: sz, fill: rgb("#e8e8e8"), angle: rot)
  }
  for k in range(10) {
    let rr = int(k / 5)
    let cc = calc.rem(k, 5)
    let rot = (calc.rem(k * 5 + 3, 5) - 2) * 4deg
    digit-tile(34 + cc * 32, 44 + rr * 52, 28, 48, str(k), sz: 16pt, rot: rot)
  }

  // ---------------- Stochastic encoding ----------------
  rbox(8, 178, 200, 224, r: 10pt)
  txt(104, 206, [随机编码], size: 10.5pt, fill: maroon)
  // 小 sigmoid 图（左下）
  draw.line(P(56, 298), P(56, 236), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  draw.line(P(56, 298), P(132, 298), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  let s1 = ()
  for k in range(31) {
    let t = k / 30
    s1.push((60 + t * 68, 286 - 46 / (1 + calc.exp(-(t * 6 - 3.2)))))
  }
  draw.line(..s1.map(p => P(p.at(0), p.at(1))), stroke: st(maroon, 1.4pt))
  // 虚线 S 形
  let s2 = ()
  for k in range(11) {
    let t = k / 10
    s2.push((60 + t * 68, 290 - 44 / (1 + calc.exp(-(t * 9 - 4.6)))))
  }
  draw.line(..s2.map(p => P(p.at(0), p.at(1))), stroke: st(maroon, 1.2pt, dash: "dashed"))

  // 编码 → 网络 箭头
  arr((145, 218), (252, 252), col: maroon, t: 1.4pt, scale: 0.5)

  // ---------------- Digital encoding ----------------
  rbox(16, 358, 234, 400, r: 10pt)
  txt(125, 382, [数字编码], size: 10.5pt, fill: maroon)
  arr((160, 360), (252, 318), col: maroon, t: 1.6pt, scale: 0.55)

  // ---------------- Testing data ----------------
  rbox(4, 420, 248, 626, r: 14pt)
  txt(126, 442, [测试数据], size: 10.5pt, fill: maroon)
  let classes = (("c = 1", (0, 0, 0, 0)), ("c = 4", (0, 0, 0, 0)), ("c = 8", (0, 0, 0, 0)))
  for (ri, (lab, _)) in classes.enumerate() {
    txt(48, 494 + ri * 52, lab, size: 9.5pt, fill: maroon, anchor: "west")
    for c in range(4) {
      let d = if ri == 0 { if c == 0 { "0" } else { "0" } } else if ri == 1 { "0" } else { "0" }
      let rot = (calc.rem(ri * 11 + c * 7, 5) - 2) * 4deg
      digit-tile(82 + c * 38, 466 + ri * 52, 32, 44, d, sz: 17pt, rot: rot)
    }
  }

  // ---------------- 大框：Network ----------------
  rbox(216, 42, 588, 520, r: 26pt)
  txt(352, 58, [网络], size: 12pt, fill: maroon)
  txt(230, 114, [输入神经元], anchor: "west", size: 10pt, fill: maroon)
  txt(468, 114, [输出神经元], anchor: "west", size: 10pt, fill: maroon)
  txt(468, 128, [（感知器）], anchor: "west", size: 10pt, fill: maroon)

  // 输入神经元
  let in-nodes = ((292, 182, "1"), (292, 238, "2"), (292, 296, "3"), (292, 388, "784"))
  for (x, y, lab) in in-nodes {
    circle(x, y, 17, fill: rgb("#a11b2e"), stroke: none)
    txt(x, y, lab, size: 9pt, fill: white)
  }
  // 省略点
  for k in range(3) { circle(292, 318 + k * 14, 3.2, fill: rgb("#a11b2e")) }
  // 输出神经元
  circle(466, 240, 17, fill: rgb("#a11b2e"), stroke: none)
  txt(466, 240, [1], size: 9pt, fill: white)
  for k in range(3) { circle(466, 268 + k * 14, 3.2, fill: rgb("#a11b2e")) }
  circle(466, 326, 17, fill: rgb("#a11b2e"), stroke: none)
  txt(466, 326, [9], size: 9pt, fill: white)

  // 连接线（输入 → 输出）
  let outs = ((466, 240), (466, 326))
  for (x, y, _) in in-nodes {
    for (ox, oy) in outs {
      draw.line(P(x + 14, y - 4), P(ox - 14, oy + 4), stroke: st(rgb("#b03040"), 0.9pt))
    }
  }
  // 高亮突出的一条权重
  draw.line(P(292 - 4, 388 - 4), P(466 - 4, 326 + 4), stroke: st(rgb("#b03040"), 1.6pt))
  // 放大镜
  circle(380, 356, 12, fill: white, stroke: st(ink, 1.6pt))
  ln((388, 364), (402, 382), stroke: st(ink, 2.4pt))
  arr((386, 386), (380, 438), t: 1.0pt, scale: 0.45)
  txt(376, 452, [突触权重], size: 10pt, fill: maroon)
  txt(376, 468, [ε {0, 1}], size: 10pt, fill: maroon)

  // ---------------- 右嵌图：f_out vs A_out ----------------
  rbox(500, 172, 680, 420, r: 12pt)
  let gx0 = 532
  let gy0 = 380
  let gw = 132
  let gh = 178
  draw.line(P(gx0, gy0), P(gx0, gy0 - gh), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  draw.line(P(gx0, gy0), P(gx0 + gw, gy0), stroke: st(ink, 1.0pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  txt(gx0 + 6, gy0 - gh - 10, [1], size: 8pt)
  txt(gx0 - 12, gy0 - gh + 4, [1], size: 8pt)
  txt(gx0 - 10, gy0 + 4, [0], size: 8pt)
  txt(gx0 + gw + 8, gy0 + 4, [1], size: 8pt)
  txt(gx0 - 22, gy0 - gh / 2, [$f_"out"$], size: 9pt, angle: 90deg)
  txt(gx0 + gw / 2, gy0 + 18, [$A_"out"$], size: 9pt)
  // 五条不同 k 的曲线：k 越大曲线越靠上
  let curves = ((1.2, "k=2", 113), (2.2, "k=3", 101), (3.4, "k=4", 90), (5.2, "k=5", 80))
  for (kk, lab, ly) in curves {
    let pts = ()
    for j in range(31) {
      let t = j / 30
      let f = 1 - calc.exp(-kk * t) / (1 + calc.exp(-kk * t) * 0.25)
      f = calc.min(1, f)
      pts.push((gx0 + t * gw, gy0 - f * (gh - 10) - 4))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.3pt))
    // 图例
    draw.line(P(620, ly), P(640, ly), stroke: st(ink, 1.3pt))
    txt(646, ly, lab, size: 8pt, anchor: "west")
  }
})
