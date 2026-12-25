// =====================================================================
// 图 3.8 —— 鞍点 E 附近的相图：稳定/不稳定流形与螺旋轨迹
// 原图：pipeline_typst/macro/figures/fig3_8.png（1334×581 px）
// 红色 k̇ = 0 曲线、黄色 ċ = 0 直线、绿色 k(0) 直线；
// 两条平行虚线表示穿过 E 附近的流形方向，A 点出发的实线螺旋用
// 一串实心箭头表示；四个 L 形双箭头指示各区域的符号组合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 581 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(237, 28, 36)
#let c-yellow = rgb(247, 191, 19)
#let c-green = rgb(38, 179, 74)
#let c-ink = rgb(34, 31, 31)

// 红色 k̇ = 0 曲线量取点（原图像素坐标）
#let red-curve = ((380,492),(391,464),(402,438),(415,413),(428,391),(443,369),(458,352),(480,330),(487,324),(502,312),(503,313),(510,307),(534,296),(555,288),(564,286),(578,284),(598,284),(610,285),(630,289),(654,298),(668,304),(691,320),(702,328),(719,345),(732,360),(744,375),(757,394),(767,411),(787,452),(804,494))

// 从 A 出发绕 E 逆时针旋转的螺旋轨迹（用于沿线布置箭头）
#let spiral = ((544,260),(539,265),(533,271),(527,277),(521,282),(516,287),(512,292),(508,298),(505,304),(504,310),(505,316),(508,321),(513,325),(519,327),(525,326),(530,323),(534,319),(537,314),(539,308),(540,303),(540,299))

// 实心三角形箭头：tip 为尖端、from 为方向参考点（像素坐标）
#let head(tip, from, len, half) = {
  let (tx, ty) = tip
  let (fx, fy) = from
  let dx = tx - fx
  let dy = ty - fy
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  let bx = tx - len * ux
  let by = ty - len * uy
  let px = -uy
  let py = ux
  draw.line(P(tx, ty), P(bx + half * px, by + half * py), P(bx - half * px, by - half * py), close: true, fill: c-ink, stroke: none)
}

// 沿折线等弧长布置 n 个箭头（方向沿前进方向）
#let arrows-along(pts, n, len, half) = {
  let seg = ()
  let total = 0
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let d = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
    seg.push((x0, y0, x1, y1, d))
    total += d
  }
  for k in range(n) {
    let s = total * (k + 0.5) / n
    let acc = 0
    for (x0, y0, x1, y1, d) in seg {
      if s <= acc + d {
        let t = (s - acc) / d
        let px = x0 + t * (x1 - x0)
        let py = y0 + t * (y1 - y0)
        let ux = (x1 - x0) / d
        let uy = (y1 - y0) / d
        head((px + ux * len * 0.5, py + uy * len * 0.5), (px, py), len, half)
        break
      }
      acc += d
    }
  }
}

// 实心圆点
#let dot(x, y) = draw.circle(P(x, y), radius: 5.5 * u * 1cm, fill: c-ink, stroke: none)

#context canvas({
  // 白色满幅底板：固定 bbox，避免画布按内容裁切
  draw.rect(P(0, 0), P(1334, 581), fill: white, stroke: none)

  // 绿色 k(0) 直线与黄色 ċ = 0 直线
  draw.line(P(442.5, 49), P(442.5, 495), stroke: 0.9pt + c-green)
  draw.line(P(544.5, 49), P(544.5, 495), stroke: 0.9pt + c-yellow)

  // 两条平行虚线（流形方向）
  draw.line(P(381, 492), P(580, 100), stroke: (paint: c-ink, thickness: 0.75pt, dash: (3.5pt, 3.2pt)))
  draw.line(P(440, 497), P(638, 100), stroke: (paint: c-ink, thickness: 0.75pt, dash: (3.5pt, 3.2pt)))

  // 红色 k̇ = 0 曲线
  draw.hobby(..red-curve.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + c-red)

  // 坐标轴（带实心箭头）
  draw.line(P(379, 497), P(379, 38), stroke: 0.8pt + c-ink)
  head((379, 27), (379, 42), 14, 6.5)
  draw.line(P(379, 497), P(839, 497), stroke: 0.8pt + c-ink)
  head((850, 497), (836, 497), 14, 6)

  // ---- A 点螺旋轨迹：细线 + 一串等弧长箭头 ----
  draw.line(..spiral.map(p => P(p.at(0), p.at(1))), stroke: 0.7pt + c-ink)
  arrows-along(spiral, 12, 15, 6.5)

  // ---- 四个 L 形双箭头（区域符号指示）----
  // 1) 绿色线右上方：横向向左 + 纵向向下（拐角在右上）
  draw.line(P(485, 237), P(467, 237), stroke: 0.8pt + c-ink)
  head((457, 237), (470, 237), 12, 6)
  draw.line(P(485, 237), P(485, 250), stroke: 0.8pt + c-ink)
  head((485, 263), (485, 248), 12, 6)
  // 2) 绿色线左侧：纵向向上 + 横向向左（拐角在右下）
  draw.line(P(429, 284), P(429, 268), stroke: 0.8pt + c-ink)
  head((429, 256), (429, 270), 12, 5.5)
  draw.line(P(429, 284), P(416, 284), stroke: 0.8pt + c-ink)
  head((405, 284), (418, 284), 12, 6)
  // 3) 左下角：纵向向上 + 横向向右（拐角在左下）
  draw.line(P(410, 473), P(410, 461), stroke: 0.8pt + c-ink)
  head((410, 448), (410, 462), 13, 7)
  draw.line(P(410, 473), P(424, 473), stroke: 0.8pt + c-ink)
  head((436, 473), (423, 473), 12, 5.5)
  // 4) 中下方：横向向右 + 纵向向下（拐角在左上）
  draw.line(P(464, 380), P(481, 380), stroke: 0.8pt + c-ink)
  head((493, 380), (480, 380), 12, 6)
  draw.line(P(464, 380), P(464, 396), stroke: 0.8pt + c-ink)
  head((464, 409), (464, 396), 12, 5.5)

  // ---- A、E 两点 ----
  dot(544.5, 260)
  dot(546, 291)

  // ---- 文字标注 ----
  draw.content(P(364, 33), text(size: 9pt, style: "italic")[c], anchor: "center")
  draw.content(P(481, 56), text(size: 9pt)[#text(style: "italic")[ċ] = 0], anchor: "center")
  draw.content(P(540, 516), text(size: 10pt)[#text(style: "italic")[k]#super[#sym.ast]], anchor: "center")
  draw.content(P(842, 518), text(size: 10pt, style: "italic")[k], anchor: "center")
  draw.content(P(529, 245), text(font: "Times New Roman", weight: "bold", size: 10pt)[A], anchor: "center")
  draw.content(P(560, 303), text(font: "Times New Roman", weight: "bold", size: 10pt)[E], anchor: "center")
})
