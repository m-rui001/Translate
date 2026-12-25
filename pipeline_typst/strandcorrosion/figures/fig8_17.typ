// 图 8.17 加速锈蚀系统及加载—卸载试验装置（单位：mm）：梁置于不锈钢铁板槽内
#set page(width: 15.0cm, height: 5.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 5.7)

  // ---------- 反力架与加载系统 ----------
  // 槽体
  let X = 1.4
  let W = 10.0
  let Y = 2.35
  let H = 1.15
  rect((X, Y), (X + W, Y + H), fill: rgb("#d8ecf8"), stroke: 0.7pt + ink)
  rect((X + 0.35, Y + 0.1), (X + W - 0.35, Y + H - 0.1), fill: luma(240), stroke: 0.55pt + ink)
  lbl(X + W / 2, Y + H - 0.32, [5% 盐水溶液], size: 6.2pt, fill: blue)
  // 不锈钢铁板
  rect((X + 0.3, Y + 0.06), (X + W - 0.3, Y + H - 0.06), fill: none, stroke: 0.65pt + luma(120))
  lbl(X + W / 2, Y - 0.32, [不锈钢板], size: 6.2pt)
  lbl(X + W - 1.5, Y + 0.3, [腐蚀槽], size: 6.2pt)
  lbl(X + 1.5, Y + 0.3, [腐蚀槽], size: 6.2pt)
  // 梁（槽内）
  line((X + 0.2, Y + 0.55), (X + W - 0.2, Y + 0.55), stroke: 1.4pt + ink)
  // 端部直流电源夹
  line((X, Y + H + 0.35), (X + W, Y + H + 0.35), stroke: (paint: red, thickness: 0.55pt, dash: "dashed"))
  lbl(X + W - 0.6, Y + H + 0.5, [直流电], size: 6.0pt)
  // 分配梁与荷载传感器（顶部）
  let cx = X + W / 2 - 1.8
  line((cx, Y + H + 0.9), (cx + 3.6, Y + H + 0.9), stroke: 1.6pt + blue)
  for xx in (cx, cx + 1.2, cx + 2.4, cx + 3.6) { line((xx, Y + H + 0.55), (xx, Y + H + 0.9), stroke: 1.1pt + blue) }
  // 千斤顶
  rect((cx + 1.5, Y + H + 0.9), (cx + 2.1, Y + H + 1.35), fill: luma(215), stroke: 0.65pt + ink)
  lbl(cx + 1.8, Y + H + 1.55, [荷载传感器], size: 6.4pt)
  lbl(cx + 3.75, Y + H + 0.42, [钢分配梁], size: 6.4pt)
  // 支座
  for xx in (X + 0.45, X + W - 0.45) { tri(xx, Y - 0.2, s: 0.28, fill: white, stroke: 0.55pt + ink) }
  // 尺寸：100 | 400 | 600 | 600 | 400 | 100（总 2200）
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.07), (x1, y + 0.07), stroke: 0.42pt + ink)
    line((x2, y - 0.07), (x2, y + 0.07), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.12, txt, size: 5.6pt)
  }
  let vals = (100, 400, 600, 600, 400, 100)
  let xx = X
  for v in vals {
    let nx = xx + v / 2200 * W
    dim(xx, nx, 1.15, str(v))
    xx = nx
  }
  dim(X, X + W, 0.65, [2200])
})
