// 图 4.6：“单颗粒模型”示意。
// 上：由许多带裂纹小颗粒组成的阳极（橙）与阴极（浅蓝），中间为隔膜；
// 下：整个电极用单个特征颗粒代替，假定电极中所有颗粒经历相同的电解质电势 φ 与浓度 c。
// 原图 1295 × 622 px
#set page(width: 15cm, height: 15 * 622 / 1295 * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 24pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1295
#let H = 622
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-orange = rgb("#f4b68b")
#let c-lblue = rgb("#bcd6ed")
#let c-mblue = rgb("#6ea6ce")
#let c-lgray = rgb("#eaeaea")

// 颗粒填充圆（细橙色/蓝色描边）
#let _particle(cx, cy, r, fill, edge) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 0.8pt + edge)
}

// 颗粒内裂纹：由确定性伪随机参数生成的若干条锯齿状径向裂纹 + 分支
#let _cracks(cx, cy, r, seed) = {
  let out = ()
  let n = 5
  for j in range(n) {
    // 每条裂纹的初始方位、起止半径均由伪随机相位决定（各颗粒图案不同）
    let a0 = 2 * calc.pi * (j + 0.35 * calc.sin(seed * 1.3 + j * 2.3)) / n
    let r0 = r * (0.04 + 0.16 * (0.5 + 0.5 * calc.sin(seed * 2.1 + j * 1.9)))
    let r1 = r * (0.72 + 0.23 * (0.5 + 0.5 * calc.cos(seed * 0.9 + j * 2.7)))
    let pts = ()
    for k in range(5) {
      let t = k / 4
      let rr = r0 + (r1 - r0) * t
      let aa = a0 + 0.24 * calc.sin(seed * 1.9 + j * 2.2 + k * 1.7) * t
      pts.push(P(cx + rr * calc.cos(aa), cy + rr * calc.sin(aa)))
    }
    out += draw.line(..pts, stroke: 1.2pt + c-ink)
    // 部分裂纹在约 0.5 半径处产生一条分叉
    if calc.fract(seed * 0.37 + j * 0.61) > 0.3 {
      let t = 0.5
      let bx = cx + (r0 + (r1 - r0) * t) * calc.cos(a0)
      let by = cy + (r0 + (r1 - r0) * t) * calc.sin(a0)
      let sgn = if calc.fract(seed * 0.71 + j * 0.33) > 0.5 { 1 } else { -1 }
      let ba = a0 + sgn * 0.75
      out += draw.line(P(bx, by), P(bx + r * 0.34 * calc.cos(ba), by + r * 0.34 * calc.sin(ba)),
        stroke: 1.2pt + c-ink)
    }
  }
  out
}

// 阳极颗粒清单：(cx, cy, r, seed)
#let anode-parts = (
  (168, 92, 37, 1.0), (512, 110, 33, 2.0), (351, 130, 37, 3.0),
  (252, 158, 54, 4.0), (448, 177, 54, 5.0), (148, 181, 41, 6.0),
  (346, 235, 48, 7.0), (539, 258, 54, 8.0), (251, 265, 42, 9.0),
  (145, 282, 52, 10.0), (432, 321, 54, 11.0),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上图：多颗粒电极 ====================
  // 顶部区域标题
  draw.content(P(78, 55), text(size: 16pt)[集流体], anchor: "center")
  draw.content(P(341, 55), text(size: 18pt)[阳极], anchor: "center")
  draw.content(P(648, 55), text(size: 18pt)[隔膜], anchor: "center")
  draw.content(P(990, 55), text(size: 18pt)[阴极], anchor: "center")
  draw.content(P(1214, 55), text(size: 16pt)[集流体], anchor: "center")

  // 外框与三个区域底色
  draw.rect(P(93, 91), P(547, 317), fill: white, stroke: none)
  draw.rect(P(549, 91), P(744, 317), fill: c-lgray, stroke: none)
  draw.rect(P(746, 91), P(1200, 317), fill: white, stroke: none)
  draw.rect(P(91, 89.5), P(1201, 318.5), fill: none, stroke: 1.5pt + c-ink)
  draw.line(P(547.5, 89.5), P(547.5, 318.5), stroke: 1.5pt + c-ink)
  draw.line(P(744.5, 89.5), P(744.5, 318.5), stroke: 1.5pt + c-ink)

  // 阳极颗粒（原图坐标），裁剪到阳极区域内
  let anode-body = ()
  for (cx, cy, r, seed) in anode-parts {
    anode-body += _particle(cx, cy, r, c-orange, rgb("#f09d66"))
    anode-body += _cracks(cx, cy, r, seed)
  }
  draw.clip(draw.rect(P(93, 91), P(547, 317), stroke: none), anode-body)
  // 阴极颗粒（与阳极几何完全相同，水平平移 654 px），裁剪到阴极区域内
  let cathode-body = ()
  for (cx, cy, r, seed) in anode-parts {
    cathode-body += _particle(cx + 654, cy, r, c-lblue, rgb("#7ba9cd"))
    cathode-body += _cracks(cx + 654, cy, r, seed + 0.7)
  }
  draw.clip(draw.rect(P(746, 91), P(1200, 317), stroke: none), cathode-body)

  // ==================== 下图：单颗粒模型 ====================
  // 电极区域底色与框线
  draw.rect(P(93, 360), P(547, 589), fill: white, stroke: none)
  draw.rect(P(549, 360), P(744, 589), fill: c-lgray, stroke: none)
  draw.rect(P(746, 360), P(1200, 589), fill: white, stroke: none)
  draw.rect(P(91, 358.5), P(1201, 590.5), fill: none, stroke: 1.5pt + c-ink)
  draw.line(P(547.5, 358.5), P(547.5, 590.5), stroke: 1.5pt + c-ink)
  draw.line(P(744.5, 358.5), P(744.5, 590.5), stroke: 1.5pt + c-ink)

  // 单个特征颗粒：阳极（橙）与阴极（浅蓝），各含裂纹
  _particle(322, 457, 72, c-orange, rgb("#f09d66"))
  _cracks(322, 457, 72, 12.0)
  _particle(970, 490, 72, c-lblue, rgb("#7ba9cd"))
  _cracks(970, 490, 72, 13.0)

  // 电解质浓度 c 分布（橙色）：阳极内近水平，隔膜与阴极内缓慢下降
  let c-curve = ((96, 368), (200, 368.5), (300, 369), (400, 369.5), (547, 370.5),
    (560, 372), (600, 378), (650, 386), (700, 394), (745, 400.5),
    (765, 401.5), (800, 403), (900, 406), (1000, 409), (1100, 412), (1195, 415))
  draw.line(..c-curve.map(((x, y)) => P(x, y)), stroke: 2.8pt + c-orange)

  // 电解质电势 φ 分布（蓝色）：阳极内水平，隔膜内下降，阴极内平缓
  let phi-curve = ((96, 542), (300, 546), (547, 550), (560, 554), (600, 563),
    (650, 573), (700, 579), (745, 582), (760, 583.5), (800, 584),
    (900, 585), (1100, 586), (1195, 585.5))
  draw.line(..phi-curve.map(((x, y)) => P(x, y)), stroke: 2.8pt + c-mblue)

  // 右侧标注：c 与 ϕ
  draw.content(P(1222, 403), text(size: 21pt)[$c$], anchor: "center")
  draw.content(P(1226, 575), text(size: 21pt)[$phi.alt$], anchor: "center")
})
