// F00479：裁判（Referee）向 Alice、Bob 发送 x、y，Alice/Bob 向裁判返回 a、b 的示意（照片以矢量插画近似）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 641 / 830, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 830
#let H = 641
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#000000")
#let graybg = rgb("#d8d8d8")
#let graybg2 = rgb("#c4c0b4")
#let skin = rgb("#e6e2da")
#let dark = rgb("#4a4a4a")

#let T(x, y, body, sz: 30) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
// 粗实心箭头
#let FatArrow(ax, ay, bx, by, w: 8, head: 46) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(ax, ay), P(bx - ux * head * 0.7, by - uy * head * 0.7), stroke: (paint: ink, thickness: L(w)))
  let px = -uy
  let py = ux
  let hw = head * 0.42
  let mx = bx - ux * head * 0.74
  let my = by - uy * head * 0.74
  draw.line(
    P(bx, by), P(mx + px * hw, my + py * hw), P(bx - ux * head * 1.5, by - uy * head * 1.5),
    P(mx - px * hw, my - py * hw), close: true, fill: ink, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 裁判照片（条纹制服人物，矢量插画近似） ============
  draw.rect(P(365, 0), P(470, 196), fill: rgb("#ededed"), stroke: none)
  // 身体（条纹衫）
  draw.rect(P(378, 78), P(462, 196), fill: white, stroke: none)
  for k in range(9) {
    let xx = 380 + k * 9
    draw.line(P(xx, 82), P(xx + 4, 196), stroke: (paint: rgb("#1a1a1a"), thickness: L(3.6)))
  }
  // 头部与帽子
  draw.circle(P(417, 44), radius: L(23), fill: skin, stroke: (paint: rgb("#3a3a3a"), thickness: L(1.6)))
  draw.line(P(392, 38), P(442, 38), stroke: (paint: ink, thickness: L(10)))
  draw.rect(P(398, 18), P(436, 34), fill: dark, stroke: none)
  // 交叉双臂
  draw.line(P(390, 110), P(452, 148), stroke: (paint: rgb("#1a1a1a"), thickness: L(6)))
  draw.line(P(448, 108), P(388, 150), stroke: (paint: rgb("#1a1a1a"), thickness: L(6)))
  T(414, 232, "裁判", sz: 30)

  // ============ Alice 照片（棕褐色调人物，矢量插画近似） ============
  draw.rect(P(0, 358), P(175, 562), fill: graybg2, stroke: none)
  // 长发
  draw.line(P(38, 430), P(30, 545), P(60, 560), stroke: (paint: rgb("#6b5a3e"), thickness: L(18)), join: "round")
  draw.line(P(120, 430), P(140, 555), stroke: (paint: rgb("#6b5a3e"), thickness: L(16)), join: "round")
  // 脸与肩
  draw.circle(P(88, 470), radius: L(30), fill: skin, stroke: none)
  draw.line(P(50, 545), P(88, 520), P(135, 548), stroke: (paint: rgb("#a89a7c"), thickness: L(20)), join: "round")
  draw.line(P(66, 452), P(108, 452), stroke: (paint: rgb("#3a3020"), thickness: L(8)))
  T(88, 600, "Alice", sz: 32)

  // ============ Bob 照片（黑白人物，矢量插画近似） ============
  draw.rect(P(665, 357), P(830, 575), fill: rgb("#5a5a5a"), stroke: none)
  // 头发
  draw.circle(P(748, 410), radius: L(34), fill: rgb("#1c1c1c"), stroke: none)
  // 脸
  draw.circle(P(750, 462), radius: L(32), fill: rgb("#cfcfcf"), stroke: none)
  // 衣领与肩
  draw.line(P(682, 575), P(748, 520), P(830, 560), stroke: (paint: rgb("#dddddd"), thickness: L(24)), join: "round")
  T(752, 600, "Bob", sz: 32)

  // ============ 四条消息箭头与标签 ============
  FatArrow(336, 170, 178, 336)        // 裁判 → Alice：x
  FatArrow(500, 170, 662, 338)        // 裁判 → Bob：y
  FatArrow(222, 410, 340, 300)        // Alice → 裁判：a
  FatArrow(628, 414, 512, 302)        // Bob → 裁判：b
  T(240, 218, [$x$], sz: 44)
  T(598, 222, [$y$], sz: 44)
  T(290, 390, [$a$], sz: 44)
  T(558, 382, [$b$], sz: 44)
})
