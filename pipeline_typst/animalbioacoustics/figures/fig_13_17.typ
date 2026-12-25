// 图 13.17 蓝鲸非摄食、水面摄食、深水摄食状态下的行为反应：潜水/定向/位移 × 之前(蓝)/期间(橙)/之后(灰) 的相对差异 100% 堆叠柱
#set page(width: 14cm, height: 4.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1121
#let H = 394
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 堆叠柱：给定三段的百分比（before, during, after）与数值标签
#let stackbar(cx, ytop, ybot, vals, labs) = {
  let w = 36
  let total = 100.0
  let y = ytop
  let cols = (rgb("#6a8fc8"), rgb("#f0a060"), luma(190))
  for k in range(0, 3) {
    let h = (ytop - ybot) * vals.at(k) / total
    draw.rect(P(cx - w / 2, y), P(cx + w / 2, y + h), fill: cols.at(k), stroke: 0.6pt + luma(140))
    if labs.at(k) != "" {
      draw.content(P(cx, y + h / 2), anchor: "center", text(size: 6.2pt, fill: ink)[#labs.at(k)])
    }
    y += h
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let titles = ("非摄食", "水面摄食", "深水摄食")
  let cats = ("潜水", "定向", "位移")
  // 每组柱子数据：三项分别 (before, during, after)（百分数近似；labs 为各段数字标注）
  let groups = (
    // NON-FEEDING
    (((32, 40, 28), ("7.5", "8", "7")), ((38, 32, 30), ("2.1", "1.2", "2.1")), ((37, 28, 35), ("1.1", "0.8", "1"))),
    // SURFACE FEEDING
    (((34, 34, 32), ("8.2", "8.2", "8.3")), ((34, 34, 32), ("2.1", "2", "1.9")), ((34, 34, 32), ("0.5", "0.6", "0.4"))),
    // DEEP FEEDING
    (((37, 26, 37), ("5.7", "4", "5.8")), ((31, 41, 28), ("3.2", "4.2", "2.8")), ((18, 41, 41), ("1.1", "2.3", "2.5"))),
  )
  for (gi, title) in titles.enumerate() {
    let gx0 = 20 + gi * 370
    draw.content(P(gx0 + 170, 16), anchor: "center", text(size: 8pt, weight: "bold", fill: ink)[#title])
    // y 轴 0-100%
    let ay0 = 36
    let ay1 = 300
    if gi > 0 {
      for p in (0, 20, 40, 60, 80, 100) {
        let y = ay1 - p / 100 * (ay1 - ay0)
        draw.content(P(gx0 + 2, y), anchor: "west", text(size: 5.8pt, fill: ink)[#p%])
      }
    }
    for (ci, cat) in cats.enumerate() {
      let cx = gx0 + 60 + ci * 100
      let (vals, labs) = groups.at(gi).at(ci)
      stackbar(cx, ay0, ay1, vals, labs)
      draw.content(P(cx, ay1 + 14), anchor: "center", text(size: 6.4pt, fill: ink)[#cat])
    }
    // 图例
    let lx = gx0 + 40
    let ly = 352
    for (k, lab) in ("之前", "期间", "之后").enumerate() {
      let col = (rgb("#6a8fc8"), rgb("#f0a060"), luma(190)).at(k)
      draw.rect(P(lx, ly - 5), P(lx + 12, ly + 5), fill: col, stroke: 0.5pt + luma(140))
      draw.content(P(lx + 16, ly), anchor: "west", text(size: 6.2pt, fill: ink)[#lab])
      lx += 72
    }
  }
})
