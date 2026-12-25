// =====================================================================
// 图 1.16 —— 两物体间的净辐射换热（是否包含与其他物体的交换）
// 原图：figures/fig01-16.png（1371×878 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 878
#let u = W / 1371
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 1.8pt)
  let a = calc.atan2(-(y2 - y1), x2 - x1)
  draw.line(P(x2, y2), P(x2 - 16 * calc.cos(a - 0.4rad), y2 + 16 * calc.sin(a - 0.4rad)), stroke: 1.8pt)
  draw.line(P(x2, y2), P(x2 - 16 * calc.cos(a + 0.4rad), y2 + 16 * calc.sin(a + 0.4rad)), stroke: 1.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(1371, 878), fill: white, stroke: none)

  // ================= a) 物体 1 仅向物体 2 辐射 =================
  // 两块带斜线的平行平板
  let x1 = 185
  let x2 = 425
  let yt = 200
  let yb = 620
  // 板 1
  draw.line(P(x1, yt), P(x1, yb), stroke: 2.2pt)
  for i in range(16) {
    let y = yt + i * 26
    draw.line(P(x1, y), P(x1 - 22, y + 18), stroke: 1.4pt)
  }
  // 板 2
  draw.line(P(x2, yt), P(x2, yb), stroke: 2.2pt)
  for i in range(16) {
    let y = yt + i * 26
    draw.line(P(x2, y), P(x2 + 22, y + 18), stroke: 1.4pt)
  }
  // 顶部“to ∞”
  draw.content(P(x1 - 10, 155), text(size: fs(22))[至 ∞], anchor: "center")
  draw.content(P(x2 + 10, 155), text(size: fs(22))[至 ∞], anchor: "center")
  // 箭头朝上、朝下
  arrow(x1, yb + 10, x1, yt - 25)
  arrow(x2, yb + 10, x2, yt - 25)
  arrow(x1 + 35, yt - 20, x1 + 35, yb + 20)
  arrow(x2 - 35, yt - 20, x2 - 35, yb + 20)

  // 温度标注
  draw.content(P(x1 + 55, 510), text(size: fs(24))[$T_1$], anchor: "west")
  draw.content(P(x2 + 40, 555), text(size: fs(24))[$T_2$], anchor: "west")
  // 净热流 Q_net 斜箭头
  draw.line(P(x1, 420), P(x2 + 45, 445), stroke: 2pt)
  draw.line(P(x2 + 45, 445), P(x2 + 26, 432), stroke: 2pt)
  draw.line(P(x2 + 45, 445), P(x2 + 24, 448), stroke: 2pt)
  draw.content(P(300, 400), text(size: fs(22))[$Q_("net")$], anchor: "center")

  // 子图题
  draw.content(P(320, 730), text(size: fs(21))[a) 物体 1 仅向], anchor: "center")
  draw.content(P(320, 765), text(size: fs(21))[物体 2 辐射], anchor: "center")

  // ================= b) 物体 1 同时向物体 2 与其他物体辐射 =================
  // 上方物体 2（长条云团）
  let pts2 = (
    P(960, 235), P(1040, 195), P(1160, 185), P(1280, 200),
    P(1330, 250), P(1320, 320), P(1240, 350), P(1120, 355),
    P(1020, 340), P(955, 300),
  )
  draw.line(..pts2, close: true, fill: white, stroke: 2pt, curve: "catmull-rom")
  // 下方物体 1（圆形云团）
  let cx1 = 1060
  let cy1 = 620
  draw.circle(P(cx1, cy1), radius: 85 * u * 1cm, fill: white, stroke: 2pt)
  // 点状阴影
  for i in range(20) {
    let a = i * 0.9
    draw.circle(P(cx1 - 45 + calc.rem(i * 17, 70), cy1 + 20 + calc.rem(i * 11, 55)), radius: 1.5 * u * 1cm, fill: black, stroke: none)
  }
  draw.content(P(1180, 265), text(size: fs(24))[$T_2$], anchor: "center")
  draw.content(P(cx1, cy1), text(size: fs(24))[$T_1$], anchor: "center")

  // 物体1 → 物体2 向上弧形箭头
  draw.line(..(P(cx1 - 25, cy1 - 90), P(cx1 - 5, 540), P(cx1 + 45, 440), P(cx1 + 40, 360)), curve: "catmull-rom", stroke: 1.8pt)
  draw.line(P(cx1 + 40, 360), P(cx1 + 26, 380), stroke: 1.8pt)
  draw.line(P(cx1 + 40, 360), P(cx1 + 48, 383), stroke: 1.8pt)

  // 物体2 → 物体1 向下弧形箭头
  draw.line(..(P(cx1 + 75, 360), P(cx1 + 95, 440), P(cx1 + 85, 520), P(cx1 + 50, 555)), curve: "catmull-rom", stroke: 1.8pt)
  draw.line(P(cx1 + 50, 555), P(cx1 + 70, 548), stroke: 1.8pt)
  draw.line(P(cx1 + 50, 555), P(cx1 + 58, 535), stroke: 1.8pt)

  // 其他物体箭头（向右）
  draw.line(P(cx1 + 85, cy1 - 40), P(1280, 610), stroke: 1.8pt)
  draw.line(P(1280, 610), P(1260, 600), stroke: 1.8pt)
  draw.line(P(1280, 610), P(1258, 616), stroke: 1.8pt)
  draw.line(P(cx1 + 85, cy1 + 15), P(1280, 665), stroke: 1.8pt)
  draw.line(P(1280, 665), P(1258, 660), stroke: 1.8pt)
  draw.line(P(1280, 665), P(1260, 676), stroke: 1.8pt)

  // 右侧标注
  draw.content(P(1060, 455), text(size: fs(22))[$Q_("net") = Q_(1-2) - Q_(2-1)$], anchor: "center")
  draw.content(P(1120, 590), text(size: fs(21))[$Q_("其他物体" - 1)$], anchor: "west")
  draw.content(P(1120, 640), text(size: fs(21))[$Q_(1 - "其他物体")$], anchor: "west")

  // 子图题
  draw.content(P(1060, 730), text(size: fs(21))[b) 物体 1 不仅向物体 2 辐射], anchor: "center")
  draw.content(P(1060, 765), text(size: fs(21))[也向其他物体辐射], anchor: "center")
})
