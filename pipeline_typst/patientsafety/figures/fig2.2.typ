// =====================================================================
// 图 2.2 —— 医疗管理中的风险领域
// 原图：fig2.2.png（931×458 px）
// 八个浅蓝渐变六边形环绕排布：Technology、Cyberisk、Organizational
// risk/bureaucracy、Human resources、Clinical risk、Economics、
// Legal/political、Occupational safety&health。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 931
#let PH = 458
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-fill = rgb("#c9d9ef")
#let c-edge = rgb("#7f9cc0")

// 六边形（左右尖角）
#let hex(x1, y1, x2, y2, lines) = {
  let mid = (y1 + y2) / 2
  let tip = 20
  draw.line(P(x1, y1), P(x2, y1), P(x2 + tip, mid), P(x2, y2), P(x1, y2), P(x1 - tip, mid),
    close: true, fill: c-fill, stroke: (paint: c-edge, thickness: 1.4pt))
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 11
  for (i, ln) in lines.enumerate() {
    draw.content(P((x1 + x2) / 2, y0 + i * 22), text(size: 8.8pt)[#ln], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 逐个六边形（坐标为原图量取）
  hex(352, 10, 560, 47, ("Technology",))
  hex(192, 106, 372, 145, ("Cyberisk",))
  hex(560, 105, 742, 168, ("Organizational", "risk/bureaucracy"))
  hex(738, 175, 915, 235, ("Human", "resources"))
  hex(12, 186, 198, 232, ("Clinical risk",))
  hex(195, 290, 375, 328, ("Economics",))
  hex(558, 293, 740, 330, ("Legal/political",))
  hex(362, 370, 570, 440, ("Occupational", "safety&health"))
})
