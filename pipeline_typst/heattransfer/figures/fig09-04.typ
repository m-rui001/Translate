// =====================================================================
// 图 9.4 —— 加热表面上的气化核心（表面粗糙度与气穴）
// 原图：figures/fig09-04.png（1431×367）
// 说明：按原图像素坐标（左上原点、y 向下）量取后绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1431
#let H = 367
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 粗糙表面轮廓（随机起伏折线） ----------
  let prof = ((80, 155), (120, 140), (150, 162), (190, 138), (230, 150), (270, 128),
    (310, 152), (350, 136), (390, 158), (430, 130), (470, 148), (520, 138),
    (560, 150), (600, 125), (650, 118), (700, 122), (760, 142), (820, 118),
    (880, 138), (940, 120), (1000, 128), (1060, 112), (1120, 132), (1180, 116),
    (1240, 138), (1300, 120), (1360, 142), (1395, 130))
  pl(prof, stroke: st(ink, 0.85pt))
  // 表面下方短斜线（表示固体壁面）
  for x in range(95, 1395, step: 22) {
    let y = 150 + 12 * calc.sin(x * 0.045)
    pl(((x, y + 4), (x - 8, y + 18)), stroke: st(ink, 0.5pt))
  }

  // ---------- 气穴（虚线圆） ----------
  let pocket(cx, cy, r) = {
    // 用虚线圆示意气穴
    draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 0.9pt, dash: (2pt, 1.6pt)))
    // 内部散点表示蒸气
    for i in range(0, 14) {
      let a = i * 2.399
      let rr = r * (0.15 + 0.7 * (i / 14))
      draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a) * 0.7), radius: 0.7pt / 2.66, fill: ink, stroke: none)
    }
  }
  pocket(655, 140, 44)
  pocket(1025, 152, 48)

  // ---------- 顶部标注：表面高度的均方根偏差 ----------
  txt(610, 28, [（表面高度均方根变化）], size: 5.8pt)
  arr((215, 42), (215, 92), t: 0.8pt)
  pl(((196, 96), (235, 96)), stroke: st(ink, 0.7pt))

  // ---------- 底部标注：作为气化核心的气穴 ----------
  txt(560, 300, [作为成核点的], size: 5.8pt)
  txt(560, 328, [气腔], size: 5.8pt)
  arr((600, 280), (640, 168), t: 0.8pt)
  arr((770, 280), (1002, 178), t: 0.8pt)
})
