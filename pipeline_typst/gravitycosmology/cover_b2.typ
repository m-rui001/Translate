#import "../_b2coverkit.typ": b2cover
#import "@preview/cetz:0.5.3": canvas

// 封面主视觉：恒星与多轨道行星系统。
// 深蓝底色上散布星点，中央为暖金色恒星及柔和光晕；
// 多条倾角不同的椭圆轨道上分布行星、小卫星与一颗带尾彗星，
// 与“引力、宇宙学与天体物理学”的主题呼应。
#let gc-art(w, c1, c2, c3) = {
  let unit = w / 15.0
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let ci = draw.circle
    let cx = 7.55
    let cy = 3.72

    // 确定性散列星点（避免规则斜线排列）
    let rnd(v) = v - calc.floor(v)
    for k in range(118) {
      let r1 = rnd(calc.sin(k * 12.9898 + 4.1) * 43758.5453)
      let r2 = rnd(calc.sin(k * 78.233 + 9.7) * 24634.6345)
      let x = 0.25 + 14.25 * r1
      let y = 0.20 + 7.05 * r2
      let r = if calc.rem(k, 17) == 0 { 0.042 } else if calc.rem(k, 7) == 0 { 0.030 } else { 0.018 }
      let col = if calc.rem(k, 5) == 0 { c1 } else { c3 }
      ci((x, y), radius: r, fill: col.transparentize(if calc.rem(k, 4) == 0 { 22% } else { 58% }), stroke: none)
    }

    // 椭圆轨道点列
    let epts(rx, ry, rot, n: 100) = range(n + 1).map(i => {
      let a = 2 * calc.pi * i / n
      let x0 = rx * calc.cos(a)
      let y0 = ry * calc.sin(a)
      (cx + x0 * calc.cos(rot) - y0 * calc.sin(rot), cy + x0 * calc.sin(rot) + y0 * calc.cos(rot))
    })
    let orbit(rx, ry, rot, col, thick: 0.72pt, dash: none) = {
      let pts = epts(rx, ry, rot)
      if dash == none {
        draw.catmull(..pts, stroke: (paint: col, thickness: thick))
      } else {
        draw.catmull(..pts, stroke: (paint: col, thickness: thick, dash: dash))
      }
    }
    let on-orbit(rx, ry, rot, deg) = {
      let a = deg * calc.pi / 180
      let x0 = rx * calc.cos(a)
      let y0 = ry * calc.sin(a)
      (cx + x0 * calc.cos(rot) - y0 * calc.sin(rot), cy + x0 * calc.sin(rot) + y0 * calc.cos(rot))
    }

    // 轨道盘面柔光
    draw.catmull(..epts(6.4, 2.35, -17deg), close: true, fill: c2.transparentize(95%), stroke: none)
    draw.catmull(..epts(4.1, 1.45, -17deg), close: true, fill: c1.transparentize(95%), stroke: none)

    // 倾角与半径各异的轨道
    let rot = -17deg
    orbit(1.55, 0.52, rot, c1.transparentize(22%), thick: 0.86pt)
    orbit(2.55, 0.86, rot, c2.transparentize(32%), thick: 0.72pt)
    orbit(3.65, 1.24, rot, c1.transparentize(28%), thick: 0.72pt)
    orbit(4.85, 1.68, rot, c2.transparentize(38%), thick: 0.68pt)
    orbit(6.15, 2.18, rot, c1.transparentize(38%), thick: 0.62pt)
    // 一条高倾角轨道，增加空间层次
    orbit(5.25, 2.85, 38deg, c2.transparentize(55%), thick: 0.55pt, dash: (3pt, 3pt))

    // 行星与卫星
    let pl1 = on-orbit(1.55, 0.52, rot, 48deg)
    ci(pl1, radius: 0.105, fill: c2.transparentize(6%), stroke: none)
    ci(pl1, radius: 0.20, fill: c2.transparentize(88%), stroke: none)

    let pl2 = on-orbit(2.55, 0.86, rot, 160deg)
    ci(pl2, radius: 0.17, fill: c1.transparentize(6%), stroke: none)
    ci(pl2, radius: 0.31, fill: c1.transparentize(87%), stroke: none)

    // 带环行星
    let pl3 = on-orbit(3.65, 1.24, rot, 300deg)
    let ringpts = range(61).map(i => {
      let a = 2 * calc.pi * i / 60
      let xr = 0.31 * calc.cos(a)
      let yr = 0.105 * calc.sin(a)
      (pl3.at(0) + xr * calc.cos(-24deg) - yr * calc.sin(-24deg), pl3.at(1) + xr * calc.sin(-24deg) + yr * calc.cos(-24deg))
    })
    draw.catmull(..ringpts, stroke: (paint: c1.transparentize(35%), thickness: 0.65pt))
    ci(pl3, radius: 0.19, fill: c3.transparentize(12%), stroke: none)
    ci(pl3, radius: 0.32, fill: c1.transparentize(88%), stroke: none)

    let pl4 = on-orbit(4.85, 1.68, rot, 205deg)
    ci(pl4, radius: 0.13, fill: c2.transparentize(10%), stroke: none)
    // 小卫星轨道
    draw.catmull(..(range(41).map(i => {
      let a = 2 * calc.pi * i / 40
      (pl4.at(0) + 0.34 * calc.cos(a), pl4.at(1) + 0.16 * calc.sin(a))
    })), stroke: (paint: c3.transparentize(60%), thickness: 0.42pt))
    ci((pl4.at(0) + 0.30, pl4.at(1) + 0.09), radius: 0.048, fill: c3.transparentize(28%), stroke: none)

    let pl5 = on-orbit(6.15, 2.18, rot, 35deg)
    ci(pl5, radius: 0.09, fill: c2.transparentize(25%), stroke: none)

    // 彗星：位于外侧，带渐淡尾迹
    let comet = on-orbit(6.15, 2.18, rot, 320deg)
    let tail = ((comet.at(0), comet.at(1)), (comet.at(0) + 0.55, comet.at(1) + 0.22), (comet.at(0) + 1.10, comet.at(1) + 0.38), (comet.at(0) + 1.75, comet.at(1) + 0.46))
    draw.catmull(..tail, stroke: (paint: c3.transparentize(55%), thickness: 1.3pt))
    draw.catmull(..tail.slice(2), stroke: (paint: c3.transparentize(78%), thickness: 0.7pt))
    ci(comet, radius: 0.085, fill: c3.transparentize(8%), stroke: none)
    ci(comet, radius: 0.22, fill: c3.transparentize(82%), stroke: none)

    // 中央恒星与光晕
    ci((cx, cy), radius: 2.25, fill: c1.transparentize(96%), stroke: none)
    ci((cx, cy), radius: 1.35, fill: c1.transparentize(91%), stroke: none)
    ci((cx, cy), radius: 0.76, fill: c1.transparentize(82%), stroke: none)
    ci((cx, cy), radius: 0.38, fill: c1.transparentize(18%), stroke: none)
    ci((cx, cy), radius: 0.19, fill: rgb("#fff7e4"), stroke: none)
    // 十字星芒
    for (dx, dy) in ((1.05, 0), (0, 0.62)) {
      draw.line((cx - dx, cy - dy), (cx + dx, cy + dy), stroke: (paint: c1.transparentize(55%), thickness: 0.55pt))
      draw.line((cx - dy * 0.5, cy + dx), (cx + dy * 0.5, cy - dx), stroke: (paint: c1.transparentize(72%), thickness: 0.45pt))
    }
  })
}

#let b2cover-page() = b2cover((
  layout: "dark",
  motif: "orbit",
  art-fn: gc-art,
  title-font: "serif",
  panel: rgb("#0b1026"),
  panel2: rgb("#1a2456"),
  accent: rgb("#f0c060"),
  accent2: rgb("#8fb8ff"),
  kicker: "LECTURE NOTES IN PHYSICS · VOLUME 1022 · SPRINGER 2023",
  title: ("引力、宇宙学", "与天体物理学"),
  sub: ("与女性先驱者一同探索与发现之旅",),
  orig: "Gravity, Cosmology, and Astrophysics: A Journey of Exploration and Discovery with Female Pioneers",
  author: ("Betti Hartmann　Jutta Kunz　编",),
  author-en: ("Jocelyn Bell Burnell　序",),
  footer: ("原书 Lecture Notes in Physics 1022 · Springer（2023）· CC BY 4.0", "中文全译本 · 坟头草 译"),
))
