// =====================================================================
// 图 3.17 —— 十六烷 / 乙醇 / 水（?）三元体系液-液平衡相图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_17.png（766×543 px）
//
// 画面结构：
//   * 等边（此处为对称三角形）三元相图：左下顶点 Hexadecane，右下顶点 Ethanol，
//     上顶点为第三组分；三边均以质量分数 w / g g⁻¹ 标注，刻度 0.0–1.0，步长 0.1；
//   * 浅灰三角网格（步长 0.1）；
//   * 黑色粗双节线（binodal curve）：从底边 (226,452) 拱起至峰 (415,273)，
//     再降至底边 (554,452)；
//   * 灰色五角星与菱形标记两组实测数据点；
//   * 三条连接线（tie-lines）连接左右两相组成；
//   * 三条边外侧的数字刻度与轴标题，底边下方为两顶点名称。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布宽 20 cm，按原图比例 766:543
#let u = 20 / 766
#set page(width: 20cm, height: 543 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 线宽换算：1 px ≈ 0.74 pt
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let ink  = rgb("#1A1A1A") // 边框、曲线、文字
#let gridc = rgb("#B4B4B4") // 三元网格浅灰
#let markc = rgb("#A9A9AA") // 数据点填充灰

// 三角形三顶点（原图像素）
#let Hb = (177, 452) // 左下：Hexadecane
#let Eb = (641, 452) // 右下：Ethanol
#let Wt = (409, 46)  // 顶：第三组分（水）

// 三元组成 (h, e, w)（h+e+w=1）→ 原图像素坐标
#let tern(h, e, w) = (
  h * Hb.at(0) + e * Eb.at(0) + w * Wt.at(0),
  h * Hb.at(1) + e * Eb.at(1) + w * Wt.at(1),
)

// ---------------------------------------------------------------------
// 基础图形 helper
// ---------------------------------------------------------------------
// 五角星标记（灰色填充、黑边，尖角朝上）
#let star(x, y, r: 9.5) = {
  let pts = ()
  for k in range(0, 10) {
    let ang = (-90 + k * 36) * 1deg
    let rr = if calc.even(k) { r } else { r * 0.45 }
    pts.push(P(x + rr * calc.cos(ang), y + rr * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: markc, stroke: stroke(paint: ink, thickness: lw(1.5)))
}

// 菱形标记（灰色填充、黑边）
#let diamond(x, y, r: 9.5) = {
  draw.line(
    P(x, y - r), P(x + r * 0.78, y), P(x, y + r), P(x - r * 0.78, y),
    close: true,
    fill: markc,
    stroke: stroke(paint: ink, thickness: lw(1.5)),
  )
}

// 沿边绘制刻度短线：点在 (x,y)，法线方向 (nx,ny)，自 -half 到 +half
#let tick(x, y, nx, ny, half: 6.5) = {
  draw.line(
    P(x - nx * half, y - ny * half),
    P(x + nx * half, y + ny * half),
    stroke: stroke(paint: ink, thickness: lw(1.6)),
  )
}

// 轴标题：以 (x,y) 为中心、angle 旋转（deg，屏幕逆时针为正）
#let axis-title(x, y, angle) = {
  draw.content(
    P(x, y),
    rotate(angle * 1deg, origin: center, text(size: 16pt)[w / g g#super[-1]]),
    anchor: "center",
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板固定画布边界为原图 766×543
  draw.rect(P(0, 0), P(766, 543), fill: white, stroke: none)

  // --- 三元网格：三组等值线，步长 0.1（间隔 0.05 也画主网格，原图每 0.1 一条） ---
  for k in range(1, 10) {
    let f = k / 10
    // 等 Hexadecane 线：连接左边 (f,0,1-f) 与底边 (f,1-f,0)
    draw.line(P(..tern(f, 0, 1 - f)), P(..tern(f, 1 - f, 0)),
      stroke: stroke(paint: gridc, thickness: lw(1.3)))
    // 等 Ethanol 线：连接底边 (1-f,f,0) 与右边 (0,f,1-f)
    draw.line(P(..tern(1 - f, f, 0)), P(..tern(0, f, 1 - f)),
      stroke: stroke(paint: gridc, thickness: lw(1.3)))
    // 等第三组分线：连接左边 (1-f,0,f) 与右边 (0,1-f,f)
    draw.line(P(..tern(1 - f, 0, f)), P(..tern(0, 1 - f, f)),
      stroke: stroke(paint: gridc, thickness: lw(1.3)))
  }

  // --- 三角形三条边 ---
  let tri-stroke = stroke(paint: ink, thickness: lw(2.2))
  draw.line(P(..Hb), P(..Eb), P(..Wt), close: true, stroke: tri-stroke)

  // --- 三边刻度短线（每 0.1 一格，垂直边线向外伸出） ---
  let nL = (-406, -232) // 左边外法线方向（约 -0.868,-0.496）
  let nR = (406, -232)  // 右边外法线方向
  for k in range(1, 10) {
    let f = k / 10
    // 底边：刻度垂直于底边（竖直方向）
    let b = tern(f, 1 - f, 0)
    tick(b.at(0), b.at(1), 0, 1, half: 6.5)
    // 左边：法线已指向外侧
    let l = tern(f, 0, 1 - f)
    tick(l.at(0), l.at(1), nL.at(0) / 467.6, nL.at(1) / 467.6, half: 6.5)
    // 右边：法线已指向外侧
    let r = tern(0, f, 1 - f)
    tick(r.at(0), r.at(1), nR.at(0) / 467.6, nR.at(1) / 467.6, half: 6.5)
  }

  // --- 双节线（光滑闭合相界拱） ---
  let binodal = (
    (226, 452), (232, 432), (240, 412), (250, 393), (260, 378), (271, 365),
    (283, 353), (295, 343), (307, 335), (319, 326), (330, 314), (340, 301),
    (352, 290), (365, 282), (380, 276), (396, 273), (412, 272), (426, 274),
    (440, 279), (455, 288), (470, 301), (484, 316), (497, 332), (508, 347),
    (517, 362), (524, 377), (531, 392), (538, 408), (544, 424), (549, 440),
    (553, 452),
  )
  draw.line(..binodal.map(((x, y)) => P(x, y)),
    stroke: stroke(paint: ink, thickness: lw(2.3)))

  // --- 三条连接线（tie-lines，向左/右两相数据点连线，中段略下弯） ---
  let tie1 = ((355, 307), (437, 343), (520, 374)) // 上层
  let tie2 = ((299, 341), (430, 383), (534, 405)) // 中层
  let tie3 = ((266, 392), (408, 410), (550, 425)) // 下层
  for t in (tie1, tie2, tie3) {
    draw.line(..t.map(((x, y)) => P(x, y)),
      stroke: stroke(paint: ink, thickness: lw(2.0)))
  }

  // --- 数据点：灰色菱形（一组） ---
  let diamonds = (
    (394, 274), (358, 293), (323, 314), (304, 352), (288, 387), (264, 412),
    (514, 360), (526, 388), (537, 406), (544, 421), (547, 434), (550, 442),
  )
  for (x, y) in diamonds { diamond(x, y) }

  // --- 数据点：灰色五角星（另一组） ---
  let stars = (
    (335, 295), (350, 306), (299, 337), (312, 342), (263, 393),
    (515, 372), (524, 380), (532, 401), (543, 427),
  )
  for (x, y) in stars { star(x, y) }

  // ===================================================================
  // 坐标刻度数字与文字
  // ===================================================================
  // 底边刻度：0.0–1.0，位于底边上方（底边线内侧），字高约 12 px
  let bot-labels = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for (k, lab) in bot-labels.enumerate() {
    let x = 177 + 464 * k / 5
    draw.content(P(x - 2, 468), text(size: 14pt, fill: ink, lab), anchor: "center")
  }
  // 左边刻度：0.0（顶部）→ 1.0（左下），沿外法线偏移
  let left-labels = (
    (0.0, 362.6, 127.2), (0.2, 316.2, 168.4), (0.4, 269.8, 209.6),
    (0.6, 223.4, 250.8), (0.8, 177.0, 292.0),
  )
  // 直接按刻度位置沿外法线偏移 38 px 布置
  let side-labels = ("0.2", "0.4", "0.6", "0.8")
  for (j, lab) in side-labels.enumerate() {
    let f = (j + 1) / 5
    let p = tern(f, 0, 1 - f)
    let lx = p.at(0) + 38 * (-406 / 467.6)
    let ly = p.at(1) + 38 * (-232 / 467.6)
    draw.content(P(lx, ly), text(size: 14pt, fill: ink, lab), anchor: "center")
  }
  // 左边 0.0 与 1.0 端点（位置较特殊，原图放在顶点外侧）
  draw.content(P(388, 42), text(size: 14pt, fill: ink)[0.0], anchor: "center")
  draw.content(P(150, 438), text(size: 14pt, fill: ink)[1.0], anchor: "center")
  // 右边刻度：1.0（顶部）→ 0.0（右下）
  for (j, lab) in ("0.8", "0.6", "0.4", "0.2").enumerate() {
    let f = 0.8 - j * 0.2
    let p = tern(0, 1 - f, f) // f 为顶部组分比例
    let lx = p.at(0) + 38 * (406 / 467.6)
    let ly = p.at(1) + 38 * (-232 / 467.6)
    draw.content(P(lx, ly), text(size: 14pt, fill: ink, lab), anchor: "center")
  }
  draw.content(P(446, 49), text(size: 14pt, fill: ink)[1.0], anchor: "center")
  draw.content(P(680, 452), text(size: 14pt, fill: ink)[0.0], anchor: "center")

  // --- 三条边的轴标题 w / g g⁻¹ ---
  axis-title(238, 208, -60)  // 左边：沿边向上倾斜（Typst 正角为顺时针，故取 -60）
  axis-title(590, 208, 60)   // 右边：沿边向下倾斜
  draw.content(P(409, 520), text(size: 16pt)[w / g g#super[-1]], anchor: "center")

  // --- 底部两顶点名称 ---
  draw.content(P(84, 493), text(size: 15pt)[Hexadecane], anchor: "center")
  draw.content(P(708, 493), text(size: 15pt)[Ethanol], anchor: "center")
})
