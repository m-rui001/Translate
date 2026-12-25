// =====================================================================
// 图 3.9 —— 冷凝器中沿流程的温度分布（饱和温度 vs 冷却水）
// 原图：figures/fig03-09.png（1461×1133 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1133
#let u = W / 1461
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1461, 1133), fill: white, stroke: none)

  // ================= 上图：温度分布 =================
  let gx0 = 150
  let gx1 = 950
  let gy0 = 120
  let gy1 = 650
  draw.line(P(gx0, gy1), P(gx0, gy0), stroke: 2.2pt)
  draw.line(P(gx0, gy1), P(gx1 + 80, gy1), stroke: 2.2pt)
  draw.line(P(gx0, gy0), P(gx0 - 9, gy0 + 22), stroke: 2.2pt)
  draw.line(P(gx0, gy0), P(gx0 + 9, gy0 + 22), stroke: 2.2pt)
  draw.line(P(gx1 + 80, gy1), P(gx1 + 56, gy1 - 9), stroke: 2.2pt)
  draw.line(P(gx1 + 80, gy1), P(gx1 + 56, gy1 + 9), stroke: 2.2pt)
  draw.content(P(gx0 - 30, gy0 + 10), text(size: fs(26))[$T$], anchor: "center")
  draw.content(P((gx0 + gx1) / 2, gy1 + 55), text(size: fs(22))[长度或面积], anchor: "center")
  // 右侧末端竖线
  draw.line(P(gx1, gy0), P(gx1, gy1), stroke: 1.8pt)

  // 饱和温度水平线
  draw.line(P(gx0, 235), P(gx1, 235), stroke: 2.2pt)
  draw.content(P(520, 215), text(size: fs(23))[$T_"saturation"$], anchor: "center")
  // 凝结温度（略高）
  draw.line(P(gx1, 205), P(gx1 + 80, 205), stroke: 1.4pt)
  draw.content(P(gx1 + 100, 205), text(size: fs(20))[$T_"cond"$], anchor: "west")
  // 冷却水出口温度水平线（右侧高处）
  draw.line(P(gx1, 305), P(gx1 + 80, 305), stroke: 1.4pt)
  draw.content(P(gx1 + 100, 305), text(size: fs(20))[$T_("H"_2 "O out")$], anchor: "west")
  draw.line(P(gx1, 235), P(gx1, 305), stroke: 1.4pt)

  // 冷却水升温曲线：从 (gx0, 605) 到 (gx1, 310)
  let pts = ()
  for i in range(31) {
    let t = i / 30
    let x = gx0 + t * (gx1 - gx0)
    let y = 605 - 295 * (1 - calc.exp(-3.2 * t)) / (1 - calc.exp(-3.2))
    pts.push(P(x, y))
  }
  draw.line(..pts, curve: "catmull-rom", stroke: 2.4pt)
  // 曲线上的方向箭头
  draw.line(P(640, 490), P(672, 470), stroke: 2.4pt)
  draw.line(P(672, 470), P(652, 470), stroke: 2.4pt)
  draw.line(P(672, 470), P(660, 486), stroke: 2.4pt)

  // 入口/出口温度标注
  draw.content(P(gx0 - 20, 605), text(size: fs(21))[$T_("H"_2 "O in")$], anchor: "east")
  draw.line(P(gx0, 605), P(100, 605), stroke: 1.2pt)

  // ================= 下图：通道结构 =================
  let cx0 = 200
  let cy0 = 770
  let cx1 = 880
  let cy1 = 890
  // 冷流体通道壁（上下线）
  draw.line(P(cx0, cy0), P(cx1, cy0), stroke: 2pt)
  draw.line(P(cx0, cy1), P(cx1, cy1), stroke: 2pt)
  // 内部蒸汽凝结波纹（下半部分）
  for i in range(9) {
    let x = cx0 + 30 + i * 70
    draw.arc(P(x + 30, cy1 - 20), radius: 34 * u * 1cm, start: 180deg, stop: 360deg, stroke: 1.6pt)
  }
  // 冷凝液小滴（圆圈）
  for i in range(10) {
    let x = cx0 + 50 + i * 62
    draw.circle(P(x, cy1 - 8), radius: 8 * u * 1cm, fill: white, stroke: 1.4pt)
  }
  // 上方水纹（波浪线）
  for r in range(3) {
    let y = cy0 + 28 + r * 24
    draw.line(..(P(cx0 + 30, y), P(cx0 + 150 + r * 20, y + 6), P(cx0 + 330, y - 5), P(cx0 + 520, y + 4), P(cx1 - 20, y)), curve: "catmull-rom", stroke: 1.4pt)
  }
  // 上下颗粒区（点）
  for i in range(60) {
    let x = cx0 + calc.rem(i * 53, 680)
    draw.circle(P(x, cy0 - 55 + calc.rem(i * 29, 45)), radius: 1.5 * u * 1cm, fill: black, stroke: none)
    draw.circle(P(x, cy1 + 15 + calc.rem(i * 17, 45)), radius: 1.5 * u * 1cm, fill: black, stroke: none)
  }
  // 冷 H2O 大箭头（左进）
  draw.line(P(70, (cy0 + cy1) / 2), P(cx0 - 20, (cy0 + cy1) / 2), stroke: 14pt)
  draw.line(P(cx0 - 20, (cy0 + cy1) / 2), P(cx0 - 60, (cy0 + cy1) / 2 - 22), stroke: 7pt)
  draw.line(P(cx0 - 20, (cy0 + cy1) / 2), P(cx0 - 60, (cy0 + cy1) / 2 + 22), stroke: 7pt)
  draw.content(P(180, 690), text(size: fs(23))[冷 $H_2 O$], anchor: "center")
  // 右侧出口大箭头
  draw.line(P(cx1 + 20, (cy0 + cy1) / 2), P(cx1 + 120, (cy0 + cy1) / 2), stroke: 14pt)
  draw.line(P(cx1 + 120, (cy0 + cy1) / 2), P(cx1 + 80, (cy0 + cy1) / 2 - 22), stroke: 7pt)
  draw.line(P(cx1 + 120, (cy0 + cy1) / 2), P(cx1 + 80, (cy0 + cy1) / 2 + 22), stroke: 7pt)
  draw.content(P((cx0 + cx1) / 2, cy1 + 120), text(size: fs(23))[凝结蒸气], anchor: "center")
})
