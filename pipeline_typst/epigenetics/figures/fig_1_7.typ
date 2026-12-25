// =====================================================================
// 图 1.7 —— DNA 甲基转移酶 Dnmt1 催化的胞嘧啶 C5 甲基化机理
// 原图：figures/fig_1_7.png（1400×332 px）
// 四步：（1）胞嘧啶环 + :S-Dnmt1 亲核进攻 C6；
//   （2）共价加合物，AdoMet 提供甲基（S+–CH3）转移至 C5；
//   （3）5-甲基二氢胞嘧啶中间体，碱 H:B+ 夺取 C6 质子；
//   （4）生成 5-甲基胞嘧啶，S-Dnmt1 消除复原。
//   嘧啶环按原图手绘骨架式（含 NH2/C=O/N/H/CH3 与 DNA 双螺旋示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 332
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#161616")
#let bw = (paint: ink, thickness: 1.4pt)   // 化学键线宽
#let dw = (paint: ink, thickness: 1.0pt)   // 细线（双键副线/箭头）

#let ln(a, b, s: bw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let txt(x, y, body, size: 8pt, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: ink, weight: weight, body))
}
#let arr-arrow(a, b, s: (paint: ink, thickness: 1.4pt), scale: 0.55) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: (end: "stealth", scale: scale, fill: ink))
}

// 六元嘧啶环：以 (cx,cy) 为中心；顶点按 顶/右上/右下/底/左下/左上 顺序
// double-right：右侧边画双键；double-top-left：左上边画双键
#let ring(cx, cy, double-right: false, double-top-left: false) = {
  let V = ((cx, cy - 56), (cx + 48, cy - 28), (cx + 48, cy + 28), (cx, cy + 56), (cx - 48, cy + 28), (cx - 48, cy - 28))
  // 六条单键
  for i in range(6) {
    draw.line(P(V.at(i).at(0), V.at(i).at(1)), P(V.at(calc.rem(i + 1, 6)).at(0), V.at(calc.rem(i + 1, 6)).at(1)), stroke: bw)
  }
  // 右侧双键：在右竖边内侧画平行短线
  if double-right {
    ln((cx + 39, cy - 21), (cx + 39, cy + 21), s: dw)
  }
  // 左上双键：在左上斜边内侧画平行短线
  if double-top-left {
    ln((cx - 41, cy - 24), (cx - 7, cy - 47), s: dw)
  }
}
// C=O 双键（从左下顶点指向左下方 O）
#let c-o(cx, cy) = {
  let v = (cx - 48, cy + 28)
  let o = (cx - 72, cy + 42)
  ln(v, o, s: bw)
  ln((v.at(0) - 3, v.at(1) - 5), (o.at(0) - 3, o.at(1) - 5), s: dw)
}
// 底部 DNA 双螺旋示意（三条交织波浪带 + 交叉环）
#let dna(cx, cy) = {
  // 两条反相交叉的正弦波，示意 DNA 双螺旋缠绕
  for k in range(2) {
    let pts = ()
    for i in range(19) {
      let t = i / 18
      let x = cx - 66 + 132 * t
      let y = cy + 14 * calc.sin(t * 3.14159 * 2.6 + k * 3.14159)
      pts.push((x, y))
    }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.0pt))
  }
  // 中间一条较细的缠绕线
  let pts = ()
  for i in range(19) {
    let t = i / 18
    let x = cx - 62 + 124 * t
    let y = cy + 9 * calc.sin(t * 3.14159 * 2.6 + 1.57)
    pts.push((x, y))
  }
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================== 结构 1：胞嘧啶 + :S-Dnmt1 ==================
  let c1 = (95, 170)
  ring(c1.at(0), c1.at(1), double-right: true, double-top-left: true)
  c-o(c1.at(0), c1.at(1))
  // 顶部 NH2
  ln((95, 114), (95, 84), s: bw)
  txt(98, 66, [NH₂], size: 8.5pt)
  // 左上 N
  txt(52, 140, [N], size: 8.5pt)
  // 右上 H
  ln((143, 142), (166, 130), s: bw)
  txt(178, 128, [H], size: 8.5pt)
  // 底部 N 与 DNA 连接
  txt(95, 224, [N], size: 8.5pt)
  ln((95, 231), (95, 248), s: bw)
  txt(30, 206, [O], size: 8.5pt)
  dna(118, 282)
  // :S-Dnmt1 亲核试剂与弯箭头
  txt(192, 238, [:S-Dnmt1], size: 8pt)
  draw.bezier(P(176, 226), P(148, 200), P(186, 218), P(160, 210), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  // 反应箭头 1 → 2
  arr-arrow((220, 180), (318, 180), scale: 0.6)

  // ================== 结构 2：共价加合物（Dnmt1–C6） ==================
  let c2 = (450, 170)
  ring(c2.at(0), c2.at(1), double-right: false, double-top-left: false)
  c-o(c2.at(0), c2.at(1))
  // 顶部 NH2（双键连向环顶）
  ln((450, 114), (450, 82), s: bw)
  ln((458, 114), (458, 84), s: dw)
  txt(452, 66, [NH₂], size: 8.5pt)
  // 左上 N–H
  txt(406, 140, [N], size: 8.5pt)
  ln((402, 142), (378, 132), s: bw)
  txt(370, 130, [H], size: 8.5pt)
  // 右上 C–H
  ln((498, 142), (522, 132), s: bw)
  txt(534, 130, [H], size: 8.5pt)
  // 右下 C–S-Dnmt1
  ln((498, 198), (522, 210), s: bw)
  txt(565, 220, [S-Dnmt1], size: 8pt)
  // 底部 N + DNA
  txt(450, 224, [N], size: 8.5pt)
  ln((450, 231), (450, 248), s: bw)
  txt(385, 206, [O], size: 8.5pt)
  dna(472, 282)

  // AdoMet 辅因子（S+ 锍离子 + CH3 + 腺苷示意）
  txt(540, 58, [S], size: 8.5pt); txt(550, 48, [+], size: 6pt)
  // S–CH3
  ln((540, 68), (540, 92), s: bw)
  txt(542, 104, [CH₃], size: 8pt)
  // S 上的两条键（腺苷/核糖示意折线）
  ln((532, 50), (505, 32), s: bw)
  ln((505, 32), (476, 42), s: bw)
  ln((476, 42), (462, 24), s: bw)
  ln((505, 32), (510, 12), s: bw)
  txt(612, 55, [AdoMet], size: 8.5pt)
  // 甲基转移弯箭头（底物 C5 → S–CH3）
  draw.bezier(P(485, 148), P(520, 108), P(512, 146), P(524, 122), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  // 反应箭头 2 → 3
  arr-arrow((612, 180), (712, 180), scale: 0.6)

  // ================== 结构 3：5-甲基二氢胞嘧啶中间体 ==================
  let c3 = (835, 170)
  ring(c3.at(0), c3.at(1), double-right: false, double-top-left: false)
  c-o(c3.at(0), c3.at(1))
  // 顶部 H2N–C 双键 + C5 上的 CH3
  ln((835, 114), (835, 82), s: bw)
  ln((843, 114), (843, 84), s: dw)
  txt(836, 68, [H₂N], size: 8.5pt)
  // 右上 C5 连 CH3（竖直向上再向右）
  ln((883, 142), (883, 108), s: bw)
  txt(885, 96, [CH₃], size: 8pt)
  // 左上 N–H
  txt(790, 140, [N], size: 8.5pt)
  ln((786, 142), (762, 132), s: bw)
  txt(754, 130, [H], size: 8.5pt)
  // 右下 C–S-Dnmt1
  ln((883, 198), (906, 210), s: bw)
  txt(950, 214, [S-Dnmt1], size: 8pt)
  // 底部 N + DNA
  txt(835, 224, [N], size: 8.5pt)
  ln((835, 231), (835, 248), s: bw)
  txt(770, 206, [O], size: 8.5pt)
  dna(820, 282)
  // 碱 H:B+ 与夺质子弯箭头
  txt(945, 152, [H], size: 8pt); txt(954, 146, [+], size: 5.5pt); txt(974, 152, [:B], size: 8.5pt)
  ln((978, 162), (968, 190), s: bw)
  draw.bezier(P(910, 196), P(950, 170), P(932, 198), P(952, 184), stroke: (paint: ink, thickness: 1.6pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  // 反应箭头 3 → 4
  arr-arrow((1000, 180), (1114, 180), scale: 0.6)

  // ================== 结构 4：5-甲基胞嘧啶产物 ==================
  let c4 = (1280, 170)
  ring(c4.at(0), c4.at(1), double-right: true, double-top-left: true)
  c-o(c4.at(0), c4.at(1))
  ln((1280, 114), (1280, 84), s: bw)
  txt(1283, 66, [NH₂], size: 8.5pt)
  txt(1237, 140, [N], size: 8.5pt)
  // C5–CH3
  ln((1328, 142), (1350, 128), s: bw)
  txt(1366, 124, [CH₃], size: 8pt)
  txt(1280, 224, [N], size: 8.5pt)
  ln((1280, 231), (1280, 248), s: bw)
  txt(1215, 206, [O], size: 8.5pt)
  dna(1302, 282)
})
