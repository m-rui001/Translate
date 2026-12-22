// 插图函数
#import "template.typ": *

// ---------------- 图 1.1 技术赋能的关系模型 ----------------
#let fig-relationship-model = canvas({
  import draw: *
  // 顶部技术框
  node(0, 3.05, 3.4, 0.68, [智能主客技术], fill: rgb("#eef2f7"), fs: 7.6pt)
  // 中间变革性关系圆角框
  draw.rect((-2.0, -1.15), (2.0, 1.15), radius: 0.55, fill: rgb("#f7f9fc"), stroke: 0.7pt + luma(70))
  content((0, 0.76), anchor: "center", text(size: 7.4pt, weight: "bold", fill: luma(25))[变革性关系])
  let items = ([意识], [跨文化理解], [适应], [自我反思], [宽容], [尊重], [改变视角])
  for (k, it) in items.enumerate() {
    let col = calc.floor(k / 4)
    let row = calc.rem(k, 4)
    let x = if col == 0 { -1.86 } else { 0.08 }
    content((x, 0.30 - row * 0.30), anchor: "west",
      text(size: 6.4pt, fill: luma(35))[• #it])
  }
  // 左侧主方同心圆
  let lc = (-4.05, 0)
  draw.circle(lc, radius: 1.3, fill: none, stroke: 0.7pt + luma(35))
  draw.circle(lc, radius: 0.98, fill: none, stroke: 0.7pt + luma(35))
  draw.circle(lc, radius: 0.66, fill: none, stroke: 0.7pt + luma(35))
  content((-4.72, 0), text(size: 7.6pt, fill: luma(25))[3])
  content((-4.42, 0), text(size: 7.6pt, fill: luma(25))[2])
  content((-4.12, 0), text(size: 7.6pt, fill: luma(25))[1])
  content((-3.60, 0), text(size: 6.6pt, fill: luma(25))[主方])
  // 右侧客方同心圆
  let rc = (4.05, 0)
  draw.circle(rc, radius: 1.3, fill: none, stroke: 0.7pt + luma(35))
  draw.circle(rc, radius: 0.98, fill: none, stroke: 0.7pt + luma(35))
  draw.circle(rc, radius: 0.66, fill: none, stroke: 0.7pt + luma(35))
  content((3.60, 0), text(size: 6.6pt, fill: luma(25))[客方])
  content((4.12, 0), text(size: 7.6pt, fill: luma(25))[1])
  content((4.42, 0), text(size: 7.6pt, fill: luma(25))[2])
  content((4.72, 0), text(size: 7.6pt, fill: luma(25))[3])
  // 顶框到中心箭头
  draw.line((0, 2.71), (0, 1.18), mark: (end: "stealth", fill: luma(25), scale: 0.7), stroke: 1.0pt + luma(25))
  // 中心与两侧双向箭头
  draw.line((-2.0, 0), (-2.75, 0), mark: (end: "stealth", fill: luma(25), scale: 0.7), stroke: 1.0pt + luma(25))
  draw.line((2.0, 0), (2.75, 0), mark: (end: "stealth", fill: luma(25), scale: 0.7), stroke: 1.0pt + luma(25))
  // 左侧影响层级说明
  content((-7.25, 1.72), anchor: "west", text(size: 6.5pt, fill: luma(35))[影响层级：])
  content((-7.25, 1.40), anchor: "west", text(size: 6.2pt, fill: luma(35))[1：个人])
  content((-7.25, 1.10), anchor: "west", text(size: 6.2pt, fill: luma(35))[2：商业与经济])
  content((-7.25, 0.80), anchor: "west", text(size: 6.2pt, fill: luma(35))[3：社区与社会])
  // 右侧影响层级说明
  content((5.55, 1.72), anchor: "west", text(size: 6.5pt, fill: luma(35))[影响层级：])
  content((5.55, 1.40), anchor: "west", text(size: 6.2pt, fill: luma(35))[1：个人])
  content((5.55, 1.10), anchor: "west", text(size: 6.2pt, fill: luma(35))[2：旅行体验])
  content((5.55, 0.80), anchor: "west", text(size: 6.2pt, fill: luma(35))[3：转变])
  // 下方结果框与箭头
  draw.line((-4.05, -1.3), (-4.05, -2.55), mark: (end: "stealth", fill: luma(25), scale: 0.7), stroke: 1.0pt + luma(25))
  draw.line((4.05, -1.3), (4.05, -2.55), mark: (end: "stealth", fill: luma(25), scale: 0.7), stroke: 1.0pt + luma(25))
  node(-4.05, -2.95, 3.2, 0.66, [社会经济发展], fill: rgb("#eef2f7"), fs: 7.2pt)
  node(4.05, -2.95, 3.2, 0.66, [变革性旅行体验], fill: rgb("#eef2f7"), fs: 7.2pt)
})

// ---------------- 图 4.1 研究模型（抖音短视频认知吸收） ----------------
#let fig-research-model-douyin = canvas({
  import draw: *
  let ell(cx, cy, rx, ry, label) = {
    let pts = range(0, 360, step: 8).map(a => (cx + rx * calc.cos(a * 1deg), cy + ry * calc.sin(a * 1deg)))
    draw.line(..pts, close: true, fill: rgb("#f7f9fc"), stroke: 0.75pt + luma(35))
    content((cx, cy), text(size: 7.6pt, fill: luma(20), label))
  }
  ell(-4.0, 0, 1.45, 0.62, [认知吸收])
  ell(0, 2.15, 1.55, 0.62, [旅行焦虑])
  ell(0, -2.15, 1.45, 0.62, [旅行欲望])
  ell(4.0, 0, 1.75, 0.72, [新冠疫情后\ 旅行意愿])
  let ah = (end: "stealth", fill: luma(35), scale: 0.65)
  let st = 0.85pt + luma(35)
  // H4(-) 认知吸收 → 旅行焦虑
  draw.line((-2.95, 0.62), (-1.05, 1.68), mark: ah, stroke: st)
  content((-2.1, 1.33), text(size: 6.8pt, fill: luma(25))[H4(−)])
  // H5(+) 认知吸收 → 旅行欲望
  draw.line((-2.95, -0.62), (-1.05, -1.68), mark: ah, stroke: st)
  content((-2.1, -1.33), text(size: 6.8pt, fill: luma(25))[H5(+)])
  // H6(+) 认知吸收 → 旅行意愿
  draw.line((-2.52, 0), (2.2, 0), mark: ah, stroke: st)
  content((-1.05, 0.28), text(size: 6.8pt, fill: luma(25))[H6(+)])
  // H1(-) 旅行焦虑 → 旅行欲望
  draw.line((0, 1.53), (0, -1.53), mark: ah, stroke: st)
  content((0.42, 0.62), anchor: "west", text(size: 6.8pt, fill: luma(25))[H1(−)])
  // H2(-) 旅行焦虑 → 旅行意愿
  draw.line((1.2, 1.72), (2.85, 0.52), mark: ah, stroke: st)
  content((2.15, 1.38), text(size: 6.8pt, fill: luma(25))[H2(−)])
  // H3(+) 旅行欲望 → 旅行意愿
  draw.line((1.15, -1.72), (2.85, -0.52), mark: ah, stroke: st)
  content((2.15, -1.38), text(size: 6.8pt, fill: luma(25))[H3(+)])
})

// ---------------- 图 5.1—5.8 数据（从原书图表数字化） ----------------
#let fig1-blue = (0.0741, 0.035, 0.0229, 0.0151, 0.0132, 0.01, 0.0096, 0.0063, 0.0058, 0.0045, 0.0043, 0.0038, 0.0035, 0.0029, 0.0027, 0.0026, 0.0024, 0.0022, 0.002, 0.0019, 0.0019, 0.0018, 0.0017, 0.0017, 0.0019)
#let fig2-blue = (0.0566, 0.0341, 0.0234, 0.0169, 0.0141, 0.0111, 0.0109, 0.0069, 0.0066, 0.0054, 0.0051, 0.0041, 0.0044, 0.0036, 0.0034, 0.0036, 0.0029, 0.0029, 0.003, 0.0026, 0.003, 0.0025, 0.0026, 0.0029, 0.0029)
#let fig2-orange = (0.0301, 0.0141, 0.0091, 0.0049, 0.0046, 0.0034, 0.0031, 0.0021, 0.0021, 0.0011, 0.0019, 0.0011, 0.0009, 0.0009, 0.0009, 0.0009, 0.0011, 0.001, 0.0009, 0.0004, 0.0009, 0.0006, 0.0004, 0.0008, 0.0009)
#let fig2-green = (0.1001, 0.0619, 0.0449, 0.0349, 0.0286, 0.0249, 0.0261, 0.0176, 0.0174, 0.0149, 0.0146, 0.0121, 0.0126, 0.0109, 0.0101, 0.0109, 0.0086, 0.0094, 0.0091, 0.0086, 0.0091, 0.0079, 0.0084, 0.0086, 0.0081)
#let fig3-blue = (0.0569, 0.0342, 0.0233, 0.017, 0.0142, 0.0112, 0.0107, 0.0068, 0.0065, 0.0053, 0.0053, 0.004, 0.0042, 0.0035, 0.0034, 0.0035, 0.0035, 0.0032, 0.003, 0.0026, 0.003, 0.0026, 0.0026, 0.0028, 0.0028)
#let fig3-orange = (0.0553, 0.0318, 0.0198, 0.0149, 0.013, 0.0088, 0.0086, 0.006, 0.0058, 0.004, 0.0039, 0.0044, 0.0033, 0.0026, 0.0028, 0.0028, 0.0028, 0.0025, 0.0021, 0.0018, 0.0023, 0.0021, 0.0016, 0.0018, 0.0021)
#let fig3-green = (0.0695, 0.04, 0.0289, 0.0215, 0.0181, 0.0137, 0.0142, 0.0089, 0.0072, 0.0063, 0.006, 0.0056, 0.0061, 0.0049, 0.0047, 0.0051, 0.0044, 0.0047, 0.004, 0.0042, 0.0042, 0.0039, 0.0037, 0.004, 0.0041)
#let fig4-blue = (0.0564, 0.0322, 0.0231, 0.0168, 0.0141, 0.0108, 0.0107, 0.0069, 0.0065, 0.0051, 0.0051, 0.0041, 0.0041, 0.0034, 0.0032, 0.0032, 0.003, 0.0029, 0.0027, 0.0025, 0.0027, 0.0023, 0.0023, 0.0023, 0.0023)
#let fig4-orange = (0.0592, 0.0348, 0.0238, 0.0168, 0.0131, 0.0113, 0.0123, 0.0077, 0.0072, 0.0056, 0.0054, 0.0045, 0.0042, 0.0041, 0.0035, 0.003, 0.003, 0.0027, 0.0023, 0.0023, 0.003, 0.003, 0.0021, 0.0026, 0.0026)
#let fig4-green = (0.0591, 0.0332, 0.0208, 0.0159, 0.0135, 0.0099, 0.0101, 0.006, 0.0062, 0.0045, 0.0048, 0.0038, 0.0039, 0.0038, 0.0027, 0.0036, 0.0027, 0.0032, 0.003, 0.0029, 0.0033, 0.0026, 0.0026, 0.0029, 0.0032)
#let fig6-blue = (0.086, 0.038, 0.0212, 0.014, 0.0114, 0.0088, 0.0084, 0.0054, 0.0048, 0.004, 0.0036, 0.003, 0.0028, 0.0022, 0.002, 0.0018, 0.0018, 0.0016, 0.0014, 0.0014, 0.0014, 0.0014, 0.0012, 0.0014, 0.0016)
#let fig6-orange = (0.062, 0.0344, 0.0248, 0.0164, 0.0152, 0.0114, 0.0112, 0.0072, 0.0068, 0.0054, 0.0054, 0.0046, 0.0044, 0.0038, 0.0036, 0.0036, 0.0032, 0.0032, 0.0028, 0.0028, 0.0013, 0.0012, 0.0022, 0.0022, 0.0024)
#let fig7-blue = (0.0788, 0.0378, 0.0249, 0.0166, 0.0143, 0.0111, 0.0107, 0.0067, 0.0064, 0.0048, 0.0048, 0.0043, 0.0037, 0.0031, 0.003, 0.0029, 0.0026, 0.0025, 0.0024, 0.0022, 0.0022, 0.0021, 0.002, 0.002, 0.0023)
#let fig7-orange = (0.0655, 0.0287, 0.0187, 0.0124, 0.0109, 0.0081, 0.0078, 0.0052, 0.0048, 0.0039, 0.0035, 0.0029, 0.0029, 0.0026, 0.0024, 0.0022, 0.002, 0.0022, 0.0021, 0.0016, 0.0017, 0.0016, 0.0014, 0.0016, 0.0016)
#let fig8a-blue = (294000, 292000, 286000, 279000, 273000, 266000, 261000, 255000, 248000, 243000, 237000, 232000, 227000, 223000, 218000, 215000, 211000, 208000, 204000, 200000, 197000, 192000, 188000, 183000, 170000)
#let fig8a-orange = (309000, 302000, 292000, 280000, 274000, 265000, 255000, 250000, 244000, 237000, 231000, 226000, 221000, 215000, 210000, 206000, 201000, 199000, 194000, 192000, 189000, 186000, 183000, 180000, 176000)
#let fig8b-blue = (172000, 157000, 146000, 138000, 131000, 125000, 119000, 115000, 112000, 108000, 106000, 102000, 100000, 97000, 95000, 92000, 90000, 89000, 87000, 86000, 85000, 84000, 84000, 85000, 92000)
#let fig8b-orange = (152000, 142000, 135000, 131000, 125000, 123000, 120000, 115000, 112000, 109000, 107000, 104000, 102000, 101000, 98000, 96000, 95000, 92000, 92000, 90000, 89000, 86000, 85000, 85000, 83000)

#let c-b = rgb("#4c72b0")
#let c-o = rgb("#dd8452")
#let c-g = rgb("#55a868")

// ---------------- 通用折线图（CeTZ） ----------------
#let linechart(series, ymax: 0.08, ystep: 0.01, ylabel: "点击率（CTR）", xlabel: "排名位置", legend: (), legend-title: none) = canvas({
  import draw: *
  let ox = 1.15; let oy = 0.95; let W = 11.2; let H = 5.0
  draw.rect((ox, oy), (ox + W, oy + H), fill: rgb("#f2f3f7"), stroke: none)
  let n = int(calc.round(ymax / ystep))
  for i in range(0, n + 1) {
    let y = oy + H * i / n
    draw.line((ox, y), (ox + W, y), stroke: 0.4pt + rgb("#ffffff"))
    let vv = calc.round(i * ystep * 100)
    let z = int(calc.floor(vv / 100))
    let r = int(vv - z * 100)
    let lab = str(z) + "." + (if r < 10 { "0" + str(r) } else { str(r) })
    content((ox - 0.1, y), anchor: "east", text(size: 6.0pt, fill: luma(45))[#lab])
  }
  for xv in (0, 5, 10, 15, 20, 25) {
    content((ox + W * xv / 25, oy - 0.1), anchor: "north", text(size: 6.0pt, fill: luma(45))[#xv])
  }
  draw.line((ox, oy), (ox + W, oy), stroke: 0.6pt + luma(110))
  draw.line((ox, oy), (ox, oy + H), stroke: 0.6pt + luma(110))
  for s in series {
    let vals = s.at(1)
    let pts = vals.enumerate().map(((i, v)) => (ox + W * (i + 1) / 25, oy + H * v / ymax))
    draw.line(..pts, stroke: 1.15pt + s.at(0))
  }
  content((ox + W / 2, oy - 0.52), anchor: "north", text(size: 7.0pt, fill: luma(25))[#xlabel])
  content((ox - 0.72, oy + H / 2), anchor: "center", angle: -90deg, text(size: 7.0pt, fill: luma(25))[#ylabel])
  if legend.len() > 0 {
    let lx = ox + W - 2.85
    let top = oy + H - 0.22
    let rows = legend.len() + (if legend-title != none { 1 } else { 0 })
    draw.rect((lx - 0.14, top - rows * 0.27 - 0.04), (lx + 2.74, top + 0.16),
      fill: rgb("#ffffff").transparentize(8%), stroke: 0.45pt + luma(180), radius: 0.04)
    let yy = top + 0.02
    if legend-title != none {
      content((lx + 1.25, yy), anchor: "center", text(size: 6.0pt, fill: luma(25))[#legend-title])
      yy -= 0.27
    }
    for it in legend {
      draw.line((lx, yy), (lx + 0.34, yy), stroke: 1.2pt + it.at(1))
      content((lx + 0.44, yy), anchor: "west", text(size: 5.7pt, fill: luma(25))[#it.at(0)])
      yy -= 0.27
    }
  }
})

// ---------------- 图 5.8 双面板柱状图 ----------------
#let barchart(blue, orange, blue2, orange2, ymax: 300000) = canvas({
  import draw: *
  let panel(ox, oy, W, H, blue, orange, title) = {
    draw.rect((ox, oy), (ox + W, oy + H), fill: rgb("#f2f3f7"), stroke: none)
    for i in range(0, 7) {
      let y = oy + H * i / 6
      draw.line((ox, y), (ox + W, y), stroke: 0.35pt + rgb("#ffffff"))
      content((ox - 0.09, y), anchor: "east", text(size: 5.4pt, fill: luma(45))[#(i * 50000)])
    }
    for xv in (0, 5, 10, 15, 20, 25) {
      content((ox + W * xv / 25, oy - 0.09), anchor: "north", text(size: 5.4pt, fill: luma(45))[#xv])
    }
    let gw = W / 25
    let bw = gw * 0.33
    for (i, (bv, ov)) in blue.zip(orange).enumerate() {
      let xc = ox + W * (i + 1) / 25
      let hb = bv / ymax * H
      let ho = ov / ymax * H
      draw.rect((xc - bw - 0.012, oy), (xc - 0.012, oy + hb), fill: c-b, stroke: none)
      draw.rect((xc + 0.012, oy), (xc + bw + 0.012, oy + ho), fill: c-o, stroke: none)
    }
    draw.line((ox, oy), (ox + W, oy), stroke: 0.6pt + luma(110))
    draw.line((ox, oy), (ox, oy + H), stroke: 0.6pt + luma(110))
    content((ox + W / 2, oy - 0.42), anchor: "north", text(size: 6.8pt, fill: luma(25))[排名位置])
    content((ox - 0.72, oy + H / 2), anchor: "center", angle: -90deg, text(size: 6.8pt, fill: luma(25))[推荐次数])
    content((ox + W / 2, oy - 0.88), anchor: "north", text(size: 6.8pt, fill: luma(25))[#title])
    let lx = ox + W - 2.05
    let ly = oy + H - 0.32
    draw.rect((lx - 0.12, ly - 0.72), (lx + 2.02, ly + 0.26), fill: rgb("#ffffff").transparentize(8%), stroke: 0.4pt + luma(185), radius: 0.04)
    content((lx + 0.95, ly + 0.12), anchor: "center", text(size: 5.8pt, fill: luma(25))[策略])
    draw.rect((lx, ly - 0.22), (lx + 0.32, ly - 0.12), fill: c-b, stroke: none)
    content((lx + 0.4, ly - 0.17), anchor: "west", text(size: 5.5pt, fill: luma(25))[重排])
    draw.rect((lx, ly - 0.52), (lx + 0.32, ly - 0.42), fill: c-o, stroke: none)
    content((lx + 0.4, ly - 0.47), anchor: "west", text(size: 5.5pt, fill: luma(25))[基线])
  }
  panel(1.25, 0.95, 6.0, 4.7, blue, orange, [(a) 最常见 OTA])
  panel(8.35, 0.95, 6.0, 4.7, blue2, orange2, [(b) 其他 OTA])
})


// ---------------- 图 6.1 活动理论模型 ----------------
#let fig-activity-theory = canvas({
  import draw: *
  let A = (0, 2.6); let B = (-3.2, -2.0); let C = (3.2, -2.0)
  let S = (-1.6, 0.3); let O = (1.6, 0.3); let M = (0, -2.0)
  let st = 0.75pt + luma(20)
  // 外三角形
  draw.line(A, B, C, close: true, stroke: st)
  // 内部连线
  draw.line(S, O, stroke: st)
  draw.line(A, M, stroke: st)
  draw.line(S, M, stroke: st)
  draw.line(O, M, stroke: st)
  draw.line(S, C, stroke: st)
  draw.line(O, B, stroke: st)
  // 顶部标签
  content((0, 3.0), anchor: "south", text(size: 7.2pt, fill: luma(20), align(center)[*技术：*\ 服务机器人]))
  // 主体
  content((-2.05, 0.3), anchor: "east", text(size: 7.2pt, fill: luma(20), align(right)[*主体：*\ 顾客]))
  // 客体
  content((2.05, 0.3), anchor: "west", text(size: 7.2pt, fill: luma(20), align(left)[*客体：*\ 顾客在酒店单元中\ 与服务机器人的体验]))
  // 规则
  content((-3.25, -2.55), anchor: "north", text(size: 7.0pt, fill: luma(20), align(center)[*规则：*\ 服务机器人的\ 实施流程]))
  // 共同体
  content((0, -2.55), anchor: "north", text(size: 7.0pt, fill: luma(20), align(center)[*共同体：*\ 顾客、其他顾客\ 与员工]))
  // 劳动分工
  content((3.25, -2.55), anchor: "north", text(size: 7.0pt, fill: luma(20), align(center)[*劳动分工：*\ 服务分工]))
  // 结果箭头与文字
  draw.line((2.95, 0.3), (4.25, 0.3), mark: (end: "stealth", fill: luma(20), scale: 0.65), stroke: 0.8pt + luma(20))
  content((4.55, 0.3), anchor: "west", text(size: 7.0pt, fill: luma(20), align(left)[*结果：*\ 满意、对酒店机构的\ 整体体验与\ 行为意愿]))
})

// ---------------- 图 7.1 理论模型（智能技术融入与正念） ----------------
#let fig-model-p07 = canvas({
  import draw: *
  let circ(x, y, r, label) = {
    draw.circle((x, y), radius: r, fill: rgb("#8b8b8b"), stroke: 0.5pt + rgb("#777777"))
    content((x, y), anchor: "center", align(center, text(size: 6.1pt, fill: white, label)))
  }
  let connect(x1, y1, r1, x2, y2, r2, label, t: 0.5, ox: 0.0, oy: 0.0) = {
    let dx = x2 - x1; let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d; let uy = dy / d
    draw.line((x1 + r1 * ux, y1 + r1 * uy), (x2 - r2 * ux, y2 - r2 * uy),
      mark: (end: "stealth", fill: luma(45), scale: 0.5), stroke: 0.5pt + luma(50))
    if label != none {
      content((x1 + dx * t + ox, y1 + dy * t + oy), anchor: "center",
        fill: white, padding: 0.025, text(size: 5.2pt, fill: luma(35), label))
    }
  }
  // 节点
  circ(-4.9, 2.05, 1.15, [技术注入])
  circ(-4.9, -2.05, 1.15, [对智能技术的\ 正念])
  circ(0, 2.55, 0.95, [服务优势])
  circ(0, 0.85, 0.95, [价值共创])
  circ(0, -0.85, 0.95, [工作满意度])
  circ(0, -2.55, 1.0, [服务自相蚕食\ 感知])
  circ(5.2, 0, 1.15, [竞争力])
  // 技术注入 → 各变量
  connect(-4.9, 2.05, 1.15, 0, 2.55, 0.95, [H1(+)], t: 0.48, oy: 0.14)
  connect(-4.9, 2.05, 1.15, 0, 0.85, 0.95, [H2(+)], t: 0.40, ox: -0.15, oy: 0.12)
  connect(-4.9, 2.05, 1.15, 0, -0.85, 0.95, [H3(+)], t: 0.36, ox: -0.3, oy: 0.1)
  connect(-4.9, 2.05, 1.15, 0, -2.55, 1.0, [H4(+)], t: 0.30, ox: -0.4, oy: 0.1)
  connect(-4.9, 2.05, 1.15, 5.2, 0, 1.15, [H5(+)], t: 0.24, ox: 0.1, oy: 0.22)
  // 正念 → 各变量
  connect(-4.9, -2.05, 1.15, 0, 2.55, 0.95, [H6(+)], t: 0.30, ox: -0.45, oy: -0.12)
  connect(-4.9, -2.05, 1.15, 0, 0.85, 0.95, [H7(+)], t: 0.36, ox: -0.35, oy: -0.12)
  connect(-4.9, -2.05, 1.15, 0, -0.85, 0.95, [H8(+)], t: 0.42, ox: -0.15, oy: -0.13)
  connect(-4.9, -2.05, 1.15, 0, -2.55, 1.0, [H9(+)], t: 0.48, oy: -0.14)
  connect(-4.9, -2.05, 1.15, 5.2, 0, 1.15, [H10(+)], t: 0.26, ox: 0.1, oy: -0.22)
  // 中间变量 → 竞争力
  connect(0, 2.55, 0.95, 5.2, 0, 1.15, [H11(+)], t: 0.46, oy: 0.1)
  connect(0, 0.85, 0.95, 5.2, 0, 1.15, [H12(+)], t: 0.48, oy: 0.08)
  connect(0, -0.85, 0.95, 5.2, 0, 1.15, [H13(+)], t: 0.50, oy: -0.06)
  connect(0, -2.55, 1.0, 5.2, 0, 1.15, [H14(+)], t: 0.44, oy: -0.12)
})

// ---------------- 图 10.1 以聋人／听障者为中心的设计概念框架 ----------------
#let fig-deaf-framework = canvas({
  import draw: *
  let yellow = rgb("#f2c230")
  let orange = rgb("#e8862e")
  let green = rgb("#58a84a")
  let blue = rgb("#5aa0d6")
  let dblue = rgb("#2e6da4")
  let topbox(x, w, label) = {
    draw.rect((x - w / 2, 1.95), (x + w / 2, 2.55), radius: 0.12, fill: yellow, stroke: none)
    content((x, 2.25), anchor: "center", align(center, text(size: 6.2pt, fill: white, label)))
  }
  // 顶部说明框
  topbox(-5.45, 1.15, [感知到的与\ 已知的障碍])
  topbox(-3.55, 1.1, [可及性])
  topbox(-0.95, 1.15, [质性研究\ 工具])
  topbox(1.95, 1.15, [权力与\ 自主])
  // 左侧竖向橙色框
  draw.rect((-5.8, -1.65), (-5.1, 1.55), radius: 0.04, fill: orange, stroke: none)
  content((-5.45, -0.05), anchor: "center", angle: -90deg, text(size: 6.6pt, fill: white)[艺术与文化场所])
  // 绿色圆
  draw.circle((-3.55, -0.05), radius: 0.95, fill: green, stroke: none)
  content((-3.55, -0.05), anchor: "center", align(center, text(size: 6.4pt, fill: white)[以聋人／\ 听障者为\ 中心]))
  draw.circle((1.95, -0.05), radius: 0.95, fill: green, stroke: none)
  content((1.95, -0.05), anchor: "center", align(center, text(size: 6.4pt, fill: white)[共创\ 解决方案]))
  // 中间三个蓝色圆角框
  let qbox(y, label) = {
    draw.rect((-1.75, y - 0.34), (-0.15, y + 0.34), radius: 0.12, fill: blue, stroke: none)
    content((-0.95, y), anchor: "center", align(center, text(size: 6.0pt, fill: white, label)))
  }
  qbox(0.72, [移动眼动\ 追踪])
  qbox(-0.05, [半结构化\ 访谈])
  qbox(-0.82, [自我\ 报告])
  // 右侧竖向深蓝框
  draw.rect((4.0, -1.65), (4.7, 1.55), radius: 0.04, fill: dblue, stroke: none)
  content((4.35, -0.05), anchor: "center", angle: -90deg, text(size: 6.6pt, fill: white)[变革性转变])
  let ah = (end: "stealth", fill: luma(90), scale: 0.55)
  let st = 0.55pt + luma(120)
  // 连接箭头
  draw.line((-5.1, -0.05), (-4.55, -0.05), mark: ah, stroke: st)
  draw.line((-2.6, -0.05), (-1.75, 0.72), mark: ah, stroke: st)
  draw.line((-2.6, -0.05), (-1.75, -0.05), mark: ah, stroke: st)
  draw.line((-2.6, -0.05), (-1.75, -0.82), mark: ah, stroke: st)
  draw.line((-0.15, 0.72), (1.0, -0.05), mark: ah, stroke: st)
  draw.line((-0.15, -0.05), (1.0, -0.05), mark: ah, stroke: st)
  draw.line((-0.15, -0.82), (1.0, -0.05), mark: ah, stroke: st)
  draw.line((2.9, -0.05), (4.0, -0.05), mark: ah, stroke: st)
})

// ---------------- 图 12.1 疫情背景下每日特惠使用概念模型 ----------------
#let fig-dd-model = canvas({
  import draw: *
  let boxc(x, y, w, h, label, fill: white, fs: 6.6pt) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: 0.7pt + luma(25))
    content((x, y), anchor: "center", text(size: fs, fill: luma(20), label))
  }
  let ovalc(x, y, w, h, label, fs: 6.2pt) = {
    let pts = range(0, 360, step: 12).map(a => (x + w / 2 * calc.cos(a * 1deg), y + h / 2 * calc.sin(a * 1deg)))
    draw.line(..pts, close: true, fill: white, stroke: 0.7pt + luma(25))
    content((x, y), anchor: "center", text(size: fs, fill: luma(20), label))
  }
  // 情境框
  boxc(-4.4, 1.6, 2.9, 0.52, [技术情境（TC）])
  boxc(0, 1.6, 2.9, 0.52, [组织情境（OC）])
  boxc(4.4, 1.6, 2.9, 0.52, [环境情境（EC）])
  // 上方小椭圆
  ovalc(-4.4, 2.55, 1.7, 0.42, [特征])
  ovalc(-2.1, 2.88, 1.0, 0.38, [正式], fs: 5.6pt)
  ovalc(-1.05, 2.88, 1.0, 0.38, [非正式], fs: 5.6pt)
  ovalc(-1.55, 2.36, 1.55, 0.38, [联系结构], fs: 5.6pt)
  ovalc(0.1, 2.88, 1.0, 0.38, [品牌], fs: 5.6pt)
  ovalc(1.15, 2.88, 1.05, 0.38, [促销], fs: 5.6pt)
  ovalc(-0.45, 2.36, 1.5, 0.38, [沟通], fs: 5.6pt)
  ovalc(2.85, 2.36, 1.25, 0.42, [竞争], fs: 5.6pt)
  ovalc(3.95, 2.36, 1.35, 0.42, [税收补贴], fs: 5.6pt)
  ovalc(5.08, 2.36, 1.4, 0.42, [行业特征], fs: 5.6pt)
  ovalc(6.18, 2.36, 1.35, 0.42, [政府监管], fs: 5.6pt)
  // 连接小椭圆到情境框
  let st = 0.45pt + luma(60)
  draw.line((-4.4, 2.34), (-4.4, 1.86), stroke: st)
  draw.line((-2.1, 2.69), (-0.6, 1.86), stroke: st)
  draw.line((-1.05, 2.69), (0.2, 1.86), stroke: st)
  draw.line((-1.55, 2.17), (-0.4, 1.86), stroke: st)
  draw.line((0.1, 2.69), (0.1, 1.86), stroke: st)
  draw.line((1.15, 2.69), (0.55, 1.86), stroke: st)
  draw.line((-0.45, 2.17), (0.0, 1.86), stroke: st)
  draw.line((2.85, 2.15), (3.65, 1.86), stroke: st)
  draw.line((3.95, 2.15), (4.05, 1.86), stroke: st)
  draw.line((5.08, 2.15), (4.5, 1.86), stroke: st)
  draw.line((6.18, 2.15), (5.25, 1.86), stroke: st)
  // UTAUT 椭圆
  ovalc(-2.0, 0.78, 1.05, 0.44, [PE], fs: 5.8pt)
  ovalc(-0.85, 0.78, 1.05, 0.44, [EE], fs: 5.8pt)
  ovalc(0, 0.0, 2.9, 0.58, [态度], fs: 7.0pt)
  ovalc(0.1, -0.95, 3.1, 0.58, [每日特惠使用], fs: 7.0pt)
  // 箭头
  let ah = (end: "stealth", fill: luma(30), scale: 0.55)
  let ast = 0.65pt + luma(35)
  draw.line((-4.05, 1.34), (-1.15, 0.18), mark: ah, stroke: ast)
  draw.line((-3.35, 1.34), (-1.25, -0.78), mark: ah, stroke: ast)
  draw.line((-2.0, 0.56), (-0.8, 0.14), mark: ah, stroke: ast)
  draw.line((0, 1.34), (0, 0.29), mark: ah, stroke: ast)
  draw.line((-0.85, 0.56), (-0.3, 0.14), mark: ah, stroke: ast)
  draw.line((4.05, 1.34), (1.15, 0.18), mark: ah, stroke: ast)
  draw.line((3.35, 1.34), (1.3, -0.78), mark: ah, stroke: ast)
  draw.line((0, -0.29), (0.08, -0.66), mark: ah, stroke: ast)
})

// ---------------- 图 13.1 / 13.2 研究模型与 SEM 结果 ----------------
#let fig-p13(results: false) = canvas({
  import draw: *
  let ovalc(x, y, w, h, label, fs: 6.0pt) = {
    let pts = range(0, 360, step: 12).map(a => (x + w / 2 * calc.cos(a * 1deg), y + h / 2 * calc.sin(a * 1deg)))
    draw.line(..pts, close: true, fill: white, stroke: 0.6pt + luma(25))
    content((x, y), anchor: "center", align(center, text(size: fs, fill: luma(15), label)))
  }
  // 虚线分组框
  draw.rect((-7.05, 1.00), (5.95, 2.42), radius: 0.12, fill: none, stroke: (dash: "dashed", paint: luma(20), thickness: 0.8pt))
  draw.rect((-1.00, -1.08), (5.95, 1.98), radius: 0.12, fill: none, stroke: (dash: "dashed", paint: luma(20), thickness: 0.8pt))
  draw.rect((-6.15, -3.22), (-3.75, 0.48), radius: 0.12, fill: none, stroke: (dash: "dashed", paint: luma(20), thickness: 0.8pt))
  content((5.25, 2.20), anchor: "center", text(size: 7.4pt, weight: "bold")[TAM])
  content((5.25, -0.78), anchor: "center", text(size: 7.4pt, weight: "bold")[TPB])
  content((-4.95, -2.96), anchor: "center", text(size: 6.2pt, weight: "bold")[使用与满足（U&G）])
  // 节点
  ovalc(-5.65, 1.88, 2.05, 0.52, [感知有用性])
  ovalc(-5.65, 0.82, 2.05, 0.52, [感知易用性])
  ovalc(0.55, 1.55, 2.0, 0.52, [态度])
  ovalc(4.45, 1.55, 2.25, 0.55, [分享意愿])
  ovalc(1.55, 0.35, 1.95, 0.50, [主观规范])
  ovalc(1.55, -0.62, 2.15, 0.50, [知觉行为控制])
  let ugy = (0.10, -0.43, -0.96, -1.49, -2.02, -2.55)
  let ugl = ([追求地位], [社交], [娱乐], [信息分享], [消磨时间], [奖励])
  for (k, y) in ugy.enumerate() {
    ovalc(-4.95, y, 2.0, 0.43, ugl.at(k), fs: 5.8pt)
  }
  // R² 标记
  if results {
    content((-5.65, 2.29), anchor: "center", text(size: 5.8pt, weight: "bold")[R² = .699])
    content((0.55, 1.09), anchor: "center", text(size: 5.8pt, weight: "bold")[R² = .693])
    content((4.55, 1.07), anchor: "center", text(size: 5.8pt, weight: "bold")[R² = .695])
  }
  // 箭头
  let ah = (end: "stealth", fill: luma(30), scale: 0.5)
  let st = 0.55pt + luma(40)
  // PU → 分享意愿 (顶部)
  draw.line((-4.70, 2.13), (4.15, 1.86), mark: ah, stroke: st)
  // PU → 态度
  draw.line((-4.63, 1.82), (-0.45, 1.60), mark: ah, stroke: st)
  // PE → PU
  draw.line((-5.65, 1.08), (-5.65, 1.62), mark: ah, stroke: st)
  // PE → 态度
  draw.line((-4.63, 0.86), (-0.45, 1.51), mark: ah, stroke: st)
  // U&G 六条 → 态度
  let targets = ((-0.46, 1.68), (-0.48, 1.62), (-0.48, 1.56), (-0.46, 1.50), (-0.44, 1.44), (-0.42, 1.38))
  for (k, y) in ugy.enumerate() {
    let t = targets.at(k)
    draw.line((-3.95, y + 0.12), t, mark: ah, stroke: st)
  }
  // 态度 → 分享意愿
  draw.line((1.55, 1.56), (3.32, 1.56), mark: ah, stroke: st)
  // 主观规范 → 分享意愿
  draw.line((2.52, 0.52), (4.05, 1.31), mark: ah, stroke: st)
  // 知觉行为控制 → 分享意愿
  draw.line((2.62, -0.47), (4.28, 1.29), mark: ah, stroke: st)
  // 标签
  let lab(pos, t) = content(pos, anchor: "center", fill: white, padding: 0.02, text(size: 5.5pt, fill: luma(20), t))
  let rlab(pos, t, ang) = group({
    rotate(ang, origin: pos)
    content(pos, anchor: "center", fill: white, padding: 0.02, text(size: 5.5pt, fill: luma(20), t))
  })
  if results {
    lab((-1.25, 2.24), [.163\*\*])
    lab((-2.65, 1.82), [.084 ns])
    lab((-4.90, 1.34), [.837\*\*\*])
    lab((-2.65, 1.10), [−.103 ns])
    lab((-2.85, 0.84), [−.001 ns])
    lab((-2.85, 0.47), [.022 ns])
    lab((-2.85, 0.09), [.363\*\*\*])
    lab((-2.85, -0.28), [.370\*\*\*])
    lab((-2.85, -0.66), [.104 ns])
    lab((-2.85, -1.03), [.138\*])
    lab((2.48, 1.76), [.137\*])
    rlab((3.40, 0.80), [.255\*\*\*], 58deg)
    rlab((3.70, 0.36), [.382\*\*\*], 64deg)
    content((3.35, -1.36), anchor: "center", text(size: 5.3pt, fill: luma(25))[\*p < 0.05, \*\*p < 0.01, \*\*\*p < 0.001, ns = 不显著。])
  } else {
    lab((-1.25, 2.24), [H1(+)])
    lab((-2.65, 1.82), [H2(+)])
    lab((-4.90, 1.34), [H4(+)])
    lab((-2.65, 1.10), [H3(+)])
    lab((-2.85, 0.84), [H5(+)])
    lab((-2.85, 0.47), [H6(+)])
    lab((-2.85, 0.09), [H7(+)])
    lab((-2.85, -0.28), [H8(+)])
    lab((-2.85, -0.66), [H9(+)])
    lab((-2.85, -1.03), [H10(+)])
    lab((2.48, 1.76), [H11(+)])
    rlab((3.40, 0.80), [H12(+)], 58deg)
    rlab((3.70, 0.36), [H13(+)], 64deg)
  }
})
