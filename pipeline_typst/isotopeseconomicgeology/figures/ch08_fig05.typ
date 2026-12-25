// 图 8.5 封闭/开放体系脱气过程中岩浆与蒸气的氢同位素演化
#import "iso_lib.typ": *
#set page(width: 12cm, height: 12cm * 1170 / 827, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 827
#let H = 1170
#let u = 12cm / W
#let x0 = 150
#let y0 = 60
#let w = 620
#let h = 860
#let X(v) = x0 + v / 2.0 * w
#let Y(v) = y0 + (-20 - v) / 140 * h
#let curve(pts, dash: none, w: 1.3pt) = {
  for i in range(pts.len() - 1) {
    ln(u, X(pts.at(i).at(0)), Y(pts.at(i).at(1)), X(pts.at(i + 1).at(0)), Y(pts.at(i + 1).at(1)), c: black, w: w, dash: dash)
  }
}

#context canvas({
  bg(u, W, H)
  frame(u, x0, y0, w, h, sw: 1.3pt)
  txt(u, 45, y0 + h / 2, [$δ "D"_("SMOW") ("‰")$], size: 12pt, rot: -90deg)
  // 左轴 δD
  for v in range(-160, -19, step: 20) {
    ln(u, x0 - 10, Y(v), x0, Y(v), w: 0.8pt)
    txt(u, x0 - 16, Y(v), str(v), size: 9.5pt, anchor: "east")
  }
  // 上x轴：H2O (%)
  let tl1 = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4", "1.6", "1.8", "2.0")
  for (i, t) in tl1.enumerate() {
    let v = i * 0.2
    ln(u, X(v), y0 + h, X(v), y0 + h - 9, w: 0.9pt)
    txt(u, X(v), y0 + h + 24, t, size: 9.5pt)
  }
  txt(u, x0 + w / 2, y0 + h + 56, [$H_2"O"$ (%)], size: 11.5pt)
  // 下x轴：H2O 剩余分数
  let tl2 = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for (i, t) in tl2.enumerate() {
    let v = i * 0.2
    ln(u, X(v), y0 + h + 92, X(v), y0 + h + 80, w: 0.9pt)
    txt(u, X(v), y0 + h + 108, t, size: 9.5pt)
  }
  txt(u, x0 + w / 2, y0 + h + 146, [$H_2"O"$ 剩余分数], size: 11.5pt)

  // 曲线 a：封闭体系残余岩浆
  curve(((0.00, -71), (0.15, -68), (0.35, -65), (0.65, -61), (1.05, -56.5), (1.5, -52.5), (1.85, -50)))
  // 曲线 c：开放（瑞利）体系残余岩浆
  curve(((0.07, -150), (0.11, -130), (0.18, -105), (0.28, -87), (0.42, -75), (0.60, -67), (0.85, -60), (1.15, -55), (1.5, -51.5), (1.85, -50)))
  // 曲线 d：开放体系接触蒸气
  curve(((0.04, -130), (0.08, -108), (0.15, -86), (0.25, -68), (0.40, -53), (0.62, -43), (0.95, -36.5), (1.4, -32.5), (1.85, -31)), dash: "dashed")
  // 曲线 b：封闭体系接触蒸气
  curve(((0.00, -51), (0.20, -47.5), (0.45, -44), (0.75, -40.5), (1.10, -37), (1.50, -33.5), (1.85, -31)), dash: "dashed")
  // 曲线 e：开放体系累积蒸气
  curve(((0.00, -51), (0.15, -45), (0.35, -39), (0.60, -34), (0.90, -30), (1.30, -27.5), (1.60, -27), (1.85, -27.5)), dash: "dashed")

  // 初始岩浆组成（空心圆）
  dk(u, X(1.85), Y(-50), 12, fill: white, stroke: black, sw: 1.3pt)
  txt(u, X(1.80), Y(-44.5), [初始岩浆组成], size: 10pt, anchor: "east")

  // 曲线与流体/岩浆标注
  txt(u, X(0.32), Y(-73), [a], size: 12pt)
  txt(u, X(0.13), Y(-54), [b], size: 12pt)
  txt(u, X(1.02), Y(-67), [c], size: 12pt)
  txt(u, X(0.95), Y(-47), [d], size: 12pt)
  txt(u, X(0.75), Y(-27.5), [e], size: 12pt)
  txt(u, X(0.44), Y(-55.5), [蒸气], size: 14pt)
  txt(u, X(1.22), Y(-66), [岩浆], size: 14pt)
})
