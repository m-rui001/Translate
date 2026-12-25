// =====================================================================
// 图 4.9 —— 直肋的无量纲散热量与沿程温度分布（tanh mL、1/cosh mL）
// 原图：figures/fig04-09.png（1251×1395 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 1395
#let u = W / 1251
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1251, 1395), fill: white, stroke: none)

  // ================= 上图：散热量/温度 vs mL =================
  let gx0 = 150
  let gx1 = 830
  let gy0 = 110
  let gy1 = 560
  draw.line(P(gx0, gy1), P(gx0, gy0), stroke: 2.2pt)
  draw.line(P(gx0, gy1), P(gx1 + 30, gy1), stroke: 2.2pt)
  draw.line(P(gx0, gy0), P(gx0 - 8, gy0 + 18), stroke: 2.2pt)
  draw.line(P(gx0, gy0), P(gx0 + 8, gy0 + 18), stroke: 2.2pt)
  draw.line(P(gx1 + 30, gy1), P(gx1 + 8, gy1 - 8), stroke: 2.2pt)
  draw.line(P(gx1 + 30, gy1), P(gx1 + 8, gy1 + 8), stroke: 2.2pt)

  // 纵轴标题与刻度
  draw.content(P(55, 330), rotate(-90deg, reflow: true, text(size: fs(19))[流入翅片的无量纲热流，]), anchor: "center")
  draw.content(P(55, 370), rotate(-90deg, reflow: true, text(size: fs(19))[$Q \/ sqrt(P k A)$]), anchor: "center")
  draw.content(P(55, 405), rotate(-90deg, reflow: true, text(size: fs(19))[$(T_o - T_infinity)$]), anchor: "center")
  // 右侧轴（tip 温度）
  draw.line(P(gx1, gy1), P(gx1, gy0), stroke: 2.2pt)
  draw.line(P(gx1, gy0), P(gx1 - 8, gy0 + 18), stroke: 2.2pt)
  draw.line(P(gx1, gy0), P(gx1 + 8, gy0 + 18), stroke: 2.2pt)
  draw.content(P(gx1 + 60, 330), rotate(90deg, reflow: true, text(size: fs(19))[翅端无量纲温度 $Theta$]), anchor: "center")
  // 刻度
  for v in (0, 0.5, 1.0) {
    let yy = gy1 - v * (gy1 - gy0)
    draw.line(P(gx0 - 12, yy), P(gx0, yy), stroke: 1.4pt)
    draw.content(P(gx0 - 22, yy), text(size: fs(18))[#v], anchor: "east")
    draw.line(P(gx1, yy), P(gx1 + 12, yy), stroke: 1.4pt)
    draw.content(P(gx1 + 22, yy), text(size: fs(18))[#v], anchor: "west")
  }
  for v in range(6) {
    let xx = gx0 + v / 5 * (gx1 - gx0)
    draw.line(P(xx, gy1), P(xx, gy1 + 10), stroke: 1.2pt)
    draw.content(P(xx, gy1 + 32), text(size: fs(18))[#v], anchor: "center")
  }
  draw.content(P(600, gy1 + 65), text(size: fs(20))[$m L$], anchor: "center")

  // 曲线 1：tanh mL（上升）
  let pts1 = ()
  let pts2 = ()
  for i in range(41) {
    let t = i / 40 * 5
    pts1.push(P(gx0 + t / 5 * (gx1 - gx0), gy1 - (calc.tanh(t)) * (gy1 - gy0)))
    pts2.push(P(gx0 + t / 5 * (gx1 - gx0), gy1 - (1 / calc.cosh(t)) * (gy1 - gy0)))
  }
  draw.line(..pts1, curve: "catmull-rom", stroke: 2.2pt)
  draw.line(..pts2, curve: "catmull-rom", stroke: 2.2pt)

  // 引线与文字标注
  draw.line(P(gx0 + 0.12 * (gx1 - gx0), gy1 - 0.1 * (gy1 - gy0)), P(gx0 + 0.12 * (gx1 - gx0), gy1 - 0.32 * (gy1 - gy0)), stroke: 1.4pt)
  draw.line(P(gx0 + 0.12 * (gx1 - gx0), gy1 - 0.32 * (gy1 - gy0)), P(gx0 + 0.12 * (gx1 - gx0) + 20, gy1 - 0.32 * (gy1 - gy0)), stroke: 1.4pt)
  draw.content(P(gx0 + 0.14 * (gx1 - gx0) + 25, gy1 - 0.32 * (gy1 - gy0)), text(size: fs(19))[$tanh m L$], anchor: "west")
  draw.line(P(gx0 + 0.24 * (gx1 - gx0), gy1 - 0.68 * (gy1 - gy0)), P(gx0 + 0.24 * (gx1 - gx0), gy1 - 0.52 * (gy1 - gy0)), stroke: 1.4pt)
  draw.line(P(gx0 + 0.24 * (gx1 - gx0), gy1 - 0.52 * (gy1 - gy0)), P(gx0 + 0.24 * (gx1 - gx0) + 15, gy1 - 0.52 * (gy1 - gy0)), stroke: 1.4pt)
  draw.content(P(gx0 + 0.24 * (gx1 - gx0) + 25, gy1 - 0.52 * (gy1 - gy0) - 12), text(size: fs(19))[$1$], anchor: "west")
  draw.content(P(gx0 + 0.24 * (gx1 - gx0) + 25, gy1 - 0.52 * (gy1 - gy0) + 22), text(size: fs(19))[$cosh m L$], anchor: "west")

  // 注释文字
  draw.line(P(500, 195), P(560, 230), stroke: 1.4pt)
  draw.line(P(500, 195), P(500, 250), stroke: 1.4pt)
  draw.line(P(500, 250), P(500, 330), stroke: 1.4pt)
  draw.content(P(505, 255), text(size: fs(18))[增加翅长至 L=3/m 后], anchor: "west")
  draw.content(P(505, 285), text(size: fs(18))[热流几乎不再], anchor: "west")
  draw.content(P(505, 315), text(size: fs(18))[明显增加], anchor: "west")
  draw.content(P(505, 345), text(size: fs(18))[], anchor: "west")
  draw.content(P(505, 430), text(size: fs(18))[当 L=5/m 时], anchor: "west")
  draw.content(P(505, 460), text(size: fs(18))[翅端过余温度], anchor: "west")
  draw.content(P(505, 490), text(size: fs(18))[小于 1.4%，], anchor: "west")
  draw.content(P(505, 520), text(size: fs(18))[], anchor: "west")

  // ================= 下图：沿程温度 =================
  let hx0 = 160
  let hx1 = 780
  let hy0 = 720
  let hy1 = 1210
  draw.line(P(hx0, hy1), P(hx0, hy0), stroke: 2.2pt)
  draw.line(P(hx0, hy1), P(hx1 + 25, hy1), stroke: 2.2pt)
  draw.line(P(hx0, hy0), P(hx0 - 8, hy0 + 18), stroke: 2.2pt)
  draw.line(P(hx0, hy0), P(hx0 + 8, hy0 + 18), stroke: 2.2pt)
  // 刻度
  for v in (0, 0.5, 1.0) {
    let yy = hy1 - v * (hy1 - hy0)
    draw.line(P(hx0 - 12, yy), P(hx0, yy), stroke: 1.4pt)
    draw.content(P(hx0 - 22, yy), text(size: fs(18))[#v], anchor: "east")
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let xx = hx0 + v * (hx1 - hx0)
    draw.line(P(xx, hy1), P(xx, hy1 + 10), stroke: 1.2pt)
    draw.content(P(xx, hy1 + 32), text(size: fs(17))[#v], anchor: "center")
  }
  draw.content(P(90, 950), rotate(-90deg, reflow: true, text(size: fs(19))[无量纲温度 $Theta$]), anchor: "center")
  draw.content(P(520, hy1 + 70), text(size: fs(19))[无量纲轴向位置 $xi = x\/L$], anchor: "center")

  // 曲线：Theta = cosh(mL(1-xi))/cosh(mL)
  let cases = ((1, "mL=1 (a very stumpy fin)"), (2, "mL=2"), (3, "mL=3"), (5, "mL=5"))
  for c in cases {
    let mL = c.at(0)
    let pts = ()
    for i in range(31) {
      let xi = i / 30
      let val = calc.cosh(mL * (1 - xi)) / calc.cosh(mL)
      pts.push(P(hx0 + xi * (hx1 - hx0), hy1 - val * (hy1 - hy0)))
    }
    draw.line(..pts, curve: "catmull-rom", stroke: 2pt)
  }
  draw.content(P(hx0 + 310, hy0 + 130), text(size: fs(17))[mL=1（很短的翅片）], anchor: "west")
  draw.content(P(hx0 + 390, hy0 + 330), text(size: fs(17))[mL=2], anchor: "west")
  draw.content(P(hx0 + 400, hy0 + 390), text(size: fs(17))[mL=3], anchor: "west")
  draw.content(P(200, 900), text(size: fs(17))[mL=5], anchor: "west")
  draw.content(P(200, 932), text(size: fs(17))[（过长], anchor: "west")
  draw.content(P(200, 964), text(size: fs(17))[设计的翅片）], anchor: "west")
})
