// =====================================================================
// 图 4.6 —— 外翅片管与内翅片管实物照片（1–8 号样件及管阵）
// 原图：figures/fig04-06.png（1154×2085 px）
// 说明：照片用灰阶矢量示意近似，配图说明完整重排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 2085
#let u = W / 1154
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 水平翅片管：cx,cy 中心，L 长，R 半径；type 0=环翅片，1=锯齿翅片，2=螺旋翅片
#let finned(cx, cy, L, R, type) = {
  draw.rect(P(cx - L / 2, cy - R), P(cx + L / 2, cy + R), fill: rgb("#9a9a9a"), stroke: 1.4pt)
  if type == 0 {
    for i in range(calc.floor(L / 18)) {
      let x = cx - L / 2 + 10 + i * 18
      draw.line(P(x, cy - R - 8), P(x, cy + R + 8), stroke: (paint: rgb("#555"), thickness: 2pt))
    }
  } else if type == 1 {
    for i in range(calc.floor(L / 12)) {
      let x = cx - L / 2 + 8 + i * 12
      draw.line(P(x, cy - R - 10), P(x + 6, cy + R + 8), stroke: (paint: rgb("#555"), thickness: 1.6pt))
    }
  } else {
    for i in range(calc.floor(L / 16)) {
      let x = cx - L / 2 + 8 + i * 16
      draw.line(P(x, cy - R - 8), P(x + 10, cy + R + 8), stroke: (paint: rgb("#666"), thickness: 1.4pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1154, 2085), fill: white, stroke: none)

  // ================= 上图：8 种外翅片管 =================
  draw.rect(P(80, 60), P(1010, 620), fill: rgb("#ededed"), stroke: 1.2pt)
  // 1) 普通圆翅片管
  finned(260, 250, 270, 42, 0)
  draw.content(P(120, 195), text(size: fs(20))[1)], anchor: "west")
  // 2) 锯齿圆翅片管（左中）
  finned(250, 430, 230, 38, 1)
  draw.content(P(120, 390), text(size: fs(20))[2)], anchor:"west")
  // 3) 螺旋卷绕翅片管（右中）
  finned(700, 430, 280, 40, 2)
  draw.content(P(860, 390), text(size: fs(20))[3)], anchor: "west")
  // 4) 压制螺旋翅片管（中小）
  finned(560, 330, 150, 34, 2)
  draw.content(P(470, 300), text(size: fs(20))[4)], anchor: "west")
  // 5) 铜螺旋翅片（上方小）
  finned(520, 120, 180, 40, 2)
  draw.content(P(415, 80), text(size: fs(20))[5)], anchor: "west")
  // 8) 刷状翅片（右上小）
  finned(720, 120, 180, 42, 1)
  draw.content(P(830, 75), text(size: fs(20))[8)], anchor: "west")
  // 6) 铜翅片管（右中长）
  finned(800, 260, 280, 36, 0)
  draw.content(P(900, 210), text(size: fs(20))[6)], anchor: "west")
  // 7) 螺旋压痕管（底部）
  finned(620, 540, 260, 34, 2)
  draw.content(P(450, 510), text(size: fs(20))[7)], anchor: "west")

  // 图注 a
  draw.content(
    P(80, 650),
    block(width: 930 * u * 1cm, {
      set text(size: fs(21))
      par(justify: true, leading: 0.8em)[
        a. 外翅片管八例：1)、2) 典型商业等厚圆翅片；3)、4) 锯齿圆翅片与凹坑螺旋绕制圆翅片，均用于增大 $overline(h)$；5) 内外螺旋绕制铜盘管；6)、8) 螺旋绕制及由基材加工的刷状翅片；7) 螺旋压痕管，用于强化对流并增大表面积。
      ]
    }),
    anchor: "north-west",
  )

  // ================= 下图：内翅片管阵 =================
  draw.rect(P(130, 1280), P(1040, 1860), fill: rgb("#ededed"), stroke: 1.2pt)
  // 管阵：多根竖直短管，带不同内翅片形状
  let xs = (200, 290, 390, 500, 610, 720, 830, 940)
  for j in range(xs.len()) {
    let x = xs.at(j)
    let h = 300 - (calc.rem(j, 3)) * 40
    let y = 1760 - h
    // 管外形
    draw.rect(P(x - 34, y), P(x + 34, 1760), fill: rgb("#c9c9c9"), stroke: 1.6pt)
    // 顶部圆口与内翅片
    draw.circle(P(x, y), radius: 30 * u * 1cm, fill: rgb("#7a7a7a"), stroke: 1.4pt)
    if calc.rem(j, 3) == 0 {
      // 放射状内翅片
      for k in range(8) {
        let a = k / 8 * 2 * calc.pi
        draw.line(P(x, y), P(x + 26 * calc.cos(a), y + 26 * calc.sin(a)), stroke: 1.2pt)
      }
    } else if calc.rem(j, 3) == 1 {
      draw.circle(P(x, y), radius: 12 * u * 1cm, fill: rgb("#3e3e3e"), stroke: none)
      draw.circle(P(x, y), radius: 20 * u * 1cm, fill: none, stroke: 1.2pt)
    } else {
      for k in range(6) {
        draw.line(P(x - 24 + k * 9, y - 24), P(x - 24 + k * 9, y + 24), stroke: 1.2pt)
      }
    }
  }
  // 图注 b
  draw.content(
    P(130, 1900),
    block(width: 900 * u * 1cm, {
      set text(size: fs(21))
      par(justify: true, leading: 0.8em)[
        b. 商用内翅片管阵列（照片由 Noranda Metal Industries, Inc. 提供）
      ]
    }),
    anchor: "north-west",
  )
})
