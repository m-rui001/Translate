// 图 2.8  UMER 环（10 keV、周长 11.5 m 的束流光学与束流动力学测试加速器）总体布置
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 10.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#let W = 1358
#let H = 1042
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let g = rgb("#777")
// 八边形透镜截面示意（bending/quadrupole/sextupole/octupole）
#let inset(cx, cy, r, kind) = {
  draw.line(P(cx, cy - r), P(cx + r, cy - r * 0.35), P(cx + r, cy + r * 0.35), P(cx, cy + r),
    P(cx - r, cy + r * 0.35), P(cx - r, cy - r * 0.35), P(cx, cy - r), stroke: (paint: rgb("#333"), thickness: 0.45pt))
  draw.line(P(cx, cy - r), P(cx, cy + r), stroke: (paint: rgb("#333"), thickness: 0.3pt))
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: (paint: rgb("#333"), thickness: 0.3pt))
  if kind == "偏转" {
    draw.line(P(cx - r * 0.5, cy - r * 0.5), P(cx, cy - r * 0.1), P(cx + r * 0.5, cy - r * 0.5),
      stroke: (paint: rgb("#333"), thickness: 0.4pt))
  } else if kind == "四极磁铁" {
    draw.line(P(cx - r * 0.4, cy + r * 0.6), P(cx - r * 0.15, cy + r * 0.15),
      P(cx + r * 0.15, cy + r * 0.15), P(cx + r * 0.4, cy + r * 0.6), stroke: (paint: rgb("#333"), thickness: 0.4pt))
  } else if kind == "六极磁铁" {
    for k in range(3) {
      let a = (60 + 120 * k) * calc.pi / 180
      draw.circle(P(cx + r * 0.35 * calc.cos(a), cy + r * 0.35 * calc.sin(a)), radius: 0.06, fill: white, stroke: (paint: rgb("#333"), thickness: 0.4pt))
    }
  } else {
    draw.circle(P(cx, cy), radius: 0.07, fill: white, stroke: (paint: rgb("#333"), thickness: 0.4pt))
    for k in range(8) {
      let a = k * 45 * calc.pi / 180
      draw.line(P(cx + r * 0.25 * calc.cos(a), cy + r * 0.25 * calc.sin(a)),
        P(cx + r * 0.55 * calc.cos(a), cy + r * 0.55 * calc.sin(a)), stroke: 0.35pt)
    }
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 右侧：主环 ============
  let cx = 1030
  let cy = 620
  let R = 360
  // 八边形环（8 个直节 + 8 个角）
  let n = 8
  let ring = ()
  for k in range(n + 1) {
    let a = (22.5 + (360 / n) * k) * calc.pi / 180
    ring.push(P(cx + R * calc.cos(a), cy + R * calc.sin(a)))
  }
  draw.line(..ring, stroke: (paint: rgb("#222"), thickness: 0.9pt))
  // 每段上的聚焦透镜对（短柱）
  for k in range(n) {
    let a0 = (22.5 + 45 * k) * calc.pi / 180
    let a1 = (22.5 + 45 * (k + 1)) * calc.pi / 180
    let seg(n) = {
      let t = n / 5
      P(cx + R * ((1 - t) * calc.cos(a0) + t * calc.cos(a1)), cy + R * ((1 - t) * calc.sin(a0) + t * calc.sin(a1)))
    }
    for j in (2, 3, 4) {
      let p = seg(j)
      let q = seg(j + 0.35)
      draw.line(p, q, stroke: (paint: black, thickness: 1.8pt))
    }
  }
  // 四极/六极/八极/弯转透镜的小圆/短划分布于环上
  for k in range(16) {
    let a = (22.5 + 45 * k) * calc.pi / 180
    draw.circle(P(cx + R * calc.cos(a), cy + R * calc.sin(a)), radius: 0.12, fill: white, stroke: (paint: rgb("#222"), thickness: 0.6pt))
  }
  // 中心十字与半径标注
  draw.line(P(cx - 14, cy), P(cx + 14, cy), stroke: 0.5pt)
  draw.line(P(cx, cy - 14), P(cx, cy + 14), stroke: 0.5pt)
  draw.line(P(cx, cy), P(cx + R * 0.706, cy - R * 0.706), stroke: (paint: rgb("#555"), thickness: 0.4pt, dash: "dotted"))
  draw.content(P(cx + 250, cy - 240), anchor: "center", text(6pt)[22.6° 半径])
  // 环上文字标注与引线
  let lab(x1, y1, x2, y2, t) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#444"), thickness: 0.4pt))
    draw.content(P(x2, y2 + 14), anchor: "center", text(5pt)[#t])
  }
  lab(1150, 850, 1130, 890, [偏转透镜 (5 pairs 每 罐体)])
  lab(1280, 690, 1300, 760, [四极透镜])
  lab(1130, 360, 1140, 310, [六极透镜])
  lab(980, 330, 960, 290, [八极透镜])
  lab(1290, 800, 1310, 880, [拾取电极])
  lab(1080, 980, 1120, 990, [加速腔])
  lab(1120, 960, 1110, 1010, [功率放大器])
  lab(900, 900, 860, 940, [mercury 扩散 泵 带 挡板])
  // 左侧束流注入：1 MeV Van de Graaff 与偏转系统、z 轴
  draw.rect(P(640, 140), P(700, 260), stroke: 0.6pt, fill: rgb("#eee"))
  draw.line(P(670, 140), P(670, 70), stroke: 0.6pt)
  draw.content(P(672, 50), anchor: "center", text(5.5pt)[1 MeV Van de Graaff])
  draw.line(P(640, 380), P(700, 380), stroke: 0.5pt)
  draw.rect(P(620, 360), P(680, 410), stroke: 0.6pt, fill: rgb("#eee"))
  draw.rect(P(580, 540), P(660, 600), stroke: 0.6pt, fill: rgb("#eee"))
  draw.line(P(660, 570), P(1180, 570), stroke: (paint: rgb("#333"), thickness: 0.6pt))
  draw.line(P(700, 200), P(720, 480), P(700, 560), stroke: (paint: rgb("#333"), thickness: 0.6pt))
  draw.content(P(560, 520), anchor: "center", text(5pt)[透镜])
  draw.content(P(600, 640), anchor: "center", text(5pt)[偏转注入系统])
  draw.line(P(660, 570), P(700, 570), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  draw.line(P(700, 540), P(740, 540), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(740, 528), anchor: "center", text(5pt)[x])
  draw.content(P(640, 500), anchor: "center", text(5pt)[z])
  // 竖直墙（wall）与竖直通道
  draw.line(P(520, 60), P(520, 560), stroke: (paint: rgb("#555"), thickness: 0.8pt))
  draw.content(P(510, 300), anchor: "center", text(5pt, rotate(90deg)[壁]))
  // ============ 左上：四个透镜横截面示意 ============
  inset(790, 130, 50, "偏转")
  draw.content(P(790, 200), anchor: "center", text(5pt, style: "italic")[偏转透镜])
  inset(790, 340, 45, "四极磁铁")
  draw.content(P(790, 400), anchor: "center", text(5pt, style: "italic")[四极透镜])
  inset(790, 540, 45, "六极磁铁")
  draw.content(P(790, 600), anchor: "center", text(5pt, style: "italic")[六极透镜])
  inset(790, 740, 45, "八极磁铁")
  draw.content(P(790, 800), anchor: "center", text(5pt, style: "italic")[八极透镜])
  // ============ 左下：x–x 剖面（真空室与抽气系统） ============
  draw.line(P(30, 930), P(520, 930), stroke: (paint: rgb("#333"), thickness: 0.8pt))
  for k in range(20) {
    draw.line(P(40 + k * 24, 930), P(30 + k * 24, 942), stroke: 0.35pt)
  }
  draw.rect(P(60, 760), P(150, 900), stroke: 0.6pt, fill: rgb("#eee"))
  draw.line(P(90, 760), P(90, 720), stroke: 0.6pt)
  draw.content(P(90, 700), anchor: "center", text(4.5pt)[8" 高 真空 阀])
  draw.rect(P(190, 700), P(280, 760), stroke: 0.6pt, fill: rgb("#eee"))
  draw.content(P(200, 680), anchor: "center", text(4.5pt)[liquid $N_2$ 挡板])
  draw.rect(P(190, 780), P(300, 850), stroke: 0.6pt, fill: rgb("#eee"))
  draw.content(P(240, 740), anchor: "center", text(4.5pt)[freon 挡板])
  draw.content(P(310, 800), anchor: "center", text(4.5pt)[4" mercury diffusion pump])
  draw.content(P(360, 880), anchor: "center", text(4.5pt)[1/4" leak test 阀])
  draw.content(P(300, 960), anchor: "center", text(5pt, style: "italic")[截面 x-x])
  // 左图标题（剖面）
})
