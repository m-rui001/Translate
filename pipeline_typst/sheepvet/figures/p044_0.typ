// =====================================================================
// p044_0 —— 生产函数曲线（边际报酬递减）
// 原图：p044_0.jpg（975×580）
// 内容：横轴 Input 0–12，纵轴 Production 0–20；红色曲线 + 10 个红色圆点，
//       点 2–4、7、8 旁有字母标注 A、B、C、D。
// 说明：坐标按原图像素量取，圆点中心由原图红色像素定位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 975
#let H = 580
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let axis-col = rgb("#8a8a8a")
#let line-col = rgb("#c00000")

// 像素换算：Input 0 在 x=120，每单位 65px；Production 0 在 y=470，每单位 20.95px
#let X(n) = 120 + n * 65
#let Y(v) = 470 - v * 20.95

// 圆点中心（按原图红色实心圆量取：10 个投入水平）
#let dots = (
  (183, 284), (248, 221), (311, 177), (380, 147), (447, 122),
  (515, 107), (580, 97), (647, 89), (713, 84), (779, 80),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(110, 470), P(915, 470), stroke: st(axis-col, 0.8pt))
  draw.line(P(120, 470), P(120, 45), stroke: st(axis-col, 0.8pt))
  // x 刻度（0,2,…,12）
  for i in range(0, 7) {
    let x = X(i * 2)
    draw.line(P(x, 470), P(x, 480), stroke: st(axis-col, 0.8pt))
    txt(x, 500, str(i * 2), size: 9.5pt)
  }
  // y 刻度（0,2,…,20）
  for i in range(0, 11) {
    let y = Y(i * 2)
    draw.line(P(110, y), P(120, y), stroke: st(axis-col, 0.8pt))
    txt(102, y, str(i * 2), size: 9.5pt, anchor: "east")
  }
  // 轴标题
  txt(520, 542, [投入], size: 10.5pt, style: "italic")
  txt(30, 258, [产出], size: 10.5pt, style: "italic", angle: -90deg)

  // ---------------- 生产函数曲线与数据点 ----------------
  // 曲线穿过各圆点中心，略作平滑（Catmull-Rom）
  curve(dots, stroke: st(line-col, 1.7pt))
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: 8.2 * u, fill: line-col, stroke: none)
  }

  // 字母标注（原图斜体 A/B/C/D）
  txt(250, 256, [A], size: 10.5pt, style: "italic")
  txt(318, 212, [B], size: 10.5pt, style: "italic")
  txt(580, 130, [C], size: 10.5pt, style: "italic")
  txt(645, 124, [D], size: 10.5pt, style: "italic")
})
