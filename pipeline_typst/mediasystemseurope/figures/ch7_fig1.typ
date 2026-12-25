// 图 7.1 年度报纸销售量（百万份）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 581
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.90cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (54, 97, 1136, 510)

#let ygrid = (97.0, 179.6, 262.2, 344.8, 427.4, 510.0)
#let ylabels = ("2250", "1800", "1350", "900", "450", "0")
#let xticks = ((75.0, "1990"), (340.0, "1995"), (605.0, "2000"), (871.0, "2005"), (1137.0, "2009"))

// 克罗地亚 曲线像素坐标
#let d-c7 = (
    (340, 479.0), (605, 482.4), (871, 490.6), (1137, 474.5),
)
// Czech Rep. 曲线像素坐标
#let d-or7 = (
    (75, 280.5), (340, 346.5), (605, 407.5), (871, 412.0),
    (1137, 427.0),
)
// 爱沙尼亚 曲线像素坐标
#let d-grey = (
    (75, 465.0), (340, 497.0), (605, 221.0), (871, 262.0),
    (1137, 498.5),
)
// 匈牙利 曲线像素坐标
#let d-yellow = (
    (340, 386.5), (605, 420.5), (871, 428.5), (1137, 440.5),
)
// 拉脱维亚 曲线像素坐标
#let d-nv7 = (
    (605, 503.0), (871, 502.0),
)
// 立陶宛 曲线像素坐标
#let d-gr7 = (
    (605, 466.5),
)
// 波兰 曲线像素坐标
#let d-pol7 = (
    (340, 184.0), (605, 354.5), (871, 362.0), (1137, 381.5),
)
// 斯洛伐克 曲线像素坐标
#let d-svk7 = (
    (75, 430.0), (340, 449.5), (605, 484.5), (871, 484.5),
    (1137, 424.0),
)

#canvas({
  let cols = (
    c7: rgb("#4d8fc9"),
    or7: rgb("#e77931"),
    grey: rgb("#bbbbbb"),
    yellow: rgb("#f6bb03"),
    nv7: rgb("#3b65ad"),
    gr7: rgb("#69a749"),
    pol7: rgb("#669ed1"),
    svk7: rgb("#e88544"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 524)
  // 曲线
  series(u, d-c7, cols.c7, width: 1.8pt, smooth: false, mark: none)
  series(u, d-or7, cols.or7, width: 1.8pt, smooth: false, mark: none)
  series(u, d-grey, cols.grey, width: 1.8pt, smooth: false, mark: none)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false, mark: none)
  series(u, d-nv7, cols.nv7, width: 1.8pt, smooth: false, mark: none)
  series(u, d-gr7, cols.gr7, width: 1.8pt, smooth: false, mark: none)
  series(u, d-pol7, cols.pol7, width: 1.8pt, smooth: false, mark: none)
  series(u, d-svk7, cols.svk7, width: 1.8pt, smooth: false, mark: none)
  // 克罗地亚 数据点标记
  let mc7 = ((340, 479.0), (605, 482.4), (871, 490.6), (1137, 474.5))
  for q in mc7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.c7, stroke: none) }
  // Czech Rep. 数据点标记
  let mor7 = ((75, 280.5), (340, 346.5), (605, 407.5), (871, 412.0), (1137, 427.0))
  for q in mor7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.or7, stroke: none) }
  // 爱沙尼亚 数据点标记
  let mgrey = ((75, 465.0), (340, 497.0), (605, 221.0), (871, 262.0), (1137, 498.5))
  for q in mgrey { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.grey, stroke: none) }
  // 匈牙利 数据点标记
  let myellow = ((340, 386.5), (605, 420.5), (871, 428.5), (1137, 440.5))
  for q in myellow { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.yellow, stroke: none) }
  // 拉脱维亚 数据点标记
  let mnv7 = ((605, 503.0), (871, 502.0))
  for q in mnv7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.nv7, stroke: none) }
  // 立陶宛 数据点标记
  let mgr7 = ((605, 466.5),)
  for q in mgr7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.gr7, stroke: none) }
  // 波兰 数据点标记
  let mpol7 = ((340, 184.0), (605, 354.5), (871, 362.0), (1137, 381.5))
  for q in mpol7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.pol7, stroke: none) }
  // 斯洛伐克 数据点标记
  let msvk7 = ((75, 430.0), (340, 449.5), (605, 484.5), (871, 484.5), (1137, 424.0))
  for q in msvk7 { draw.circle(p(q.at(0), q.at(1), u), radius: 5.2 * u, fill: cols.svk7, stroke: none) }
  // 图例
  legend-line(u, (
    (197, 20, 45, rgb("#4d8fc9"), "克罗地亚"),
    (390, 20, 45, rgb("#e77931"), "Czech Rep."),
    (590, 20, 45, rgb("#bbbbbb"), "爱沙尼亚"),
    (775, 20, 45, rgb("#f6bb03"), "匈牙利"),
    (197, 60, 45, rgb("#3b65ad"), "拉脱维亚"),
    (390, 60, 45, rgb("#69a749"), "立陶宛"),
    (590, 60, 45, rgb("#669ed1"), "波兰"),
    (775, 60, 45, rgb("#e88544"), "斯洛伐克"),
  ), size: 24)
})
