// 图 8.3 D 组灌浆条件（单位：cm）：五种梁沿梁长的灌浆区段与观测截面
#set page(width: 15.0cm, height: 10.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 10.2)
  let drawBeam(y, tag, desc, filled) = {
    let X = 2.1
    let W = 10.4
    let H = 0.62
    // 梁轮廓（混凝土为浅灰，灌浆为绿）
    rect((X, y), (X + W, y + H), fill: white, stroke: 0.55pt + ink)
    // 顶部普通钢筋与底部波纹管/钢绞线
    line((X, y + H - 0.12), (X + W, y + H - 0.12), stroke: 0.55pt + ink)
    line((X, y + H * 0.42), (X + W, y + H * 0.42), stroke: 1.5pt + luma(170))
    line((X, y + H * 0.42), (X + W, y + H * 0.42), stroke: 0.6pt + ink)
    // 灌浆区域
    for (a, b) in filled {
      rect((X + a / 180 * W, y + 0.02), (X + b / 180 * W, y + H - 0.02), fill: rgb("#b8dfc4"), stroke: none)
      line((X + a / 180 * W, y + H * 0.42), (X + b / 180 * W, y + H * 0.42), stroke: 0.55pt + green)
    }
    rect((X, y), (X + W, y + H), stroke: 0.55pt + ink, fill: none)
    // 未灌浆标注
    lbl(X + W / 2, y + H + 0.18, desc, size: 6.2pt)
    lbl(X + W / 2, y - 0.25, tag, size: 7pt)
    // 观测截面
    for (pos, s) in ((0.4, "A"), (0.5, "A")) {
      line((X + pos * W, y - 0.1), (X + pos * W, y + H + 0.1), stroke: (paint: ink, thickness: 0.45pt, dash: "dash-dotted"))
    }
    // 端部锚具
    rect((X - 0.22, y + H * 0.42 - 0.08), (X, y + H * 0.42 + 0.08), fill: luma(180), stroke: 0.4pt + ink)
    rect((X + W, y + H * 0.42 - 0.08), (X + W + 0.22, y + H * 0.42 + 0.08), fill: luma(180), stroke: 0.4pt + ink)
  }
  // (a) D1：全灌浆
  drawBeam(8.5, [(a) D1：全跨灌浆], [全跨灌浆], ((0, 180),))
  // (b) D2：不灌浆
  drawBeam(6.6, [(b) D2：全跨未灌浆], [全跨未灌浆], ())
  // (c) D3：半个截面灌浆（管道下部）
  drawBeam(4.7, [(c) D3：管道半截面灌浆], [管道半截面灌浆], ((0, 180),))
  rect((2.1, 4.85), (12.5, 5.05), fill: rgb("#b8dfc4"), stroke: none)
  // (d) D4：半跨灌浆
  drawBeam(2.8, [(d) D4：半跨灌浆、半跨未灌浆], [半跨灌浆、半跨未灌浆], ((0, 90),))
  // (e) D5：跨中区不灌浆
  drawBeam(0.9, [(e) D5：跨中区未灌浆], [跨中区未灌浆], ((0, 55), (125, 180)))
  // 图例
  rect((10.0, 9.45), (10.15, 9.6), fill: rgb("#b8dfc4"), stroke: 0.4pt + green)
  content((10.25, 9.52), anchor: "west", text(size: 6pt, [已灌浆]))
  rect((11.1, 9.45), (11.25, 9.6), fill: white, stroke: 0.4pt + ink)
  content((11.35, 9.52), anchor: "west", text(size: 6pt, [未灌浆]))
  // 长度尺寸
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.4pt + ink)
    lbl((x1 + x2) / 2, y + 0.12, txt, size: 5.4pt)
  }
  dim(2.1, 2.1 + 10.4, 0.32, [180])
})
