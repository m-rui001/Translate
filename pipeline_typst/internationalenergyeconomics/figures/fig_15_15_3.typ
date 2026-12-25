// ============================================================
// 图 15.3：不同电价下电转 X 技术年运行小时数与边际收益
// 原图 884×355 px；左右两幅折线图（电价 0 与 30 €/MWh）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.43cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 884
#let H = 355

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let grey = rgb("#a6a6a6")
  let blu = rgb("#2e75b6")
  let yel = rgb("#ffc000")
  let grn = rgb("#2e9e4a")

  let panel(x0, title, pgas, pheat, pveh, pliq) = {
    let x1 = x0 + 350.0
    let y0 = 236.0
    let y1 = 26.0
    let ky = (y0 - y1) / 120.0
    let Y(v) = y0 - (v + 60) * ky
    let X(hr) = x0 + hr * (x1 - x0) / 8000.0
    // y 轴 -60..60，每 20
    for v in (-60, -40, -20, 0, 20, 40, 60) {
      let y = Y(v)
      seg(x0, y, x1, y, col: rgb("#ebebeb"), w: 0.5pt)
      txt(x0 - 8, y, str(v), size: 6.8pt, fill: ink, anchor: "east")
    }
    seg(x0, y0, x1, y0, col: ink, w: 0.8pt)
    seg(x0, y1, x0, y0, col: ink, w: 0.8pt)
    // 0 线（黑色虚线）
    seg(x0, Y(0), x1, Y(0), col: ink, w: 1.8pt, dash: "dashed")
    // x 轴 0..8000，每 1000
    for i in range(0, 9) {
      let x = X(i * 1000)
      txt(x, y0 + 12, str(i * 1000), size: 6.8pt, fill: ink)
    }
    rtxt(x0 - 44, 132, "边际收益（欧元/兆瓦时）", size: 7.4pt, fill: ink, weight: "bold")
    txt((x0 + x1) / 2, y0 + 28, "年运行小时数", size: 7.6pt, fill: ink, weight: "bold")
    // 电价标签框
    rect(x0 + 170, 168, 170, 26, fill: white, stroke: (paint: rgb("#d0d0d0"), thickness: 0.7pt))
    txt(x0 + 255, 181, title, size: 7.6pt, fill: ink)
    // 曲线
    pline(pgas.map(p => (X(p.at(0)), Y(p.at(1)))), col: grey, w: 1.8pt)
    pline(pheat.map(p => (X(p.at(0)), Y(p.at(1)))), col: blu, w: 1.8pt)
    pline(pveh.map(p => (X(p.at(0)), Y(p.at(1)))), col: yel, w: 1.8pt)
    pline(pliq.map(p => (X(p.at(0)), Y(p.at(1)))), col: grn, w: 1.8pt)
  }

  panel(62, "电价 0 欧元/兆瓦时",
    ((600, 0), (1000, 0), (2000, 17), (3000, 24), (4000, 30), (5000, 32), (6000, 34), (7000, 35.5), (8000, 36.5)),
    ((1000, 41), (2000, 43), (3000, 43.5)),
    ((1000, 28), (2000, 40), (3000, 45), (4000, 48), (5000, 50), (6000, 51), (7000, 51), (8000, 51)),
    ((1000, -14), (2000, 14), (3000, 23), (4000, 28), (5000, 30), (6000, 33), (7000, 35), (8000, 36)))
  panel(494, "电价 30 欧元/兆瓦时",
    ((600, 0), (1000, 1), (2000, -4), (3000, 0), (4000, 3), (5000, 5), (6000, 6), (7000, 7), (8000, 7.5)),
    ((1000, 11), (2000, 14), (3000, 15)),
    ((1000, -2), (2000, 13), (3000, 16), (4000, 18), (5000, 19), (6000, 20), (7000, 20.5), (8000, 21)),
    ((1000, -42), (2000, -10), (3000, -2), (4000, 2), (5000, 4), (6000, 5), (7000, 6), (8000, 7)))

  // 共享图例
  seg(150, 330, 195, 330, col: grey, w: 1.8pt)
  txt(202, 330, "电转气", size: 7.4pt, fill: ink, anchor: "west")
  seg(310, 330, 355, 330, col: blu, w: 1.8pt)
  txt(362, 330, "电转热", size: 7.4pt, fill: ink, anchor: "west")
  seg(470, 330, 515, 330, col: yel, w: 1.8pt)
  txt(522, 330, "电转交通", size: 7.4pt, fill: ink, anchor: "west")
  seg(644, 330, 689, 330, col: grn, w: 1.8pt)
  txt(696, 330, "电转液", size: 7.4pt, fill: ink, anchor: "west")
})
