// 图 7.3 断裂钢绞线的二次锚固：左 端部锚固区断裂；右 其他区域断裂
#set page(width: 15cm, height: 6.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.2)
  let drawOne(x0, tag, endBreak: true) = {
    let X = x0
    let W = 5.4
    let Y = 2.4
    let H = 1.5
    // 混凝土梁端
    rect((X, Y), (X + W, Y + H), fill: luma(249), stroke: 0.65pt + ink)
    for i in range(18) {
      dot(X + 0.25 + i * 0.29, Y + 0.3 + 0.9 * calc.rem(i, 3) / 2, r: 0.025, fill: luma(150))
    }
    // 钢绞线（断裂后分两段）
    if endBreak {
      // 端部锚固区断裂：断口在锚具附近
      line((X - 0.4, Y + H * 0.45), (X + 1.15, Y + H * 0.45), stroke: 1.35pt + ink)
      line((X + 1.35, Y + H * 0.45), (X + W + 0.15, Y + H * 0.45), stroke: 1.35pt + ink)
      line((X + 1.15, Y + H * 0.45 - 0.12), (X + 1.35, Y + H * 0.45 + 0.12), stroke: 0.7pt + red)
      // 锚具
      rect((X - 0.55, Y + H * 0.45 - 0.16), (X - 0.4, Y + H * 0.45 + 0.16), fill: luma(185), stroke: 0.5pt + ink)
      lbl(X + 1.25, Y + H + 0.42, [断裂], size: 6pt, fill: red)
      arrow((X + 1.25, Y + H + 0.25), (X + 1.25, Y + H * 0.45 + 0.18), col: red, th: 0.55pt)
      // 二次锚固区
      rect((X + 1.3, Y + 0.12), (X + 2.9, Y + H - 0.12), fill: rgb("#f9e2d6"), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
      lbl(X + 2.1, Y + H + 0.42, [二次锚固区], size: 5.8pt, fill: red)
    } else {
      // 其他区域断裂：断口在梁中部
      line((X - 0.4, Y + H * 0.45), (X + 2.65, Y + H * 0.45), stroke: 1.35pt + ink)
      line((X + 2.95, Y + H * 0.45), (X + W + 0.15, Y + H * 0.45), stroke: 1.35pt + ink)
      line((X + 2.65, Y + H * 0.45 - 0.12), (X + 2.95, Y + H * 0.45 + 0.12), stroke: 0.7pt + red)
      rect((X - 0.55, Y + H * 0.45 - 0.16), (X - 0.4, Y + H * 0.45 + 0.16), fill: luma(185), stroke: 0.5pt + ink)
      lbl(X + 2.8, Y + H + 0.42, [断裂], size: 6pt, fill: red)
      arrow((X + 2.8, Y + H + 0.25), (X + 2.8, Y + H * 0.45 + 0.18), col: red, th: 0.55pt)
      // 两侧二次锚固区
      rect((X + 1.1, Y + 0.12), (X + 2.65, Y + H - 0.12), fill: rgb("#f9e2d6"), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
      rect((X + 2.95, Y + 0.12), (X + 4.1, Y + H - 0.12), fill: rgb("#f9e2d6"), stroke: (paint: red, thickness: 0.45pt, dash: "dashed"))
      lbl(X + 3.5, Y + H + 0.42, [二次锚固区], size: 5.8pt, fill: red)
    }
    // 锚固端标注
    lbl(X - 0.55, Y - 0.32, [锚固端], size: 5.6pt)
    lbl(x0 + W / 2, 0.55, [tag], size: 8pt)
  }
  drawOne(1.0, [左：端部锚固区断裂], endBreak: true)
  drawOne(8.3, [右：其他区域断裂], endBreak: false)
})
