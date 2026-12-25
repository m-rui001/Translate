// 图 9.7 混凝土应力与裂缝形态预测：(a) PD8；(b) PD4；(c) PD7；(d) PD1
#set page(width: 15.0cm, height: 8.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.0)
  let panel(x0, y0, tag, nm, nCrack, crackRatio) = {
    let W = 6.6
    let H = 0.95
    // 梁
    rect((x0, y0), (x0 + W, y0 + H), fill: luma(248), stroke: 0.55pt + ink)
    // 应力云条带（蓝→红）
    for i in range(12) {
      let c = i / 11
      let yy = y0 + H * (0.1 + 0.8 * c)
      line((x0 + 0.05, yy), (x0 + W - 0.05, yy), stroke: (paint: rgb(c * 88%, (35 + 31 * c) * 1%, (100 - 70 * c) * 1%), thickness: 1.1pt, dash: "solid"))
    }
    // 裂缝（红色，向跨中分布）
    for k in range(nCrack) {
      let cx = x0 + W * (0.16 + k * (0.68 / (nCrack - 1 + 0.001)))
      let hh = H * (0.35 + 0.6 * crackRatio * (0.5 + 0.5 * calc.sin(calc.pi * (k + 0.5) / nCrack)))
      wavy((cx, y0 + H), (cx + 0.02, y0 + H - hh), amp: 0.012, n: 4, seed: k, th: 0.55pt, col: red)
    }
    lbl(x0 + W / 2, y0 + H + 0.3, [(#tag) #nm], size: 6.6pt)
    lbl(x0 + W / 2, y0 - 0.25, [混凝土应力与裂缝形态], size: 5.4pt)
  }
  panel(0.8, 5.95, "a", "PD8", 9, 0.5)
  panel(8.2, 5.95, "b", "PD4", 9, 0.7)
  panel(0.8, 2.85, "c", "PD7", 5, 0.85)
  panel(8.2, 2.85, "d", "PD1", 3, 1.0)
  // 色标
  for i in range(10) {
    let c = i / 9
    rect((6.4 + i * 0.22, 0.9), (6.4 + i * 0.22 + 0.22, 1.15), fill: rgb(c * 88%, (35 + 31 * c) * 1%, (100 - 70 * c) * 1%), stroke: none)
  }
  lbl(6.4, 0.65, [应力低], size: 5.4pt)
  lbl(8.55, 0.65, [应力高], size: 5.4pt)
})
