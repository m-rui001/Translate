// =====================================================================
//  图 ch02_fig01 —— (a) 生物神经元与突触/动作电位示意；(b) STDP 学习窗口
//  （LTP/LTD，ΔW–Δt 曲线与数据点）；(c) 三类脉冲发放模式
//  原图：figures/ch02_fig01.png（685×789），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal, dblue, dred, mblue

#let W = 685
#let kit = kit(685, 789, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 789 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let axon-c = rgb("#3d8f9e")
#let axon-d = rgb("#1f5f74")
#let soma-c = rgb("#7fc6c8")

#context canvas({
  draw.rect(P(0, 0), P(W, 789), fill: white, stroke: none)

  // ================= (a) 神经元结构 =================
  txt(10, 16, [(a)], size: 12pt)

  // ---- 左上角 5 个蓝色神经元 ----
  let bn(cx, cy, s) = {
    for (dx, dy) in ((-18 * s, -8 * s), (18 * s, -12 * s), (20 * s, 12 * s), (-16 * s, 14 * s), (0, -22 * s), (2, 22 * s), (-24 * s, 2 * s), (24 * s, 4 * s)) {
      draw.catmull(P(cx, cy), P(cx + dx * 0.5, cy + dy * 0.55), P(cx + dx, cy + dy), stroke: st(rgb("#2f5f8f"), 2.2pt))
    }
    circle(cx, cy, 10 * s, fill: rgb("#2f6fc0"), stroke: st(rgb("#1e4a8a"), 0.9pt))
    circle(cx + 2 * s, cy, 4 * s, fill: rgb("#1e4a8a"))
  }
  bn(60, 58, 1.0)
  bn(152, 28, 0.85)
  bn(88, 148, 0.95)
  bn(48, 168, 0.85)
  bn(150, 240, 0.9)
  // 蓝色神经元延伸的轴突汇入主干
  draw.catmull(P(60, 68), P(100, 104), P(140, 104), P(160, 120), P(240, 140), stroke: st(axon-c, 4pt))
  draw.catmull(P(152, 36), P(160, 70), P(150, 110), stroke: st(axon-c, 3pt))
  draw.catmull(P(96, 158), P(130, 140), P(200, 142), stroke: st(axon-c, 3.5pt))
  draw.catmull(P(56, 178), P(100, 172), P(150, 160), P(220, 152), stroke: st(axon-c, 3pt))
  draw.catmull(P(150, 230), P(180, 190), P(230, 160), stroke: st(axon-c, 3pt))

  // ---- 主轴突（左→右）----
  let ax = ((160, 138), (250, 142), (340, 136), (430, 132), (500, 136), (548, 140))
  draw.catmull(..ax.map(p => P(p.at(0), p.at(1))), stroke: st(axon-c, 3.4pt))
  // 髓鞘节段
  for (cx, cy, rx, ry) in ((300, 136, 30, 8), (370, 132, 30, 8), (440, 128, 28, 8), (500, 132, 24, 8)) {
    draw.line(P(cx - rx, cy - ry), P(cx + rx, cy + ry), stroke: st(rgb("#7f8f9f"), 6pt))
    draw.line(P(cx - rx, cy - ry), P(cx + rx, cy + ry), stroke: st(axon-c, 3.6pt))
  }

  // ---- 右侧胞体与树突 ----
  let soma = ((560, 156), (584, 146), (606, 152), (616, 168), (608, 188), (588, 196), (566, 190), (552, 174))
  draw.line(..soma.map(p => P(p.at(0), p.at(1))), close: true, fill: soma-c, stroke: st(axon-d, 1.2pt))
  circle(588, 170, 11, fill: rgb("#2f7f8e"), stroke: st(axon-d, 0.8pt))
  // 树突（浅灰与青色）
  let dend = (
    ((612, 152), (636, 120), (654, 80), (668, 44)),
    ((626, 138), (650, 140), (664, 146), (678, 158)),
    ((640, 124), (644, 100), (650, 86)),
    ((608, 192), (632, 224), (650, 252), (664, 272)),
    ((630, 236), (652, 236), (670, 242)),
    ((596, 198), (604, 228), (612, 250)),
    ((566, 148), (560, 108), (554, 80), (548, 54)),
    ((562, 120), (582, 102), (596, 92)),
    ((558, 112), (540, 118), (528, 128)),
    ((668, 44), (680, 52)),
    ((650, 86), (640, 68), (632, 56)),
    ((620, 48), (616, 70), (612, 90)),
  )
  for d in dend { draw.catmull(..d.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#4f5f6f"), 1.8pt)) }

  // ---- 轴突丘 ----
  pl(((520, 132), (542, 134), (546, 150), (522, 148)), stroke: st(axon-c, 2.2pt))
  txt(524, 76, [轴突], size: 7.5pt)
  txt(524, 88, [轴丘], size: 7.5pt)
  ln((530, 92), (534, 128), stroke: st(ink, 0.5pt))

  // ---- 放大框：突触间隙 ----
  rect(6, 246, 122, 348, stroke: st(ink, 0.8pt))
  draw.line(P(122, 250), P(152, 190), stroke: st(ink, 0.7pt))
  draw.line(P(122, 344), P(160, 300), stroke: st(ink, 0.7pt))
  // 突触前（蓝色）
  bez(((46, 246), (58, 284), (84, 296), (98, 272), (116, 286), (120, 310), (98, 322), (84, 300)), stroke: st(dblue, 0.8pt), fill: rgb("#2f6f9f"), close: true)
  // 突触后（青色）
  bez(((6, 292), (24, 274), (42, 292), (58, 286), (70, 306), (52, 330), (28, 322), (10, 330), (6, 292)), stroke: st(axon-d, 0.8pt), fill: rgb("#6fb8c8"), close: true)
  // 神经递质小点
  for (x, y) in ((50, 272), (60, 264), (70, 274), (42, 282), (60, 280)) { circle(x, y, 2.6, fill: ink) }
  circle(60, 262, 5, fill: rgb("#9ec9d8"), stroke: st(ink, 0.4pt))
  txt(94, 318, [突触], size: 7.5pt, fill: rgb("#222222"))
  txt(94, 330, [间隙], size: 7.5pt, fill: rgb("#222222"))

  // ---- 动作电位坐标图 ----
  let ox = 300
  let oy = 318
  draw.line(P(ox, oy), P(ox, oy - 76), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(ox, oy), P(ox + 108, oy), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(ox - 10, oy - 42, [电压], size: 7pt, angle: 90deg)
  txt(ox + 56, oy + 14, [时间], size: 7pt)
  let sp = ((ox + 2, oy - 10), (ox + 14, oy - 10), (ox + 18, oy - 54), (ox + 22, oy - 66), (ox + 26, oy - 54),
    (ox + 30, oy - 16), (ox + 40, oy - 10), (ox + 68, oy - 10), (ox + 84, oy - 8), (ox + 104, oy - 8))
  draw.catmull(..sp.map(p => P(p.at(0), p.at(1))), stroke: st(mblue, 1.8pt))
  txt(376, 336, [动作电位：脉冲], size: 7.5pt)
  // 青色大箭头（向左，沿轴突）
  pl(((396, 218), (306, 218)), stroke: st(axon-c, 6pt))
  pl(((318, 208), (298, 218), (318, 228)), stroke: st(axon-c, 6pt), close: true)

  // ---- 文字标注 ----
  txt(310, 84, [朗飞结], size: 7.5pt)
  txt(310, 96, [环], size: 7.5pt)
  ln((322, 100), (336, 126), stroke: st(ink, 0.5pt))
  txt(436, 62, [髓鞘], size: 7.5pt)
  txt(436, 74, [膜], size: 7.5pt)
  ln((448, 80), (452, 124), stroke: st(ink, 0.5pt))
  txt(574, 206, [胞体], size: 7.5pt)
  ln((580, 194), (584, 182), stroke: st(ink, 0.5pt))
  txt(650, 250, [树突], size: 7.5pt)
  ln((646, 238), (628, 228), stroke: st(ink, 0.5pt))

  // ================= (b) STDP 曲线 =================
  txt(10, 384, [(b)], size: 12pt)
  let X(t) = 252 + t * 1.78        // Δt (ms) -> px
  let Y(v) = 600 - v * 1.84        // ΔW (%)  -> px
  // 坐标框
  rect(50, 420, 472, 706, stroke: st(ink, 1.0pt))
  // 刻度
  for v in (-60, -40, -20, 0, 20, 40, 60, 80, 100) {
    ln((50, Y(v)), (58, Y(v)), stroke: st(ink, 0.8pt))
    txt(40, Y(v), str(v), size: 7.5pt)
  }
  for t in (-100, -50, 0, 50, 100) {
    ln((X(t), 706), (X(t), 698), stroke: st(ink, 0.8pt))
    txt(X(t), 718, str(t), size: 7.5pt, fill: rgb("#1a1a1a"))
  }
  txt(260, 742, [Δt（ms）], size: 9pt)
  txt(24, 560, [ΔW (%)], size: 9pt, angle: 90deg)
  // 零线
  draw.line(P(50, Y(0)), P(472, Y(0)), stroke: st(rgb("#555555"), 0.7pt, dash: "dashed"))
  draw.line(P(X(0), 420), P(X(0), 706), stroke: st(rgb("#555555"), 0.7pt, dash: "dashed"))
  // LTP 曲线（蓝，Δt>0 指数衰减）
  let ltp = ()
  for k in range(41) {
    let t = k * 2.5
    ltp.push((X(t), Y(66 * calc.exp(-t / 22) + 2)))
  }
  draw.line(..ltp.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#1f2f9f"), 1.8pt))
  // LTD 曲线（红，Δt<0 负值）
  let ltd = ()
  for k in range(41) {
    let t = -100 + k * 2.5
    ltd.push((X(t), Y(-26 * calc.exp((t) / 30) - 4)))
  }
  draw.line(..ltd.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#9f1f1f"), 1.8pt))
  // 散点数据点（空心圆）
  let scatter = (
    (-92, 0), (-84, 0), (-70, -4), (-62, -10), (-50, -9), (-44, -1), (-34, -6), (-26, -16), (-20, -22),
    (-14, -28), (-10, -36), (-8, -38), (-16, -18), (-12, -22), (-18, -30), (-6, -24), (-4, 4),
    (-2, 26), (-4, 44), (2, 18), (4, 42), (3, 68), (6, 58), (2, 88), (4, 96), (7, 81), (9, 72),
    (8, 62), (11, 40), (14, 28), (18, 24), (24, 15), (30, 9), (40, 4), (50, 8), (62, 2), (76, 3), (78, 8), (88, 2), (92, -2),
    (0, 30), (1, 50), (5, 85),
  )
  for (t, v) in scatter { circle(X(t), Y(v), 4.2, fill: white, stroke: st(ink, 1.1pt)) }
  // 图例
  rect(78, 432, 102, 470, stroke: st(ink, 0.5pt))
  draw.line(P(82, 441), P(100, 441), stroke: st(rgb("#1f2f9f"), 1.8pt))
  txt(106, 441, [LTP], size: 7.5pt, anchor: "west")
  draw.line(P(82, 459), P(100, 459), stroke: st(rgb("#9f1f1f"), 1.8pt))
  txt(106, 459, [LTD], size: 7.5pt, anchor: "west")

  // ================= (c) 脉冲序列 =================
  txt(458, 384, [(c)], size: 12pt)
  let spike-trace(x0, x1, ybase, spikes, h, col: mblue) = {
    let pts = ((x0, ybase + 8), (x0 + 10, ybase + 2))
    for (sx, sw) in spikes {
      pts.push((sx, ybase))
      pts.push((sx + 2, ybase - h))
      pts.push((sx + 4, ybase - h * 0.55))
      pts.push((sx + 6, ybase - h * 0.22))
      pts.push((sx + 10, ybase + 2))
    }
    pts.push((x1, ybase + 2))
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 2.0pt))
  }
  // 第一行：规律低频
  spike-trace(506, 684, 470, ((540, 0), (582, 0), (622, 0), (662, 0)), 56)
  // 第二行：先簇发放后规律
  spike-trace(506, 684, 612, ((516, 0), (526, 0), (536, 0), (546, 0), (580, 0), (614, 0), (646, 0), (674, 0)), 58)
  // 第三行：高频
  spike-trace(506, 684, 740, ((522, 0), (538, 0), (554, 0), (570, 0), (586, 0), (602, 0), (618, 0), (634, 0), (650, 0), (666, 0)), 54)
})
