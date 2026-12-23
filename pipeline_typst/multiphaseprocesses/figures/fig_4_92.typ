// =====================================================================
// 图 4.92 —— 不同 HDK® 气相二氧化硅颗粒表面的静态接触角照片与测量值
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_92.png（1062×523 px）
//
// 内容：
//   * 三列表格：Particle type | HDK®H18 | HDK®H2000 | HDK®H20；
//     第一行是接触角液滴照片（矢量示意近似）及测量值 156±4°、142±5°、131±4°；
//     第二行是 AFM 扫描层与 RMS 粗糙度文字标签（该图底部被裁切处保留原有文字）。
//   * 液滴照片：由「深色基底 + 暗色环形液滴 + 白色中心透光孔」构成，
//     位置、尺寸、开口大小逐一对照原图像素测量；属矢量示意近似。
//   * 表格只有内部竖线（列分隔 x=228/495/770），无左右外框；
//     横线位于 y=12.5/53/275/510，左右端 x=12..1048。
//
// 坐标沿用原图像素（左上原点、y 向下），P(x,y) 换算为画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1062×523，宽 18 cm（保持宽高比）
#let W = 18
#let u = W / 1062 // 1 原图像素 = u cm
#set page(width: W * 1cm, height: 523 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let P(x, y) = (x * u, -y * u)

// 调色
#let c-ink = rgb("#231F20")
#let c-line = rgb("#1A1A1A")
#let font-main = 10pt // 表格正文（原图字高约 20 px）

// ---------------------------------------------------------------------
// 表格辅助：细黑线
// ---------------------------------------------------------------------
#let hline(y, x0: 12, x1: 1048) = draw.line(P(x0, y), P(x1, y), stroke: 1.1pt + c-line)
#let vline(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: 1.1pt + c-line)

// 居中文字
#let ctext(x, y, body, size: font-main, weight: "regular") = draw.content(
  P(x, y), anchor: "center", text(size: size, weight: weight, fill: c-ink, body),
)

// ---------------------------------------------------------------------
// 接触角照片的矢量示意近似
//   基底：深近黑矩形（顶部/底部略亮，做成竖向渐变）
//   液滴：暗色椭圆环 + 中心白色透光孔（原图为背光拍摄的座滴轮廓）
// ---------------------------------------------------------------------
#let base-slab(x0, x1, ytop, ybot) = {
  let g = gradient.linear(
    rgb("#4A4C50"), rgb("#0A0B14"), rgb("#0A0B14"), rgb("#2A2A2E"),
    angle: -90deg,
  )
  draw.rect(P(x0, ytop), P(x1, ybot), fill: g, stroke: none)
}

#let droplet-ring(cx, cy, rx, ry, hx, hy, hr) = {
  // 外环：主体近黑，叠加稍亮的灰色高光椭圆模拟玻璃反光体积感
  let g = gradient.linear(rgb("#3A3D45"), rgb("#080A12"), rgb("#05060C"), angle: -120deg)
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: g, stroke: none)
  // 内部透光孔（白色）
  draw.circle(P(hx, hy), radius: hr * u, fill: rgb("#FCFCFD"), stroke: none)
  // 孔边缘淡灰过渡环
  draw.circle(P(hx, hy), radius: (hr + 1.5) * u, fill: none, stroke: (paint: rgb("#C9CCD2"), thickness: 0.6pt))
}

// ---------------------------------------------------------------------
// AFM 高度图（矢量示意近似）
//   暖色热图底（浅黄→橙→红褐→黑），叠加固定伪随机分布的半透明云斑，
//   seed 固定 => 输出稳定、可复现；不读取/不描摹原图。
// ---------------------------------------------------------------------
#let afm-panel(x0, y0, sz, bright: 0.7, seed: 7, contrast: 1.0, dark-corners: false, bright-corner: false) = {
  // 底色：整体橙黄，左上较亮、右下较暗（或反之）
  let base0 = rgb("#FFF2B8").lighten((bright - 0.6) * 15%)
  let base1 = rgb("#D9762A")
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: gradient.linear(base0, rgb("#F7B84A"), base1, angle: -60deg), stroke: none)

  // 确定性伪随机（线性同余，循环内联）
  let st = seed * 7919 + 17
  let palette = (
    (rgb("#FFFBDF"), 72%),   // 高亮峰
    (rgb("#FFE07A"), 72%),   // 亮黄
    (rgb("#F7A93C"), 75%),   // 橙
    (rgb("#D06A22"), 72%),   // 红褐
    (rgb("#9A2C14"), 70%),   // 深红
    (rgb("#4A100C"), 65%),   // 暗谷
  )
  let n = 130
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r1 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r2 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r3 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r4 = st / 2147483648
    let rr = sz * (0.025 + 0.075 * r3)
    let px = x0 + rr + r1 * (sz - 2 * rr)
    let py = y0 + rr + r2 * (sz - 2 * rr)
    let ri = int(r4 * palette.len())
    // 亮/暗偏好：中心区倾向中间色，越靠右下越暗
    let bias = if dark-corners { (px - x0) / sz * 0.5 + (py - y0) / sz * 0.5 }
      else if bright-corner { (1 - (px - x0) / sz) * 0.5 + (1 - (py - y0) / sz) * 0.5 }
      else { 0.4 }
    let k = calc.rem(int(((ri / palette.len()) * contrast + (bias - 0.5) * 0.9 + 0.75) * palette.len()), palette.len())
    let c = palette.at(calc.clamp(k, 0, palette.len() - 1))
    draw.circle(P(px, py), radius: (rr * (0.8 + 0.5 * r3) * u, rr * (0.7 + 0.5 * r1) * u),
      fill: c.at(0).transparentize(c.at(1)), stroke: none)
  }
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1062, 523), fill: white, stroke: none)

  // ------------------- 表头行（y 12.5 ~ 53） -------------------
  ctext(120, 33, [Particle type], weight: "bold")
  ctext(361.5, 33, [HDK#super[®]H18], weight: "bold")
  ctext(632.5, 33, [HDK#super[®]H2000], weight: "bold")
  ctext(909, 33, [HDK#super[®]H20], weight: "bold")

  // ------------------- 第一行：接触角（y 53 ~ 275） -------------------
  // 原图该行标签靠单元格底部放置（y≈243~263）
  ctext(87.5, 254, [Contact angle [°]])

  // 三幅液滴照片（坐标由原图逐一量得）
  base-slab(241, 482, 186, 242)
  droplet-ring(362.5, 123.8, 70, 61, 361.7, 130, 20.5)
  base-slab(512, 753, 190, 242)
  droplet-ring(633, 129.5, 70, 60.5, 630, 143, 18)
  base-slab(790, 1033, 195, 242)
  droplet-ring(909.5, 131.8, 70, 55.8, 909.5, 147.5, 15)

  // 各行测量值（原图 y≈260 处，位于照片下方）
  ctext(361.5, 261, [156 ± 4])
  ctext(632.5, 261, [142 ± 5])
  ctext(909, 261, [131 ± 4])

  // ------------------- 第二行：AFM 层与 RMS 粗糙度（y 275 ~ 510） -------------------
  // 左列原图保留三行文字（下半部分在原图中被裁切到基线处）
  ctext(87.5, 296, [AFM scan of])
  ctext(87.5, 324, [particle layer])
  ctext(87.5, 489, [RMS roughness [nm]])

  // 三幅 AFM 高度图（2 μm × 2 μm 扫描；矢量示意近似：暖色热图底 + 云斑模拟起伏）
  // 参数：面板左上角 (x, y)、边长 164 px；斑块密度/深浅按原图三幅图分别调整
  afm-panel(272, 284, 164, bright: 0.92, seed: 7, contrast: 1.25, dark-corners: true)
  afm-panel(543, 284, 164, bright: 0.60, seed: 23, contrast: 0.9)
  afm-panel(820, 284, 164, bright: 0.82, seed: 41, contrast: 1.1, bright-corner: true)

  // AFM 面板的坐标轴文字（原图：左侧 0/1/2 与 [μm]，底部 0/1/2 与 [μm]）
  for (x0, x1, cbx) in ((272, 435, 445), (543, 706, 717), (820, 983, 995)) {
    let ytop = 284
    let ybot = 447
    let ymid = (ytop + ybot) / 2
    // 左侧刻度
    draw.content(P(x0 - 9, ytop), anchor: "east", text(size: 7pt)[2])
    draw.content(P(x0 - 9, ymid), anchor: "east", text(size: 7pt)[1])
    draw.content(P(x0 - 9, ybot), anchor: "east", text(size: 7pt)[0])
    // 左侧纵轴标签（旋转 -90°）
    draw.content(P(x0 - 30, ymid), anchor: "center", text(size: 7pt, rotate(-90deg, reflow: true)[[μm]]))
    // 底部刻度与轴标签
    draw.content(P(x0, ybot + 10), anchor: "center", text(size: 6.5pt)[0])
    draw.content(P((x0 + x1) / 2, ybot + 10), anchor: "center", text(size: 6.5pt)[1])
    draw.content(P(x1, ybot + 10), anchor: "center", text(size: 6.5pt)[2])
    draw.content(P((x0 + x1) / 2, ybot + 24), anchor: "center", text(size: 6.5pt)[[μm]])

    // 色标（色条 x=cbx..cbx+25，y=322..418；上亮下暗）
    let cb = gradient.linear(
      rgb("#FFFDE0"), rgb("#FFE887"), rgb("#FFB038"), rgb("#D9621F"),
      rgb("#8A1A12"), rgb("#2A0B0D"), rgb("#050505"),
      angle: -90deg,
    )
    draw.rect(P(cbx, 322), P(cbx + 25, 418), fill: cb, stroke: none)
    draw.content(P(cbx + 12, 314), anchor: "center", text(size: 7.5pt)[200nm])
    draw.content(P(cbx + 12, 425), anchor: "center", text(size: 7.5pt)[0 nm])
  }

  // RMS 粗糙度测量值（原图 y≈493，居中于各列）
  ctext(361.5, 493, [36 ± 5])
  ctext(632.5, 493, [21 ± 6])
  ctext(909, 493, [25 ± 5])

  // ------------------- 表格线（先画线再叠文字亦可，文字不跨线） -------------------
  for y in (12.5, 53, 275, 510) { hline(y) }
  for x in (228, 495, 770) { vline(x, 12.5, 510) }
})
