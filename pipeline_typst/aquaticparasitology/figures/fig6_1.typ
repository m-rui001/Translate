// ── 图 6.1 甲壳动物及相关类群的系统发生（节肢动物门）─────────────────────────
// 原图 1250×1098：左侧为系统树主干，右侧彩底方框列出各纲及其细分，
// 每类旁配代表生物手绘小图（蜱、虱、桡足类、端足目、等足目、微虾、藤壶、
// 鳃尾类、舌形虫、介形虫）。坐标直接沿用原图像素（左上原点、y 向下）。
#set page(width: 15.1cm, height: 13.337cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1098
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y),
  text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)),
  anchor: anchor,
)

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect((0pt, 0pt), (14.5cm, -12.737cm), fill: white, stroke: none)

  // ── 通用绘图工具 ──────────────────────────────────────────────
  let ln(pts, th: 1.6pt, col: black, dash: none) = draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: col, thickness: th, dash: dash),
  )
  let fillbody(pts, col, stroke: 0.8pt, sc: "#4a3a2a") = draw.path(
    fill: col,
    stroke: (paint: rgb(sc), thickness: stroke),
    ..pts.map(p => (p.at(0), p.at(1))),
  )
  // 用闭合多边形近似有机体轮廓：xl,yt 为包围盒左上，w,h 为宽高，pts 为 0..1 归一化顶点
  let shape(x0, y0, x1, y1, pts, fill: rgb("#8a6a4a"), sc: "#3a2a1a", th: 0.9pt, close: true) = {
    let coords = pts.map(p => P(x0 + (x1 - x0) * p.at(0), y0 + (y1 - y0) * p.at(1)))
    draw.line(fill: fill, stroke: (paint: rgb(sc), thickness: th), close: close, ..coords)
  }
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2a1a", th: 0.9pt) = draw.circle(
    P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: rgb(sc), thickness: th),
  )
  let seg(x1, y1, x2, y2, th: 1.2pt, col: "#3a2a1a") = draw.line(
    P(x1, y1), P(x2, y2), stroke: (paint: rgb(col), thickness: th), line-cap: "round",
  )
  let leg(x0, y0, kx, ky, x1, y1, th: 1.2pt, col: "#3a2a1a") = {
    // 两节足的折线
    seg(x0, y0, kx, ky, th: th, col: col)
    seg(kx, ky, x1, y1, th: th, col: col)
  }

  // ── 色块（原图底色）────────────────────────────────────────────
  let box(x0, y0, x1, y1, col) = draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
  box(36, 6, 1245, 176, rgb("#d5d5d5"))    // Chelicerata + Hexapoda 灰底
  box(825, 200, 1250, 415, rgb("#d9e39a")) // Copepoda 黄绿
  box(830, 425, 1250, 552, rgb("#cf6252")) // Malacostraca 砖红
  box(340, 558, 1250, 635, rgb("#c5e8ee")) // Tantulocarida 浅青
  box(615, 650, 1250, 830, rgb("#66c0b8")) // Thecostraca 青绿
  box(615, 845, 1250, 990, rgb("#e8e2a6")) // Ichthyostraca 米黄
  box(345, 1000, 1250, 1098, rgb("#b39a8e")) // Ostracoda 棕灰

  // ── 系统发生树主干与各分支（实线/点线按原图）─────────────────────
  // 左侧主干：Chelicerata 与 Crustacea 之外类群
  ln(((8, 58), (64, 58)), th: 1.4pt)
  ln(((8, 58), (8, 536), (64, 536)), th: 1.4pt)
  // Crustacea 主干横线与竖脊
  ln(((228, 536), (270, 536)), th: 1.4pt)
  ln(((270, 331), (270, 1042)), th: 1.4pt)
  // Chelicerata 内：Arachnida / Hexapoda（虚线为六足类位置）
  ln(((252, 58), (690, 58)), th: 1.4pt)
  ln(((270, 150), (690, 150)), th: 1.3pt, dash: (2.4pt, 2.4pt))
  ln(((270, 150), (270, 505), (270, 536)), th: 1.3pt, dash: (2.4pt, 2.4pt))
  // Copepoda
  ln(((270, 331), (845, 331)), th: 1.4pt)
  ln(((845, 254), (845, 385)), th: 1.4pt)
  for yy in (262, 298, 340, 380) { ln(((845, yy), (881, yy)), th: 1.2pt) }
  // Malacostraca
  ln(((270, 500), (845, 500)), th: 1.4pt)
  ln(((845, 478), (845, 538)), th: 1.4pt)
  for yy in (482, 522) { ln(((845, yy), (881, yy)), th: 1.2pt) }
  // Tantulocarida
  ln(((270, 597), (342, 597)), th: 1.4pt)
  // Thecostraca
  ln(((270, 760), (631, 760)), th: 1.4pt)
  ln(((631, 708), (631, 812)), th: 1.4pt)
  for yy in (714, 754, 800) { ln(((631, yy), (667, yy)), th: 1.2pt) }
  // Ichthyostraca
  ln(((270, 930), (631, 930)), th: 1.4pt)
  ln(((631, 910), (631, 966)), th: 1.4pt)
  for yy in (918, 958) { ln(((631, yy), (667, yy)), th: 1.2pt) }
  // Ostracoda
  ln(((270, 1042), (345, 1042)), th: 1.4pt)

  // ── 类群文字 ──────────────────────────────────────────────────
  T(142, 60, [Chelicerata], size: 11.5pt, weight: "bold")
  T(148, 538, [Crustacea], size: 11.5pt, weight: "bold")

  // Chelicerata 内部
  T(650, 38, [Arachnida], size: 12.5pt, weight: "bold", anchor: "west")
  T(650, 66, [Ixodida], size: 10.5pt, anchor: "west")
  T(650, 116, [Hexapoda], size: 12.5pt, weight: "bold", anchor: "west")
  T(650, 150, [Phthiraptera], size: 10.5pt, anchor: "west")

  // Copepoda
  T(870, 228, [Copepoda], size: 12.5pt, weight: "bold", anchor: "west")
  T(897, 262, [Cyclopoida], size: 10.5pt, anchor: "west")
  T(897, 300, [Harpacticoida], size: 10.5pt, anchor: "west")
  T(897, 340, [Monstrilloida], size: 10.5pt, anchor: "west")
  T(897, 382, [Siphonostomatoida], size: 10.5pt, anchor: "west")
  // Malacostraca
  T(870, 452, [Malacostraca], size: 12.5pt, weight: "bold", anchor: "west")
  T(897, 484, [Amphipoda], size: 10.5pt, anchor: "west")
  T(897, 522, [Isopoda], size: 10.5pt, anchor: "west")
  // Tantulocarida
  T(371, 598, [Tantulocarida], size: 12.5pt, weight: "bold", anchor: "west")
  // Thecostraca
  T(649, 682, [Thecostraca], size: 12.5pt, weight: "bold", anchor: "west")
  T(680, 718, [Ascothoracida], size: 10.5pt, anchor: "west")
  T(680, 756, [Cirripedia], size: 10.5pt, anchor: "west")
  T(680, 802, [Facetotecta], size: 10.5pt, anchor: "west")
  // Ichthyostraca
  T(651, 876, [Ichthyostraca], size: 12.5pt, weight: "bold", anchor: "west")
  T(682, 918, [Branchiura], size: 10.5pt, anchor: "west")
  T(682, 958, [Pentastomida], size: 10.5pt, anchor: "west")
  // Ostracoda
  T(371, 1046, [Ostracoda], size: 12.5pt, weight: "bold", anchor: "west")

  // ── 代表生物：蜱（硬蜱，背面观，椭圆形体 + 4 对足）──────────────
  {
    let cx = 866; let cy = 50
    // 躯体（背部盾板 + 后缘）
    oval(cx, cy + 6, 25, 33, fill: rgb("#8a5a36"), sc: "#3a2414", th: 1.0pt)
    oval(cx, cy - 2, 17, 20, fill: rgb("#a06a3e"), sc: "#4a2c18", th: 0.9pt)
    // 假头（口器）
    oval(cx, cy - 32, 8, 10, fill: rgb("#7a4a2a"), sc: "#3a2414", th: 0.9pt)
    seg(cx - 4, cy - 40, cx - 5, cy - 46, th: 1.5pt, col: "#3a2414")
    seg(cx + 4, cy - 40, cx + 5, cy - 46, th: 1.5pt, col: "#3a2414")
    // 4 对足（向两侧伸展）
    for (k, dy) in ((0, -14), (1, -5), (2, 5), (3, 15)) {
      let sx = if dy > 0 { 21 } else { 19 }
      leg(cx - sx, cy + dy, cx - 29, cy + dy - 6, cx - 35, cy + dy + 6, th: 1.0pt, col: "#4a2c18")
      leg(cx + sx, cy + dy, cx + 29, cy + dy - 6, cx + 35, cy + dy + 6, th: 1.0pt, col: "#4a2c18")
    }
  }

  // ── 代表生物：虱（体虱/吸虱，背腹扁平、足具爪）───────────────────
  {
    let cx = 880; let cy = 140
    oval(cx, cy, 15, 24, fill: rgb("#a37a4e"), sc: "#3a2414", th: 1.0pt)
    oval(cx, cy - 23, 11, 9, fill: rgb("#916a42"), sc: "#3a2414", th: 0.9pt)
    // 腹部节纹
    for j in range(0, 5) { seg(cx - 12 + j * 0, cy - 10 + j * 7, cx + 12, cy - 10 + j * 7, th: 0.6pt, col: "#5a3c22") }
    // 3 对足
    for (k, dy) in ((0, -12), (1, 0), (2, 12)) {
      leg(cx - 14, cy + dy, cx - 26, cy + dy - 5, cx - 29, cy + dy + 6, th: 1.0pt, col: "#4a2c18")
      leg(cx + 14, cy + dy, cx + 26, cy + dy - 5, cx + 29, cy + dy + 6, th: 1.0pt, col: "#4a2c18")
    }
  }

  // ── 代表生物：桡足类（细长、分节、第一触角 + 尾叉）───────────────
  let copepod(cx, cy, s, col: rgb("#9a8a5a"), rot: 0deg) = {
    // 头胸部
    oval(cx, cy, 22 * s, 9 * s, fill: col, sc: "#3a3222", th: 0.9pt)
    // 腹部/尾部
    draw.line(P(cx + 20 * s, cy), P(cx + 44 * s, cy + 3 * s), stroke: (paint: rgb(col), thickness: 3.2pt * s), line-cap: "round")
    // 尾叉
    seg(cx + 44 * s, cy + 3 * s, cx + 53 * s, cy - 2 * s, th: 1.2pt * s, col: "#3a3222")
    seg(cx + 44 * s, cy + 3 * s, cx + 53 * s, cy + 8 * s, th: 1.2pt * s, col: "#3a3222")
    seg(cx + 53 * s, cy - 2 * s, cx + 58 * s, cy - 6 * s, th: 0.8pt * s, col: "#3a3222")
    seg(cx + 53 * s, cy + 8 * s, cx + 58 * s, cy + 11 * s, th: 0.8pt * s, col: "#3a3222")
    // 第一触角（长，向两侧斜伸）
    draw.line(P(cx - 14 * s, cy - 4 * s), P(cx - 44 * s, cy - 16 * s), stroke: (paint: rgb("#3a3222"), thickness: 1.6pt * s), line-cap: "round")
    draw.line(P(cx - 14 * s, cy + 4 * s), P(cx - 44 * s, cy + 12 * s), stroke: (paint: rgb("#3a3222"), thickness: 1.6pt * s), line-cap: "round")
    // 附肢/胸足
    for j in range(0, 4) {
      seg(cx - 8 * s + j * 9 * s, cy + 6 * s, cx - 12 * s + j * 9 * s, cy + 20 * s, th: 1.4pt * s, col: "#3a3222")
    }
    // 卵囊（可选颜色在图上呈细粒）
    oval(cx + 8 * s, cy + 9 * s, 8 * s, 3.5 * s, fill: rgb("#8a6a44"), sc: "#3a2414", th: 0.7pt)
  }
  // Cyclopoida（自由生活，细长）
  copepod(1108, 242, 0.85, col: rgb("#8a7a54"))
  // Harpacticoida（底栖，短壮，第一触角短）
  {
    let cx = 1116; let cy = 334
    oval(cx, cy, 26, 8, fill: rgb("#9a8a5a"), sc: "#3a3222", th: 0.9pt)
    draw.line(P(cx + 24, cy), P(cx + 46, cy + 2), stroke: (paint: rgb("#9a8a5a"), thickness: 3.0pt), line-cap: "round")
    seg(cx + 46, cy + 2, cx + 56, cy - 4, th: 1.2pt); seg(cx + 46, cy + 2, cx + 56, cy + 8, th: 1.2pt)
    seg(cx - 20, cy, cx - 34, cy - 10, th: 1.6pt); seg(cx - 20, cy + 4, cx - 34, cy + 8, th: 1.6pt)
    for j in range(0, 5) { seg(cx - 14 + j * 8, cy + 5, cx - 18 + j * 8, cy + 19, th: 1.4pt) }
    // 卵囊两侧
    oval(cx + 4, cy + 11, 7, 3, fill: rgb("#7a5a3a"), sc: "#3a2414", th: 0.7pt)
    oval(cx + 16, cy + 8, 7, 3, fill: rgb("#7a5a3a"), sc: "#3a2414", th: 0.7pt)
  }
  // Monstrilloida（无口、卵圆形，附肢短）
  {
    let cx = 1150; let cy = 386
    oval(cx, cy, 15, 22, fill: rgb("#b0a8a0"), sc: "#3a3222", th: 0.9pt)
    oval(cx, cy - 20, 9, 9, fill: rgb("#a09890"), sc: "#3a3222", th: 0.9pt)
    for j in range(0, 4) {
      seg(cx - 13, cy - 8 + j * 9, cx - 24, cy - 12 + j * 9, th: 0.8pt, col: "#3a3222")
      seg(cx + 13, cy - 8 + j * 9, cx + 24, cy - 12 + j * 9, th: 0.8pt, col: "#3a3222")
    }
    seg(cx - 6, cy + 21, cx - 10, cy + 34, th: 1.4pt); seg(cx + 6, cy + 21, cx + 10, cy + 34, th: 1.4pt)
  }
  // Siphonostomatoida（鱼虱类，盾状头胸部 + 长卵囊）
  {
    let cx = 1206; let cy = 356
    oval(cx, cy, 13, 26, fill: rgb("#9a9a8a"), sc: "#3a3222", th: 0.9pt)
    // 盾板边缘纹理
    for j in range(0, 5) { seg(cx - 9, cy - 16 + j * 7, cx + 9, cy - 16 + j * 7, th: 0.6pt, col: "#5a5a4a") }
    // 前端触角
    seg(cx - 6, cy - 26, cx - 14, cy - 36, th: 1.5pt); seg(cx + 6, cy - 26, cx + 14, cy - 36, th: 1.5pt)
    // 后端长卵囊
    draw.line(P(cx - 4, cy + 26), P(cx - 10, cy + 48), stroke: (paint: rgb("#c8c0a8"), thickness: 4pt), line-cap: "round")
    draw.line(P(cx + 4, cy + 26), P(cx + 10, cy + 48), stroke: (paint: rgb("#c8c0a8"), thickness: 4pt), line-cap: "round")
  }

  // ── 端足目（身体侧扁、C 形弯曲）────────────────────────────────
  {
    let x0 = 1090; let cy = 478
    // 弯曲的躯干：显示为节段椭圆链
    let pts = ((0, 0), (8, -12), (18, -19), (30, -19), (42, -13), (52, -3), (58, 9), (60, 22))
    for i in range(0, pts.len() - 1) {
      let a = pts.at(i); let b = pts.at(i + 1)
      draw.line(P(x0 + a.at(0), cy + a.at(1)), P(x0 + b.at(0), cy + b.at(1)), stroke: (paint: rgb("#a86a42"), thickness: 10pt), line-cap: "round")
    }
    // 节间细纹
    for i in range(1, pts.len() - 1) {
      let a = pts.at(i)
      seg(x0 + a.at(0) - 4, cy + a.at(1) - 6, x0 + a.at(0) + 4, cy + a.at(1) + 6, th: 0.8pt, col: "#4a2c18")
    }
    // 头（前端）与眼
    oval(x0 - 2, cy - 2, 8, 8, fill: rgb("#8a5634"), sc: "#3a2414", th: 0.9pt)
    // 触角
    seg(x0 - 8, cy - 6, x0 - 20, cy - 16, th: 1.4pt, col: "#3a2414")
    seg(x0 - 8, cy - 2, x0 - 22, cy - 8, th: 1.4pt, col: "#3a2414")
    // 胸足与腹足（多对短足）
    for j in range(0, 6) {
      seg(x0 + 6 + j * 8, cy + 12 - j * 3, x0 + 10 + j * 8, cy + 24 - j * 3, th: 0.9pt, col: "#4a2c18")
    }
    // 尾部尾扇
    seg(x0 + 58, cy + 20, x0 + 68, cy + 26, th: 2pt, col: "#4a2c18")
    seg(x0 + 58, cy + 20, x0 + 66, cy + 34, th: 2pt, col: "#4a2c18")
  }

  // ── 等足目（背腹扁平、椭圆分节、尾扇）──────────────────────────
  {
    let cx = 1038; let cy = 528
    oval(cx, cy, 15, 26, fill: rgb("#b8a888"), sc: "#3a2a1a", th: 1.0pt)
    // 头
    oval(cx, cy - 24, 11, 9, fill: rgb("#a89878"), sc: "#3a2a1a", th: 0.9pt)
    // 体节横纹
    for j in range(0, 7) { seg(cx - 13, cy - 14 + j * 6, cx + 13, cy - 14 + j * 6, th: 0.7pt, col: "#5a4a34") }
    // 7 对足（向外）
    for (k, dy) in ((0, -14), (1, -7), (2, 0), (3, 7), (4, 14)) {
      leg(cx - 14, cy + dy, cx - 24, cy + dy - 4, cx - 29, cy + dy + 3, th: 0.9pt, col: "#4a3a24")
      leg(cx + 14, cy + dy, cx + 24, cy + dy - 4, cx + 29, cy + dy + 3, th: 0.9pt, col: "#4a3a24")
    }
    // 尾肢
    seg(cx - 8, cy + 25, cx - 16, cy + 36, th: 1.8pt, col: "#4a3a24")
    seg(cx + 8, cy + 25, cx + 16, cy + 36, th: 1.8pt, col: "#4a3a24")
  }

  // ── 微虾纲（Tantulocarida：微小、瓶状躯干 + 长触角/附肢）────────
  {
    let cx = 694; let cy = 592
    oval(cx, cy, 20, 13, fill: rgb("#9aa2a0"), sc: "#3a3a34", th: 0.9pt)
    oval(cx - 22, cy - 4, 12, 11, fill: rgb("#b0b4a8"), sc: "#3a3a34", th: 0.9pt)
    // 长第一触角向前下方
    seg(cx - 10, cy - 10, cx - 40, cy - 20, th: 1.3pt, col: "#3a3a34")
    seg(cx - 6, cy - 12, cx - 36, cy - 28, th: 1.3pt, col: "#3a3a34")
    // 多对游泳足
    for j in range(0, 5) {
      seg(cx - 4 + j * 7, cy + 8, cx - 8 + j * 7, cy + 26, th: 1.4pt, col: "#3a3a34")
      seg(cx - 8 + j * 7, cy + 26, cx + 2 + j * 7, cy + 30, th: 1.0pt, col: "#3a3a34")
    }
    // 尾部
    seg(cx + 18, cy + 2, cx + 34, cy + 10, th: 1.4pt, col: "#3a3a34")
  }

  // ── 囊虾类（Ascothoracida：双壳状外套膜 + 触角）──────────────────
  {
    let cx = 908; let cy = 704
    // 两瓣壳
    oval(cx, cy, 17, 28, fill: rgb("#6a5a6a"), sc: "#2a2230", th: 1.0pt)
    oval(cx - 4, cy - 4, 11, 20, fill: rgb("#84708a"), sc: "#2a2230", th: 0.8pt)
    // 外套膜开口/边缘
    seg(cx, cy - 26, cx + 2, cy + 26, th: 0.8pt, col: "#2a2230")
    // 前端触角
    seg(cx - 8, cy - 26, cx - 18, cy - 38, th: 1.5pt, col: "#2a2230")
    seg(cx + 4, cy - 26, cx + 10, cy - 40, th: 1.5pt, col: "#2a2230")
    // 下部白色羽状
    for j in range(0, 4) {
      seg(cx - 6 + j * 4, cy + 26, cx - 10 + j * 5, cy + 42, th: 1.2pt, col: "#c8c0cc")
    }
  }

  // ── 藤壶（无柄/有柄藤壶：火山锥状壳板 + 顶端蔓足）───────────────
  {
    let cx = 888; let cy = 764
    // 壳板（梯形锥体）
    shape(cx - 20, cy + 28, cx + 20, cy - 6, ((0, 1), (0.18, 0.1), (0.5, 0), (0.82, 0.1), (1, 1)), fill: rgb("#a8a89a"), sc: "#3a3a30", th: 1.0pt)
    // 壳板纵棱
    for k in (0.18, 0.35, 0.5, 0.65, 0.82) {
      seg(cx - 20 + 40 * k, cy + 28, cx - 10 + 20 * k, cy - 6, th: 0.8pt, col: "#5a5a4a")
    }
    // 顶孔与蔓足（白色羽毛状）
    oval(cx, cy - 6, 8, 4, fill: rgb("#4a4a3a"), sc: "#3a3a30", th: 0.8pt)
    for j in range(0, 5) {
      seg(cx - 5 + j * 2.5, cy - 7, cx - 14 + j * 6, cy - 24, th: 1.4pt, col: "#d8d0c0")
      seg(cx - 14 + j * 6, cy - 24, cx - 8 + j * 6, cy - 30, th: 1.0pt, col: "#d8d0c0")
    }
  }

  // ── 颈板类（Facetotecta：盾状头胸甲 + 分节躯干）──────────────────
  {
    let cx = 978; let cy = 774
    // 头胸甲（头盔状）
    oval(cx, cy - 12, 20, 18, fill: rgb("#a89a84"), sc: "#3a3222", th: 1.0pt)
    shape(cx - 16, cy - 12, cx + 16, cy + 8, ((0, 0.2), (0.5, 0), (1, 0.2), (0.8, 1), (0.2, 1)), fill: rgb("#a89a84"), sc: "#3a3222", th: 0.9pt)
    // 躯干分节
    draw.line(P(cx, cy + 6), P(cx + 34, cy + 12), stroke: (paint: rgb("#9a8c76"), thickness: 9pt), line-cap: "round")
    for j in range(0, 5) { seg(cx + 8 + j * 6, cy + 4 + j * 1.4, cx + 8 + j * 6, cy + 18 + j * 1.4, th: 0.7pt, col: "#4a3a24") }
    // 头部小附肢
    for j in range(0, 3) { seg(cx - 18, cy - 26 + j * 6, cx - 30, cy - 32 + j * 6, th: 0.8pt, col: "#3a3222") }
    // 尾叉
    seg(cx + 34, cy + 12, cx + 46, cy + 8, th: 1.5pt, col: "#3a3222")
    seg(cx + 34, cy + 12, cx + 46, cy + 18, th: 1.5pt, col: "#3a3222")
  }

  // ── 鳃尾类（Argulus 鱼虱：扁平盾状体 + 两吸盘）──────────────────
  {
    let cx = 916; let cy = 900
    oval(cx, cy, 30, 27, fill: rgb("#9a9a82"), sc: "#3a3a2a", th: 1.1pt)
    // 背甲边缘纹理
    oval(cx, cy, 23, 21, fill: rgb("#a8a88c"), sc: "#5a5a44", th: 0.7pt)
    // 一对吸盘（前侧）
    oval(cx - 30, cy + 4, 10, 10, fill: rgb("#c8c0a8"), sc: "#3a3a2a", th: 1.0pt)
    oval(cx - 30, cy + 4, 5, 5, fill: rgb("#8a8a70"), sc: "#3a3a2a", th: 0.7pt)
    oval(cx + 30, cy + 4, 10, 10, fill: rgb("#c8c0a8"), sc: "#3a3a2a", th: 1.0pt)
    oval(cx + 30, cy + 4, 5, 5, fill: rgb("#8a8a70"), sc: "#3a3a2a", th: 0.7pt)
    // 腹部（后叶）
    shape(cx - 12, cy + 20, cx + 12, cy + 42, ((0, 0.2), (0.5, 0), (1, 0.2), (0.9, 1), (0.1, 1)), fill: rgb("#8a8a70"), sc: "#3a3a2a", th: 0.9pt)
    // 小附肢
    seg(cx - 8, cy - 24, cx - 14, cy - 34, th: 1.4pt, col: "#3a3a2a")
    seg(cx + 8, cy - 24, cx + 14, cy - 34, th: 1.4pt, col: "#3a3a2a")
    seg(cx - 14, cy + 20, cx - 22, cy + 34, th: 1.4pt, col: "#3a3a2a")
    seg(cx + 14, cy + 20, cx + 22, cy + 34, th: 1.4pt, col: "#3a3a2a")
  }

  // ── 舌形虫（Pentastomida：细长分节蠕虫状，前端具钩）──────────────
  {
    let cx = 974; let cy = 920
    for j in range(0, 9) {
      let yy = cy - 42 + j * 11
      oval(cx + j * 1.2, yy + 5, 13 - j * 0.7, 7, fill: rgb("#b0a888"), sc: "#4a4232", th: 0.8pt)
      if j < 8 { seg(cx - 12, yy + 8, cx + 13, yy + 8, th: 0.6pt, col: "#5a5238") }
    }
    // 前端钩
    seg(cx - 10, cy - 38, cx - 19, cy - 44, th: 1.5pt, col: "#4a4232")
    seg(cx + 2, cy - 40, cx + 8, cy - 48, th: 1.5pt, col: "#4a4232")
    // 末端
    oval(cx + 9, cy + 61, 7, 8, fill: rgb("#a89a78"), sc: "#4a4232", th: 0.8pt)
  }

  // ── 介形虫（Ostracoda：双壳包裹、壳外伸触角与足）─────────────────
  {
    let cx = 610; let cy = 1052
    // 双壳（肾形/豆形）
    oval(cx, cy, 42, 26, fill: rgb("#9aa070"), sc: "#3a3a20", th: 1.1pt)
    oval(cx + 2, cy, 34, 20, fill: rgb("#b0b47e"), sc: "#5a5a32", th: 0.8pt)
    // 壳缘线
    draw.arc(P(cx, cy), start: 20deg, stop: 200deg, radius: (40 * u, 25 * u), stroke: (paint: rgb("#5a5a32"), thickness: 0.8pt))
    // 前端伸出的触角与游泳足（壳口处）
    for j in range(0, 3) {
      seg(cx - 40, cy - 2 + j * 6, cx - 58, cy - 12 + j * 10, th: 1.5pt, col: "#3a3a20")
      seg(cx - 58, cy - 12 + j * 10, cx - 64, cy - 4 + j * 10, th: 0.9pt, col: "#3a3a20")
    }
    for j in range(0, 3) {
      seg(cx - 16 + j * 10, cy + 18, cx - 24 + j * 10, cy + 34, th: 1.3pt, col: "#3a3a20")
    }
    // 眼点
    oval(cx - 28, cy - 4, 3, 3, fill: rgb("#3a3a20"), sc: "#3a3a20", th: 0pt)
  }
})
