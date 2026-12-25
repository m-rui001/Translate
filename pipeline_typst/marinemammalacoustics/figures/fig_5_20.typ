// 图 5.20：雄性南美海狮叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 829
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上排 a–e，下排 f–j
  let tags = ("a", "b", "c", "d", "e", "f", "g", "h", "i", "j")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 5)
    let row = calc.floor(k / 5)
    let x0 = 80 + col * 205
    let y0 = 45 + row * 360
    sp-panel(P, x0, y0, x0 + 190, y0 + 300, xmin: 0, xmax: 8, ymin: 0, ymax: 2, xt: (), yt: (0, 1, 2), yl: ("0", "1", "2"), xlab: if row == 1 { "时间 (s)" } else { none }, ylab: if col == 0 { "频率 (kHz)" } else { none }, gray: true, streak: 16, fs: 5pt)
    tx(P, x0 + 90, y0 - 10, tag, size: 7pt)
    if k < 4 { curve(P, ((x0 + 20, y0 + 250), (x0 + 60, y0 + 230), (x0 + 110, y0 + 240), (x0 + 150, y0 + 220)), n: 8, paint: luma(55), thick: 4pt) }
    else if k < 7 { for j in range(0, 4) { let xx = x0 + 30 + j * 35; ln(P, ((xx, y0 + 280), (xx, y0 + 80)), paint: luma(60), thick: 2.5pt) } }
    else if k < 9 { for j in range(0, 4) { let xx = x0 + 25 + j * 40; ln(P, ((xx, y0 + 290), (xx, y0 + 60)), paint: luma(55), thick: 3pt) } }
    else { curve(P, ((x0 + 25, y0 + 280), (x0 + 80, y0 + 200), (x0 + 130, y0 + 180), (x0 + 160, y0 + 260)), n: 8, paint: luma(55), thick: 4pt) }
  }
})
