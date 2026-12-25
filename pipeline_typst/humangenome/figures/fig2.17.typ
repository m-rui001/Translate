// 图 2.17 —— 两个样本合并时间的累积分布
// 原书图 2.17：P(T ≤ t) = 1 - exp(-t/(2N))，N = 20 000；中位合并时间约 1.4N，均值 2N。
// 说明：原提取的 fig2.17.png 误截为 N_e 脚注英文文字，这里按图注与正文语义重绘为曲线图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, dblue, st
#let W = 900
#let H = 560
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标区域
  let x0 = 120
  let x1 = 830
  let y0 = 470
  let y1 = 75
  let tmax = 6.0
  let sx(t) = x0 + t / tmax * (x1 - x0)
  let sy(p) = y0 - p * (y0 - y1)
  // 网格（横向浅灰辅助线）
  for p in (0.25, 0.5, 0.75, 1.0) {
    ln((x0, sy(p)), (x1, sy(p)), stroke: st(lgray, 0.45pt))
  }
  // 坐标轴
  ln((x0, y0), (x1, y0), stroke: st(ink, 1.0pt))
  ln((x0, y0), (x0, y1 - 10), stroke: st(ink, 1.0pt))
  // y 轴刻度与标签
  for (p, lab) in ((0.0, "0"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.0, "1.00")) {
    ln((x0 - 7, sy(p)), (x0, sy(p)), stroke: st(ink, 0.8pt))
    txt(x0 - 12, sy(p), lab, size: 8pt, anchor: "east")
  }
  // x 轴刻度：0、2N、4N、6N，另加 1.4N 中位数刻度
  for (t, lab) in ((0.0, "0"), (2.0, "2N"), (4.0, "4N"), (6.0, "6N")) {
    ln((sx(t), y0), (sx(t), y0 + 7), stroke: st(ink, 0.8pt))
    txt(sx(t), y0 + 24, lab, size: 8pt)
  }
  ln((sx(1.4), y0), (sx(1.4), y0 + 7), stroke: st(dblue, 0.9pt))
  txt(sx(1.4), y0 + 46, "1.4N", size: 8pt, fill: dblue)
  // 轴标题
  draw.content(P(36, (y0 + y1) / 2), anchor: "center", rotate(-90deg, reflow: true,
    text(size: 9.5pt)[两个样本在最近 t 代内合并的概率]))
  txt((x0 + x1) / 2, y0 + 80, "距今世代数 t（以 N 为单位）", size: 9.5pt)
  // 累积分布曲线 P(T ≤ t) = 1 - e^(-t/2N)
  let pts = ()
  for i in range(0, 121) {
    let t = i / 120 * tmax
    pts.push((sx(t), sy(1 - calc.exp(-t / 2))))
  }
  pl(pts, stroke: st(dblue, 1.8pt))
  // 中位数辅助虚线：t = 1.4N, P = 0.5
  let xm = sx(1.4)
  let ym = sy(0.5)
  ln((x0, ym), (xm, ym), stroke: st(gray, 0.9pt, dash: (4pt, 4pt)))
  ln((xm, y0), (xm, ym), stroke: st(gray, 0.9pt, dash: (4pt, 4pt)))
  // 均值辅助线：t = 2N, P = 0.632
  let x2 = sx(2.0)
  let y2 = sy(0.632)
  ln((x2, y0), (x2, y2), stroke: st(gray, 0.8pt, dash: (2pt, 4pt)))
  // 标注
  txt(x0 + 16, sy(0.5) - 16, "50%", size: 8.5pt, fill: ink, anchor: "west")
  txt(x2 + 10, y2 - 14, "均值 = 2N", size: 8.5pt, anchor: "west")
  txt(x1 - 4, 44, [P(T ≤ t) = 1 − e#super[−t / (2N)]], size: 9.5pt, anchor: "east")
})
