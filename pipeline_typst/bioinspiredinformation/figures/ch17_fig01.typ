// =====================================================================
//  图 ch17_fig01 —— 类脑计算/神经形态工程的多层次体系
//  左侧自下而上：细胞级（离子通道/突触）、神经元集群、神经网络；
//  中间漏斗：Nervous system → Neuron ensembles → Cellular level；
//  右侧对应人工实现：芯片、神经元电路、忆阻交叉阵列、人工传感/视网膜
//  原图：figures/ch17_fig01.png（685×487）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 487, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 487 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let bluef = rgb("#dce8f4")
#let grayf = rgb("#e8e8e8")
#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#context canvas({
  draw.rect(P(0, 0), P(685, 487), fill: white, stroke: none)

  // ================= 中间漏斗 =================
  let funnel = ((300, 10), (470, 10), (430, 150), (430, 370), (470, 478), (300, 478), (340, 370), (340, 150))
  draw.line(..funnel.map(p => P(p.at(0), p.at(1))), fill: bluef, stroke: st(rgb("#b0c8dd"), 0.8pt), close: true)
  txt(385, 66, [神经系统], size: 10pt)
  txt(385, 248, [神经元群], size: 10pt)
  txt(385, 438, [细胞层级], size: 10pt)

  // ================= 左侧：网络 -> 集群 -> 细胞 =================
  // 1) 网络（顶部）
  let net = ((28, 46), (62, 28), (96, 44), (120, 20), (140, 56), (104, 76), (62, 80), (34, 82))
  for (i, a) in net.enumerate() {
    for (j, b) in net.enumerate() {
      if i < j and calc.rem(i * 7 + j * 3, 5) < 2 {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(rgb("#5a7a9a"), 0.7pt))
      }
    }
  }
  for p in net { circle(p.at(0), p.at(1), 7, fill: rgb("#5a8ab0"), stroke: st(rgb("#2a4a6a"), 0.8pt)) }

  // 2) 神经元集群（中部）
  for (i, (x, y)) in ((36, 170), (72, 152), (108, 172), (140, 150), (60, 204), (108, 212)).enumerate() {
    // 星形胞体简笔
    for a in range(6) {
      let ang = a * 60deg
      draw.line(P(x, y), P(x + 14 * calc.cos(ang), y + 10 * calc.sin(ang)), stroke: st(bluec, 1.2pt))
    }
    circle(x, y, 6, fill: rgb("#7aa8cc"), stroke: st(bluec, 0.8pt))
  }

  // 3) 细胞级（底部）
  rect(18, 356, 172, 470, fill: rgb("#dce8f4"), stroke: st(rgb("#9ab8d0"), 0.7pt), radius: 6pt)
  // 膜与离子通道
  draw.line(P(36, 380), P(156, 380), stroke: st(rgb("#2f6fb0"), 2pt))
  draw.line(P(36, 388), P(156, 388), stroke: st(rgb("#2f6fb0"), 2pt))
  for i in range(5) {
    let x = 52 + i * 22
    draw.line(P(x, 376), P(x, 392), stroke: st(rgb("#f0a020"), 3pt))
  }
  // 细胞质小球
  for i in range(14) {
    let x = 34 + rf(i * 2) * 120
    let y = 412 + rf(i * 2 + 1) * 42
    circle(x, y, 4, fill: rgb("#7aa8cc"), stroke: st(bluec, 0.6pt))
  }

  // ================= 右侧：人工实现 =================
  // 1) 神经形态芯片（顶部）
  rect(540, 30, 660, 120, fill: bluef, stroke: st(rgb("#7a9ab8"), 1pt), radius: 8pt)
  for i in range(4) {
    for j in range(4) {
      circle(560 + i * 24, 50 + j * 18, 4, fill: rgb("#2f5a8a"), stroke: none)
    }
  }
  txt(600, 108, [神经形态芯片], size: 7pt)

  // 2) 神经元电路（中上）
  rect(540, 146, 660, 240, fill: grayf, stroke: st(rgb("#aaaaaa"), 0.8pt), radius: 6pt)
  for i in range(3) {
    draw.line(P(554, 166 + i * 24), P(590, 166 + i * 24), stroke: st(ink, 0.8pt))
    draw.line(P(590, 166 + i * 24), P(590, 176 + i * 24), stroke: st(ink, 0.8pt))
    draw.line(P(598, 162 + i * 24), P(598, 178 + i * 24), P(612, 170 + i * 24), close: true, fill: bluef, stroke: st(ink, 0.8pt))
    draw.line(P(612, 170 + i * 24), P(646, 170 + i * 24), stroke: st(ink, 0.8pt))
  }
  txt(600, 232, [神经元电路], size: 7pt)

  // 3) 忆阻交叉阵列（中下）
  rect(540, 260, 660, 360, fill: grayf, stroke: st(rgb("#aaaaaa"), 0.8pt), radius: 6pt)
  for i in range(3) {
    draw.line(P(552, 278 + i * 24), P(648, 278 + i * 24), stroke: st(ink, 0.8pt))
  }
  for j in range(3) {
    draw.line(P(566 + j * 24, 270), P(566 + j * 24, 348), stroke: st(ink, 0.8pt))
    for i in range(3) {
      circle(566 + j * 24, 278 + i * 24, 4, fill: rgb("#c04040"), stroke: st(ink, 0.5pt))
    }
  }
  txt(600, 380, [交叉阵列], size: 7pt)

  // 4) 人工传感器/视网膜（底部中央）
  rect(280, 398, 420, 470, fill: rgb("#f0f0f0"), stroke: st(rgb("#999999"), 0.8pt), radius: 6pt)
  for i in range(7) {
    draw.line(P(292 + i * 17, 410), P(292 + i * 17, 446), stroke: st(rgb("#5a7a9a"), 1.2pt))
    circle(292 + i * 17, 454, 5, fill: rgb("#2f6fb0"), stroke: none)
  }
  txt(350, 478, [视网膜/传感器], size: 7pt)

  // 连接箭头
  arr((470, 70), (532, 70), col: rgb("#999999"), t: 1.0pt, scale: 0.4)
  arr((470, 180), (532, 180), col: rgb("#999999"), t: 1.0pt, scale: 0.4)
  arr((470, 310), (532, 310), col: rgb("#999999"), t: 1.0pt, scale: 0.4)
  arr((350, 478), (420, 470), col: rgb("#999999"), t: 1.0pt, scale: 0.4)
})