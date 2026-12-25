// F11710：压缩–解压缩线路（含 Decompress 与测量）：U(s(m)) → Compress → Decompress → 测量 → m
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 338 / 1413, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1413
#let H = 338
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let bar = rgb("#3a3a3c")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8a8a8a")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 28, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5.5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部 m 粗线：右行后折向下进入 U(s(m)) 箱
  draw.line(P(117, 26), P(386, 26), P(386, 52), stroke: (paint: bar, thickness: L(13)), join: "round")
  T(90, 26, [$m$], sz: 32)

  // 左侧 |φ⟩ 与分支
  T(62, 210, [$|phi angle_(A^n B^n)$], sz: 30)
  let ax = 130
  let ay = 210
  draw.line(P(ax, ay), P(230, 130), P(298, 130), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(250, 104, [$A^n$], sz: 30)
  draw.line(P(ax, ay), P(220, 298), P(1171, 298), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(275, 272, [$B^n$], sz: 30)

  // U(s(m)) 与 Compress 箱
  Box(298, 52, 466, 133)
  T(382, 93, [$U(s(m))$], sz: 24)
  draw.line(P(466, 92), P(500, 92), stroke: (paint: red, thickness: L(6)))
  Box(500, 52, 691, 132)
  T(595, 92, "压缩", sz: 26, fnt: "Arial")

  // 压缩后的红线 → 斜下 → 蓝线
  draw.line(P(691, 92), P(755, 92), P(840, 242), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(840, 242), P(900, 242), stroke: (paint: blue, thickness: L(6.5)))

  // Decompress 箱与测量箱
  Box(900, 212, 1120, 273)
  T(1010, 243, "解压", sz: 26, fnt: "Arial")
  draw.line(P(1120, 242), P(1171, 242), stroke: (paint: blue, thickness: L(6.5)))
  Box(1171, 212, 1311, 323)
  let cx = 1240
  let cy = 316
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 42 * calc.cos(ang), cy - 40 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1240, 306), P(1268, 232), P(1274, 238), close: true, fill: ink, stroke: none)

  // 测量输出 m 粗线
  draw.line(P(1311, 270), P(1366, 270), stroke: (paint: bar, thickness: L(13)))
  T(1388, 242, [$m$], sz: 32)

  // 分界虚线 y=196
  draw.line(P(0, 196), P(W, 196), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
})
