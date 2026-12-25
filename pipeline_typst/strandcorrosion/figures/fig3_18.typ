// 图 3.18 试验值与预测值对比（裂缝宽度/腐蚀损失相关散点，含 y=x 参考线）
#set page(width: 12.2cm, height: 10.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.2, 10.7)
  // 两个子图：a 裂缝宽度；b 腐蚀损失（三维数值模型与试验对比）
  let mk(x0, tag, xl, yl, xmax, ymax, pts, kind) = {
    let m = mapper(x0, 1.05, 4.55, 7.55, (0, xmax), (0, ymax))
    axes(x0, 1.05, 4.55, 7.55, xr: (0, xmax), yr: (0, ymax), xt: if xmax == 1.2 { (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2) } else { (0, 1, 2, 3, 4, 5) },
         yt: if ymax == 1.2 { (0, 0.2, 0.4, 0.6, 0.8, 1.0, 1.2) } else { (0, 1, 2, 3, 4, 5) },
         xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)),
         xl: xl, yl: yl, fs: 6.2pt, yl-pos: (x0 - 0.55, 4.8))
    // 1:1 参考线
    let L = calc.min(xmax, ymax)
    line(m(0, 0), m(L, L), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
    // 散点
    for p in pts {
      let (x, y) = m(p.at(0), p.at(1))
      if kind == "circle" { circle((x, y), radius: 0.06, fill: white, stroke: 0.75pt + ink) }
      else { tri(x, y, s: 0.065, fill: white, stroke: 0.75pt + ink) }
    }
    lbl(x0 + 2.27, 0.05, [(#tag)], size: 9.5pt)
  }
  // a: 试验裂缝宽度（%）与数值预测（%）—— 近似对角线分布
  mk(0.95, "a", [试验值（裂缝宽度 / mm）], [预测值（裂缝宽度 / mm）], 1.2, 1.2,
     ((0.05, 0.10), (0.12, 0.16), (0.18, 0.22), (0.25, 0.3), (0.3, 0.26), (0.36, 0.4), (0.42, 0.48), (0.48, 0.42), (0.55, 0.58), (0.62, 0.7),
      (0.7, 0.66), (0.78, 0.8), (0.85, 0.9), (0.92, 0.82), (1.0, 1.02), (1.08, 1.08)), "circle")
  // b: 试验与预测腐蚀损失（%）
  mk(6.95, "b", [试验值（腐蚀损失 / %）], [预测值（腐蚀损失 / %）], 5, 5,
     ((0.2, 0.3), (0.4, 0.5), (0.7, 0.6), (0.9, 1.1), (1.2, 1.0), (1.5, 1.8), (1.8, 1.6), (2.1, 2.3), (2.4, 2.2), (2.7, 2.9), (3.0, 2.8),
      (3.3, 3.5), (3.6, 3.4), (3.9, 4.1), (4.2, 4.0), (4.5, 4.6)), "tri")
  // 图例（左下角）
  circle((2.0, 9.9), radius: 0.06, fill: white, stroke: 0.75pt + ink)
  lbl(2.15, 9.9, [试验/数值对比点], anchor: "west", size: 7pt)
  line((2.0, 9.5), (2.6, 9.5), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  lbl(2.7, 9.5, [1:1 参考线], anchor: "west", size: 7pt)
})
