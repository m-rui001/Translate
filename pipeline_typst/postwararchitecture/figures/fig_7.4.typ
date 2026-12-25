// ============================================================
// 图 7.4 国际设计学院 1971 年暑期班广告（矢量重绘）
// 原图：postwararchitecture/figures/fig_7.4.png（823×398）
// 说明：重绘左侧招生正文与右侧“SUMMER SESSION”放射状标志、竖排联系方式。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let H = W * 398 / 823
#let u = W / 823
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)
#let trot = rotate

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(823, 398), fill: white, stroke: none)
  // 顶部细黑线
  draw.line(P(0, 0), P(823, 0), stroke: 1.6pt + luma(10))

  // ---------- 左侧正文（小号衬线体，逐行还原换行） ----------
  let fs = 6.8pt
  let lh = 15.2
  let tx0 = 4
  let ty = 14
  let put(y, s, weight: "regular", size: fs) = draw.content(P(tx0, y), anchor: "north-west", text(size: size, weight: weight, fill: luma(15), tracking: 0.12em, font: ("Times New Roman", "Noto Sans SC"))[#s])
  put(13, "暑期学校，1971", weight: "bold", size: 9.6pt)
  let body = (
    "本次暑期学校旨在提供论坛与平台，并营造",
    "最佳环境。除提供独特机会，促进不同观点",
    "交融、交流，并与各类人物和思想直接接触",
    "外，还希望从关于教育、职业角色以及环境",
    "问题处理方式的各种冲突态度中激发出新的",
    "综合。",
    "已同意参加者包括 Archigram、R. Banham、",
    "A. Boyarsky、P. Dunnican、Y. Friedman、",
    "N. Habraken、H. Hollein、C. Jencks、",
    "P. Kartvedt、A. Kopp、R. Landau、",
    "B. Lundsten、R. Maxwell、N. Morganthaler、",
    "G. Pask、M. Pawley、B. Richards、",
    "H. Rittel、C. Rowe、T. Stevens 以及 J. Stirling。",
    "7 月 12 日至 8 月 20 日在伦敦举行，各类",
    "工作坊、专题与论辩小组、国家主题日以及",
    "可能的欧洲大陆联动将丰富活动内容。",
  )
  for (i, s) in body.enumerate() {
    put(40 + i * lh, s)
  }
  // 图形署名
  draw.content(P(464, 357), anchor: "west", text(size: 6.0pt, weight: "bold", fill: luma(15))[图像：Sampson/Fether])

  // ---------- 右侧标志框 ----------
  let bx0 = 493
  let bx1 = 792
  let by0 = 31
  let by1 = 351
  // 双线装饰边框（四角带方形缺口）
  draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), close: true, stroke: 1.0pt + luma(15), fill: none)
  draw.line(P(bx0 + 8, by0 + 6), P(bx1 - 8, by0 + 6), P(bx1 - 8, by1 - 6), P(bx0 + 8, by1 - 6), close: true, stroke: 0.5pt + luma(40), fill: none)
  // 四角小方框
  for q in ((bx0 + 1, by0 + 1), (bx1 - 16, by0 + 1), (bx0 + 1, by1 - 16), (bx1 - 16, by1 - 16)) {
    draw.rect(P(q.at(0), q.at(1)), P(q.at(0) + 15, q.at(1) + 15), fill: white, stroke: 0.9pt + luma(15))
  }

  // 放射状扇形（中心在左下角附近），灰色楔形与白色射线交替
  let cx = 530
  let cy = 350
  let rmax = 300
  let wedges = 12
  for k in range(wedges) {
    let a0 = (-88 + k * 4.8) * 1deg
    let a1 = a0 + 3.6deg
    let p1 = P(cx + rmax * calc.cos(a0), cy + rmax * calc.sin(a0))
    let p2 = P(cx + rmax * calc.cos(a1), cy + rmax * calc.sin(a1))
    let shade = if calc.even(k) { rgb("#9c9c9c") } else { rgb("#6f6f6f") }
    draw.line(P(cx, cy), p1, p2, close: true, fill: shade, stroke: none)
  }
  // 扇形内白色细射线
  for k in range(13) {
    let a = (-88 + k * 4.8) * 1deg
    draw.line(P(cx, cy), P(cx + rmax * calc.cos(a), cy + rmax * calc.sin(a)), stroke: 2.0pt + white)
  }
  // 扇形下方黑色水平块
  draw.rect(P(594, 230), P(792, 322), fill: luma(16), stroke: none)
  // 大号黑色“4”形（帆状）图案：位于左下，部分超出框
  draw.line(P(530, 290), P(566, 205), P(598, 290), close: true, fill: luma(12), stroke: none)
  draw.line(P(590, 292), P(646, 196), P(660, 292), close: true, fill: luma(14), stroke: none)
  draw.line(P(520, 300), P(660, 300), stroke: 34pt + luma(13))
  draw.circle(P(615, 330), radius: 34 * u, fill: luma(14), stroke: none)
  draw.circle(P(600, 322), radius: 16 * u, fill: rgb("#d8d8d4"), stroke: none)
  draw.circle(P(628, 320), radius: 15 * u, fill: rgb("#d8d8d4"), stroke: none)

  // 沿圆弧排布的黑色粗体“SUMMER SESSION”
  let label = "暑期学校"
  let arc-cx = 650
  let arc-cy = 278
  let arc-rx = 138
  let arc-ry = 188
  let n = label.clusters().len()
  for (i, ch) in label.clusters().enumerate() {
    if ch != " " {
      let a = (245 + i * 16.5) * 1deg // 屏幕角度：245° 左上 → 270° 顶部 → 294° 右上
      let px = arc-cx + arc-rx * calc.cos(a)
      let py = arc-cy + arc-ry * calc.sin(a)
      // 椭圆切线方向
      let dx = -arc-rx * calc.sin(a)
      let dy = arc-ry * calc.cos(a)
      let rot = calc.atan2(dy, dx)
      draw.content(P(px, py), anchor: "center", text(size: 20pt, weight: "bold", fill: luma(10), font: ("Arial", "Noto Sans SC"))[
        #trot(rot, reflow: true)[#ch]
      ])
    }
  }

  // 右侧竖排联系方式（由下向上阅读）
  let contact = (
    "欲了解详情，请联系 Alvin Boyarsky，",
    "国际设计研究院院长，伦敦",
    "Upper Park Road 28 号，N.W.3。",
  )
  for (i, s) in contact.enumerate() {
    draw.content(P(798 + i * 9.0, 245), anchor: "center", text(size: 4.4pt, weight: "bold", fill: luma(15))[
      #trot(90deg, reflow: true)[#s]
    ])
  }
})
