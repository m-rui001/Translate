#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
// 表 6.1 年表——CeTZ 重绘（据原书 Table 6.1 Chronology chart）
// 坐标：x 以列为单位，y 以公元前年份为单位（上方为 4000 BC，下方为 7200 BC）
#let cw = 19pt
#let rh = 9.2pt
#let hdr = 30pt
#let gray = rgb(220, 221, 223)
#let green = rgb(210, 231, 198)
#let ink = luma(35)
#let xc(i) = i * cw
#let yd(d) = (7200 - d) / 100 * rh
#let lab(x, y, sz, w, body, weight: "regular", fill: luma(30)) = draw.content(
  (x, y), block(width: w, align(center, text(size: sz, weight: weight, fill: fill, body))), anchor: "center"
)
#let periods = (
  (1, ((4000, 4200, "早期铜石并用"), (4200, 5300, "过渡铜石并用\n切什梅阿里文化"), (5300, 6700, "陶器\n新石器"), (6700, 7200, "前陶\n新石器"))),
  (9, ((4000, 4200, "早期铜石并用"), (4200, 5300, "过渡铜石并用\n切什梅阿里文化"), (5300, 6100, "新石器\n时代晚期"))),
  (17, ((4000, 4800, "无陶\n铜石并用"), (4800, 6300, "新石器\n时代"))),
)
#let horiz = (
  (2, ((4000, 4200, "希萨尔 I"), (4200, 4600, "TC II"), (4600, 5300, "TC I"), (5300, 5800, "晚恰赫马格"), (5800, 6300, "早恰赫马格"), (6300, 6700, "间歇期"), (6700, 7200, "陶器初现"))),
  (10, ((4000, 4200, "锡亚勒克\nIII"), (4200, 4600, "TC II"), (4600, 5300, "TC I"), (5300, 5700, "新石器\n晚期 II"), (5700, 6100, "新石器\n晚期 I"))),
  (18, ((4000, 4600, "阿瑙 Ia"), (4600, 4800, "前阿瑙 Ia（梅阿纳）"), (4800, 5200, "晚杰通"), (5200, 5800, "中杰通"), (5800, 6300, "早杰通"))),
)
#let bars = (
  (3, ((5300, 6400), (6700, 7200))),
  (4, ((5300, 5700),)),
  (5, ((4800, 5900),)),
  (6, ((4900, 5300),)),
  (7, ((4200, 4500), (5300, 6000))),
  (8, ((4200, 4600),)),
  (11, ((5300, 6100),)),
  (12, ((4900, 5900),)),
  (13, ((4000, 5600),)),
  (14, ((4300, 5400),)),
  (15, ((5000, 6100),)),
  (16, ((4800, 5400),)),
  (19, ((5700, 6300),)),
  (20, ((4000, 4600), (4700, 4900), (5600, 6300))),
  (21, ((4800, 5800),)),
  (22, ((4000, 4500),)),
)
#let dashes = (
  (3, (5300,)), (4, (5300,)), (7, (4200,)), (8, (4200,)),
  (11, (6100,)), (13, (5600,)), (14, (4700,)), (15, (5300, 6100)),
  (19, (6300,)), (20, (4300, 5800)), (21, (5200,)), (22, (4500,)),
)
#let headers = (
  "年代\n（公元前）", "时期", "期段",
  "桑格-\n恰赫马格", "卡拉泰汗", "塔佩赫·\n帕赫拉万", "加夫·哈内", "卡莱·汗", "希尔·阿希安",
  "时期", "期段",
  "恰哈尔·\n博内", "锡亚勒克", "切什梅·\n阿里", "扎盖", "易卜拉欣·\n阿巴德", "帕尔迪斯",
  "时期", "期段",
  "杰通", "蒙朱克利·\n特佩", "巴穆", "阿瑙",
)
#let dates = ("4000", "4100", "4200", "4300", "4400", "4500", "4600", "4700", "4800", "4900", "5000", "5100", "5200", "5300", "5400", "5500", "5600", "5700", "5800", "5900", "6000", "6100", "6200", "6300", "6400", "6500", "6700", "6800", "6900", "7000", "7100", "7200")
#block(breakable: false)[
  #tabblock("6.1", [年代学图表], {
    canvas({
      // 灰色底：时期、期段各列
      for ci in (1, 2, 9, 10, 17, 18) {
        draw.rect((xc(ci), 0pt), (xc(ci + 1), 32 * rh), fill: gray, stroke: none)
      }
      // 中部高原 6100 BC 以下、科佩特山 6300 BC 以下的空白灰底
      for ci in range(11, 17) {
        draw.rect((xc(ci), 0pt), (xc(ci + 1), yd(6100)), fill: gray, stroke: none)
      }
      for ci in range(19, 23) {
        draw.rect((xc(ci), 0pt), (xc(ci + 1), yd(6300)), fill: gray, stroke: none)
      }
      // 各遗址的绿色占居时段
      for (ci, rs) in bars {
        for (a, b) in rs {
          draw.rect((xc(ci), yd(b)), (xc(ci + 1), yd(a)), fill: green, stroke: 0.35pt + luma(110))
        }
      }
      // 时期与期段的分格线、文字
      for (ci, segs) in periods {
        for (a, b, t) in segs {
          if b < 7200 {
            let st = if ci == 17 and b == 4800 { (paint: ink, thickness: 0.6pt, dash: (2pt, 2pt)) } else { 0.6pt + ink }
            draw.line((xc(ci), yd(b)), (xc(ci + 1), yd(b)), stroke: st)
          }
          lab(xc(ci) + cw / 2, (yd(a) + yd(b)) / 2, 4.5pt, cw - 2pt, t)
        }
      }
      for (ci, segs) in horiz {
        for (a, b, t) in segs {
          if b < 7200 {
            let dashed = ci == 18 and (b == 4600 or b == 4800)
            let st = if dashed { (paint: ink, thickness: 0.6pt, dash: (2pt, 2pt)) } else { 0.6pt + ink }
            draw.line((xc(ci), yd(b)), (xc(ci + 1), yd(b)), stroke: st)
          }
          lab(xc(ci) + cw / 2, (yd(a) + yd(b)) / 2, 4.4pt, cw - 1.5pt, t)
        }
      }
      // 绿色条内部的虚线分界
      for (ci, ds) in dashes {
        for d in ds {
          draw.line((xc(ci) + 1pt, yd(d)), (xc(ci + 1) - 1pt, yd(d)), stroke: (paint: ink, thickness: 0.55pt, dash: (2pt, 2pt)))
        }
      }
      // 水平年代网格线与数字
      for i in range(1, 32) {
        draw.line((0pt, i * rh), (23 * cw, i * rh), stroke: 0.22pt + luma(150))
      }
      for i in range(32) {
        draw.content((cw / 2, (31.5 - i) * rh), text(size: 4.8pt, fill: ink, dates.at(i)), anchor: "center")
      }
      // 竖向网格线、表头与边框
      for i in range(0, 24) {
        draw.line((i * cw, 0pt), (i * cw, 32 * rh + hdr), stroke: 0.45pt + ink)
      }
      draw.line((0pt, 32 * rh), (23 * cw, 32 * rh), stroke: 0.7pt + ink)
      for (i, h) in headers.enumerate() {
        lab(xc(i) + cw / 2, 32 * rh + hdr / 2, 4.4pt, cw - 1.5pt, h, weight: "bold")
      }
      draw.rect((0pt, 0pt), (23 * cw, 32 * rh + hdr), stroke: 0.7pt + ink)
    })
  })
]
