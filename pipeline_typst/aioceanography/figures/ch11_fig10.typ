// =====================================================================
// 图 ch11_fig10 —— 5 个时间窗口的淹没范围（Flood Extent）变化折线图
// 原图 923×1139：每图纵轴 淹没面积（平方千米） ×10⁴，横轴 时间窗口
// 折线按原图逐点量取近似
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 1139
#let wcm = 11.5
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

#let blue = rgb("#1f6fb5")

// 单面板折线图
#let chart(px, py, pw, ph, dates, vals, ymin, ymax, ytick) = {
  let y0 = py + 18; let y1 = py + ph - 22
  let x0 = px + 30; let x1 = px + pw - 6
  rect(x0, y0, x1, y1, fill: white, stroke: 0.6pt)
  // y 轴刻度
  let nt = calc.round((ymax - ymin) / ytick)
  for i in range(int(calc.round(nt)) + 1) {
    let v = ymin + i * ytick
    let y = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
    ln(((x0, y), (x1, y)), stroke: (paint: rgb("#e8e8e8"), thickness: 0.4pt))
    txt(x0 - 4, y, str(calc.round(v * 10) / 10), size: 6pt, anchor: "east")
  }
  txt(px + 6, y0 - 4, [$times 10^4$], size: 6pt)
  draw.content(P(px + 6, (y0 + y1) / 2), anchor: "center", text(size: 7pt, rotate(-90deg, reflow: true)[淹没面积（平方千米）]))
  // x 轴刻度（日期斜排）
  let step = (x1 - x0) / (dates.len() - 1)
  for i in range(dates.len()) {
    let x = x0 + i * step
    ln(((x, y1), (x, y1 - 3)), stroke: 0.5pt)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 5.6pt, rotate(-40deg, reflow: true)[dates.at(i)]))
  }
  txt((x0 + x1) / 2, y1 + 32, [时间窗口], size: 7pt)
  // 折线 + 点
  let pts = ()
  for i in range(vals.len()) {
    let x = x0 + i * step
    let y = y1 - (vals.at(i) - ymin) / (ymax - ymin) * (y1 - y0)
    pts.push((x, y))
  }
  ln(pts, stroke: (paint: blue, thickness: 1.1pt))
  for p in pts { circ(p.at(0), p.at(1), 2.4, fill: blue, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 320
  let ph = 340
  // 面板 1（左上）：2016-06~2016-10
  chart(74, 8, pw, ph, ("20160601", "20160701", "20160801", "20160901", "20161001"), (0.98, 2.41, 1.82, 0.92, 0.61), 0.6, 2.6, 0.2)
  // 面板 2（右上）：2017-06~2017-12
  chart(500, 8, pw, ph, ("20170601", "20170701", "20170702", "20170703", "20170801", "20170802", "20170901", "20170902", "20171001", "20171002", "20171101", "20171102"), (0.78, 1.00, 1.14, 1.92, 1.62, 1.78, 1.16, 0.93, 0.94, 0.88, 0.85, 0.82), 0.6, 2.0, 0.2)
  // 面板 3（左中）：2018-05~2018-11
  chart(74, 386, pw, ph, ("20180501", "20180602", "20180701", "20180702", "20180801", "20180802", "20180901", "20180902", "20181001", "20181002"), (0.98, 1.20, 1.40, 1.93, 2.07, 1.49, 1.39, 1.07, 0.77, 0.76), 0.6, 2.2, 0.2)
  // 面板 4（右中）：2019-05~2019-11
  chart(500, 386, pw, ph, ("20190501", "20190602", "20190701", "20190702", "20190801", "20190802", "20190901", "20190902", "20191001", "20191002"), (0.395, 0.435, 1.14, 1.94, 1.10, 0.895, 0.83, 0.79, 0.68, 0.52), 0.2, 2.0, 0.2)
  // 面板 5（下中）：2020-05~2020-10
  chart(292, 764, pw, ph, ("20200501", "20200602", "20200701", "20200702", "20200801", "20200802", "20200901", "20200902", "20201001", "20201002"), (0.76, 0.94, 1.46, 1.71, 1.58, 1.12, 0.94, 1.15, 0.91, 0.68), 0.6, 1.8, 0.2)
})
