// 图 5.29 习题 5.6 的构型与温度响应（铜球在水中的热电偶测温历史）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 10.15cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1931
#let ph = 1292
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框
  let x0 = 205.0
  let x1 = 1868.0
  let yt = 82.0
  let yb = 1168.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.6pt)
  // 坐标映射：t ∈ [0,40]，T ∈ [32,875]
  let X(t) = x0 + (x1 - x0) * t / 40.0
  let Y(T) = yb - (yb - yt) * (T - 32) / (875 - 32)
  // x 轴刻度（0..40 步长 5）
  for k in range(0, 9) {
    let x = X(k * 5)
    draw.line(P(x, yb), P(x, yb - 42), stroke: 1.4pt)
    draw.line(P(x, yt), P(x, yt + 42), stroke: 1.4pt)
    L(x, yb + 34, str(k * 5), size: 11pt)
  }
  L((x0 + x1) / 2, yb + 105, [时间（s）], size: 12pt)
  // y 轴刻度：32、100..800、875
  let ytick = (32, 100, 200, 300, 400, 500, 600, 700, 800, 875)
  for v in ytick {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 + 42, y), stroke: 1.4pt)
    draw.line(P(x1, y), P(x1 - 42, y), stroke: 1.4pt)
    L(x0 - 42, y + 2, str(v), size: 11pt)
  }
  L(58, (yt + yb) / 2, [Thermocouple reading, °F], size: 12pt, rot: -90deg)
  // 测量温度曲线（平滑插值）
  let data = ((0, 832), (2, 820), (5, 795), (10, 752), (15, 700), (20, 628), (25, 545), (28, 490), (30, 415), (32, 320), (34, 240), (35.2, 205), (37, 182), (40, 172))
  let pts = ()
  for d in data { pts = pts + (P(X(d.at(0)), Y(d.at(1))),) }
  draw.line(..pts, stroke: 2.8pt)
  // 曲线上 qmax 位置的白色方块标记
  draw.rect(P(X(35.2) - 12, Y(205) - 12), P(X(35.2) + 12, Y(205) + 12), fill: white, stroke: 1.6pt)
  // 右上角说明文字
  L(1140, 200, [直径 1 in 的铜球], size: 13pt, anchor: "start")
  L(1140, 255, [水中，$T_"sat" = 211 degree F$], size: 13pt, anchor: "start")
  // Measured sphere temperature history 标注
  L(1040, 455, [测得的球体], size: 13pt)
  L(1040, 515, [温度历程], size: 13pt)
  draw.line(P(1195, 485), P(1245, 485), P(1290, 470), stroke: 1.5pt)
  arrow((1245, 485), (1285, 472), stroke: 1.5pt)
  // qmax location 标注（斜排）
  L(1120, 820, [q_max 位置], size: 13pt, rot: -23deg)
  draw.line(P(1240, 790), P(1520, 690), stroke: 1.5pt)
  // ===== 左下方插入示意图：热电偶与球、支架 =====
  let cx = 400.0
  let cy = 455.0
  let r = 104.0
  draw.arc(P(cx, cy), radius: r * u, start: 0deg, stop: 180deg, stroke: 2.6pt)
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: 0.0pt)
  // 半球外壳（上半完整圆）
  draw.arc(P(cx, cy), radius: r * u, start: 180deg, stop: 360deg, stroke: 2.6pt)
  // 下半球内部阴影线
  for k in range(0, 8) {
    let a = -12deg - k * 9deg
    draw.line(P(cx + (r - 8) * calc.cos(a), cy - (r - 8) * calc.sin(a)), P(cx + (r - 22) * calc.cos(a), cy - (r - 22) * calc.sin(a)), stroke: 3.0pt)
  }
  // 中心热电偶虚线管
  draw.line(P(cx, cy - 20), P(cx, cy + 70), stroke: 1.8pt, dash: (7pt, 5pt))
  draw.line(P(cx - 12, cy - 20), P(cx - 12, cy + 70), stroke: 1.8pt, dash: (7pt, 5pt))
  // 支撑管（双线）
  draw.line(P(cx - 20, cy + 70), P(cx - 20, 850), stroke: 2.6pt)
  draw.line(P(cx + 20, cy + 70), P(cx + 20, 850), stroke: 2.6pt)
  draw.line(P(cx - 20, cy + 70), P(cx + 20, cy + 70), stroke: 2.6pt)
  // 底座 Mount
  draw.rect(P(cx - 135, 850), P(cx + 210, 910), stroke: 2.6pt)
  L(cx, 882, [支架], size: 12pt)
  draw.rect(P(cx + 210, 858), P(cx + 260, 902), stroke: 2.0pt)
  draw.line(P(cx + 260, 868), P(cx + 330, 862), stroke: 1.8pt)
  draw.line(P(cx + 260, 890), P(cx + 340, 896), stroke: 1.8pt)
  // 球内热电偶节点
  draw.circle(P(cx, cy - 18), radius: 9 * u, fill: black, stroke: none)
  // 文字：Sphere、Thermocouple
  L(510, 415, [球体], size: 12pt, anchor: "start")
  L(415, 275, [热电偶], size: 12pt, anchor: "start")
  draw.line(P(385, 288), P(335, 288), P(378, cy - 32), stroke: 1.5pt)
  arrow((350, 292), (388, cy - 48), stroke: 1.5pt)
})
