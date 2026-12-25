// =====================================================================
// 图 1.13 —— 空腔（hohlraum）对辐射能量的捕获：黑体辐射模型
// 原图：figures/fig01-13.png（1518×733 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 733
#let u = W / 1518
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#let red = rgb("#a21c1c")

#context canvas({
  draw.rect(P(0, 0), P(1518, 733), fill: white, stroke: none)

  // 外圆与内腔
  let cx = 560
  let cy = 365
  let R1 = 245
  let R2 = 190
  // 外圆
  draw.circle(P(cx, cy), radius: R1 * u * 1cm, fill: white, stroke: 2.2pt)
  // 内圆
  draw.circle(P(cx, cy), radius: R2 * u * 1cm, fill: white, stroke: 2.2pt)
  // 壁厚环带内的斜剖面线（沿径向裁剪）
  for i in range(0, 72) {
    let a = i / 72 * 2 * calc.pi
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    // 斜线方向固定 45°；画一条穿环的线并裁剪
    let px0 = cx + R2 * calc.cos(a)
    let py0 = cy + R2 * calc.sin(a)
    let px1 = cx + R1 * calc.cos(a)
    let py1 = cy + R1 * calc.sin(a)
    if calc.rem(i, 2) == 0 {
      draw.line(P(px0, py0), P(px1, py1), stroke: 1.2pt)
    }
  }
  // 重新描内外圆
  draw.circle(P(cx, cy), radius: R1 * u * 1cm, fill: none, stroke: 2.2pt)
  draw.circle(P(cx, cy), radius: R2 * u * 1cm, fill: none, stroke: 2.2pt)

  // 右侧小孔（缺口）
  draw.rect(P(cx + R2 - 4, cy - 28), P(cx + R1 + 4, cy + 28), fill: white, stroke: 1.8pt)
  draw.line(P(cx + R2, cy - 28), P(cx + R2, cy + 28), stroke: 1.8pt)
  draw.line(P(cx + R2 + 22, cy - 28), P(cx + R2 + 22, cy + 28), stroke: 1.8pt)

  // 入射辐射光线（红）
  draw.line(P(1280, 250), P(cx + R1 + 10, cy), stroke: (paint: red, thickness: 2.2pt))
  draw.line(P(cx + R1 + 10, cy), P(cx - 140, cy + 40), stroke: (paint: red, thickness: 2.2pt))
  // 腔内多次反射（红色带箭头细线）
  let rays = (
    (P(cx - 140, cy + 40), P(cx - 40, cy - 150)),
    (P(cx - 40, cy - 150), P(cx + 60, cy + 40)),
    (P(cx + 60, cy + 40), P(cx - 110, cy + 90)),
    (P(cx - 110, cy + 90), P(cx + 20, cy - 60)),
  )
  for r in rays {
    draw.line(r.at(0), r.at(1), stroke: (paint: red, thickness: 1.4pt))
  }
  // 反射散射小箭头
  let mini(x, y, dx, dy) = {
    draw.line(P(x, y), P(x + dx, y + dy), stroke: (paint: red, thickness: 1.2pt))
    draw.line(P(x + dx, y + dy), P(x + dx - dx * 0.25 - dy * 0.2, y + dy - dy * 0.25 + dx * 0.2), stroke: (paint: red, thickness: 1.2pt))
  }
  // 顶部反射扇
  mini(cx - 40, cy - 150, -50, -40)
  mini(cx - 40, cy - 150, 30, -50)
  mini(cx - 40, cy - 150, 80, -30)
  // 左下反射扇
  mini(cx - 140, cy + 40, -70, 20)
  mini(cx - 140, cy + 40, -30, 60)
  mini(cx - 140, cy + 40, 10, 70)
  // 右下反射扇
  mini(cx + 60, cy + 40, 70, 30)
  mini(cx + 60, cy + 40, 60, 70)
  mini(cx + 60, cy + 40, 20, 80)

  // 左侧标注
  draw.content(P(180, 255), text(size: fs(20))[空腔保持], anchor: "center")
  draw.content(P(180, 285), text(size: fs(20))[均匀的], anchor: "center")
  draw.content(P(180, 315), text(size: fs(20))[温度], anchor: "center")
  draw.line(P(315, 300), P(cx - R1 + 15, cy - 205), stroke: 1.6pt)
  draw.line(P(cx - R1 + 15, cy - 205), P(cx - R1 + 30, cy - 198), stroke: 1.6pt)
  draw.line(P(cx - R1 + 15, cy - 205), P(cx - R1 + 22, cy - 218), stroke: 1.6pt)

  // 右侧入射光线标注（沿光线方向倾斜）
  draw.content(P(1110, 205), rotate(-20deg, text(size: fs(20))[一束辐射能]), anchor: "center")
  draw.content(P(1120, 385), text(size: fs(20))[射线进入后即被], anchor: "west")
  draw.content(P(1120, 415), text(size: fs(20))[捕获。壁面吸收], anchor: "west")
  draw.content(P(1120, 445), text(size: fs(20))[并散射能量，], anchor: "west")
  draw.content(P(1120, 475), text(size: fs(20))[反射迅速消失。], anchor: "west")
})
