// =====================================================================
// 图 2.87 —— 致病因子剂量-死亡率响应曲线（LD50 示意）
// 原图：2.87.png（720×680）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 680
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let blue = rgb("#4a6ab8")
#let red = rgb("#b8402a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(96, 590), P(716, 590), stroke: st(rgb("#8a8a8a"), 1.8pt))
  draw.line(P(96, 590), P(96, 12), stroke: st(rgb("#8a8a8a"), 1.8pt))
  // y 轴刻度与标签（0–100，步长 10）
  for i in range(11) {
    let v = i * 10
    let y = 590 - v * 5.4
    draw.line(P(90, y), P(96, y), stroke: st(rgb("#8a8a8a"), 1.6pt))
    txt(80, y, str(v), size: 8.6pt, anchor: "east")
  }
  // x 轴对数刻度
  let xs = ((0, 120), (1, 175), (2, 230), (3, 295), (4, 362), (5, 430), (6, 495), (7, 560), (8, 625), (9, 690))
  for (e, x) in xs {
    draw.line(P(x, 590), P(x, 598), stroke: st(rgb("#8a8a8a"), 1.6pt))
    txt(x, 612, if e == 0 { [0] } else { [10#super[#e]] }, size: 8.6pt)
  }

  // ---- S 形剂量-响应曲线（逻辑斯谛）----
  let pts = ((120, 589), (148, 586), (175, 580), (205, 568), (235, 548), (262, 520), (286, 486),
             (308, 448), (328, 404), (345, 360), (362, 320), (378, 280), (394, 244), (412, 202),
             (432, 160), (452, 126), (474, 102), (498, 84), (524, 72), (556, 64), (592, 59),
             (628, 56), (664, 54))
  curve(pts, stroke: st(blue, 5pt))

  // ---- 50% 死亡率虚线（深红）----
  draw.line(P(96, 320), P(362, 320), stroke: st(red, 4pt, dash: "dashed"))
  draw.line(P(362, 320), P(362, 590), stroke: st(red, 4pt, dash: "dashed"))

  // ---- 轴标题 ----
  txt(34, 300, [实验组死亡率（%）], size: 10pt, weight: "bold", angle: -90deg)
  txt(390, 662, [致病因子的数量（细胞或病毒粒子）], size: 10pt, weight: "bold")
})
