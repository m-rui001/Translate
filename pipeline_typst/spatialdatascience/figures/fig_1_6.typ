// =====================================================================
// 图 1.6 —— 各种栅格几何类型（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_1_6.png（1282×886 px）
//
// 画面构成：上排三幅（regular 规则网格、rotated 旋转网格、sheared 剪切网格），
// 下排两幅（rectilinear 矩形不等距网格、curvilinear 曲线网格）。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算为画布坐标（cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1282×886，宽 18 cm
#let u = 18 / 1282
#set page(width: 18cm, height: 886 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 网格线样式（原图为黑色细实线）
#let gs = stroke(paint: black, thickness: 1.0pt)

// 标题样式（原图粗体小写英文标签）
#let ttl(x, y, s) = draw.content(P(x, y), text(size: 13pt, weight: "bold", fill: black, s))

#context canvas({
  import draw: *
  // 白色满幅底板，固定包围盒
  rect(P(0, 0), P(1282, 886), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. regular：6 条竖线 × 5 条横线的等距规则网格
  //    竖线 x = 8,82,155,229,302,377；横线 y = 105,179,253,326,400
  // -------------------------------------------------------------------
  for x in (8, 82, 155, 229, 302, 377) {
    line(P(x, 105), P(x, 400), stroke: gs)
  }
  for y in (105, 179, 253, 326, 400) {
    line(P(8, y), P(377, y), stroke: gs)
  }
  ttl(194, 27, "规则网格")

  // -------------------------------------------------------------------
  // 2. rotated：旋转后的 6×6 网格（平行四边形）
  //    四角 TL(507,93)、TR(825,157)、BR(772,411)、BL(456,346)
  //    沿两条边各作 5 等分，连线得到网格
  // -------------------------------------------------------------------
  let rtl = (507, 93)
  let rtr = (825, 157)
  let rbr = (772, 411)
  let rbl = (456, 346)
  for k in range(0, 6) {
    let t = k / 5
    let a = (rtl.at(0) + t * (rtr.at(0) - rtl.at(0)), rtl.at(1) + t * (rtr.at(1) - rtl.at(1)))
    let b = (rbl.at(0) + t * (rbr.at(0) - rbl.at(0)), rbl.at(1) + t * (rbr.at(1) - rbl.at(1)))
    let c = (rtl.at(0) + t * (rbl.at(0) - rtl.at(0)), rtl.at(1) + t * (rbl.at(1) - rtl.at(1)))
    let d = (rtr.at(0) + t * (rbr.at(0) - rtr.at(0)), rtr.at(1) + t * (rbr.at(1) - rtr.at(1)))
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: gs)
    line(P(c.at(0), c.at(1)), P(d.at(0), d.at(1)), stroke: gs)
  }
  ttl(633, 27, "旋转网格")

  // -------------------------------------------------------------------
  // 3. sheared：剪切后的 6×6 网格（平行四边形）
  //    四角 TL(932,64)、TR(1273,167)、BR(1245,440)、BL(904,334)
  // -------------------------------------------------------------------
  let stl = (932, 64)
  let str = (1273, 167)
  let sbr = (1245, 440)
  let sbl = (904, 334)
  for k in range(0, 6) {
    let t = k / 5
    let a = (stl.at(0) + t * (str.at(0) - stl.at(0)), stl.at(1) + t * (str.at(1) - stl.at(1)))
    let b = (sbl.at(0) + t * (sbr.at(0) - sbl.at(0)), sbl.at(1) + t * (sbr.at(1) - sbl.at(1)))
    let c = (stl.at(0) + t * (sbl.at(0) - stl.at(0)), stl.at(1) + t * (sbl.at(1) - stl.at(1)))
    let d = (str.at(0) + t * (sbr.at(0) - str.at(0)), str.at(1) + t * (sbr.at(1) - str.at(1)))
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: gs)
    line(P(c.at(0), c.at(1)), P(d.at(0), d.at(1)), stroke: gs)
  }
  ttl(1039, 27, "剪切网格")

  // -------------------------------------------------------------------
  // 4. rectilinear：行列间距不等的矩形网格
  //    竖线 x = 8,69,161,253,315,377；横线 y = 640,670,701,793
  // -------------------------------------------------------------------
  for x in (8, 69, 161, 253, 315, 377) {
    line(P(x, 640), P(x, 793), stroke: gs)
  }
  for y in (640, 670, 701, 793) {
    line(P(8, y), P(377, y), stroke: gs)
  }
  ttl(195, 515, "等距矩形网格")

  // -------------------------------------------------------------------
  // 5. curvilinear：曲线（发散）网格，5 行 × 8 列
  //    外边界：上弧 TL(600,592)→TR(778,632)，中点(689,638)；
  //            下弧 BL(460,808)→BR(825,870)，中点(642,876)。
  //    二次 Bézier 以中点为约束反求控制点；放射状“经线”连接上下弧等分点。
  // -------------------------------------------------------------------
  let qpt(a, c, b, s) = (
    (1 - s) * (1 - s) * a.at(0) + 2 * s * (1 - s) * c.at(0) + s * s * b.at(0),
    (1 - s) * (1 - s) * a.at(1) + 2 * s * (1 - s) * c.at(1) + s * s * b.at(1),
  )
  // 已知端点 a、b 与弧中点 m，反求二次 Bézier 控制点 c = 2m - (a+b)/2
  let ctrl(a, b, m) = (2 * m.at(0) - (a.at(0) + b.at(0)) / 2, 2 * m.at(1) - (a.at(1) + b.at(1)) / 2)
  let top-l = (600, 592)
  let top-r = (778, 632)
  let top-m = (689, 638)
  let bot-l = (460, 808)
  let bot-r = (825, 870)
  let bot-m = (642, 876)
  let ctl-top = ctrl(top-l, top-r, top-m)
  let ctl-bot = ctrl(bot-l, bot-r, bot-m)

  // 5 条横向弧线（含上下边界共 6 条）：第 j 条在上下边界间线性插值
  let lerp2(a, b, t) = (a.at(0) + t * (b.at(0) - a.at(0)), a.at(1) + t * (b.at(1) - a.at(1)))
  for j in range(0, 6) {
    let t = j / 5
    let a = lerp2(top-l, bot-l, t)
    let b = lerp2(top-r, bot-r, t)
    let m = lerp2(top-m, bot-m, t)
    let c = ctrl(a, b, m)
    let pts = ()
    for k in range(0, 25) {
      pts.push(P(..qpt(a, c, b, k / 24)))
    }
    line(..pts, stroke: gs)
  }
  // 9 条放射状“经线”：连接上弧与下弧的等分点（直线）
  for i in range(0, 9) {
    let s = i / 8
    let a = qpt(top-l, ctl-top, top-r, s)
    let b = qpt(bot-l, ctl-bot, bot-r, s)
    line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: gs)
  }
  ttl(641, 515, "曲线网格")
})
