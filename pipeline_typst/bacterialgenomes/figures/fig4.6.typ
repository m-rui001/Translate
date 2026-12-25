// =====================================================================
// 图 4.6（原图 A）—— 宿主体内水平基因转移
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.6.png（816×720）
// 箱线图 + 抖动散点：不同分类层级上，个体内（红）与个体间（青）的抗生素
// 耐药基因水平转移速率（每 100 次比较的 HGT 次数）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 816
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#ef4a4a")
#let cyan = rgb("#3aa6b9")

// 绘图区：y 0..100 → 592..146；x 从 168 到 770
#let yv(v) = 592 - v / 100 * (592 - 146)

// 每个分类层级两组箱线图参数：
// (标签, 红组(min,q1,med,q3,max), 青组(min,q1,med,q3,max), 显著性)
#let cats = (
  ("物种间", (54, 58, 66, 74, 98), (5, 24, 28, 44, 70), "*"),
  ("属间", (0, 6, 17, 23, 48), (0, 0, 3, 7, 17), "**"),
  ("科间", (0, 4, 14, 20, 42), (0, 0, 2, 6, 22), "*"),
  ("目间", (0, 0, 0.5, 1, 3), (0, 0, 0.5, 1, 3), ""),
  ("纲间", (0, 0, 3, 5, 8), (0, 0, 1, 2, 4), ""),
  ("门间", (0, 0, 3, 5, 10), (0, 0, 1, 2, 4), "***"),
)

#context canvas({
  draw.rect(P(0, 0), P(816, 720), fill: white, stroke: none)

  // 面板标题与左上面板字母
  draw.content(P(410, 44), text(size: 12pt)[抗生素抗性基因], anchor: "center")
  draw.content(P(20, 34), text(size: 13pt)[A], anchor: "north-west")

  // 坐标轴
  draw.line(P(168, 146), P(168, 592), stroke: 1.1pt)
  draw.line(P(168, 592), P(770, 592), stroke: 1.1pt)
  for v in range(0, 101, step: 25) {
    draw.line(P(168, yv(v)), P(176, yv(v)), stroke: 1pt)
    draw.content(P(158, yv(v)), text(size: 10.5pt)[#v], anchor: "east")
  }
  draw.content(P(50, 370), text(size: 11pt, rotate(-90deg, reflow: true)[HGT 率（每 100 次比较）]), anchor: "center")
  draw.content(P(464, 690), text(size: 11pt)[分类层级], anchor: "center")

  // 图例
  draw.rect(P(500, 76), P(519, 96), fill: red, stroke: 0.8pt)
  draw.line(P(500, 86), P(519, 86), stroke: 0.8pt)
  draw.content(P(526, 86), text(size: 10.5pt)[个体内], anchor: "west")
  draw.rect(P(500, 106), P(519, 126), fill: cyan, stroke: 0.8pt)
  draw.line(P(500, 116), P(519, 116), stroke: 0.8pt)
  draw.content(P(526, 116), text(size: 10.5pt)[个体间], anchor: "west")

  // 类别中心 x：6 组（每组分两列，红左青右），步宽 96
  let x0 = 206
  let step = 100
  for i in range(cats.len()) {
    let lab = cats.at(i).at(0)
    let rstat = cats.at(i).at(1)
    let cstat = cats.at(i).at(2)
    let sig = cats.at(i).at(3)
    let xr = x0 + i * step
    let xc = xr + 30

    // 绘制单个箱线图
    let boxplot(x, st, col) = {
      let mn = st.at(0)
      let q1 = st.at(1)
      let md = st.at(2)
      let q3 = st.at(3)
      let mx = st.at(4)
      // 须线
      draw.line(P(x, yv(mn)), P(x, yv(q1)), stroke: 1pt)
      draw.line(P(x, yv(q3)), P(x, yv(mx)), stroke: 1pt)
      draw.line(P(x - 8, yv(mn)), P(x + 8, yv(mn)), stroke: 1pt)
      draw.line(P(x - 8, yv(mx)), P(x + 8, yv(mx)), stroke: 1pt)
      // 箱体
      draw.rect(P(x - 13, yv(q3)), P(x + 13, yv(q1)), fill: col, stroke: 0.9pt)
      // 中位线
      draw.line(P(x - 13, yv(md)), P(x + 13, yv(md)), stroke: 1.5pt)
    }
    boxplot(xr, rstat, red)
    boxplot(xc, cstat, cyan)

    // 抖动散点（按组随手布置，位于须线范围内）
    let make-dots(x, st, n, seed) = {
      let mn = st.at(0)
      let mx = st.at(4)
      for k in range(n) {
        let frac = calc.rem(k * 37 + seed * 17, 100) / 100
        // 使点向箱体/中位数附近聚集
        let f2 = (frac + calc.rem(k * 13, 7) * 0.03) / 1.2
        let yy = mn + (mx - mn) * calc.min(1.0, f2)
        let dx = (calc.rem(k * 53 + seed * 7, 22) - 11)
        draw.circle(P(x + dx, yv(yy)), radius: 1.8pt, fill: black, stroke: none)
      }
    }
    // 点数按原图大致密度
    let nr = (20, 16, 14, 5, 7, 8).at(i)
    let nc = (18, 14, 12, 5, 6, 7).at(i)
    make-dots(xr, rstat, nr, i + 1)
    make-dots(xc, cstat, nc, i + 11)

    // 显著性括号
    if sig != "" {
      let top = calc.max(rstat.at(4), cstat.at(4)) + 6
      draw.line(P(xr, yv(top)), P(xr, yv(top + 2)), stroke: 0.8pt)
      draw.line(P(xr, yv(top + 2)), P(xc, yv(top + 2)), stroke: 0.8pt)
      draw.line(P(xc, yv(top + 2)), P(xc, yv(top)), stroke: 0.8pt)
      draw.content(P((xr + xc) / 2, yv(top + 6)), text(size: 10pt)[#sig], anchor: "center")
    }

    // 两行类别标签
    let parts = lab.split(" ")
    draw.content(P((xr + xc) / 2, 620), text(size: 9.5pt)[#parts.at(0)], anchor: "center")
    draw.content(P((xr + xc) / 2, 642), text(size: 9.5pt)[#if parts.len() > 1 { parts.at(1) } else { "" }], anchor: "center")
  }
})
