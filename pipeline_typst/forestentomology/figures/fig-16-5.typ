// 图 16.5 1996 与 1998 年球果/种子受害比例（4 幅饼图 a–d）
// 原图 1198×1206 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 1206
#let W = 12.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 单幅饼图：中心、半径、扇区（起始角,角度,类型,数值标签位置）——角度屏幕顺时针，0=右
// 类型：white=白、black=黑、hatch=水平条纹
#let pie(cx, cy, r, secs, labels) = {
  let acc = -90
  for (ang, kind) in secs {
    let a0 = acc
    let a1 = acc + ang
    let steps = calc.max(2, int(ang / 2))
    let poly = ()
    poly.push(P(cx, cy))
    for k in range(steps + 1) {
      let t = (a0 + (a1 - a0) * k / steps) * 1deg
      poly.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
    }
    draw.line(..poly, close: true, fill: if kind == "black" { rgb("#2B2B2B") } else { white },
      stroke: 1.1pt + rgb("#222222"))
    if kind == "hatch" {
      // 在该扇区内绘制水平条纹：逐条裁剪在圆内
      let y = cy - r + 9
      while y < cy + r {
        let dy = y - cy
        let half = calc.sqrt(calc.max(0, r * r - dy * dy))
        // 判断该水平线是否落在当前扇区角度范围内：按角度逐步取样
        let xa = 1e9
        let xb = -1e9
        let stepsx = 40
        for k in range(stepsx + 1) {
          let x = cx - half + 2 * half * k / stepsx
          // 点 (x, y) 的角度
          let ang = calc.atan2(y - cy, x - cx) / 1deg
          if ang < 0 { ang += 360 }
          let aa0 = calc.rem(a0, 360)
          let aa1 = calc.rem(a1, 360)
          let inside = if aa1 >= aa0 { ang >= aa0 and ang <= aa1 } else { ang >= aa0 or ang <= aa1 }
          if inside {
            xa = calc.min(xa, x)
            xb = calc.max(xb, x)
          }
        }
        if xb > xa {
          draw.line(P(xa + 2, y), P(xb - 2, y), stroke: 0.8pt + rgb("#222222"))
        }
        y += 12
      }
    }
    acc = a1
  }
  // 数值标签
  for (lx, ly, txt, col) in labels {
    draw.content(P(cx + lx, cy + ly), anchor: "center", text(size: 7.8pt, fill: col)[#txt])
  }
}

// 扇区定义：自 12 点方向（屏幕 -90°）顺时针；转换为屏幕角
// 每幅：白、黑、条纹的三段比例（%）→ 顺时针顺序按原图：
// a: 白 43.8（12点→约5点），黑 35.7（→约9点），条纹 20.5（→12点）
// b: 白 56.8，黑 18.9，条纹 24.3
// c: 白 19.0，黑 20.6，条纹 60.4
// d: 白 69.2，黑 22.1，条纹 8.7

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // a 1996
  draw.content(P(20, 18), anchor: "north", text(size: 9.6pt)[a])
  draw.content(P(78, 18), anchor: "north", text(size: 9.6pt)[1996])
  // 屏幕角从 -90 开始顺时针：白在右半（-90 → -90+43.8%*360）
  let p = 360 / 100
  pie(300, 290, 270, (
    (43.8 * p, "white"),
    (35.7 * p, "black"),
    (20.5 * p, "hatch"),
  ), (
    (95, -30, "43.8", rgb("#222222")),
    (-120, 40, "35.7", rgb("#FFFFFF")),
    (20, -170, "20.5", rgb("#222222")),
  ))

  // b 1998
  draw.content(P(630, 18), anchor: "north", text(size: 9.6pt)[b])
  draw.content(P(688, 18), anchor: "north", text(size: 9.6pt)[1998])
  pie(900, 300, 270, (
    (56.8 * p, "white"),
    (18.9 * p, "black"),
    (24.3 * p, "hatch"),
  ), (
    (105, -20, "56.8", rgb("#222222")),
    (-120, 50, "18.9", rgb("#FFFFFF")),
    (10, -160, "24.3", rgb("#222222")),
  ))

  // c 1996
  draw.content(P(20, 620), anchor: "north", text(size: 9.6pt)[c])
  draw.content(P(78, 620), anchor: "north", text(size: 9.6pt)[1996])
  pie(300, 910, 270, (
    (19.0 * p, "white"),
    (20.6 * p, "black"),
    (60.4 * p, "hatch"),
  ), (
    (40, -50, "19.0", rgb("#222222")),
    (100, 60, "20.6", rgb("#222222")),
    (-90, 90, "60.4", rgb("#222222")),
  ))

  // d 1998
  draw.content(P(630, 620), anchor: "north", text(size: 9.6pt)[d])
  draw.content(P(688, 620), anchor: "north", text(size: 9.6pt)[1998])
  pie(900, 900, 270, (
    (69.2 * p, "white"),
    (22.1 * p, "black"),
    (8.7 * p, "hatch"),
  ), (
    (110, 0, "69.2", rgb("#222222")),
    (-110, 40, "22.1", rgb("#222222")),
    (10, -160, "8.7", rgb("#222222")),
  ))
})
