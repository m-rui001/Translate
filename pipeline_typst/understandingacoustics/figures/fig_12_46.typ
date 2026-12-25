// 图 12.46 连续线源/活塞指向性极坐标图（-30 dB 动态范围，标注 15°、32°、52°、90°）
#set page(width: 12.0cm, height: 13.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 609
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grid = luma(200)

// 归一化线源指向性：20log10|sin(ka sinθ)/(ka sinθ)|，取 ka=10
#let pat(th) = {
  let v = 10 * calc.sin(th)
  let h = if calc.abs(v) < 1e-6 { 1 } else { calc.abs(calc.sin(v) / v) }
  if h < 1e-4 { -35 } else { 20 * calc.log(h, base: 10) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 272
  let cy = 300
  let R = 245
  // 同心圆（0, -10, -20, -30 dB）
  for k in range(0, 4) {
    draw.circle(P(cx, cy), radius: R * k / 3 * u, fill: none, stroke: 0.8pt + grid)
  }
  // 径向线
  for a in (0, 30, 60, 90, 120, 150, 180) {
    let aa = a * 1deg
    draw.line(P(cx, cy), P(cx + R * calc.sin(aa), cy - R * calc.cos(aa)), stroke: 0.6pt + grid)
  }
  // 角度标注
  draw.content(P(cx, cy - R - 20), anchor: "center", text(size: 11pt)[0°])
  draw.content(P(cx - R - 16, cy), anchor: "east", text(size: 11pt)[90°])
  draw.content(P(cx + R + 16, cy), anchor: "west", text(size: 11pt)[90°])
  // 指向性曲线：r = (30 + dB)/30
  let pts = ()
  for i in range(181) {
    let a = (-90 + i) * 1deg
    let db = pat(a)
    let r = calc.min(1, calc.max(0, (30 + db) / 30)) * R
    pts.push(P(cx + r * calc.sin(a), cy - r * calc.cos(a)))
  }
  draw.line(..pts, stroke: 1.5pt + ink)
  // 箭头角度标注：15°、32°、52°
  for (deg, lab) in ((15, "15°"), (32, "32°"), (52, "52°")) {
    let a = -deg * 1deg
    draw.line(P(cx, cy), P(cx + R * calc.sin(a), cy - R * calc.cos(a)), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.6))
    draw.content(P(cx + (R + 42) * calc.sin(a), cy - (R + 42) * calc.cos(a)), anchor: "center", text(size: 10pt)[#lab])
  }
})
