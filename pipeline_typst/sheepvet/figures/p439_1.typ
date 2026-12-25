// =====================================================================
// p439_1 —— 某病患病率（Prevalence %）随时间变化折线图（1993–1994）
// 原图：p439_1.jpg（979×501）
// 内容：纵轴 Prevalence (%) 0–90；横轴日期 21 Apr 93、19 Aug 93、17 Dec 93、
//       16 Apr 94、14 Aug 94、12 Dec 94；黑色菱形点折线（11 个观测点）。
// 说明：坐标按原图像素量取（y 轴 0→440，每 10% 为 46px），点由原图黑色菱形定位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 501
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

// 像素坐标
#let pts = ((205, 421), (308, 394), (350, 305), (380, 162), (405, 52), (430, 39), (490, 98), (585, 170), (602, 157), (765, 330), (793, 349))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(112, 440), P(935, 440), stroke: st(rgb("#999999"), 0.8pt))
  draw.line(P(112, 440), P(112, 22), stroke: st(rgb("#999999"), 0.8pt))
  // y 刻度 0–90 每 10
  for i in range(0, 10) {
    let v = i * 10
    let y = 440 - v * 4.6
    draw.line(P(104, y), P(112, y), stroke: st(rgb("#999999"), 0.8pt))
    txt(98, y, if v == 0 {[0]} else {str(v)}, size: 7.4pt, anchor: "east")
  }
  txt(30, 220, [患病率（%）], size: 8.4pt, weight: "bold", angle: -90deg)
  // x 日期标签
  let dates = ((128, "1993-04-21"), (270, "1993-08-19"), (412, "1993-12-17"), (553, "1994-04-16"), (694, "1994-08-14"), (835, "1994-12-12"))
  for d in dates {
    draw.line(P(d.at(0), 440), P(d.at(0), 446), stroke: st(rgb("#999999"), 0.8pt))
    txt(d.at(0), 462, d.at(1), size: 7.4pt)
  }

  // ---------------- 折线与菱形点 ----------------
  pl(pts, stroke: st(ink, 1.6pt))
  for p in pts {
    let x = p.at(0); let y = p.at(1)
    draw.line(P(x, y - 4), P(x + 4, y), P(x, y + 4), P(x - 4, y), close: true, fill: ink, stroke: none)
  }
})
