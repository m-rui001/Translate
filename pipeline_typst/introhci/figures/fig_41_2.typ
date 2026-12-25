// ============================================================
// 图 41.2 —— 认知走查示例：任务“Find hotels in Helsinki”，
// 左侧手机搜索界面示意，右侧 Walkthrough questions 与 Report 两框
// 原图：figures/fig_41_2.png（1142×700 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1142
#let H = 700
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 13pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧手机界面 =================
  // 手机外框
  draw.rect(P(30, 58), P(332, 688), radius: 42 * u, fill: rgb("#f4f4f4"),
    stroke: (paint: rgb("#9a9a9a"), thickness: 2.4pt))
  draw.rect(P(40, 70), P(322, 676), radius: 34 * u, fill: white,
    stroke: (paint: rgb("#d8d8d8"), thickness: 1pt))
  // 侧边按键与顶部听筒/摄像头
  draw.rect(P(20, 150), P(30, 185), fill: rgb("#ddd"), stroke: rgb("#aaa"))
  draw.rect(P(20, 195), P(30, 230), fill: rgb("#ddd"), stroke: rgb("#aaa"))
  draw.rect(P(332, 285), P(342, 352), radius: 3 * u, fill: rgb("#ddd"), stroke: rgb("#aaa"))
  draw.line(P(150, 80), P(202, 80), stroke: (paint: rgb("#b0b0b0"), thickness: 3pt))
  draw.circle(P(112, 84), radius: 6 * u, fill: rgb("#f0f0f0"), stroke: rgb("#bbb"))

  // 导航栏：搜索标题 + 汉堡图标
  draw.line(P(74, 160), P(100, 160), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(74, 169), P(100, 169), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(74, 178), P(100, 178), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.content(P(190, 176), anchor: "center", text(size: 13pt)[search])
  // 搜索条（深灰底 + 白色圆角输入框 + 放大镜）
  draw.rect(P(44, 198), P(318, 246), fill: rgb("#777777"), stroke: none)
  draw.rect(P(60, 206), P(300, 238), radius: 8 * u, fill: white, stroke: none)
  draw.circle(P(86, 220), radius: 6 * u, stroke: (paint: rgb("#999999"), thickness: 1.6pt))
  draw.line(P(90, 225), P(96, 231), stroke: (paint: rgb("#999999"), thickness: 1.8pt))
  // FEATURED CITIES
  draw.content(P(68, 266), anchor: "west", text(size: 7.6pt)[FEATURED CITIES])
  // 城市列表行（浅灰渐变背景）
  draw.rect(P(42, 278), P(320, 350), fill: rgb("#eeeeee"), stroke: none)
  draw.rect(P(42, 350), P(320, 418), fill: rgb("#e2e2e2"), stroke: none)
  draw.rect(P(42, 418), P(320, 488), fill: rgb("#e8e8e8"), stroke: none)
  draw.content(P(186, 334), anchor: "center", text(size: 20pt)[AMSTERDAM])
  draw.content(P(186, 398), anchor: "center", text(size: 20pt)[AUSTIN])
  draw.content(P(186, 464), anchor: "center", text(size: 20pt)[BARCELONA])
  // Home 键
  draw.circle(P(180, 596), radius: 24 * u, fill: rgb("#fafafa"),
    stroke: (paint: rgb("#aaaaaa"), thickness: 2pt))

  // ================= 右侧：任务与两个文本框 =================
  draw.content(P(372, 30), anchor: "west",
    text(size: 15.5pt, weight: "bold")[任务：在赫尔辛基寻找酒店])

  // 框 1：Walkthrough questions
  draw.rect(P(372, 66), P(1110, 396), fill: white, stroke: (paint: ink, thickness: 2pt))
  draw.content(P(394, 96), anchor: "west", text(size: 15pt, weight: "bold")[Walkthrough questions])
  let q(x, y, body, bold: false) = {
    draw.content(P(x, y), anchor: "west", text(size: 13pt, weight: if bold { "bold" } else { "regular" })[#body])
  }
  q(430, 134, [1. 用户会尝试达到正确效果吗？])
  q(430, 172, [2. 用户会注意到正确的])
  q(464, 210, [操作可用吗？])
  q(430, 248, [3. 用户会把正确操作与])
  q(464, 286, [预期效果联系起来吗？])
  q(430, 324, [4. 若正确操作已执行，用户会])
  q(464, 362, [意识到任务正按预期推进吗？])

  // 框 2：Report
  draw.rect(P(372, 418), P(1110, 654), fill: white, stroke: (paint: ink, thickness: 2pt))
  draw.content(P(394, 448), anchor: "west", text(size: 15pt, weight: "bold")[Report])
  q(430, 486, [1. 会，假设用户熟悉])
  q(464, 524, [搜索框的概念])
  q(430, 560, [2. 会，假设图标足够大])
  q(430, 596, [3. 会，假设用户熟悉搜索框])
  q(430, 632, [4. 会，显示变化会足够清楚])
}, length: 1cm)
