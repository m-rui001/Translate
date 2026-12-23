// =====================================================================
// 图 4.47 —— 不同配体/表面活性剂体系下三相（催化剂/表面活性剂）
//            在多相体系中的分配（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_47.png（1227×653 px）
// 内容：两行共 10 个安瓿瓶示意，每瓶分三层：
//   上层黄色（有机/非极性富集相）、中层蓝绿交叉网纹（界面/两相共存区）、
//   下层蓝色（水相）。各层内标注所占百分比，瓶底为体系名称。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 16 / 1227
#set page(width: 16cm, height: 653 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（PIL 取色） -------------------------
#let c-bg     = rgb("#FFFFFF")
#let c-ink    = rgb("#221F20")   // 轮廓线与文字
#let c-yellow = rgb("#FDBD29")   // 上层黄色
#let c-blue   = rgb("#0EAEE5")   // 下层蓝色
#let c-teal   = rgb("#D2C361")   // 中层黄绿色底（与蓝色交叉网纹叠加）
#let c-mesh   = rgb("#0EAEE5")   // 中层网纹的蓝色斜线

// ------------------------- 单个安瓿瓶几何常量（原图像素） -------------------------
// 内管（样品管）：左右壁 x = cx ± 88，半椭圆穹顶 ry = 48（顶点 y = top），
// 直壁段自穹顶底边 y = top + 48 延伸到 y = top + 193，随后为底部半椭圆 ry = 55。
#let rx-in   = 88
#let ry-top  = 48
#let ry-in-bot = 62.5   // 内管底部半椭圆纵半径（底部顶点 y=247.5）
#let ry-sh-bot = 74     // 外壳底部半椭圆纵半径（底部顶点 y=259）
#let wall-y0 = 60       // top = 12 时的穹顶底边
#let wall-y1 = 185      // 内管/外壳直壁下端
#let shell-x = 100      // 外壳半宽

// 层面边界（相对 top = 12 的基准值，随 top 平移）
#let lay0 = 139         // 黄色层顶（液面）
#let lay1 = 169         // 黄/网纹界面
#let lay2 = 199         // 网纹/蓝界面

// 内管轮廓线样式
#let ink = stroke(paint: c-ink, thickness: 1.0pt)

// 中层交叉网纹：在矩形带 (xl..xr, yt..yb) 内绘制两组 45° 蓝色细斜线
// 斜线间距 4 px，仅计算落在矩形内的线段端点（避免超出矩形）。
#let mesh-fill(xl, xr, yt, yb) = {
  let sp = 6.0                       // 网格间距
  let h = yb - yt
  let w = xr - xl
  // 家族 A：y 随 x 增大而增大（屏幕坐标 y 向下），x - y = c
  for c in range(int(calc.floor(xl - yb)), int(calc.ceil(xr - yt)), step: 6) {
    // 直线 y = x - c，与矩形求交
    let xa = calc.max(xl, c + yt)
    let xb = calc.min(xr, c + yb)
    if xb > xa {
      draw.line(P(xa, xa - c), P(xb, xb - c), stroke: (paint: c-mesh, thickness: 0.5pt))
    }
  }
  // 家族 B：y 随 x 增大而减小，x + y = c
  for c in range(int(calc.floor(xl + yt)), int(calc.ceil(xr + yb)), step: 6) {
    let xa = calc.max(xl, c - yb)
    let xb = calc.min(xr, c - yt)
    if xb > xa {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: (paint: c-mesh, thickness: 0.5pt))
    }
  }
}

// 绘制一只安瓿瓶：cx 为瓶中心 x，ty 为原图行偏移（第一行 0，第二行 326），
// p1/p2/p3 为黄/网纹/蓝三层百分比文本，lab 为瓶底名称。
#let vessel(cx, ty, p1, p2, p3, lab) = {
  let top = 12 + ty
  let y0 = wall-y0 + ty       // 穹顶底边
  let y1 = wall-y1 + ty       // 内管直壁终点
  let l0 = lay0 + ty
  let l1 = lay1 + ty
  let l2 = lay2 + ty

  // ---- 1) 内管填充（先填充，后描边） ----
  // 蓝色下层：直壁段 + 半椭圆底（先画，以免弧顶填充压住上方网纹带）
  draw.rect(P(cx - rx-in, l2), P(cx + rx-in, y1), fill: c-blue, stroke: none)
  draw.arc(
    P(cx - rx-in, y1), start: 180deg, stop: 360deg,
    radius: (rx-in * u, ry-in-bot * u), fill: c-blue, stroke: none,
  )
  // 中层绿色底 + 蓝色交叉网纹
  draw.rect(P(cx - rx-in, l1), P(cx + rx-in, l2), fill: c-teal, stroke: none)
  mesh-fill(cx - rx-in, cx + rx-in, l1, l2)
  // 黄色上层
  draw.rect(P(cx - rx-in, l0), P(cx + rx-in, l1), fill: c-yellow, stroke: none)
  // 两处水平界面细线（仅管内有色区域，原图中为颜色交界）
  draw.line(P(cx - rx-in, l1), P(cx + rx-in, l1), stroke: (paint: c-ink, thickness: 0.5pt))
  draw.line(P(cx - rx-in, l2), P(cx + rx-in, l2), stroke: (paint: c-ink, thickness: 0.5pt))

  // ---- 2) 内管轮廓 ----
  // 顶部半椭圆穹顶（左 → 右）
  draw.arc(
    P(cx + rx-in, y0), start: 0deg, stop: 180deg,
    radius: (rx-in * u, ry-top * u), stroke: ink,
  )
  // 左右直壁
  draw.line(P(cx - rx-in, y0), P(cx - rx-in, y1), stroke: ink)
  draw.line(P(cx + rx-in, y0), P(cx + rx-in, y1), stroke: ink)
  // 底部半椭圆
  draw.arc(
    P(cx - rx-in, y1), start: 180deg, stop: 360deg,
    radius: (rx-in * u, ry-in-bot * u), stroke: ink,
  )
  // 穹顶顶点垂下的中轴线（止于液面）
  draw.line(P(cx, top), P(cx, l0), stroke: ink)

  // ---- 3) 外壳（U 形夹套，略宽于内管） ----
  // 肩部：自内管壁 (cx∓88, y=130) 外展到外壳直壁 (cx∓100, y=142)，半径 12
  // 用采样折线绘制四分之一圆弧，避免 arc 角度方向差异
  let shoulder(sign) = {
    let pts = range(9).map(i => {
      let a = (i / 8) * 90deg
      (cx + sign * (rx-in + 12 * calc.sin(a)), 142 + ty - 12 * calc.cos(a))
    })
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: ink)
  }
  shoulder(-1)
  draw.line(P(cx - shell-x, 142 + ty), P(cx - shell-x, y1), stroke: ink)
  // 右直壁
  draw.line(P(cx + shell-x, 142 + ty), P(cx + shell-x, y1), stroke: ink)
  shoulder(1)
  // 外壳底部半椭圆（较内管更深更宽）
  draw.arc(
    P(cx - shell-x, y1), start: 180deg, stop: 360deg,
    radius: (shell-x * u, ry-sh-bot * u), stroke: ink,
  )

  // ---- 4) 层内百分比 ----
  let txt(s) = text(size: 7.5pt, fill: c-ink, s)
  draw.content(P(cx, (l0 + l1) / 2), anchor: "center", txt(p1))
  draw.content(P(cx, (l1 + l2) / 2), anchor: "center", txt(p2))
  // 蓝色层文字位于该层中上部
  draw.content(P(cx, l2 + 21), anchor: "center", txt(p3))

  // ---- 5) 瓶底名称 ----
  draw.content(P(cx, ty + 267), anchor: "north",
    text(size: 7pt, fill: c-ink, lab))
}

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(1227, 653), fill: c-bg, stroke: none)

  // 瓶中心 x 坐标（五列等距约 209 px）
  let xs = (196, 404, 613, 822, 1032)

  // ============ 第一行（Rh 催化剂 / 配体体系） ============
  // Rh-Precursor: 76 / 24 / 0
  vessel(xs.at(0), 0, [76 %], [24 %], [0 %], [Rh-Precursor])
  // Rh-TPPTS: 0 / 60 / 40
  vessel(xs.at(1), 0, [0 %], [60 %], [40 %], [Rh-TPPTS])
  // Rh-SX: 0 / 96.3 / 3.7
  vessel(xs.at(2), 0, [0 %], [96.3 %], [3.7 %], [Rh-SX])
  // Rh-TPP: 90 / 10 / 0
  vessel(xs.at(3), 0, [90 %], [10 %], [0 %], [Rh-TPP])
  // Rh-Xantphos: 74 / 26 / 0
  vessel(xs.at(4), 0, [74 %], [26 %], [0 %], [Rh-Xantphos])

  // ============ 第二行（表面活性剂体系，行偏移 +326 px） ============
  vessel(xs.at(0), 326, [0 %], [33.7 %], [66.3 %], [C#sub[4]E#sub[1]])
  vessel(xs.at(1), 326, [0 %], [82.5 %], [17.5 %], [C#sub[4]E#sub[2]])
  vessel(xs.at(2), 326, [0 %], [98.3 %], [1.7 %], [Marilpal#super[®] 24/50])
  vessel(xs.at(3), 326, [0 %], [96.4 %], [3.6 %], [Marilpal#super[®] 24/60])
  vessel(xs.at(4), 326, [0 %], [96.3 %], [3.7 %], [Marilpal#super[®] 24/70])
})
