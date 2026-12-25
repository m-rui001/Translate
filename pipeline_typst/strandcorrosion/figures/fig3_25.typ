// 图 3.25 不同视角下的钢筋锈胀损伤分布：a 试验；b 数值模拟（1/4 模型损伤云图与裂缝）
#set page(width: 14cm, height: 7.26cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14, 7.26)

  // 单块体云图绘制函数：block(x, y, w, h, damage, cracks, tag)
  let block(x, y, w, h, cracks: 4, tag: none, seed: 0) = {
    let dx = 0.5
    let dy = 0.4
    // 前面（损伤云图：底部与角部高）
    let nx = 10
    let ny = 10
    for i in range(nx) {
      for j in range(ny) {
        let u = (i + 0.5) / nx   // 0~1 横向
        let v = (j + 0.5) / ny   // 0~1 竖向
        // 底部中央（钢绞线附近）损伤最大，两端与顶部损伤较小
        let d = calc.exp(-((u - 0.5) * 2.2) * ((u - 0.5) * 2.2)) * calc.exp(-(v * 2.4)) * 0.95 + 0.06
        rect((x + i * w / nx, y + j * h / ny), (x + (i + 1) * w / nx, y + (j + 1) * h / ny), fill: jet(d), stroke: none)
      }
    }
    // 顶面
    poly(((x, y + h), (x + dx, y + h + dy), (x + w + dx, y + h + dy), (x + w, y + h)), fill: luma(246), col: ink, th: 0.45pt, close: true)
    // 右侧面
    poly(((x + w, y), (x + w + dx, y + dy), (x + w + dx, y + h + dy), (x + w, y + h)), fill: luma(225), col: ink, th: 0.45pt, close: true)
    // 前面边框
    rect((x, y), (x + w, y + h), stroke: 0.6pt + ink, fill: none)
    // 裂缝
    for k in range(cracks) {
      let cx = x + 0.55 + k * (w - 1.1) / calc.max(1, cracks - 1)
      wavy((cx, y + 0.18), (cx + 0.04, y + h * 0.78), amp: 0.035, n: 7, seed: seed + k, th: 0.6pt)
      wavy((cx + 0.04, y + h * 0.78), (cx + 0.15, y + h * 0.92), amp: 0.03, n: 5, seed: seed + 30 + k, th: 0.55pt)
    }
    if tag != none { lbl(x + w / 2, y - 0.32, tag, size: 7.4pt) }
  }

  // ---------- (a) 试验观测 ----------
  lbl(7.0, 6.82, [(a) 试验结果], size: 9pt)
  // 三个视角：正立面、侧面、底/顶面（斜二测小图）
  block(0.95, 2.45, 3.25, 2.4, cracks: 5, tag: [正立面], seed: 1)
  block(4.95, 2.45, 3.25, 2.4, cracks: 4, tag: [侧面], seed: 11)
  // 第三个：俯视图（矩形带横向裂缝）
  rect((8.95, 2.45), (12.2, 4.85), fill: luma(240), stroke: 0.6pt + ink)
  for k in range(4) {
    let yy = 2.85 + k * 0.52
    wavy((9.15, yy), (12.0, yy + 0.04), amp: 0.03, n: 8, seed: 40 + k, th: 0.6pt)
  }
  lbl(10.57, 2.13, [顶面], size: 7.4pt)

  // ---------- (b) 数值模拟 ----------
  lbl(7.0, 1.42, [(b) 数值模拟], size: 9pt)
  block(0.95, 0.35, 3.25, 2.4, cracks: 5, tag: [正立面], seed: 51)
  block(4.95, 0.35, 3.25, 2.4, cracks: 4, tag: [侧面], seed: 61)
  // 色条
  colorbar(9.35, 0.55, 0.24, 2.0, 0, 1, title: [损伤变量], n: 30, ticks: (0, 0.25, 0.5, 0.75, 1.0), fs: 5.2pt)
})
