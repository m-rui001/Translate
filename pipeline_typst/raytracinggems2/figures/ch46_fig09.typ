// ============================================================
// 图 46-9：反射/透射光线与法向夹角（884×387 像素，含顶部正文残字）
// 灰色地面上的倾斜薄片，光线从地面点出发经多次反射/透射；
// N 为法向，绿弧标出反射夹角。
// ============================================================
#set page(width: 884pt, height: 387pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(120, 190, 40)

#let rrect(cx, cy, w, h, ang, fill) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.2pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 387), fill: white, stroke: none)
  // 顶部正文残字
  draw.content(P(16, 32), anchor: "west", text(size: 17pt)[ray tracing cost.])
  // 地面
  draw.rect(P(258, 308), P(668, 336), fill: rgb(200, 200, 200), stroke: none)
  // 薄片：下蓝、中浅蓝、上深灰
  rrect(436, 314, 46, 76, 0.45, rgb(160, 180, 220))
  rrect(421, 255, 52, 22, -0.35, rgb(200, 215, 235))
  rrect(471, 196, 52, 34, -0.35, rgb(80, 80, 80))
  // 光线路径
  draw.line(P(393, 318), P(497, 153), stroke: 1.3pt + black)
  draw.circle(P(497, 153), radius: 3.5, fill: black, stroke: none)
  draw.line(P(393, 318), P(382, 256), stroke: 1.3pt + black)
  draw.circle(P(382, 256), radius: 3, fill: white, stroke: 1pt + black)
  draw.line(P(382, 256), P(330, 172), stroke: 1.3pt + black)
  draw.line(..(P(321, 164), P(342, 180), P(338, 190)), close: true, fill: black, stroke: none)
  // 法向 N 虚线箭头
  draw.line(P(417, 265), P(417, 208), stroke: (paint: black, thickness: 1.3pt, dash: (5pt, 4pt)), mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(406, 212), anchor: "east", text(size: 15pt, weight: "bold")[N])
  // 绿色夹角弧
  for (cx, cy, r, a0, a1) in ((417, 265, 34, 250, 280), (474, 205, 20, 20, 70)) {
    let pts = ()
    for i in range(11) {
      let a = (a0 + (a1 - a0) * i / 10) * calc.pi / 180
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: 1.4pt + green)
  }
  // 底部绿色分隔线
  draw.line(P(16, 370), P(866, 370), stroke: 5pt + rgb(0, 71, 49))
})
