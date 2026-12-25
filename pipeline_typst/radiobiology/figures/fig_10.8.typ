// 图 10.8 医疗操作、航天飞行和地面等不同时长的相对辐射暴露（重绘）
#set page(width: 15cm, height: 11.8cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 1100
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let cmed = rgb("#2f8f6b")
#let cspace = rgb("#6b4a9a")
#let cnasa = rgb("#b83a3a")
#let cbody = rgb("#2a6fa8")
#let cgen = rgb("#8a8a3a")

#context canvas({
  import draw: *
  rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(700, 20), text(size: 10pt, weight: "bold")[辐射剂量（mSv）])

  let xa = 90
  let xb = 1320
  let xv(v, mx) = xa + v / mx * (xb - xa)

  let lab(x, y, s, col: black, sz: 5.5pt) = {
    content(P(x, y), text(size: sz, fill: col)[#s])
  }
  let axis(y, mx) = {
    line(P(xa, y), P(xb, y), stroke: (paint: black, thickness: 1.0pt))
    for i in range(0, 11) {
      let v = i / 10 * mx
      let x = xa + i / 10 * (xb - xa)
      line(P(x, y - 7), P(x, y + 7), stroke: (paint: black, thickness: 0.7pt))
      content(P(x, y + 18), text(size: 7pt, weight: "bold")[#str(int(v))])
    }
  }
  // 盒：lines 为字符串数组，位于轴上方或下方
  let box(v, mx, lines, above: true, col: cmed, w: 150, y0: 0) = {
    let cx = xv(v, mx)
    let h = lines.len() * 22 + 16
    let yt = if above { y0 - 22 - h } else { y0 + 26 }
    let yb = yt + h
    line(P(cx, if above { yb } else { yt }), P(cx, y0), stroke: (paint: col, thickness: 0.8pt))
    rect(P(cx - w / 2, yt), P(cx + w / 2, yb), fill: white, stroke: (paint: col, thickness: 1.0pt), radius: 2pt)
    for (i, s) in lines.enumerate() {
      content(P(cx, yt + 18 + i * 22), text(size: 5.5pt)[#s])
    }
  }
  let small(x, y, s, col: black) = content(P(x, y), text(size: 5pt, fill: col)[#s])

  // ============ 第一层 0–10 ============
  let y1 = 155
  axis(y1, 10)
  box(0.5, 10, ("1 次胸部 X 光",), above: true, col: cmed, w: 96, y0: y1)
  box(4.5, 10, ("环绕地球 8 天", "（41-C）"), above: true, col: cspace, w: 100, y0: y1)
  box(7.8, 10, ("约 150 次往返航班：", "纽约—洛杉矶"), above: true, col: cnasa, w: 132, y0: y1)
  box(2.0, 10, ("在地球 1 年",), above: false, col: cgen, w: 86, y0: y1)
  box(6.2, 10, ("1 次胸部 CT",), above: false, col: cmed, w: 86, y0: y1)
  small(xa + 6, y1 + 62, "每格：1 mSv", col: rgb("#555555"))

  // ============ 第二层 0–100 ============
  let y2 = 405
  axis(y2, 100)
  box(4, 100, ("9 天月球任务", "（阿波罗 14）"), above: true, col: cspace, w: 108, y0: y2)
  box(16, 100, ("1 次", "全身 CT"), above: true, col: cmed, w: 74, y0: y2)
  box(50, 100, ("年度职业上限：", "全身"), above: true, col: cspace, w: 108, y0: y2)
  box(10, 100, ("医学检查造成的", "平均终生辐射"), above: false, col: cgen, w: 120, y0: y2)
  box(30, 100, ("1 次核医学", "心脏负荷显像"), above: false, col: cmed, w: 106, y0: y2)
  box(70, 100, ("太阳活动极大期", "在 ISS 6 个月"), above: false, col: cspace, w: 116, y0: y2)
  small(xa + 6, y2 + 70, "每格：10 mSv", col: rgb("#555555"))
  small(xv(50, 100) - 40, y2 - 10, "每格：10 mSv", col: rgb("#555555"))

  // ============ 第三层 0–1000 ============
  let y3 = 655
  axis(y3, 1000)
  box(40, 1000, ("太阳活动极大期", "在月球 1 年"), above: true, col: cspace, w: 110, y0: y3)
  box(170, 1000, ("在火星 1 年",), above: true, col: cspace, w: 82, y0: y3)
  box(300, 1000, ("太阳活动极小期", "在月球 1 年"), above: true, col: cspace, w: 112, y0: y3)
  box(600, 1000, ("年度职业上限：", "浅表皮肤"), above: true, col: cspace, w: 104, y0: y3)
  box(830, 1000, ("30 个月火星", "往返任务"), above: true, col: cspace, w: 100, y0: y3)
  box(65, 1000, ("在 ISS 1 年", "（双胞胎研究）"), above: false, col: cspace, w: 106, y0: y3)
  box(250, 1000, ("火星", "6 个月旅程"), above: false, col: cspace, w: 86, y0: y3)
  box(380, 1000, ("近地轨道", "年度限值"), above: false, col: cspace, w: 90, y0: y3)
  small(xa + 6, y3 + 78, "每格：100 mSv", col: rgb("#555555"))
  small(xv(500, 1000) - 40, y3 - 10, "每格：100 mSv", col: rgb("#555555"))

  // ============ 第四层 0–5000 ============
  let y4 = 905
  axis(y4, 5000)
  box(900, 5000, ("职业限值：", "25 岁女性"), above: true, col: cnasa, w: 88, y0: y4)
  box(2100, 5000, ("职业限值：", "35 岁女性"), above: true, col: cnasa, w: 88, y0: y4)
  box(3250, 5000, ("职业限值：", "45 岁女性"), above: true, col: cnasa, w: 88, y0: y4)
  box(4350, 5000, ("职业限值：", "55 岁女性"), above: true, col: cnasa, w: 88, y0: y4)
  box(1300, 5000, ("职业限值：", "25 岁男性"), above: false, col: cnasa, w: 88, y0: y4)
  box(2500, 5000, ("职业限值：", "35 岁男性"), above: false, col: cnasa, w: 88, y0: y4)
  box(3650, 5000, ("职业限值：", "45 岁男性"), above: false, col: cnasa, w: 88, y0: y4)
  box(4750, 5000, ("职业限值：", "55 岁男性"), above: false, col: cnasa, w: 88, y0: y4)
  box(4300, 5000, ("在木卫二 1 天",), above: true, col: cbody, w: 92, y0: y4)
  small(xa + 6, y4 + 60, "每格：500 mSv", col: rgb("#555555"))

  // 图例色条
  let leg = ((cmed, "医疗操作", 0), (cspace, "航天任务", 1), (cnasa, "NASA 航天员限值", 2), (cbody, "天体", 3), (cgen, "一般人群", 4))
  for (col, s, i) in leg {
    let lx = 120 + calc.rem(i, 3) * 380
    let ly = 1015 + calc.quo(i, 3) * 34
    line(P(lx, ly), P(lx + 40, ly), stroke: (paint: col, thickness: 2.2pt))
    content(P(lx + 50, ly), anchor: "west", text(size: 6.5pt)[#s])
  }
})
