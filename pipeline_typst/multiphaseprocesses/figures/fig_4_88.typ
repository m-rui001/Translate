// =====================================================================
// 图 4.88 —— 微反应器中表面活性剂体系的相图与停留/循环实验照片
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_88.png（1061×800 px）
//
// 结构：
//   * 顶部三幅二维相图（α–y 平面热图，色标 0–70，含灰色矩形操作窗、
//     菱形标记 SP 与红色小点），上方标题分别给出 f(T̄=78.53/78.46/79.55, α, γ, X̄=0.0)；
//     热图用「标量场 + viridis 色标」的矢量色块近似原图：上暗紫、斜向绿黄亮带、
//     右侧黄核、左下绿尾；
//   * 中间三幅小照片（玻璃管近景，灰绿层带 + 底部亮弯月面与蓝线）；
//   * 底部三幅竖直毛细管照片（矢量示意近似），第一幅标注 Oil / Mix / Water
//     与界面彩线；底部标注 Day 1 13:35 / 16:35 / 22:06；
//   * 三支流程箭头与说明文字：Mini-plant start-up、Stabilizing Recycle,
//     control-trajectory applied、Full recycle mode, build-up surfactant layer。
// 照片与相图热图均为矢量示意近似，位置/尺寸/文字逐一对齐原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1061
#set page(width: W * 1cm, height: 800 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#1A1A1A")

// ---------------------------------------------------------------------
// 色标：viridis 风格，0（暗紫）→ 70（亮黄），按原图色标取 15 个色阶（每 5 单位）
// ---------------------------------------------------------------------
#let stops = (
  (0, (58, 47, 90)), (5, (67, 35, 118)), (10, (63, 52, 131)),
  (15, (55, 76, 138)), (20, (54, 93, 140)), (25, (46, 108, 141)),
  (30, (40, 121, 133)), (35, (34, 143, 139)), (40, (24, 160, 131)),
  (45, (41, 180, 130)), (50, (68, 188, 120)), (55, (100, 192, 109)),
  (60, (139, 195, 82)), (65, (178, 210, 74)), (70, (213, 223, 55)),
)
#let cmap(v) = {
  let v = calc.clamp(v, 0, 70)
  let x = v / 5
  let i = calc.min(calc.floor(x), 13)
  let t = x - i
  let a = stops.at(i).at(1)
  let b = stops.at(i + 1).at(1)
  rgb(
    int(calc.round(a.at(0) + (b.at(0) - a.at(0)) * t)),
    int(calc.round(a.at(1) + (b.at(1) - a.at(1)) * t)),
    int(calc.round(a.at(2) + (b.at(2) - a.at(2)) * t)),
  )
}

// ---------------------------------------------------------------------
// 相图标量场 F(fx, fy)（归一化坐标 fx, fy ∈ [0,1]，fy 向下）：
// 亮带位于斜向带状区域：上边界 top(fx)、下边界 bot(fx)，带内值约 45→70（左侧绿、右侧黄），
// 带外为暗紫（≈2）。过渡用 smoothstep，宽度 0.05。
// ---------------------------------------------------------------------
#let field(fx, fy) = {
  let top = 0.452 - 0.19 * fx + 0.08 * fx * fx
  let bot = 0.95 - 0.50 * fx * fx + 0.26 * fx * fx * fx
  let sm(t) = {
    let c = calc.clamp(t, 0, 1)
    c * c * (3 - 2 * c)
  }
  // 上边界过渡较宽（约 0.10）、下边界较窄（约 0.065）
  let s = sm((fy - top) / 0.10 + 0.5) * sm((bot - fy) / 0.065 + 0.5)
  let plateau = 43 + 17 * fx + 14 * fy + 3 * fx * fx * fx
  2 + (plateau - 2) * s
}

// 热图：nx×ny 个矢量小色块（按场值取色，略外扩 0.3px 防拼缝露底）
#let nx = 48
#let ny = 40
#let heatmap(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: cmap(2), stroke: none)
  let cw = (x1 - x0) / nx
  let ch = (y1 - y0) / ny
  for j in range(ny) {
    for i in range(nx) {
      let fx = (i + 0.5) / nx
      let fy = (j + 0.5) / ny
      let v = field(fx, fy)
      if v > 2.8 {
        draw.rect(
          P(x0 + i * cw - 0.35, y0 + j * ch - 0.35),
          P(x0 + (i + 1) * cw + 0.35, y0 + (j + 1) * ch + 0.35),
          fill: cmap(v), stroke: none,
        )
      }
    }
  }
}

// 单个相图面板（含标题/坐标轴/色标/操作窗/SP）
#let panel(i, fx0, fx1, hx0, hx1, val) = {
  let fy0 = 14
  let fy1 = 294
  let hy0 = 35
  let hy1 = 259
  // 外框
  draw.rect(P(fx0, fy0), P(fx1, fy1), fill: none, stroke: 0.9pt + c-ink)
  // 标题：Φ_Oil + Φ_Mix = f(T̄ = val, α, γ, X̄ = 0.0)
  draw.content(
    P((hx0 + hx1) / 2, 25), anchor: "center",
    text(size: 5.25pt, fill: c-ink)[Φ#sub[Oil] + Φ#sub[Mix] = f(T̄ = #val, α, γ, X̄ = 0.0)],
  )
  // 热图与坐标框
  heatmap(hx0, hy0, hx1, hy1)
  draw.rect(P(hx0, hy0), P(hx1, hy1), fill: none, stroke: 0.8pt + c-ink)
  // 色标（右：上黄下紫；刻度 70→0，每 10 一档，共 8 档）
  let cbx = hx1 + 15
  let cby0 = 35
  let cby1 = 258
  draw.rect(
    P(cbx, cby0), P(cbx + 12, cby1),
    fill: gradient.linear(
      rgb("#3A2F5A"), rgb("#432376"), rgb("#3F3483"), rgb("#374C8A"),
      rgb("#365D8C"), rgb("#2E6C8D"), rgb("#287985"), rgb("#228F8B"),
      rgb("#18A083"), rgb("#29B482"), rgb("#44BC78"), rgb("#64C06D"),
      rgb("#8BC352"), rgb("#B2D24A"), rgb("#D5DF37"),
      angle: -90deg,
    ),
    stroke: none,
  )
  for k in range(8) {
    let yy = 41 + k * 31
    draw.content(P(cbx + 18, yy), anchor: "west", text(size: 4.3pt, fill: c-ink, str(70 - k * 10)))
  }
  // 坐标轴刻度标签（原图无刻度短线，仅标签）
  let xlabs = ("0.400", "0.425", "0.450", "0.475", "0.500", "0.525", "0.550", "0.575", "0.600")
  let ylabs = ("0.100", "0.095", "0.090", "0.085", "0.080", "0.075", "0.070", "0.065", "0.060")
  for k in range(9) {
    let xx = hx0 + (hx1 - hx0) * k / 8
    draw.content(P(xx, hy1 + 9.5), anchor: "center", text(size: 4.3pt, fill: c-ink, xlabs.at(k)))
  }
  for k in range(9) {
    let yy = hy0 + (hy1 - hy0) * k / 8
    draw.content(P(hx0 - 6, yy), anchor: "east", text(size: 4.3pt, fill: c-ink, ylabs.at(k)))
  }
  draw.content(P((hx0 + hx1) / 2, hy1 + 23), anchor: "center", text(size: 5.0pt, fill: c-ink)[α [g/g]])
  draw.content(
    P(fx0 + 9, (hy0 + hy1) / 2), anchor: "center",
    text(size: 5.0pt, fill: c-ink, rotate(-90deg, reflow: true)[y [mg/g]]),
  )

  // 操作窗（灰蓝细框）+ 红色小点 + 黑色菱形 SP
  let mapx(a) = hx0 + (a - 0.400) / 0.200 * (hx1 - hx0)
  let mapy(b) = hy1 - (b - 0.060) / 0.040 * (hy1 - hy0)
  draw.rect(
    P(mapx(0.4490), mapy(0.0902)), P(mapx(0.5495), mapy(0.0702)),
    fill: none, stroke: (paint: rgb("#365A78"), thickness: 0.7pt),
  )
  let (spx, spy, redx, redy) = if i == 0 {
    (0.4870, 0.0710, 0.4837, 0.0713)
  } else if i == 1 {
    (0.5004, 0.0803, 0.5446, 0.0861)
  } else {
    (0.4996, 0.0801, 0.4858, 0.0809)
  }
  // SP 菱形（黑色描边 + 白色填充，半对角线 14.5px）
  let cx = mapx(spx)
  let cy = mapy(spy)
  let r = 14.5
  draw.line(
    P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy),
    close: true, fill: white, stroke: 1.1pt + c-ink,
  )
  // 红色小点（画在菱形之上，第 1 幅位于菱形内部左下）
  draw.circle(P(mapx(redx), mapy(redy)), radius: 2.6 * u, fill: rgb("#E8392B"), stroke: none)
  // SP 标注（菱形右下）
  draw.content(P(cx + 7, cy + 18), anchor: "west", text(size: 10pt, fill: c-ink)[SP])
}

// ---------------------------------------------------------------------
// 小照片：玻璃管近景（x0..x1，y0..y1；顶部均为 y=330，底部各异）
// 原照片为灰绿玻璃管内界面近景：分层明暗带 + 底部亮弯月面 + 蓝线（定性近似）
// ---------------------------------------------------------------------
#let small-photo(idx, x0, y0, x1, y1) = {
  draw.rect(
    P(x0, y0), P(x1, y1),
    fill: gradient.linear(rgb("#9DA098"), rgb("#7E847E"), rgb("#8A8E86"), angle: -90deg),
    stroke: none,
  )
  // 各幅层带（offset 相对照片顶部，单位 px）
  let bands = if idx == 0 {
    ((0, 12, rgb("#8D9088")), (12, 22, rgb("#9A9E96")), (22, 38, rgb("#A6AAA1")),
     (38, 46, rgb("#7C827C")), (46, 61, rgb("#6E7570")), (61, 75, rgb("#A4A79E")),
     (75, 81, rgb("#7C8079")), (81, 86, rgb("#E3E1DD")), (86, 93, rgb("#99A19C")),
     (93, 97, rgb("#5D6FA4")))
  } else if idx == 1 {
    ((0, 14, rgb("#9EA198")), (14, 23, rgb("#7C827C")), (23, 38, rgb("#A4A79E")),
     (38, 50, rgb("#6F7670")), (50, 56, rgb("#E3E1DD")), (56, 64, rgb("#6E746F")),
     (64, 68, rgb("#5D6FA4")))
  } else {
    ((0, 14, rgb("#A8AA9F")), (14, 28, rgb("#8A8E86")), (28, 38, rgb("#C3C4B8")),
     (38, 53, rgb("#767C76")), (53, 58, rgb("#E6E5D8")), (58, 67, rgb("#767C77")),
     (67, 72, rgb("#5D6FA4")))
  }
  for (oa, ob, c) in bands {
    draw.rect(P(x0, y0 + oa), P(x1, y0 + ob), fill: c, stroke: none)
  }
  // 顶缘暗影、左右管壁暗影
  draw.line(P(x0 + 2, y0 + 1.5), P(x1 - 2, y0 + 1.5), stroke: (paint: rgb("#4C4E4A").transparentize(30%), thickness: 1.4pt))
  draw.line(P(x0 + 3, y0), P(x0 + 3, y1), stroke: (paint: rgb("#000000").transparentize(78%), thickness: 2.5pt))
  draw.line(P(x1 - 3, y0), P(x1 - 3, y1), stroke: (paint: rgb("#000000").transparentize(78%), thickness: 2.5pt))
}

// ---------------------------------------------------------------------
// 竖直毛细管照片（x0..x1，y0=450..y1=721）：相位分布与界面彩线
// 逐幅按原图取样的色带与界面线位置：
//   p1：白/奶油油相 450–533｜红线 535｜灰蓝混合相 536–624｜紫线 625｜
//       水相 红→亮橙→暗橙 627–710｜黄线带 711–716｜橄榄底边 717–721
//   p2：奶油/灰 450–468｜绿线 470｜浅褐带 472–490｜红线 492｜暗灰褐混合相 494–663｜
//       紫线 664｜橙红水相 666–710｜黄线带 711–716｜橄榄底边 717–721
//   p3：奶油/灰褐波纹 450–470｜绿线 472｜浅褐带 474–486｜红线 488｜暗灰混合相 490–621｜
//       紫线 622｜橙红水相 624–710｜黄线带 711–716｜橄榄底边 717–721
// ---------------------------------------------------------------------
#let tall-photo(idx, x0, y0, x1, y1) = {
  // 注意：CeTZ 画布 y 轴向上，gradient angle -90deg 时列表中「末色在上、首色在下」
  if idx == 0 {
    // 油相：上白 → 下浅奶油
    draw.rect(P(x0, y0), P(x1, 534), fill: gradient.linear(rgb("#F0EEE7"), rgb("#FDFDFB"), angle: -90deg), stroke: none)
    // 混合相：上浅灰 → 下灰褐
    draw.rect(P(x0, 536), P(x1, 625), fill: gradient.linear(rgb("#5F5456"), rgb("#7A7476"), rgb("#A0A3A6"), angle: -90deg), stroke: none)
    // 水相：上暗红 → 中下部亮橙 → 底部暗橙
    draw.rect(P(x0, 627), P(x1, 711), fill: gradient.linear(rgb("#987667"), rgb("#DF866B"), rgb("#C27265"), rgb("#9A5356"), angle: -90deg), stroke: none)
  } else if idx == 1 {
    draw.rect(P(x0, y0), P(x1, 459), fill: gradient.linear(rgb("#DDDBD5"), rgb("#F7F3EC"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 459), P(x1, 469), fill: rgb("#D5D5CF"), stroke: none)
    draw.rect(P(x0, 472), P(x1, 491), fill: gradient.linear(rgb("#A9968E"), rgb("#C2AF9F"), rgb("#9E9794"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 494), P(x1, 664), fill: gradient.linear(rgb("#4F4247"), rgb("#695E67"), rgb("#757073"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 666), P(x1, 711), fill: gradient.linear(rgb("#A18379"), rgb("#C88A76"), rgb("#B8826F"), rgb("#9E6A63"), angle: -90deg), stroke: none)
  } else {
    draw.rect(P(x0, y0), P(x1, 454), fill: rgb("#E2E3D8"), stroke: none)
    draw.rect(P(x0, 454), P(x1, 470), fill: gradient.linear(rgb("#9F958F"), rgb("#B5B2A5"), rgb("#9F9F94"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 474), P(x1, 487), fill: gradient.linear(rgb("#A8897E"), rgb("#A69084"), rgb("#B89E98"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 490), P(x1, 622), fill: gradient.linear(rgb("#535049"), rgb("#5F5A61"), rgb("#6B686B"), angle: -90deg), stroke: none)
    draw.rect(P(x0, 624), P(x1, 711), fill: gradient.linear(rgb("#AC887A"), rgb("#DD8B7A"), rgb("#D77A71"), rgb("#B86663"), rgb("#9F615E"), angle: -90deg), stroke: none)
  }
  // 底部：黄线带（711–716，上暗黄下亮黄）+ 橄榄色底边（717–721）
  draw.rect(P(x0, 711), P(x1, 713), fill: rgb("#C9C173"), stroke: none)
  draw.rect(P(x0, 713), P(x1, 717), fill: rgb("#EDE996"), stroke: none)
  draw.rect(P(x0, 717), P(x1, y1), fill: rgb("#978E55"), stroke: none)
  // 界面彩线
  if idx == 0 {
    draw.line(P(x0 + 4, 535), P(x1 - 4, 535), stroke: (paint: rgb("#C94F4A"), thickness: 1.2pt))
    draw.line(P(x0 + 4, 625), P(x1 - 4, 625), stroke: (paint: rgb("#965A88"), thickness: 1.3pt))
  } else if idx == 1 {
    draw.line(P(x0 + 4, 470), P(x1 - 4, 470), stroke: (paint: rgb("#75B263"), thickness: 1.2pt))
    draw.line(P(x0 + 4, 492), P(x1 - 4, 492), stroke: (paint: rgb("#C2584C"), thickness: 1.3pt))
    draw.line(P(x0 + 4, 664), P(x1 - 4, 664), stroke: (paint: rgb("#9A5283"), thickness: 1.3pt))
  } else {
    draw.line(P(x0 + 4, 472), P(x1 - 4, 472), stroke: (paint: rgb("#7EB06B"), thickness: 1.3pt))
    draw.line(P(x0 + 4, 488), P(x1 - 4, 488), stroke: (paint: rgb("#C0504A"), thickness: 1.2pt))
    draw.line(P(x0 + 4, 622), P(x1 - 4, 622), stroke: (paint: rgb("#9C5A7E"), thickness: 1.2pt))
  }
  // 管壁边缘阴影
  draw.line(P(x0 + 3, y0), P(x0 + 3, y1), stroke: (paint: rgb("#000000").transparentize(78%), thickness: 2.5pt))
  draw.line(P(x1 - 3, y0), P(x1 - 3, y1), stroke: (paint: rgb("#000000").transparentize(78%), thickness: 2.5pt))
}

// 流程箭头（开口“>”头：头长 9px、半高 10px）
#let arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1 - 1, y), stroke: 0.9pt + c-ink)
  draw.line(P(x1, y), P(x1 - 9, y - 10), stroke: 0.9pt + c-ink)
  draw.line(P(x1, y), P(x1 - 9, y + 10), stroke: 0.9pt + c-ink)
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1061, 800), fill: white, stroke: none)

  // ------------------- 顶部三幅相图 -------------------
  // 外框 x: p1 15–353, p2 363–699, p3 709–1045；热图 x: 63–302, 411–653, 760–1000
  panel(0, 15, 353, 63, 302, [78.53])
  panel(1, 363, 699, 411, 653, [78.46])
  panel(2, 709, 1045, 760, 1000, [79.55])

  // 相图到小照片的连线 + 黑点
  draw.line(P(185, 295), P(256, 333), stroke: 1pt + c-ink)
  draw.circle(P(256.5, 334.5), radius: 5.5 * u, fill: c-ink, stroke: none)
  draw.line(P(532, 295), P(532, 330), stroke: 1pt + c-ink)
  draw.circle(P(532, 334), radius: 5.5 * u, fill: c-ink, stroke: none)
  draw.line(P(878, 295), P(807, 330), stroke: 1pt + c-ink)
  draw.circle(P(807.5, 333.5), radius: 5.5 * u, fill: c-ink, stroke: none)

  // ------------------- 中间三幅小照片 -------------------
  // 顶部均为 y=330；底部：p1=427, p2=398, p3=402
  small-photo(0, 191, 330, 322, 427)
  small-photo(1, 463, 330, 594, 398)
  small-photo(2, 742, 330, 873, 402)

  // ------------------- 底部三幅毛细管照片 -------------------
  tall-photo(0, 191, 450, 322, 721)
  tall-photo(1, 463, 450, 594, 721)
  tall-photo(2, 742, 450, 873, 721)

  // 第一幅照片中的物相文字（原图为深色字，位置按原图：左偏于管中心）
  draw.content(P(245, 475.5), anchor: "center", text(size: 10pt, fill: c-ink)[Oil])
  draw.content(P(242.5, 579), anchor: "center", text(size: 10pt, fill: c-ink)[Mix])
  draw.content(P(238.5, 654.5), anchor: "center", text(size: 10pt, fill: c-ink)[Water])

  // 三支流程箭头（y=589）
  arrow(52, 182, 589)
  arrow(330, 461, 589)
  arrow(605, 735, 589)

  // 箭头说明文字（10pt，左对齐：块1 x=52，块2 x=338，块3 x=621）
  for (yy, s) in ((523, "Mini-plant"), (549, "start-up")) {
    draw.content(P(52, yy), anchor: "west", text(size: 10pt, fill: c-ink, s))
  }
  for (yy, s) in ((455, "Stabilizing"), (479, "Recycle,"), (503, "control-"), (527, "trajectory"), (551, "applied")) {
    draw.content(P(338, yy), anchor: "west", text(size: 10pt, fill: c-ink, s))
  }
  for (yy, s) in ((436, "Full"), (460, "recycle"), (484, "mode,"), (508, "build-up"), (532, "surfactant"), (556, "layer")) {
    draw.content(P(621, yy), anchor: "west", text(size: 10pt, fill: c-ink, s))
  }

  // 底部日期与时间（9pt；原图中心略偏于照片中心左侧）
  for (dx, tx, tm) in ((240, 242, "13:35"), (515.5, 518, "16:35"), (791.5, 796.5, "22:06")) {
    draw.content(P(dx, 753), anchor: "center", text(size: 9pt, fill: c-ink)[Day 1])
    draw.content(P(tx, 777), anchor: "center", text(size: 9pt, fill: c-ink, tm))
  }
})
