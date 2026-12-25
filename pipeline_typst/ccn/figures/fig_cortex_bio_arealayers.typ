// 皮层不同区域的层柱结构示意：A-D 四个区域、层号 1-6、比例尺 500 μm
#set page(width: 13.5cm, height: 13.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let W = 928
#let H = 898
#let K = kit(W, H, wcm: 13.5)
#let (P, txt, rect, ln, circle, dash, curve) = (K.P, K.txt, K.rect, K.ln, K.circle, K.dash, K.curve)
// 一列皮层条带：上面皮层表面，内部按层密度点绘
#let column(x, title, layers, w: 70) = {
  txt(x + w / 2, 26, title, size: 9pt)
  rect(x, 40, x + w, 720, fill: rgb("#fafafa"), stroke: st(lgray, 0.6pt))
  // 层边界虚线
  for (lbl, y0, y1) in layers {
    txt(x - 8, (y0 + y1) / 2, lbl, size: 6pt, anchor: "end")
    if y0 > 40 { dash((x, y0), (x + w, y0), col: lgray, d: (2pt, 2pt)) }
    // 点密度：越浅层越稀疏，按层内确定性伪随机布点
    let n = int((w * (y1 - y0)) / 22)
    for k in range(n) {
      let px = x + 4 + (calc.rem(k * 37, w - 8))
      let py = y0 + 4 + (calc.rem(k * 53, int(y1 - y0 - 8)))
      circle(px, py, 1.2, fill: rgb("#333333"), stroke: none)
    }
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // A: V1 型（第 4 层密、2/3 层疏）
  column(80, [A], (("1", 40, 90), ("2", 90, 150), ("3", 150, 270), ("4a", 270, 310), ("4b", 310, 380), ("4c", 380, 470), ("5", 470, 580), ("6", 580, 720)))
  // B
  column(260, [B], (("1", 40, 100), ("2", 100, 180), ("3", 180, 320), ("4", 320, 460), ("5", 460, 590), ("6", 590, 720)))
  // C
  column(450, [C], (("1", 40, 110), ("2", 110, 200), ("3", 200, 340), ("4", 340, 480), ("5", 480, 600), ("6", 600, 720)))
  // D
  column(640, [D], (("1", 40, 90), ("2", 90, 160), ("3", 160, 300), ("4", 300, 440), ("5", 440, 570), ("6", 570, 720)))
  // 左下角脑侧视小图与 A-D 定位
  curve(((80, 830), (100, 780), (170, 760), (260, 770), (300, 810), (270, 850), (200, 870), (120, 865)), stroke: st(ink, 1.2pt), close: true)
  for (lbl, px, py) in (("A", 110, 790), ("B", 150, 778), ("C", 200, 772), ("D", 260, 800)) { txt(px, py, lbl, size: 6pt) }
  // 比例尺
  ln((430, 850), (630, 850), stroke: st(ink, 1.4pt))
  txt(530, 870, [500 μm], size: 8pt)
})
