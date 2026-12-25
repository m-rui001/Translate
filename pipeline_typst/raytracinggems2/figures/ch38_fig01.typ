// ============================================================
// 图 38-1：命中组继承树（849×373 像素）
// 根为 Generic Surface Hit Group，下分树木/石材/结构三类，
// 再各自派生三种叶子命中组；底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 373pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 圆角节点框 + 居中标签
#let node(x, y, w, h, fill, body, dark: false) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fill, stroke: 1.2pt + black, radius: 6pt)
  draw.content(P(x + w / 2, y + h / 2), anchor: "center",
    text(size: 14pt, weight: "bold", fill: if dark { white } else { black }, body))
}
#let link(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 1.4pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 373), fill: white, stroke: none)
  // 连线（先画线，节点覆盖其上）
  link(429, 60, 223, 138)
  link(429, 60, 425, 138)
  link(429, 60, 644, 138)
  link(223, 182, 57, 260)
  link(223, 182, 147, 260)
  link(223, 182, 235, 260)
  link(425, 182, 353, 260)
  link(425, 182, 443, 260)
  link(425, 182, 533, 260)
  link(644, 182, 637, 260)
  link(644, 182, 725, 260)
  link(644, 182, 809, 260)
  // 根节点
  node(388, 18, 82, 42, rgb(155, 170, 80), [通用表面命中组])
  // 中间层
  node(188, 138, 70, 44, rgb(160, 178, 160), [树木命中组])
  node(388, 138, 74, 44, rgb(190, 170, 200), [石材命中组])
  node(604, 138, 80, 44, rgb(130, 160, 205), [结构命中组])
  // 叶子层
  node(18, 260, 78, 44, rgb(30, 90, 55), [云杉命中组], dark: true)
  node(108, 260, 78, 44, rgb(200, 210, 195), [冷杉命中组])
  node(198, 260, 74, 44, rgb(150, 170, 95), [松树命中组])
  node(314, 260, 78, 44, rgb(125, 75, 165), [花岗岩命中组], dark: true)
  node(404, 260, 78, 44, rgb(215, 200, 205), [大理岩命中组])
  node(494, 260, 78, 44, rgb(175, 160, 190), [板岩命中组])
  node(598, 260, 78, 44, rgb(35, 95, 175), [酒店命中组], dark: true)
  node(686, 260, 78, 44, rgb(200, 205, 220), [学校命中组])
  node(774, 260, 74, 44, rgb(130, 145, 185), [塔楼命中组])
  // 底部绿色分隔线
  draw.line(P(14, 321), P(836, 321), stroke: 5pt + rgb(0, 71, 49))
})
