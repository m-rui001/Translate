// =====================================================================
// 图 6.4 —— 溶剂化对反应活化能/反应自由能影响的能量关系示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_4.png（910×806 px）
//
// 画面结构（自上而下）：
//   * 顶部：气相反应能量曲线（青蓝色）—— A + B → [A-B]‡ → C，
//           虚线双箭头标出活化能 Δ_R G^‡ 与反应自由能 Δ_R G^0；
//   * 上层黑框：无溶剂（气相物种 A_g、B_g、[A-B]‡_g、C_g），右侧 Δ_R G^{0,id}；
//   * 中层橙框：理想的解决方案 / 无限稀释（固态物种），右侧 Δ_R G^{0,∞}；
//   * 下层橙框：非理想溶剂 / 解决方案中的活动（真实物种），右侧 ΔG^real；
//   * 两相邻框之间用竖直箭头表示溶剂化自由能差（红字 -ΔG_i^solv）与活度（红字 a_i）。
// 绘制约定：所有坐标均为原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图比例 910 : 806，宽 15 cm
#let u = 15 / 910
#set page(width: 15cm, height: 806 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-ink = rgb("#141414")
#let c-red = rgb("#ED1C24")
#let c-org = rgb("#FDBD29") // 橙色框线
#let c-cyan = rgb("#1BB2E6") // 能量曲线青蓝色
#let lw = 1.15pt
#let pipe = stroke(paint: c-ink, thickness: lw)

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------

// 带箭头的线段（终点 b 处画开口 V 形箭头）
#let arrow(a, b, len: 9.5, w: 4.2) = {
  draw.line(P(..a), P(..b), stroke: pipe)
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let d = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / d, dy / d)
  let (px, py) = (-uy, ux)
  let w1 = (b.at(0) - ux * len + px * w, b.at(1) - uy * len + py * w)
  let w2 = (b.at(0) - ux * len - px * w, b.at(1) - uy * len - py * w)
  draw.line(P(..w1), P(..b), P(..w2), stroke: pipe)
}

// 竖直虚线双箭头（用于标注能量差）
#let dbl-arrow-v(x, y-top, y-bot, len: 9.5, w: 4) = {
  draw.line(
    P(x, y-top + len),
    P(x, y-bot - len),
    stroke: stroke(paint: c-ink, thickness: 1pt, dash: (5pt, 3.5pt)),
  )
  // 上端箭头（朝上）
  draw.line(P(x - w, y-top + len), P(x, y-top), P(x + w, y-top + len), stroke: pipe)
  // 下端箭头（朝下）
  draw.line(P(x - w, y-bot - len), P(x, y-bot), P(x + w, y-bot - len), stroke: pipe)
}

// 圆角矩形框（黑框或橙框）
#let panel(x0, y0, x1, y1, col) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: 12 * u * 1cm,
  stroke: stroke(paint: col, thickness: 1.4pt),
  fill: white,
)

// 居中文字（支持数学内容）
#let txt(x, y, body, size: 11pt, anchor: "center", weight: "regular", col: c-ink) = draw.content(
  P(x, y),
  text(size: size, weight: weight, fill: col, body),
  anchor: anchor,
)

// Catmull-Rom 样条采样：把稀疏锚点插值为光滑曲线上的密集点
#let catmull(pts, n: 10) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = if i > 0 { pts.at(i - 1) } else { pts.at(0) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < m { pts.at(i + 2) } else { pts.at(m - 1)
    }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let f(k) = 0.5 * (
        2 * p1.at(k) + (-p0.at(k) + p2.at(k)) * t
          + (2 * p0.at(k) - 5 * p1.at(k) + 4 * p2.at(k) - p3.at(k)) * t2
          + (-p0.at(k) + 3 * p1.at(k) - 3 * p2.at(k) + p3.at(k)) * t3
      )
      out.push((f(0), f(1)))
    }
  }
  out.push(pts.at(m - 1))
  out
}

// @@ 主体 @@
#canvas({
  // 白色底，固定画布边界
  draw.rect((0pt, 0pt), (15cm, -806 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 一、顶部能量曲线（青蓝色）：A + B → [A-B]‡ → C
  //     左平台 y = 220（反应物能级），右平台 y = 308（产物能级），峰顶 y = 45
  // ===================================================================
  {
    let anchors = (
      (351, 220), (495, 220), (503, 212), (511, 180), (521, 135), (531, 95),
      (541, 66), (550, 49), (560, 45), (570, 49), (580, 62), (590, 88),
      (600, 124), (610, 170), (620, 225), (628, 275), (633, 308), (712, 308),
    )
    let pts = catmull(anchors, n: 8)
    draw.line(
      ..pts.map(p => P(..p)),
      stroke: stroke(paint: c-cyan, thickness: 2pt, join: "round", cap: "round"),
    )
    // 平台上的物种标注
    txt(429, 200, [A + B], size: 12.5pt, weight: "bold")
    txt(664, 288, [C], size: 12.5pt, weight: "bold")
    // 峰顶标注
    txt(566, 23, $[bold(A) - bold(B)]^‡$, size: 12.5pt)
    // 活化能双箭头与标注
    dbl-arrow-v(560, 64, 202)
    txt(561, 229, $Delta_R G^‡$, size: 12.5pt)
    // 反应自由能双箭头与标注
    dbl-arrow-v(705, 232, 299)
    txt(745, 260, $Delta_R G^0$, size: 12.5pt)
  }

  // ===================================================================
  // 二、上层黑框：无溶剂（气相标准态）
  //     框体 x 272..812，y 351..416
  // ===================================================================
  {
    panel(272, 351, 812, 416, c-ink)
    txt(321, 383, $bold(A)_((g))$, size: 11.5pt)
    txt(372, 383, $+$, size: 11.5pt)
    txt(431, 383, $bold(B)_((g))$, size: 11.5pt)
    arrow((478, 383), (548, 383))
    txt(612, 383, $[bold(A) - bold(B)]^‡_((g))$, size: 10pt)
    arrow((674, 383), (748, 383))
    txt(779, 383, $bold(C)_((g))$, size: 11.5pt)
    // 右侧参考自由能
    txt(826, 383, $Delta_R G^(0,"id")$, size: 10.3pt, anchor: "west")
    // 左侧状态说明
    txt(14, 385, [无溶剂], size: 9.2pt, anchor: "west")
  }

  // ===================================================================
  // 三、框 1 ↔ 框 2：溶剂化自由能差（红字）与三条竖直箭头
  // ===================================================================
  {
    // 向上箭头：A、B、[A-B]‡ 由固相/溶液相进入气相需克服溶剂化自由能
    arrow((324, 536), (324, 417))
    arrow((429, 536), (429, 417))
    arrow((605, 536), (605, 417))
    // 向下箭头：C
    arrow((765, 416), (765, 535))
    // 红色标注
    txt(290, 468, $-Delta G_A^("solv")$, size: 11.5pt, weight: "bold", col: c-red)
    txt(397, 468, $-Delta G_B^("solv")$, size: 11.5pt, weight: "bold", col: c-red)
    txt(556, 470, $-Delta G_([bold(A) - bold(B)]^‡)^("solv")$, size: 11.5pt, weight: "bold", col: c-red)
    txt(737, 468, $Delta G_C^("solv")$, size: 11.5pt, weight: "bold", col: c-red)
  }

  // ===================================================================
  // 四、中层橙框：理想的解决方案（无限稀释，固态物种）
  //     框体 x 271..812，y 536..600
  // ===================================================================
  {
    panel(271, 536, 812, 600, c-org)
    txt(320, 566, $bold(A)$, size: 11.5pt)
    txt(331, 583, [固体], size: 8pt, anchor: "west")
    txt(372, 566, $+$, size: 11.5pt)
    txt(430, 566, $bold(B)$, size: 11.5pt)
    txt(441, 583, [固体], size: 8pt, anchor: "west")
    arrow((487, 568), (551, 568))
    txt(603, 560, $[bold(A) - bold(B)]^‡$, size: 10pt)
    txt(633, 585, [固体], size: 8pt, anchor: "west")
    arrow((677, 568), (742, 568))
    txt(764, 566, $bold(C)$, size: 11pt)
    txt(776, 583, [固体], size: 8pt, anchor: "west")
    txt(822, 568, $Delta_R G^(0\,infinity)$, size: 9.6pt, anchor: "west")
    // 左侧两行说明
    txt(12, 554, [理想的解决方案], size: 9.2pt, anchor: "west")
    txt(12, 588, [无限稀释], size: 9.2pt, anchor: "west")
  }

  // ===================================================================
  // 五、框 2 ↔ 框 3：活度（红字）与三条竖直向下箭头
  // ===================================================================
  {
    arrow((315, 600), (315, 722))
    arrow((420, 600), (420, 722))
    arrow((765, 600), (765, 722)) // 右侧 C 同为向下箭头
    txt(302, 661, $bold(a)_A$, size: 11.5pt, weight: "bold", col: c-red)
    txt(408, 661, $bold(a)_B$, size: 11.5pt, weight: "bold", col: c-red)
    txt(748, 666, $bold(a)_C$, size: 11.5pt, weight: "bold", col: c-red)
  }

  // ===================================================================
  // 六、下层橙框：非理想溶剂（解决方案中的活动）
  //     框体 x 268..809，y 728..792
  // ===================================================================
  {
    panel(268, 728, 809, 792, c-org)
    txt(322, 760, $bold(A)_("real")$, size: 11pt)
    txt(372, 760, $+$, size: 11.5pt)
    txt(430, 760, $bold(B)_("real")$, size: 11pt)
    arrow((490, 760), (748, 760))
    txt(788, 760, $bold(C)_("real")$, size: 11pt)
    txt(822, 760, $Delta G^("real")$, size: 11pt, anchor: "west")
    // 左侧两行说明
    txt(12, 740, [非理想溶剂], size: 9.2pt, anchor: "west")
    txt(12, 772, [解决方案中的活动], size: 9.2pt, anchor: "west")
  }
})
