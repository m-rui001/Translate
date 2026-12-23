// =====================================================================
// 图 4.95 —— 油水界面处颗粒稳定的 SEM 显微形貌（三幅并列）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_95.png（1062×355 px）
//
// 内容：三幅灰度扫描电镜照片（矢量示意近似，位置/尺寸/标注与原图对应）：
//   (1) 油滴边缘：上部为平滑油相，左下为棒状/纤维状颗粒，标注“oil”，
//       标尺 300 nm；
//   (2) 水中絮凝体：深灰背景上的云状团聚体，标尺 600 nm；
//   (3) 水相中的球形颗粒堆积：左侧为密堆积球体，右侧深色水相，标注“water”，
//       标尺 300 nm。
// 所有“照片”均由矢量渐变、圆与旋转短线示意近似；标尺白框与文字逐像素对照。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1062
#set page(width: W * 1cm, height: 355 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#1A1A1A")

// 三幅照片的矩形范围
#let boxes = ((12, 342, 12, 342), (366, 695, 12, 341), (722, 1049, 14, 341))

// 确定性线性同余随机数（固定种子，可复现）
#let lcg(st, n) = calc.rem(st * 1103515245 + 12345, 2147483648)
#let frac(v) = v / 2147483648

// ---------------------------------------------------------------------
// 照片 (1)：油滴（平滑曲面）+ 左下棒状颗粒
// ---------------------------------------------------------------------
#let sem-oil(x0, x1, y0, y1) = {
  // 深灰基底（颗粒床）
  draw.rect(P(x0, y0), P(x1, y1), fill: gradient.linear(rgb("#8A8C8F"), rgb("#4E5053"), rgb("#3A3C3F"), angle: -70deg), stroke: none)
  // 左上角平滑油相：大圆弧边界（亮灰曲面）
  let oilg = gradient.linear(rgb("#C9CBCE"), rgb("#A6A8AB"), rgb("#7C7E81"), angle: -30deg)
  draw.line(
    P(x0, y0), P(x1, y0), P(x1, 150), P(300, 190), P(240, 176),
    P(190, 150), P(150, 112), P(120, 70), P(96, 34), P(x0, y0),
    close: true, fill: oilg, stroke: none,
  )
  // 左下角棒状颗粒：固定伪随机分布
  let st = 12345
  for i in range(105) {
    st = lcg(st, 0)
    let rx = frac(st)
    st = lcg(st, 0)
    let ry = frac(st)
    st = lcg(st, 0)
    let ra = frac(st)
    st = lcg(st, 0)
    let rr = frac(st)
    // 集中在左下 2/3 区域及底部边缘
    let cx = x0 + 10 + rx * 250
    let cy = 175 + ry * 140
    let len = 9 + ra * 15
    let ang = -75 + rr * 40
    // 棒体（圆头线，亮灰白）：按屏幕坐标手动计算旋转后的两端点
    let dx = len * calc.cos(ang * 1deg)
    let dy = len * calc.sin(ang * 1deg)
    draw.line(P(cx - dx, cy - dy), P(cx + dx, cy + dy), stroke: (paint: rgb("#DCDEE0"), thickness: 1.4pt, cap: "round"))
  }
  // 底部边缘的高亮颗粒带
  for i in range(34) {
    st = lcg(st, 0)
    let rx = frac(st)
    st = lcg(st, 0)
    let ry = frac(st)
    draw.circle(P(x0 + 8 + rx * 310, y1 - 6 - ry * 14), radius: (1.6 + 2.2 * rx) * u, fill: rgb("#E6E8EA").transparentize(20%), stroke: none)
  }
  // 标注 “oil”
  draw.content(P(211, 80), anchor: "center", text(size: 9pt, fill: rgb("#F3F4F5"), weight: "bold")[oil])
}

// ---------------------------------------------------------------------
// 照片 (2)：水相中的絮凝团聚体
// ---------------------------------------------------------------------
#let sem-floc(x0, x1, y0, y1) = {
  // 深灰背景
  draw.rect(P(x0, y0), P(x1, y1), fill: gradient.linear(rgb("#8B8D90"), rgb("#6B6D70"), rgb("#3F4144"), angle: -60deg), stroke: none)
  let st = 777
  // 云状团聚体：中等灰度的大斑块
  for i in range(80) {
    st = lcg(st, 0); let r1 = frac(st)
    st = lcg(st, 0); let r2 = frac(st)
    st = lcg(st, 0); let r3 = frac(st)
    let cx = x0 + 30 + r1 * 240
    let cy = y0 + 30 + r2 * 250
    let rr = 8 + r3 * 22
    let g = 160 + 70 * r3
    draw.circle(P(cx, cy), radius: (rr * u, rr * 0.8 * u), fill: rgb(int(g), int(g), int(g) + 2).transparentize(60%), stroke: none)
  }
  // 细小亮颗粒（絮体中的初级粒子）
  for i in range(150) {
    st = lcg(st, 0); let r1 = frac(st)
    st = lcg(st, 0); let r2 = frac(st)
    st = lcg(st, 0); let r3 = frac(st)
    let cx = x0 + 20 + r1 * 290
    let cy = y0 + 20 + r2 * 300
    let v = 190 + 55 * r3
    draw.circle(P(cx, cy), radius: (1.0 + 1.8 * r3) * u, fill: rgb(int(v), int(v), int(v)).transparentize(30%), stroke: none)
  }
  // 底部较暗的水相阴影
  draw.rect(P(x0, y1 - 26), P(x1, y1), fill: gradient.linear(rgb("#FFFFFF00"), rgb("#2A2C2F").transparentize(40%), angle: -90deg), stroke: none)
}

// ---------------------------------------------------------------------
// 照片 (3)：球形颗粒堆积 + 水相
// ---------------------------------------------------------------------
#let sem-spheres(x0, x1, y0, y1) = {
  // 深灰水相背景（右侧较暗）
  draw.rect(P(x0, y0), P(x1, y1), fill: gradient.linear(rgb("#6E7073"), rgb("#4B4D50"), rgb("#333538"), angle: -20deg), stroke: none)
  let st = 4242
  // 左侧密堆积球体：按行列 + 抖动排布
  for row in range(16) {
    for col in range(16) {
      st = lcg(st, 0); let r1 = frac(st)
      st = lcg(st, 0); let r2 = frac(st)
      let cx = x0 + 8 + col * 17 + r1 * 9
      let cy = y0 + 8 + row * 20 + r2 * 9
      // 右侧边界呈不规则斜线：x > 约 985-0.4*(y-y0) 处为水相
      let edge = 992 - (cy - y0) * 0.28
      if cx < edge {
        let rad = 5.2 + r1 * 2.4
        // 球体：径向灰度（亮心暗边）用三层圆近似
        draw.circle(P(cx, cy), radius: rad * u, fill: rgb("#8E9093"), stroke: none)
        draw.circle(P(cx - 1, cy - 1), radius: (rad - 1.2) * u, fill: rgb("#C9CBCE"), stroke: none)
        draw.circle(P(cx - 2, cy - 2), radius: (rad - 3.4) * u, fill: rgb("#E4E5E7"), stroke: none)
      }
    }
  }
  // 右侧水相中的少量游离小球
  for i in range(8) {
    st = lcg(st, 0); let r1 = frac(st)
    st = lcg(st, 0); let r2 = frac(st)
    draw.circle(P(1010 + r1 * 32, y0 + 40 + r2 * 250), radius: (2.5 + 2 * r1) * u, fill: rgb("#B8BABD"), stroke: none)
  }
  // 标注 “water”
  draw.content(P(945, 177), anchor: "center", text(size: 9pt, fill: rgb("#E9EAEB"), weight: "bold")[water])
}

// ---------------------------------------------------------------------
// 标尺白框（圆角矩形 + 黑条 + 文字）
// ---------------------------------------------------------------------
#let scalebox(x0, y0, x1, y1, barx0, barx1, label) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2.5 * u, fill: rgb("#FFFFFF"), stroke: none)
  draw.rect(P(barx0, 297), P(barx1, 309), fill: rgb("#000000"), stroke: none)
  draw.content(P((barx0 + barx1) / 2, 322), anchor: "center", text(size: 8pt, fill: c-ink, label))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1062, 355), fill: white, stroke: none)

  // 三幅 SEM 照片
  sem-oil(12, 342, 12, 342)
  sem-floc(366, 695, 12, 341)
  sem-spheres(722, 1049, 14, 341)

  // 照片外框细线（原图有细灰边框）
  for (x0, x1, y0, y1) in boxes {
    draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: rgb("#B0B0B0"), thickness: 0.6pt))
  }

  // 标尺：300 nm / 600 nm / 300 nm
  scalebox(246, 291, 340, 340, 265, 320, [300 nm])
  scalebox(600, 291, 693, 337, 633, 660, [600 nm])
  scalebox(954, 290, 1047, 339, 963, 1042, [300 nm])
})
