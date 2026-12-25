// 图 12.9 气泡热阻尼常数（左）与无量纲刚度（右）随 a/δ 变化：等温到绝热过渡
#set page(width: 14cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1115
#let H = 836
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 左图坐标：x 0..12（左 195，右 650）；y 0..0.12（底 800，顶 28）
#let lx(v) = 195 + 455 * v / 12
#let ly(v) = 800 - 772 * v / 0.12
// 右图坐标：x 0..12（左 795，右 1281? 截到 1095 以适配）——按原图比例缩放
// 原图宽 1115，右图 x 约 745..1095，y 0.6..0.9（底 800，顶 28）
#let rx(v) = 745 + 350 * v / 12
#let ry(v) = 800 - 772 * (v - 0.6) / 0.3

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图 =====
  for k in (4, 8) { draw.line(P(lx(k), ly(0)), P(lx(k), ly(0.12)), stroke: 0.9pt + ink) }
  for (v, lab) in ((0, "0"), (4, "4"), (8, "8"), (12, "12")) {
    draw.line(P(lx(v), 800), P(lx(v), 808), stroke: 1pt + ink)
    draw.content(P(lx(v), 828), anchor: "center", text(size: 10pt)[#lab])
  }
  for v in (0.04, 0.08) { draw.line(P(195, ly(v)), P(650, ly(v)), stroke: 0.9pt + ink) }
  for (v, lab) in ((0, "0"), (0.04, "0.04"), (0.08, "0.08"), (0.12, "0.12")) {
    draw.line(P(195, ly(v)), P(187, ly(v)), stroke: 1pt + ink)
    draw.content(P(180, ly(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  draw.rect(P(195, ly(0.12)), P(650, ly(0)), stroke: 1.2pt + ink)
  draw.content(P(422, 780), anchor: "center", text(size: 11pt)[$a \/ delta$])
  draw.content(P(140, 410), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt)[热阻尼常数 $omega b_("th") \/ k$]))
  // 左曲线（控制点样条）
  let lctrl = ((0, 0), (1, 0.018), (2, 0.052), (3, 0.088), (4, 0.108), (5, 0.116), (5.6, 0.117), (6.5, 0.113), (8, 0.103), (10, 0.089), (12, 0.077))
  let smooth(ctrl, map) = {
    let out = ()
    for i in range(ctrl.len() - 1) {
      let (x0, y0) = ctrl.at(i)
      let (x1, y1) = ctrl.at(i + 1)
      for j in range(8) {
        let t = j / 8
        out.push(P(..map(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t)))
      }
    }
    let (x0, y0) = ctrl.at(ctrl.len() - 1)
    out.push(P(..map(x0, y0)))
    out
  }
  draw.line(..smooth(lctrl, (x, y) => (lx(x), ly(y))), stroke: 1.5pt + ink)
  draw.content(P(245, 700), anchor: "center", text(size: 10pt)[等温])
  draw.content(P(535, 700), anchor: "center", text(size: 10pt)[绝热])
  draw.line(P(605, 705), P(640, 700), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  // ===== 右图 =====
  for k in (4, 8) { draw.line(P(rx(k), ry(0.6)), P(rx(k), ry(0.9)), stroke: 0.9pt + ink) }
  for (v, lab) in ((0, "0"), (4, "4"), (8, "8"), (12, "12")) {
    draw.line(P(rx(v), 800), P(rx(v), 808), stroke: 1pt + ink)
    draw.content(P(rx(v), 828), anchor: "center", text(size: 10pt)[#lab])
  }
  for v in (0.7, 0.8) { draw.line(P(745, ry(v)), P(1095, ry(v)), stroke: 0.9pt + ink) }
  for (v, lab) in ((0.6, "0.6"), (0.7, "0.7"), (0.8, "0.8"), (0.9, "0.9")) {
    draw.line(P(745, ry(v)), P(737, ry(v)), stroke: 1pt + ink)
    draw.content(P(730, ry(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  draw.rect(P(745, ry(0.9)), P(1095, ry(0.6)), stroke: 1.2pt + ink)
  draw.content(P(920, 780), anchor: "center", text(size: 11pt)[$a \/ delta$])
  draw.content(P(690, 410), anchor: "center", rotate(-90deg, reflow: true, text(size: 10.5pt)[无量纲刚度 $k V_0 \/ P_0$]))
  // 右曲线
  let rctrl = ((0, 0.708), (1, 0.713), (2, 0.723), (3, 0.742), (4, 0.762), (5, 0.792), (6, 0.820), (7, 0.845), (8, 0.862), (9, 0.878), (10, 0.890), (12, 0.900))
  draw.line(..smooth(rctrl, (x, y) => (rx(x), ry(y))), stroke: 1.5pt + ink)
  draw.content(P(800, ry(0.745)), anchor: "center", text(size: 10pt)[等温])
  draw.content(P(985, ry(0.868)), anchor: "center", text(size: 10pt)[绝热])
  draw.line(P(1030, ry(0.868)), P(1075, ry(0.868)), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
})
