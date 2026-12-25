// =====================================================================
// 图 19.2 —— 两套机组（unit 1 / unit 2）的相对位置、倾角与支反力方向示意
// 原图：figures/fig19.2.png（1134×1048）
// 虚线为机组轮廓，黑箭头为位移/受力方向，带圈数字为测点/支承编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1134
#let H = 1048
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dash-pat = (7pt, 3pt)

#let circ(cx, cy, n) = {
  draw.circle(P(cx, cy), radius: 18 * u, stroke: st(ink, 1.4pt), fill: white)
  txt(cx, cy, str(n), size: 15pt)
}

// 支承地面符号：短斜线组 + 黑色三角
#let support(cx, cy, dir: 1) = {
  // 地面斜线
  for i in range(-3, 4) {
    draw.line(P(cx + i * 9, cy + 18 * dir), P(cx + i * 9 + 12 * dir, cy + 32 * dir),
      stroke: st(ink, 1.5pt))
  }
  // 接触三角
  let s = 1
  pl(((cx - 14, cy - 14 * dir), (cx + 14, cy - 14 * dir), (cx, cy - 40 * dir)),
    fill: ink, stroke: st(ink, 1.0pt), close: true)
}

// 双向小箭头
#let darrow(cx, cy, ang, len: 80) = {
  let dx = len / 2 * calc.cos(ang)
  let dy = len / 2 * calc.sin(ang)
  draw.line(P(cx - dx, cy - dy), P(cx + dx, cy + dy), stroke: st(ink, 1.8pt),
    mark: (start: "stealth", end: "stealth", scale: 0.65, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧钟形入口段（4°） ----------------
  let bell = ((25, 355), (190, 330), (210, 505), (190, 535), (25, 515))
  draw.line(..bell.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt, dash: dash-pat), close: true)
  draw.line(P(35, 355), P(160, 348), stroke: st(ink, 1.6pt))
  txt(85, 405, [4°], size: 16pt)

  // ---------------- 上部机组 unit 2 ----------------
  // 斜向扩散管（双虚线）
  let ch1 = ((220, 270), (250, 265), (790, 0))
  draw.line(P(220, 270), P(250, 265), P(790, 0), stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(255, 250), P(640, 195), P(970, 230), stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(640, 195), P(760, 135), P(870, 170), P(970, 185),
    stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(870, 170), P(980, 240), stroke: st(ink, 1.6pt, dash: dash-pat))
  txt(830, 160, [47°], size: 17pt)

  // 上部左侧双箭头
  darrow(230, 270, -0.9, len: 82)
  // 上部右端双箭头
  darrow(945, 305, -0.5, len: 70)

  // ---------------- 中间机组（unit 1） ----------------
  // 扩散段
  draw.line(P(180, 540), P(285, 470), P(520, 630), P(590, 600),
    stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(290, 475), P(450, 590), P(520, 610), stroke: st(ink, 1.6pt, dash: dash-pat))
  txt(330, 462, [34°], size: 17pt)
  // 左端双箭头
  darrow(205, 555, 0.8, len: 72)

  // 中部水平段与竖向虚线
  draw.line(P(520, 610), P(590, 632), P(730, 632), P(730, 720),
    stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(520, 610), P(520, 730), P(730, 730), P(730, 632),
    stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(590, 632), P(930, 632), P(930, 720), P(700, 720),
    stroke: st(ink, 1.6pt, dash: dash-pat))
  // 右下斜段（unit 1 尾部）
  draw.line(P(700, 720), P(950, 1000), stroke: st(ink, 1.6pt, dash: dash-pat))
  draw.line(P(930, 720), P(980, 960), P(950, 1000), stroke: st(ink, 1.6pt, dash: dash-pat))
  txt(950, 770, [47°], size: 17pt)
  // 右端双箭头
  darrow(960, 620, 0, len: 80)
  // 底部双箭头
  darrow(940, 1000, 1.0, len: 70)

  // ---------------- 坐标轴 ----------------
  draw.line(P(510, 410), P(510, 345), stroke: st(ink, 2.2pt),
    mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(510, 410), P(580, 410), stroke: st(ink, 2.2pt),
    mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(500, 330, [$y$], size: 17pt)
  txt(595, 408, [$x$], size: 17pt)

  // ---------------- 编号与支反力 ----------------
  // ① 左下支承
  support(55, 530, dir: 1)
  circ(140, 540, 1)
  // ② 底部左侧支承
  support(475, 760, dir: 1)
  circ(450, 755, 2)
  // ③ 中部支承
  support(710, 595, dir: 1)
  circ(765, 600, 3)
  // ④ 顶部中间支承
  support(640, 45, dir: -1)
  circ(640, 80, 4)
  // ⑤ 右上支承
  support(1085, 65, dir: -1)
  circ(1078, 55, 5)

  txt(1070, 165, [单元 2], size: 16pt)
  txt(1045, 860, [单元 1], size: 16pt)

  // F_x 说明
  arr((620, 728), (560, 728), t: 1.8pt, scale: 0.7)
  txt(520, 785, [$F_x$ 传递至], size: 16pt, anchor: "west")
  txt(520, 825, [轴承], size: 16pt, anchor: "west")
})
