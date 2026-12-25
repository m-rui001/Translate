// =====================================================================
// 图 1.9 —— 流体绕流浸没物体时的流线与尾迹（对流换热）
// 原图：figures/fig01-09.png（1205×278 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 278
#let u = W / 1205
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1205, 278), fill: white, stroke: none)

  // 左侧来流温度标注
  draw.content(P(110, 140), text(size: fs(26))[$T_infinity$], anchor: "center")

  // 物体（带斜线填充的椭圆体）
  let cx = 580
  let cy = 150
  let rx = 150
  let ry = 62
  // 外轮廓
  draw.circle(P(cx, cy), radius: rx * u * 1cm, fill: white, stroke: 2pt)
  // 用斜线填充物体
  for i in range(-8, 9) {
    let x = cx + i * 22
    draw.line(P(x - 20, cy - 58), P(x + 20, cy + 58), stroke: 1.2pt)
  }
  // 重新描外轮廓（遮住溢出斜线）
  let epts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    epts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..epts, close: true, fill: none, stroke: 2.2pt)
  draw.content(P(cx + 10, cy + 5), text(size: fs(26))[$T_"body"$], anchor: "center")

  // 来流流线（左侧平行线，带箭头）
  for i in range(-3, 4) {
    let y = cy + i * 26
    draw.line(P(10, y), P(cx - rx - 15, y), stroke: 1.8pt)
  }
  // 绕流流线（上下包络）
  let top = (P(cx - rx, cy - 60), P(cx - 80, cy - 95), P(cx + 50, cy - 105), P(cx + rx + 10, cy - 70))
  let bot = (P(cx - rx, cy + 60), P(cx - 80, cy + 95), P(cx + 50, cy + 105), P(cx + rx + 10, cy + 70))
  // 多条流线：外侧到内侧
  for k in range(3) {
    let off = k * 16
    // 上方：从左水平段逐渐上抬再回到右侧
    let up = (
      P(10, cy - 78 - off), P(cx - 120, cy - 78 - off),
      P(cx - 40, cy - 112 - off), P(cx + 60, cy - 118 - off), P(cx + 210, cy - 80 - off),
      P(1200, cy - 78 - off),
    )
    draw.line(..up, curve: "catmull-rom", stroke: 1.8pt)
    let dn = (
      P(10, cy + 78 + off), P(cx - 120, cy + 78 + off),
      P(cx - 40, cy + 112 + off), P(cx + 60, cy + 118 + off), P(cx + 210, cy + 80 + off),
      P(1200, cy + 78 + off),
    )
    draw.line(..dn, curve: "catmull-rom", stroke: 1.8pt)
  }
  // 内侧流线（贴近物体）
  draw.line(..(P(10, cy - 40), P(cx - 160, cy - 40), P(cx - 90, cy - 78), P(cx + 30, cy - 76), P(cx + 170, cy - 40), P(1200, cy - 40)), curve: "catmull-rom", stroke: 1.8pt)
  draw.line(..(P(10, cy + 40), P(cx - 160, cy + 40), P(cx - 90, cy + 78), P(cx + 30, cy + 76), P(cx + 170, cy + 40), P(1200, cy + 40)), curve: "catmull-rom", stroke: 1.8pt)

  // 流向箭头
  let arrow(x, y) = {
    draw.line(P(x, y), P(x - 16, y - 7), stroke: 1.8pt)
    draw.line(P(x, y), P(x - 16, y + 7), stroke: 1.8pt)
  }
  arrow(300, cy - 78)
  arrow(300, cy - 40)
  arrow(300, cy + 40)
  arrow(300, cy + 78)
  arrow(900, cy - 40)
  arrow(900, cy + 40)

  // 尾迹涡旋（右侧）
  draw.arc(P(cx + 230, cy - 55), radius: 26 * u * 1cm, start: 20deg, stop: 320deg, stroke: 1.8pt)
  draw.arc(P(cx + 300, cy + 30), radius: 24 * u * 1cm, start: 200deg, stop: 520deg, stroke: 1.8pt)
  draw.arc(P(cx + 370, cy - 20), radius: 20 * u * 1cm, start: 100deg, stop: 420deg, stroke: 1.8pt)
  draw.arc(P(cx + 450, cy + 40), radius: 20 * u * 1cm, start: 240deg, stop: 560deg, stroke: 1.8pt)
  draw.arc(P(cx + 430, cy - 60), radius: 16 * u * 1cm, start: 0deg, stop: 300deg, stroke: 1.8pt)
  draw.arc(P(cx + 500, cy - 10), radius: 18 * u * 1cm, start: 150deg, stop: 480deg, stroke: 1.8pt)
  draw.arc(P(cx + 530, cy + 50), radius: 14 * u * 1cm, start: 30deg, stop: 330deg, stroke: 1.8pt)
})
