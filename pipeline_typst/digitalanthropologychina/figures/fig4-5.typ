// ============================================================
// 图 4.5 微信业务群“产品知识”培训期间代理的朋友圈截图（矢量重绘）
// 原图：digitalanthropologychina/figures/fig4-5.jpeg（967×1052）
// 说明：重绘朋友圈正文、九宫格培训笔记缩略图（3×3 矢量示意）与时间戳。
//       缩略图内的小字在原图中已极小，按版面以聊天气泡/照片/笔记卡片示意。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let H = W * 1052 / 967
#let u = W / 967
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(967, 1052), fill: white, stroke: none)
  // 顶部浅灰栏与返回箭头
  draw.rect(P(0, 0), P(967, 64), fill: rgb("#ededed"), stroke: none)
  draw.line(..((52, 20), (36, 34), (52, 48)).map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + luma(30))

  // 头像（模糊）与昵称
  draw.circle(P(62, 150), radius: 44 * u, fill: rgb("#c9b6b1"), stroke: none)
  draw.circle(P(58, 142), radius: 26 * u, fill: rgb("#b39a94"), stroke: none)
  draw.rect(P(160, 150), P(310, 168), fill: rgb("#b8c6da"), stroke: none, radius: 6 * u)
  draw.rect(P(330, 150), P(392, 170), fill: rgb("#d8c94a"), stroke: none, radius: 8 * u)

  // 正文 3 行
  let lines = (
    "4号团队培训代理部分笔记晒一晒，克制自",
    "己虽然没有发朋友圈但一切都在继续，依",
    "然过着努力且充实的一天🌹",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(154, 196 + i * 54), anchor: "west", text(size: 11.4pt, fill: luma(26))[#s])
  }

  // 九宫格缩略图：3 列 × 3 行，每格 199×196，间隙 7/12
  let gx = (154, 361, 568)
  let gy = (356, 565, 772)
  let cw = 199
  let ch = 196

  // 单元格：浅灰聊天背景 + 绿色/白色气泡 + 头像 + 照片卡片
  let cell(kind, x, y) = {
    draw.rect(P(x, y), P(x + cw, y + ch), fill: rgb("#e9e9e9"), stroke: none, radius: 3 * u)
    let av(px, py, col) = draw.rect(P(x + px, y + py), P(x + px + 15, y + py + 16), fill: col, stroke: none, radius: 2 * u)
    if kind == 0 {
      // 长绿色通知气泡 + 两个头像
      draw.rect(P(x + 4, y + 22), P(x + 148, y + 178), fill: rgb("#95ec69"), stroke: none, radius: 4 * u)
      for j in range(9) {
        draw.line(P(x + 12, y + 34 + j * 15), P(x + 138 - calc.rem(j, 4) * 16, y + 34 + j * 15), stroke: 1.8pt + rgb("#4a6a3a"))
      }
      av(178, 20, rgb("#8a8a8a"))
      av(178, 60, rgb("#c0a090"))
      // 顶部小卡片
      draw.rect(P(x + 120, y + 2), P(x + 155, y + 24), fill: white, stroke: none)
    } else if kind == 1 {
      // 语音消息列表（白色条 + 红色小点）
      for j in range(5) {
        draw.rect(P(x + 14, y + 12 + j * 34), P(x + 142, y + 36 + j * 34), fill: white, stroke: none, radius: 4 * u)
        draw.line(P(x + 26, y + 24 + j * 34), P(x + 38, y + 24 + j * 34), stroke: 1.2pt + luma(50))
        draw.circle(P(x + 45, y + 24 + j * 34), radius: 2 * u, stroke: 0.8pt + luma(50), fill: none)
        draw.circle(P(x + 150, y + 24 + j * 34), radius: 2.6 * u, fill: rgb("#d24a3a"), stroke: none)
      }
      av(174, 10, rgb("#6a6a6a"))
      draw.line(P(x + 30, y + 180), P(x + 170, y + 180), stroke: 1.2pt + rgb("#bdbdbd"))
    } else if kind == 2 {
      // 两张照片缩略图 + 绿色短气泡
      draw.rect(P(x + 20, y + 10), P(x + 82, y + 68), fill: rgb("#b9b3a8"), stroke: none)
      draw.rect(P(x + 86, y + 10), P(x + 148, y + 68), fill: rgb("#9d978c"), stroke: none)
      draw.line(P(x + 26, y + 58), P(x + 78, y + 22), stroke: 1.4pt + rgb("#6f6a60"))
      draw.line(P(x + 92, y + 58), P(x + 144, y + 22), stroke: 1.4pt + rgb("#6f6a60"))
      av(166, 10, rgb("#d0c8bc"))
      draw.rect(P(x + 96, y + 82), P(x + 190, y + 104), fill: rgb("#95ec69"), stroke: none, radius: 4 * u)
      draw.content(P(x + 143, y + 93), anchor: "center", text(size: 4.6pt, fill: luma(35))[本子好看～])
      av(4, 134, rgb("#8a8a8a"))
      draw.rect(P(x + 24, y + 136), P(x + 108, y + 158), fill: white, stroke: none, radius: 4 * u)
      draw.content(P(x + 66, y + 147), anchor: "center", text(size: 4.4pt, fill: luma(50))[谢谢老板～])
    } else if kind == 3 {
      // 绿色激励气泡 + 两列清单
      draw.rect(P(x + 40, y + 10), P(x + 150, y + 34), fill: rgb("#95ec69"), stroke: none, radius: 4 * u)
      for j in range(5) {
        draw.line(P(x + 24, y + 52 + j * 22), P(x + 178, y + 52 + j * 22), stroke: 1.6pt + rgb("#c0c0c0"))
        draw.circle(P(x + 18, y + 70 + j * 22), radius: 3.4 * u, fill: rgb("#e0b0a8"), stroke: none)
      }
      av(180, 10, rgb("#9a8c80"))
      draw.rect(P(x + 34, y + 152), P(x + 150, y + 174), fill: white, stroke: none, radius: 4 * u)
    } else if kind == 4 {
      // 长文字笔记 + 手写照片
      draw.rect(P(x + 16, y + 10), P(x + 168, y + 48), fill: white, stroke: none, radius: 3 * u)
      for j in range(3) {
        draw.line(P(x + 22, y + 18 + j * 9), P(x + 160, y + 18 + j * 9), stroke: 1.2pt + rgb("#9a9a9a"))
      }
      av(4, 70, rgb("#8a9a8a"))
      draw.rect(P(x + 24, y + 72), P(x + 140, y + 180), fill: rgb("#d9d4c6"), stroke: none)
      for j in range(8) {
        draw.line(P(x + 30, y + 82 + j * 12), P(x + 132, y + 82 + j * 12), stroke: 1.4pt + rgb("#7a7468"))
      }
    } else {
      // 多张手写笔记照片（横线纸）
      for j in range(2) {
        let yy = y + 8 + j * 94
        av(4, yy + 6, rgb("#7a6a5a"))
        draw.rect(P(x + 22, yy), P(x + 128, yy + 86), fill: rgb("#d8d2c2"), stroke: none)
        for l in range(6) {
          draw.line(P(x + 28, yy + 10 + l * 12), P(x + 122, yy + 10 + l * 12), stroke: 1.1pt + rgb("#8a8478"))
        }
      }
    }
  }
  // 第一行：长通知 / 语音列表 / 照片+气泡
  cell(0, gx.at(0), gy.at(0))
  cell(1, gx.at(1), gy.at(0))
  cell(2, gx.at(2), gy.at(0))
  // 第二行：激励清单 / 笔记照片 / 两张文字+照片
  cell(3, gx.at(0), gy.at(1))
  cell(4, gx.at(1), gy.at(1))
  cell(5, gx.at(2), gy.at(1))
  // 第三行：两张笔记照片 / 两页手写笔记 / 气泡+两张绿纸
  cell(5, gx.at(0), gy.at(2))
  cell(5, gx.at(1), gy.at(2))
  cell(6, gx.at(2), gy.at(2))

  // 时间戳与垃圾桶图标
  draw.content(P(154, 1002), anchor: "west", text(size: 10.8pt, fill: rgb("#9a9a9a"))[2020年4月5日 00:18])
  // 垃圾桶
  draw.line(P(540, 1000), P(550, 1000), stroke: 1.4pt + rgb("#6a7a8a"))
  draw.line(P(541, 1000), P(543, 1016), stroke: 1.2pt + rgb("#6a7a8a"))
  draw.line(P(549, 1000), P(547, 1016), stroke: 1.2pt + rgb("#6a7a8a"))
  draw.line(P(543, 1016), P(547, 1016), stroke: 1.2pt + rgb("#6a7a8a"))
  draw.line(P(538, 1004), P(552, 1004), stroke: 1.4pt + rgb("#6a7a8a"))
  draw.line(P(543, 997), P(547, 997), stroke: 1.4pt + rgb("#6a7a8a"))
  // 右侧操作按钮
  draw.rect(P(840, 986), P(926, 1018), fill: rgb("#f2f2f2"), stroke: none, radius: 6 * u)
  draw.circle(P(868, 1002), radius: 3 * u, fill: rgb("#6a6a6a"), stroke: none)
  draw.circle(P(883, 1002), radius: 3 * u, fill: rgb("#6a6a6a"), stroke: none)
})
