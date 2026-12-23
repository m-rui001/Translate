// =====================================================================
// 图 4.94 —— 二氧化硅纳米球表面改性后的颗粒性质（表 + 图注 + ζ 电位-粒子数曲线）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_94.png（1062×1364 px）
//
// 表格内容（5 列 × 5 行）：
//   Particle type | 50TMES | 50C18n- | 50C18n+ | 100C18n+
//   Surface modification：四种硅烷结构式 + 英文名称
//   ζ-Potential [mV]：-44 ± 3, -50 ± 3, +53 ± 4, +53 ± 4
//   Contact angle [°]：四幅接触角照片（含角度标注）+ 39±2, 113±3, 107±4, 105±3
//   AFM scan of particle layer / RMS roughness [nm]：四幅 AFM 高度图 + 10±2, 13±4, 17±4, 29±8
//
// 四种硅烷的结构式一律由 typed-smiles 按 SMILES 生成规范骨架式（长链以
// [CH₂]₁₆ 括号缩写标签表示，与原图一致）；其余文字、表格线、照片示意、
// AFM 热图均用 CeTZ 按原图像素坐标绘制。
// 照片与 AFM 高度图为矢量示意近似（位置、尺寸、文字、色标与原图对应）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1062×735，宽 18 cm
#let W = 18
#let u = W / 1062 // 1 原图像素 = u cm
// typed-smiles 的键长由 canvas 的 length 决定：令 1 键长 = 22 px
#let bond-px = 20
#let L = bond-px * u
#set page(width: W * 1cm, height: (1364 - 900) * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 画布坐标：以「键长」为单位（1 单位 = 22 原图像素）
#let P(x, y) = (x / bond-px, -(y - 900) / bond-px)

#let c-ink = rgb("#1A1A1A")
#let font-main = 10pt
#let font-name = 8.5pt

// 居中文字
#let ctext(x, y, body, size: font-main, weight: "regular") = draw.content(
  P(x, y), anchor: "center", text(size: size, weight: weight, fill: c-ink, body),
)

// ---------------------------------------------------------------------
// 接触角照片（矢量示意近似）
//   x0..x1, y0..y1：照片矩形；dome 参数控制液滴轮廓
// ---------------------------------------------------------------------
#let photo-bg(x0, x1, y0, y1) = {
  // 浅灰背景（中部略亮，模拟背光）
  draw.rect(P(x0, y0), P(x1, y1), fill: gradient.linear(rgb("#F4F5F7"), rgb("#C9CCD0"), rgb("#E8E9EB"), angle: -90deg), stroke: none)
}

// 平展基底暗带（照片下部）
#let photo-substrate(x0, x1, ytop, ybot) = {
  let g = gradient.linear(rgb("#1B1D20"), rgb("#05060A"), rgb("#101114"), angle: -90deg)
  draw.rect(P(x0, ytop), P(x1, ybot), fill: g, stroke: none)
}

// 座滴轮廓（暗色椭圆冠 + 白色高光孔）
#let sessile(cx, cy, rx, ry, hole-x: none, hole-y: none, hole-r: 0) = {
  let g = gradient.linear(rgb("#3C4046"), rgb("#0B0D12"), rgb("#05060A"), angle: -110deg)
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: g, stroke: none)
  if hole-r > 0 {
    draw.circle(P(if hole-x == none { cx } else { hole-x }, if hole-y == none { cy } else { hole-y }), radius: hole-r * u, fill: rgb("#F7F8F9"), stroke: none)
  }
}

// 绿色角度标注
#let angle-label(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 6pt, fill: rgb("#1FA64A"), weight: "bold", s))

// ---------------------------------------------------------------------
// AFM 高度图（矢量示意近似；seed 固定，可复现）
// ---------------------------------------------------------------------
#let afm-panel(x0, y0, sz, seed: 7, bright: 0.7, contrast: 1.0, dark: false) = {
  let base0 = rgb("#FFF2B8").lighten((bright - 0.6) * 15%)
  draw.rect(P(x0, y0), P(x0 + sz, y0 + sz), fill: gradient.linear(base0, rgb("#F7B84A"), rgb("#D9762A"), angle: -60deg), stroke: none)
  let st = seed * 7919 + 17
  let palette = (
    (rgb("#FFFBDF"), 72%), (rgb("#FFE07A"), 72%), (rgb("#F7A93C"), 75%),
    (rgb("#D06A22"), 72%), (rgb("#9A2C14"), 70%), (rgb("#4A100C"), 65%),
  )
  for i in range(90) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r1 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r2 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r3 = st / 2147483648
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let r4 = st / 2147483648
    let rr = sz * (0.03 + 0.085 * r3)
    let px = x0 + rr + r1 * (sz - 2 * rr)
    let py = y0 + rr + r2 * (sz - 2 * rr)
    let bias = if dark { (px - x0) / sz * 0.5 + (py - y0) / sz * 0.5 } else { 0.45 }
    let k = calc.rem(int(((r4 * contrast) + (bias - 0.5) * 0.9 + 0.75) * palette.len()), palette.len())
    let c = palette.at(calc.clamp(k, 0, palette.len() - 1))
    draw.circle(P(px, py), radius: (rr * (0.8 + 0.5 * r3) * u, rr * (0.7 + 0.5 * r1) * u),
      fill: c.at(0).transparentize(c.at(1)), stroke: none)
  }
}

// AFM 面板坐标轴 + 色标
#let afm-axes(x0, x1, cbx, y0: 500, y1: 635) = {
  let ymid = (y0 + y1) / 2
  // 左轴
  draw.content(P(x0 - 7, y0), anchor: "east", text(size: 6.5pt)[1])
  draw.content(P(x0 - 7, ymid), anchor: "east", text(size: 6.5pt)[0.5])
  draw.content(P(x0 - 7, y1), anchor: "east", text(size: 6.5pt)[0])
  draw.content(P(x0 - 27, ymid), anchor: "center", text(size: 6.5pt, rotate(-90deg, reflow: true)[[μm]]))
  // 下轴
  draw.content(P(x0, y1 + 12), anchor: "center", text(size: 6.5pt)[0])
  draw.content(P((x0 + x1) / 2, y1 + 12), anchor: "center", text(size: 6.5pt)[0.5])
  draw.content(P(x1, y1 + 12), anchor: "center", text(size: 6.5pt)[1])
  draw.content(P((x0 + x1) / 2, y1 + 28), anchor: "center", text(size: 6.5pt)[[μm]])
  // 色标（上亮下暗）
  let cb = gradient.linear(
    rgb("#FFFDE0"), rgb("#FFE887"), rgb("#FFB038"), rgb("#D9621F"),
    rgb("#8A1A12"), rgb("#2A0B0D"), rgb("#050505"),
    angle: -90deg,
  )
  draw.rect(P(cbx, 533), P(cbx + 14, 612), fill: cb, stroke: none)
  draw.content(P(cbx + 7, 521), anchor: "center", text(size: 6pt)[70 nm])
  draw.content(P(cbx + 7, 624), anchor: "center", text(size: 6pt)[0 nm])
}

#context canvas(length: L * 1cm, {
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 900), P(1062, 1364), fill: white, stroke: none)

  // =================== 底部：ζ 电位随粒子数 k_N 的变化曲线 ===================
  // 绘图区：x 101..596（对数横轴 0.005~100 nm^-2），y 908..1272（-70~+70 mV）
  let gx0 = 101
  let gx1 = 596
  let gy0 = 908
  let gy1 = 1272
  let ypix(v) = 1090 - v * 2.6 // 0 mV 对应 y=1090，5 mV = 13 px
  let xpix(k) = 136 + 115 * calc.log10(k / 0.01)

  // --- 坐标框与刻度 ---
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: none, stroke: 1pt + c-ink)
  // 横轴刻度：0.01,0.1,1,10,100（每十倍 115 px）
  for (k, px) in ((0.01, 136), (0.1, 251), (1, 366), (10, 481), (100, 596)) {
    draw.line(P(px, gy1), P(px, gy1 + 7), stroke: 1pt + c-ink)
    let lab = if px == 136 { "0.01" } else if px == 251 { "0.1" } else if px == 366 { "1" } else if px == 481 { "10" } else { "100" }
    draw.content(P(px, 1291), anchor: "center", text(size: 10pt, fill: c-ink, lab))
  }
  // 纵轴刻度：60,40,20,0,-20,-40,-60（每 20 mV = 52 px）
  for (v, py) in ((60, 934), (40, 986), (20, 1038), (0, 1090), (-20, 1142), (-40, 1194), (-60, 1246)) {
    draw.line(P(gx0 - 7, py), P(gx0, py), stroke: 1pt + c-ink)
    draw.content(P(gx0 - 11, py), anchor: "east", text(size: 10pt, fill: c-ink, str(v)))
  }
  // 轴标题
  draw.content(P(25, 1093), anchor: "center", text(size: 10.5pt, fill: c-ink, rotate(-90deg, reflow: true)[ζ-potential [mV]]))
  draw.content(P(344, 1331), anchor: "center", text(size: 10.5pt, fill: c-ink)[k#sub[N] [nm#super[−2]]])

  // --- 数据系列（逐点按原图像素中心测量） ---
  let c-blue = rgb("#00AEEF")
  let c-orange = rgb("#F7941D")
  let c-green = rgb("#6DBE45")

  // 蓝色虚线参考线：-49 mV（y≈1218）
  draw.line(P(101, 1217.5), P(596, 1217.5), stroke: (paint: c-blue, thickness: 1.2pt, dash: "dashed"))

  // 三组数据点：(x, y, 误差棒上下端 y)
  let blue-pts = ((127, 1218, 1204, 1231), (207, 1241.5, 1217, 1260), (242, 1211.5, 1198, 1225), (322, 1210, 1197, 1223), (357, 1207, 1193, 1220), (437, 1228.5, 1215, 1242), (472, 1220, 1206, 1233), (527, 1218, 1205, 1231))
  let orange-pts = ((133, 952.4, 939, 965), (214, 953, 940, 966), (248.5, 952.5, 938, 964), (328, 1003.4, 990, 1016), (363, 1041.5, 1030, 1054), (443, 1115.6, 1103, 1129), (478, 1150, 1136, 1162), (533, 1190.5, 1178, 1204))
  let green-pts = ((168, 952.1, 939, 966), (248, 946.1, 933, 960), (283, 955.8, 942, 969), (363, 1015.1, 1002, 1029), (398, 1053.1, 1040, 1066), (478, 1151, 1138, 1164), (513, 1162.1, 1149, 1175), (568, 1184.6, 1171, 1197))

  // 橙色虚线连接各点
  let path-of(pts) = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..path-of(orange-pts), stroke: (paint: c-orange, thickness: 1.1pt, dash: "dashed"))
  draw.line(..path-of(green-pts), stroke: (paint: c-green, thickness: 1.1pt, dash: "dashed"))

  // 误差棒（±5 mV，细实线）
  for (col, pts) in ((c-blue, blue-pts), (c-orange, orange-pts), (c-green, green-pts)) {
    for p in pts {
      draw.line(P(p.at(0), p.at(2)), P(p.at(0), p.at(3)), stroke: 0.9pt + col)
    }
  }
  // 数据点标记：蓝/橙为实心方块，绿为实心三角
  for p in blue-pts {
    draw.rect(P(p.at(0) - 4.5, p.at(1) - 4.5), P(p.at(0) + 4.5, p.at(1) + 4.5), fill: c-blue, stroke: none)
  }
  for p in orange-pts {
    draw.rect(P(p.at(0) - 4.5, p.at(1) - 4.5), P(p.at(0) + 4.5, p.at(1) + 4.5), fill: c-orange, stroke: none)
  }
  for p in green-pts {
    draw.line(P(p.at(0), p.at(1) - 5.5), P(p.at(0) - 5, p.at(1) + 4.5), P(p.at(0) + 5, p.at(1) + 4.5), close: true, fill: c-green, stroke: none)
  }

  // --- 图例（右上角圆角框） ---
  draw.rect(P(439, 926), P(585, 1000), radius: 5 * u, fill: white, stroke: 0.8pt + rgb("#9A9A9A"))
  // 图例项：标记 + 文字
  draw.rect(P(460, 933.5), P(469, 942.5), fill: c-blue, stroke: none)
  draw.content(P(482, 938), anchor: "west", text(size: 10pt, fill: c-ink)[50C18n#super[−]])
  draw.rect(P(460, 957), P(469, 966), fill: c-orange, stroke: none)
  draw.content(P(482, 961.5), anchor: "west", text(size: 10pt, fill: c-ink)[50C18n#super[+]])
  draw.line(P(464.5, 979), P(459.5, 990), P(469.5, 990), close: true, fill: c-green, stroke: none)
  draw.content(P(482, 985), anchor: "west", text(size: 10pt, fill: c-ink)[100C18n#super[+]])
})
