// =====================================================================
//  图 ch02_fig13 —— 基于忆阻交叉阵列的脉冲神经网络：输入图像（手写"a"）→
//  64×64 像素网格 → 随机输入（pre-pulse ±）→ 交叉阵列突触 → LIF 神经元 + WTA
//  原图：figures/ch02_fig13.png（685×343），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 343, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 343 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#1f5fa8")
#let inp-blue = rgb("#4a90c2")
#let bg-gray = rgb("#e9e9e9")
#let out-gray = rgb("#cfcfcf")

#context canvas({
  draw.rect(P(0, 0), P(W, 343), fill: white, stroke: none)

  // ---------------- 左侧：原字符"a"与像素网格 ----------------
  rect(2, 70, 40, 114, fill: rgb("#111111"), stroke: none)
  txt(21, 92, [a], size: 22pt, fill: white, style: "italic", font: ("Times New Roman",))
  // 引出线
  draw.line(P(42, 84), P(88, 38), stroke: st(ink, 0.9pt))
  draw.line(P(42, 100), P(88, 188), stroke: st(ink, 0.9pt))
  // 64×64 网格（用白色像素簇组成手写 "a"）
  let gx0 = 88
  let gy0 = 38
  let gw = 130
  let gh = 150
  draw.rect(P(gx0, gy0), P(gx0 + gw, gy0 + gh), fill: rgb("#161616"), stroke: st(ink, 0.8pt))
  // 网格线
  for i in range(1, 32) {
    draw.line(P(gx0 + gw * i / 32, gy0), P(gx0 + gw * i / 32, gy0 + gh), stroke: st(rgb("#3a3a3a"), 0.25pt))
    draw.line(P(gx0, gy0 + gh * i / 32), P(gx0 + gw, gy0 + gh * i / 32), stroke: st(rgb("#3a3a3a"), 0.25pt))
  }
  // 手写 "a" 的白色笔画（若干粗弧线，像素化感）
  let white-ink = rgb("#e9e9e9")
  draw.catmull(P(gx0 + 34, gy0 + 112), P(gx0 + 42, gy0 + 86), P(gx0 + 58, gy0 + 72), P(gx0 + 78, gy0 + 78),
    P(gx0 + 88, gy0 + 96), P(gx0 + 90, gy0 + 114), P(gx0 + 86, gy0 + 126), stroke: st(white-ink, 11pt))
  draw.catmull(P(gx0 + 86, gy0 + 80), P(gx0 + 94, gy0 + 100), P(gx0 + 100, gy0 + 120), P(gx0 + 92, gy0 + 132),
    P(gx0 + 76, gy0 + 128), stroke: st(white-ink, 9pt))
  // 红色和蓝色高亮像素
  draw.rect(P(gx0 + 84, gy0 + 76), P(gx0 + 92, gy0 + 84), fill: red, stroke: none)
  draw.rect(P(gx0 + 96, gy0 + 112), P(gx0 + 105, gy0 + 120), fill: blue, stroke: none)

  // ---------------- 两个脉冲说明框 ----------------
  // 正脉冲框
  rect(242, 26, 332, 78, stroke: st(ink, 0.8pt), fill: white)
  txt(286, 36, [正预脉冲], size: 6.5pt, fill: red)
  draw.line(P(248, 68), P(326, 68), stroke: st(ink, 0.7pt))
  draw.line(P(248, 68), P(248, 44), stroke: st(ink, 0.7pt), mark: (end: "stealth", scale: 0.25, fill: ink))
  draw.line(P(326, 68), P(326, 62), stroke: st(ink, 0.5pt), mark: (end: "stealth", scale: 0.2, fill: ink))
  txt(248, 46, [U], size: 6.5pt, anchor: "east")
  txt(324, 72, [t], size: 6.5pt)
  let pp = ((262, 68), (262, 48), (288, 48), (288, 68), (306, 68))
  draw.line(..pp.map(p => P(p.at(0), p.at(1))), stroke: st(red, 1.1pt))
  arr((218, 86), (242, 66), col: red, t: 1.4pt, scale: 0.45)

  // 负脉冲框
  rect(246, 120, 334, 170, stroke: st(ink, 0.8pt), fill: white)
  txt(290, 129, [负预脉冲], size: 6.5pt, fill: blue)
  draw.line(P(252, 150), P(328, 150), stroke: st(ink, 0.7pt))
  draw.line(P(252, 166), P(252, 132), stroke: st(ink, 0.7pt), mark: (end: "stealth", scale: 0.25, fill: ink))
  draw.line(P(328, 150), P(328, 158), stroke: st(ink, 0.5pt), mark: (end: "stealth", scale: 0.2, fill: ink))
  txt(252, 134, [U], size: 6.5pt, anchor: "east")
  txt(326, 162, [t], size: 6.5pt)
  let np = ((264, 150), (264, 164), (290, 164), (290, 150), (308, 150))
  draw.line(..np.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 1.1pt))
  arr((218, 112), (246, 132), col: blue, t: 1.4pt, scale: 0.45)

  // ---------------- 大灰框：Input ----------------
  rect(300, 0, 682, 270, fill: bg-gray, stroke: none)
  txt(300, 14, [输入], size: 12pt, fill: red, style: "italic", anchor: "west")
  txt(650, 80, [输入], size: 8pt, fill: rgb("#666666"), anchor: "west")

  // 输入神经元（蓝色圆）与行线
  let row-y = (14, 40, 66, 92, 120, 152, 180, 204)
  for (ri, y) in row-y.enumerate() {
    if ri == 4 or ri == 6 {
      // 省略号行
      for k in range(3) { circle(384 + k * 8, y, 1.6, fill: rgb("#444444")) }
      ln((420, y), (632, y), stroke: st(rgb("#555555"), 0.7pt))
      continue
    }
    circle(380, y, 8, fill: inp-blue, stroke: st(ink, 0.8pt))
    ln((388, y), (632, y), stroke: st(rgb("#555555"), 0.8pt))
    // 每一列：小方块（突触元件）
    for c in range(6) {
      let cx = 420 + c * 30
      if c == 2 { continue }
      draw.rect(P(cx - 5, y - 5), P(cx + 5, y + 5), fill: rgb("#e4e4e4"), stroke: st(rgb("#666666"), 0.5pt))
      draw.line(P(cx - 3, y - 3), P(cx + 3, y + 3), stroke: st(rgb("#888888"), 0.5pt))
    }
  }
  // 列省略号
  for yy in (42, 64, 86, 108) { for k in range(3) { circle(500 + k * 6, yy, 1.5, fill: rgb("#333333")) } }
  // 竖向读线（到 LIF 神经元）
  for c in range(4) {
    let cx = 458 + c * 32
    ln((cx, 14), (cx, 270), stroke: st(rgb("#444444"), 0.9pt))
  }
  // 输入图例
  circle(314, 244, 5, fill: inp-blue, stroke: st(ink, 0.6pt))
  txt(324, 244, [随机输入], size: 8pt, anchor: "west")

  // ---------------- 底部灰框：Output ----------------
  rect(296, 270, 682, 343, fill: out-gray, stroke: none)
  txt(678, 334, [输出], size: 12pt, fill: red, style: "italic", anchor: "east")
  // 4 个 LIF 神经元
  for c in range(4) {
    let cx = 458 + c * 32
    circle(cx, 274, 8, fill: red, stroke: st(ink, 0.9pt))
    if c < 3 {
      // 抑制性连接（横线末端竖杠）
      draw.line(P(cx + 8, 274), P(cx + 24, 274), stroke: st(ink, 1.2pt))
      draw.line(P(cx + 24, 268), P(cx + 24, 280), stroke: st(ink, 1.6pt))
    }
  }
  txt(566, 284, [WTA], size: 8.5pt, anchor: "west")
  // 图例
  circle(314, 300, 4.5, fill: red, stroke: st(ink, 0.6pt))
  txt(324, 300, [LIF 神经元], size: 8pt, anchor: "west")
  draw.line(P(308, 322), P(322, 322), stroke: st(ink, 1.2pt))
  draw.line(P(322, 316), P(322, 328), stroke: st(ink, 1.6pt))
  txt(324, 322, [抑制性耦合], size: 8pt, anchor: "west")

  // ---------------- 右上插图：potentiation / depression ----------------
  rect(562, 8, 672, 108, stroke: st(ink, 0.8pt), fill: white)
  txt(612, 22, [增强], size: 7pt, fill: red)
  let pot = ((568, 58), (582, 58), (582, 40), (590, 40), (590, 58), (598, 58), (598, 40), (606, 40), (606, 58), (644, 58))
  draw.line(..pot.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.9pt))
  draw.line(P(582, 44), P(590, 44), stroke: st(red, 2.4pt))
  draw.line(P(598, 44), P(606, 44), stroke: st(red, 2.4pt))
  let dep = ((614, 84), (628, 84), (628, 100), (636, 100), (636, 84), (644, 84), (644, 100), (652, 100), (652, 84), (668, 84))
  draw.line(..dep.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.9pt))
  draw.line(P(628, 96), P(636, 96), stroke: st(blue, 2.4pt))
  draw.line(P(644, 96), P(652, 96), stroke: st(blue, 2.4pt))
  txt(580, 96, [抑制], size: 7pt, fill: blue)

  // ---------------- 右下插图：双极性脉冲 ----------------
  rect(566, 196, 678, 264, stroke: st(ink, 0.8pt), fill: white)
  draw.line(P(572, 236), P(672, 236), stroke: st(ink, 0.7pt))
  draw.line(P(580, 258), P(580, 202), stroke: st(ink, 0.7pt), mark: (end: "stealth", scale: 0.25, fill: ink))
  txt(584, 208, [U], size: 6.5pt)
  txt(664, 240, [t], size: 6.5pt)
  let bp = ((592, 236), (592, 214), (600, 214), (600, 236), (608, 236), (608, 250), (616, 250), (616, 236), (640, 236))
  draw.line(..bp.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.0pt))
  draw.line(P(612, 240), P(612, 246), stroke: st(blue, 2.0pt))
  draw.line(P(606, 240), P(606, 246), stroke: st(blue, 2.0pt))
})
