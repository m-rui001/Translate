// =====================================================================
//  图 ch01_fig10 —— 稳态树突可塑性示意：Control、低活动→树突伸长、高活动→树突回缩
//  原图：figures/ch01_fig10.png（685×656），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, teal

#let W = 685
#let kit = kit(685, 656, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 656 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let soma-c = rgb("#a8d5ba")
#let edge-c = rgb("#3d4a3f")
#let spine-c = rgb("#c9d9cc")
#let dend-c = rgb("#7fb894")

// 绘制一段树突（粗线）+ 末端/沿途的树突棘
#let dend(a, b, w: 5.5) = { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(edge-c, w * 1pt)) }
#let spine(x, y, dirx, diry) = {
  let nx = x + dirx * 14
  let ny = y + diry * 10
  draw.line(P(x, y), P(nx, ny), stroke: st(edge-c, 3pt))
  circle(nx, ny, 7.5, fill: spine-c, stroke: st(edge-c, 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 656), fill: white, stroke: none)

  // ================= 左：Control 神经元 =================
  txt(64, 238, [控制], size: 13pt)
  // 胞体（梨形）
  draw.catmull(P(50, 400), P(42, 440), P(58, 470), P(74, 470), P(90, 470), P(106, 440), P(98, 400),
    P(90, 388), P(58, 388), P(50, 400), close: true, fill: soma-c, stroke: st(edge-c, 2.2pt))
  // 主干与两分支
  dend((74, 400), (74, 300), w: 8)
  pl(((74, 310), (30, 270)), stroke: st(edge-c, 7pt))
  pl(((74, 310), (104, 260)), stroke: st(edge-c, 7pt))
  pl(((30, 270), (22, 288)), stroke: st(edge-c, 5pt))
  // 树突棘
  spine(52, 350, -1, 0.3)
  spine(96, 350, 1, 0.2)
  spine(48, 290, -1, 0)
  spine(92, 284, 1, -0.2)
  spine(28, 270, -1, -0.4)
  spine(106, 262, 1, -0.3)
  spine(74, 372, 1, 0.1, )

  // ================= 分支箭头 =================
  arr((150, 365), (362, 238), col: rgb("#7a7a7a"), t: 1.2pt, scale: 0.55)
  arr((150, 365), (366, 490), col: rgb("#7a7a7a"), t: 1.2pt, scale: 0.55)

  // ================= 仪表盘 =================
  let gauge(cx, cy, rot) = {
    // 半圆刻度弧
    draw.arc(P(cx, cy), start: 0deg, stop: 160deg, radius: 44 * u, stroke: st(edge-c, 3pt))
    // 指针
    let a = rot * 1deg
    let nx = cx + 36 * calc.cos(a)
    let ny = cy - 36 * calc.sin(a)
    draw.line(P(cx, cy), P(nx, ny), stroke: st(edge-c, 4pt))
    circle(cx, cy, 4, fill: white, stroke: st(edge-c, 2pt))
  }
  gauge(250, 270, 10)
  txt(250, 190, [低活动], size: 13pt)
  gauge(250, 522, 72)
  txt(252, 608, [高活动], size: 13pt)

  // ================= 右上：树突伸长 =================
  txt(450, 10, [稳态], size: 12pt)
  txt(450, 32, [树突伸长], size: 12pt)
  txt(450, 54, [伴随新输入], size: 12pt)
  // 胞体
  draw.catmull(P(430, 330), P(420, 372), P(436, 392), P(452, 392), P(468, 392), P(484, 372), P(474, 330),
    P(466, 318), P(438, 318), P(430, 330), close: true, fill: soma-c, stroke: st(edge-c, 2.2pt))
  // 主干
  dend((452, 330), (452, 180), w: 9)
  dend((452, 180), (452, 120), w: 8)
  // 左右主分支（Y 形，更高）
  pl(((452, 190), (390, 110)), stroke: st(edge-c, 7pt))
  pl(((452, 190), (540, 100)), stroke: st(edge-c, 7pt))
  pl(((390, 110), (368, 128)), stroke: st(edge-c, 5pt))
  pl(((390, 110), (410, 86)), stroke: st(edge-c, 5pt))
  pl(((540, 100), (560, 122)), stroke: st(edge-c, 5pt))
  pl(((540, 100), (520, 76)), stroke: st(edge-c, 5pt))
  // 主干上的侧枝
  dend((452, 250), (420, 236), w: 5)
  dend((452, 255), (486, 240), w: 5)
  dend((452, 210), (484, 192), w: 5)
  // 树突棘
  spine(452, 266, 1, 0.1)
  spine(452, 280, -1, 0.1)
  spine(452, 300, 1, 0.1)
  spine(420, 236, -1, -0.1)
  spine(486, 240, 1, 0)
  spine(484, 192, 1, -0.2)
  spine(368, 128, -1, 0.1)
  spine(410, 86, 0.3, -1)
  spine(560, 122, 1, 0.2)
  spine(520, 76, 0.2, -1)
  spine(408, 132, -1, 0.2)
  spine(436, 108, -0.3, -1, )
  spine(502, 118, 0.4, -1)
  spine(480, 132, -0.4, -1)

  // ================= 右下：树突回缩 =================
  txt(530, 404, [稳态树突], size: 11.5pt)
  txt(530, 424, [回缩], size: 11.5pt)
  // 胞体
  draw.catmull(P(438, 540), P(428, 578), P(444, 600), P(462, 600), P(480, 600), P(494, 578), P(484, 540),
    P(476, 528), P(446, 528), P(438, 540), close: true, fill: soma-c, stroke: st(edge-c, 2.2pt))
  // 主干（短）
  dend((462, 540), (462, 480), w: 8)
  // 小 Y 分支
  pl(((462, 486), (430, 450)), stroke: st(edge-c, 6pt))
  pl(((462, 486), (494, 446)), stroke: st(edge-c, 6pt))
  pl(((430, 450), (418, 462)), stroke: st(edge-c, 4.5pt))
  pl(((494, 446), (506, 458)), stroke: st(edge-c, 4.5pt))
  // 树突棘（少）
  spine(462, 510, 1, 0)
  spine(448, 470, -1, 0)
  spine(480, 468, 1, -0.2)
  spine(418, 462, -1, 0.2)
})
