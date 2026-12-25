// 图 9.8 黏结力不同转移状态：(a) 转移前；(b) 转移后（后张/先张构件）
#set page(width: 14.5cm, height: 5.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 5.2)
  let draw(x0, y0, tag, post: true) = {
    let W = 5.3
    let H = 0.95
    // 混凝土
    rect((x0, y0), (x0 + W, y0 + H), fill: luma(246), stroke: 0.55pt + ink)
    // 钢绞线
    line((x0 - 0.3, y0 + H * 0.45), (x0 + W + 0.3, y0 + H * 0.45), stroke: 1.1pt + ink)
    // 过渡区（有效黏结段）
    rect((x0 + 0.5, y0 + H * 0.3), (x0 + W - 0.5, y0 + H * 0.6), fill: rgb("#f7d9ce"), stroke: none)
    // 滑移区
    rect((x0 + W - 1.5, y0 + 0.05), (x0 + W - 0.05, y0 + H - 0.05), fill: rgb("#dbe8f5"), stroke: (paint: blue, thickness: 0.45pt, dash: "dashed"))
    // 箭头：有效黏结力/滑移阻力
    if post {
      arrow((x0 + 0.15, y0 + H * 0.45), (x0 + 1.6, y0 + H * 0.45), th: 0.65pt, col: red)
      arrow((x0 + W - 0.15, y0 + H * 0.75), (x0 + W - 1.4, y0 + H * 0.75), th: 0.65pt, col: blue)
    } else {
      arrow((x0 + 0.35, y0 + H * 0.45), (x0 + 2.2, y0 + H * 0.45), th: 0.65pt, col: red)
      arrow((x0 + W - 0.3, y0 + H * 0.75), (x0 + W - 2.0, y0 + H * 0.75), th: 0.65pt, col: blue)
    }
    // 标注
    lbl(x0 + W * 0.45, y0 + H + 0.28, [有效黏结], size: 5.6pt)
    lbl(x0 + W - 0.8, y0 + H + 0.28, [滑移区], size: 5.6pt)
    lbl(x0 + W * 0.45, y0 + H * 0.78, if post { [后张构件] } else { [先张构件] }, size: 5.8pt)
    lbl(x0 + 0.45, y0 - 0.25, [锚固区], size: 5.4pt)
    lbl(x0 + W * 0.5, y0 - 0.62, [(#tag)], size: 6.6pt)
  }
  draw(0.8, 3.05, "a")
  draw(8.1, 3.05, "b")
})
