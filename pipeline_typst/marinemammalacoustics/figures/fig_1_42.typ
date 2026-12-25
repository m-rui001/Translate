// 图 1.42：三种剖面和三个频率下的声速剖面及相应噪声级
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1112
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 3 行 × 2 列：(a) 等声速，(b) 向下折射，(c) 向上折射（表面声道）
  let rows = ((yt: 40, tag: "(a) 等声速"), (yt: 400, tag: "(b) 向下折射"), (yt: 760, tag: "(c) 向上折射（表面声道）"))
  for (ri, rw) in rows.enumerate() {
    let yt = rw.yt
    let yb = yt + 260
    // 左侧声速剖面
    box(P, 120, yt, 350, yb, fill: white, stroke: luma(40), sw: 0.7pt)
    tx(P, 135, yt - 10, rw.tag, size: 9pt, anchor: "west")
    for k in range(0, 5) {
      let yy = yt + k / 4 * 260
      tx(P, 112, yy, str(k * 500), size: 7pt, anchor: "east")
    }
    tx(P, 55, yt + 130, "深度 (m)", size: 8pt, rot: -90deg)
    tx(P, 235, yb + 34, "声速 (m/s)", size: 8pt)
    // 剖面曲线（三种不同折射形态）
    let sp = if ri == 0 {
      ((150, yt), (152, yb))
    } else if ri == 1 {
      ((156, yt), (152, yt + 50), (145, yt + 110), (136, yt + 180), (128, yb))
    } else {
      ((150, yt), (136, yt + 18), (126, yt + 60), (132, yt + 100), (144, yt + 150), (158, yt + 200), (170, yb))
    }
    curve(P, sp, n: 8, paint: rgb("#1f4e9c"), thick: 1.5pt)
    // 右侧噪声级 vs 频率（三个频率曲线）
    box(P, 430, yt, 1080, yb, fill: white, stroke: luma(40), sw: 0.7pt)
    for k in range(0, 5) {
      let yy = yt + k / 4 * 260
      ln(P, ((430, yy), (422, yy)), thick: 0.6pt)
      tx(P, 415, yy, str(90 - k * 5), size: 7pt, anchor: "east")
    }
    for (k, f) in enumerate(("10", "100", "1000")) {
      let xx = 430 + (k + 1) / 4 * 650
      ln(P, ((xx, yb), (xx, yb + 6)), thick: 0.6pt)
      tx(P, xx, yb + 22, f, size: 7pt)
    }
    tx(P, 755, yb + 44, "频率 (Hz)", size: 8pt)
    tx(P, 395, yt + 130, "噪声级 (dB)", size: 8pt, rot: -90deg)
    // 3 条噪声曲线（低频高、随频率下降；不同剖面形状略异）
    for item in ((0, rgb("#1f4e9c")), (1, rgb("#c0392b")), (2, rgb("#2e8b57"))) {
      let (ki, col) = item
      let bump = if ri == 0 { 0 } else if ri == 1 { -4 } else { 3 }
      let pts = ((440, yt + 45 + ki * 22 + bump), (540, yt + 70 + ki * 20), (700, yt + 95 + ki * 18 + bump), (850, yt + 130 + ki * 16), (1000, yt + 170 + ki * 14), (1070, yt + 195 + ki * 12))
      curve(P, pts, n: 8, paint: col, thick: 1.2pt)
    }
  }
})
