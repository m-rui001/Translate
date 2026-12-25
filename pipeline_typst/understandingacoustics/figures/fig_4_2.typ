// =====================================================================
// 图 4.2 —— 三种基本变形：剪切、压缩、流体静压（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_2.png（457×571 px）
//
// 上：受剪切力 F_l 的薄片（左右两侧方向相反）；中：上下表面受法向压力 F_h；
// 下：侧面受流体压力 F_w（法向均布压力，箭头垂直指向表面）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 457
#let H = 571
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.6pt)
#let thin = stroke(paint: ink, thickness: 1.2pt)

// 三维薄片：正面矩形 (x0,x1,y0,y1)，厚度偏移 (dx,dy)
#let slab(x0, x1, y0, y1, dx: 78, dy: -32) = {
  let fl = P(x0, y0)
  let fr = P(x1, y0)
  let br = P(x1, y1)
  let bl = P(x0, y1)
  let tl = P(x0 + dx, y0 + dy)
  let tr = P(x1 + dx, y0 + dy)
  let br2 = P(x1 + dx, y1 + dy)
  // 正面
  draw.line(fl, fr, br, bl, close: true, stroke: st, fill: white)
  // 顶面
  draw.line(fl, tl, tr, fr, close: true, stroke: st, fill: white)
  // 右侧面
  draw.line(fr, tr, br2, br, close: true, stroke: st, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上：剪切 F_l =================
  slab(40, 335, 58, 105, dx: 80, dy: -30)
  // 左侧向左的箭头
  draw.line(P(38, 70), P(8, 62), stroke: thin, mark: (end: "stealth", scale: 0.75))
  draw.content(P(18, 82), text(size: 12pt, fill: ink, $F_l$), anchor: "center")
  // 右侧两个向左箭头（作用在右侧面上）
  draw.line(P(415, 44), P(370, 40), stroke: thin, mark: (end: "stealth", scale: 0.75))
  draw.line(P(415, 84), P(370, 80), stroke: thin, mark: (end: "stealth", scale: 0.75))
  draw.content(P(430, 68), text(size: 12pt, fill: ink, $F_l$), anchor: "center")

  // ================= 中：压缩 F_h =================
  slab(40, 335, 262, 308, dx: 80, dy: -32)
  // 顶面向下箭头
  for x in (130, 178, 226, 274, 312) {
    draw.line(P(x, 170), P(x, 215), stroke: thin, mark: (end: "stealth", scale: 0.65))
  }
  draw.content(P(248, 172), text(size: 12pt, fill: ink, $F_h$), anchor: "center")
  // 底面线条（法向压力向下/向上）
  for x in (130, 178, 226, 274, 312) {
    draw.line(P(x, 330), P(x, 365), stroke: thin)
  }
  draw.content(P(248, 393), text(size: 12pt, fill: ink, $F_h$), anchor: "center")

  // ================= 下：流体静压 F_w =================
  slab(40, 335, 476, 526, dx: 80, dy: -40)
  // 正面斜向箭头（法向压力）
  for x in (58, 112, 166, 220, 274, 318) {
    draw.line(P(x, 520), P(x + 28, 488), stroke: thin, mark: (end: "stealth", scale: 0.65))
  }
  draw.content(P(186, 552), text(size: 12pt, fill: ink, $F_w$), anchor: "center")
})
