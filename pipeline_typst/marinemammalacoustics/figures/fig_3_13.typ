// 图 3.13：露脊鲸 upcall、gunshot 等声音频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 959
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 10 个频谱图面板 (a)–(j)，2 列 × 5 行
  let tags = (("(a) 上叫声", 0.5, 2.0), ("(b) 下叫声", 0.2, 1.2), ("(c) 低频单音", 0.1, 0.8), ("(d) 低频长单音", 0.1, 0.6), ("(e) 高", 0.8, 3.0), ("(f) 极高", 1.5, 5.0), ("(g) 脉冲型", 0.2, 1.5), ("(h) 混合型", 0.2, 2.0), ("(i) 喷气", 0.2, 3.0), ("(j) 枪击声", 0.2, 4.0))
  for (k, (tag, f0, f1)) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 395
    let y0 = 42 + row * 178
    sp-panel(P, x0, y0, x0 + 330, y0 + 125, xmin: 0, xmax: 2, ymin: f0, ymax: f1, xt: (0, 1, 2), xl: ("0", "1", "2"), yt: (f0, f1), yl: (str(f0) + "k", str(f1) + "k"), xlab: none, ylab: none, title: tag, streak: 14, fs: 6pt)
    if k == 0 { curve(P, ((x0 + 20, y0 + 100), (x0 + 80, y0 + 40), (x0 + 140, y0 + 30), (x0 + 220, y0 + 45), (x0 + 290, y0 + 95)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 1 { curve(P, ((x0 + 30, y0 + 55), (x0 + 100, y0 + 70), (x0 + 180, y0 + 95), (x0 + 260, y0 + 110)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 2 { ln(P, ((x0 + 20, y0 + 80), (x0 + 300, y0 + 80)), paint: luma(50), thick: 7pt) }
    else if k == 3 { ln(P, ((x0 + 20, y0 + 105), (x0 + 305, y0 + 105)), paint: luma(50), thick: 6pt) }
    else if k == 4 { curve(P, ((x0 + 40, y0 + 90), (x0 + 120, y0 + 50), (x0 + 180, y0 + 40), (x0 + 260, y0 + 60)), n: 8, paint: luma(50), thick: 4pt) }
    else if k == 5 { curve(P, ((x0 + 40, y0 + 95), (x0 + 120, y0 + 30), (x0 + 180, y0 + 45), (x0 + 260, y0 + 80)), n: 8, paint: luma(50), thick: 4pt) }
    else if k == 6 { for j in range(0, 10) { let xx = x0 + 25 + j * 28; ln(P, ((xx, y0 + 30), (xx, y0 + 100)), paint: luma(60), thick: 4pt) } }
    else if k == 7 { curve(P, ((x0 + 25, y0 + 80), (x0 + 100, y0 + 40), (x0 + 170, y0 + 95), (x0 + 250, y0 + 50), (x0 + 300, y0 + 85)), n: 8, paint: luma(50), thick: 4pt) }
    else if k == 8 { for j in range(0, 8) { let xx = x0 + 30 + j * 35; curve(P, ((xx, y0 + 105), (xx + 10, y0 + 30), (xx + 20, y0 + 105)), n: 5, paint: luma(60), thick: 3pt) } }
    else { for j in range(0, 3) { let xx = x0 + 30 + j * 85; curve(P, ((xx, y0 + 100), (xx + 20, y0 + 25), (xx + 40, y0 + 100)), n: 5, paint: luma(55), thick: 4pt) } }
  }
  tx(P, 430, 945, "时间 (s) / 频率 (kHz)", size: 8pt)
})
