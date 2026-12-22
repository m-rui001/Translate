#import "@preview/cetz:0.5.3": canvas, draw

// 图 8.1 土佐町健康检查示意图：以 CeTZ 重绘原手绘插图，全部对话气泡改为中文。
// 原图：Laura Haapio-Kirk。重绘保留原图的“对话与活动”主题与主要人物/场景分组。
#let fig81() = context canvas({
  import draw: *
  let ink = rgb("#123f5a")
  let teal = rgb("#2c6e73")
  let ochre = rgb("#c99a2e")
  let paper = rgb("#f3eee2")
  let card = rgb("#fbf8f0")
  let blue = rgb("#2e5f95")
  let red = rgb("#b5533c")

  // 背景纸面
  draw.rect((0, -0.35), (15.6, 18.2), fill: paper, stroke: none, radius: 0.12)
  // 顶部标题条
  draw.rect((0, 17.55), (15.6, 18.2), fill: teal, stroke: none)
  draw.content((7.8, 17.87), text(size: 10.5pt, weight: "bold", fill: white)[土佐町年度健康检查：对话与活动], anchor: "center")

  // 面板背景（浅色卡片，便于分区）
  draw.rect((0.3, 9.45), (7.6, 17.25), fill: card, stroke: 0.5pt + rgb("#d8cfbd"), radius: 0.15)
  draw.rect((7.9, 12.1), (15.3, 17.25), fill: card, stroke: 0.5pt + rgb("#d8cfbd"), radius: 0.15)
  draw.rect((7.9, 5.6), (15.3, 11.8), fill: card, stroke: 0.5pt + rgb("#d8cfbd"), radius: 0.15)
  draw.rect((0.3, 4.6), (7.6, 9.2), fill: card, stroke: 0.5pt + rgb("#d8cfbd"), radius: 0.15)
  draw.rect((0.3, 1.15), (15.3, 4.3), fill: card, stroke: 0.5pt + rgb("#d8cfbd"), radius: 0.15)

  // 通用：对话气泡
  let bubble(x, y-top, w, h, body, fill: white, stroke: ink) = {
    let box-body = block(width: (w - 0.34) * 1cm, {
      set par(justify: true, leading: 0.55em, first-line-indent: 0pt)
      set text(size: 7.1pt, fill: ink, font: ("Noto Serif SC", "Times New Roman"))
      body
    })
    let bh = calc.max(h, measure(box-body).height / 1cm + 0.36)
    draw.rect((x, y-top - bh), (x + w, y-top), fill: fill, stroke: 0.75pt + stroke, radius: 0.14)
    draw.content((x + 0.17, y-top - 0.15), box-body, anchor: "north-west")
  }

  // 通用：坐姿人物
  let seated(x, y, c) = {
    draw.circle((x, y + 0.52), radius: 0.19, fill: c, stroke: none)
    draw.rect((x - 0.24, y - 0.05), (x + 0.24, y + 0.36), fill: c, stroke: none, radius: 0.08)
    draw.line((x - 0.18, y - 0.05), (x + 0.22, y - 0.05), stroke: 2.1pt + c)
    draw.line((x + 0.22, y - 0.05), (x + 0.22, y - 0.46), stroke: 2.1pt + c)
    // 椅子
    draw.line((x - 0.34, y + 0.28), (x - 0.34, y - 0.50), stroke: 1.2pt + rgb("#a99e88"))
    draw.line((x - 0.34, y - 0.50), (x + 0.30, y - 0.50), stroke: 1.2pt + rgb("#a99e88"))
  }
  // 通用：站姿人物
  let standing(x, y, c, lean: 0) = {
    draw.circle((x + lean, y + 0.78), radius: 0.19, fill: c, stroke: none)
    draw.rect((x - 0.22, y + 0.10), (x + 0.22 + lean * 0.5, y + 0.62), fill: c, stroke: none, radius: 0.08)
    draw.line((x - 0.09, y + 0.10), (x - 0.11, y - 0.45), stroke: 2.1pt + c)
    draw.line((x + 0.09, y + 0.10), (x + 0.11, y - 0.45), stroke: 2.1pt + c)
  }
  // 小茶杯
  let cup(x, y, c: teal) = {
    draw.rect((x - 0.12, y - 0.14), (x + 0.12, y + 0.08), fill: c, stroke: none, radius: 0.03)
  }

  // ---------- 左上：每天与朋友聚会、喝茶、女子会/奶奶会 ----------
  bubble(0.55, 16.95, 6.75, 1.72, [
    我每天都见到朋友！我们一起聊天、喝茶！\
    我喜欢“女子会”……更像“奶奶会”！
  ])
  bubble(0.55, 15.02, 6.30, 1.18, [
    我们总聊身体变得多虚弱，互相说：\
    “哎呀，到了 80 岁，真是困难重重！”
  ])
  seated(2.0, 12.65, ochre)
  seated(3.35, 12.65, blue)
  cup(2.65, 12.48)
  // 对话指向线
  draw.line((3.9, 13.55), (4.35, 14.55), stroke: 0.8pt + ink)
  draw.line((1.35, 13.55), (0.95, 14.75), stroke: 0.8pt + ink)

  // ---------- 左中：健康检查的按键测试桌（置于气泡下方，避免遮挡文字） ----------
  draw.line((4.6, 11.55), (7.25, 11.55), stroke: 1.4pt + ink)
  draw.line((4.85, 11.55), (4.85, 10.5), stroke: 1.1pt + ink)
  draw.line((7.0, 11.55), (7.0, 10.5), stroke: 1.1pt + ink)
  seated(5.35, 11.3, blue)
  seated(6.6, 11.3, ochre)
  draw.rect((5.55, 11.55), (6.4, 11.82), fill: white, stroke: 0.7pt + ink, radius: 0.04)
  draw.content((5.97, 11.68), text(size: 5.8pt, fill: ink)[按键测试], anchor: "center")
  draw.content((5.85, 10.05), text(size: 6.3pt, fill: luma(95))[健康检查会场：血压、握力、认知等检测], anchor: "center")

  // ---------- 右上：隔开进食与睡觉时间、每周做志愿者 ----------
  bubble(8.15, 16.95, 6.85, 1.62, [
    医生让我在吃饭和上床或做任何事之间隔一段时间。\
    不过我每周至少做一次志愿者，那才是真正让我保持活力的东西。
  ])
  standing(9.4, 12.95, ochre)
  standing(11.0, 12.95, blue, lean: -0.05)
  draw.line((11.9, 13.9), (12.55, 15.05), stroke: 0.8pt + ink)
  // 递东西的小细节
  draw.rect((10.0, 13.65), (10.35, 13.95), fill: white, stroke: 0.6pt + ochre, radius: 0.04)

  // ---------- 右中：独居、睡好、三餐自己做 ----------
  bubble(8.15, 11.5, 6.85, 1.62, [
    我独自生活，我确保睡好、吃好。三餐都自己做。\
    这两件事对健康至关重要。我喜欢做清炒蔬菜。
  ])
  // 茶水台
  draw.rect((9.3, 7.4), (10.45, 9.25), fill: white, stroke: 0.8pt + ink, radius: 0.06)
  draw.content((9.87, 8.75), text(size: 7.2pt, weight: "bold", fill: ink)[茶], anchor: "center")
  cup(9.68, 9.45, c: blue)
  cup(9.95, 9.45, c: ochre)
  draw.line((9.3, 7.4), (9.3, 6.85), stroke: 1pt + ink)
  draw.line((10.45, 7.4), (10.45, 6.85), stroke: 1pt + ink)
  standing(8.55, 7.9, red)
  // 右侧坐着与轮椅老人
  seated(11.55, 7.85, blue)
  draw.circle((13.55, 8.15), radius: 0.18, fill: ochre, stroke: none)
  draw.rect((13.3, 7.65), (13.8, 8.05), fill: ochre, stroke: none, radius: 0.08)
  draw.circle((13.55, 7.15), radius: 0.42, stroke: 1.5pt + ink, fill: none)
  draw.line((13.55, 7.57), (13.55, 7.2), stroke: 1.2pt + ink)
  draw.line((13.13, 7.15), (13.97, 7.15), stroke: 1.2pt + ink)
  draw.line((13.55, 7.15), (13.3, 6.6), stroke: 1.2pt + ink)
  draw.line((13.55, 7.15), (13.85, 6.6), stroke: 1.2pt + ink)
  draw.content((13.55, 6.35), text(size: 5.8pt, fill: luma(95))[轮椅], anchor: "center")
  draw.line((11.35, 8.55), (11.0, 10.0), stroke: 0.8pt + ink)

  // ---------- 左中：出租车司机、妻子做的饭 ----------
  bubble(0.55, 8.9, 4.35, 1.55, [
    我不健康。我是出租车司机。我喜欢吃，\
    但不喜欢妻子做的饭。真希望能吃点更好的！
  ])
  seated(1.45, 6.35, blue)
  seated(2.65, 6.35, ochre)
  seated(3.85, 6.35, ochre)
  // 手机
  draw.rect((1.38, 6.85), (1.64, 7.08), fill: white, stroke: 0.6pt + ink, radius: 0.03)
  draw.line((1.62, 7.7), (1.9, 7.95), stroke: 0.8pt + ink)

  // ---------- 下方：稻农聚会、饮酒会、清酒 ----------
  bubble(4.9, 4.05, 4.35, 1.25, [
    有个稻农小组。我们办“饮酒会”，聚在一起\
    跳舞、玩游戏。社交真的很棒。
  ])
  bubble(9.55, 4.05, 5.55, 1.25, [
    我们爱清酒和酒。\
    所以真的很棒，我觉得。
  ])
  seated(6.0, 1.75, blue)
  seated(7.35, 1.75, ochre)
  draw.rect((6.4, 2.1), (6.7, 2.32), fill: white, stroke: 0.6pt + ink, radius: 0.04)
  // 干杯小线
  draw.line((6.55, 2.32), (7.2, 2.65), stroke: 0.8pt + ink)
  draw.line((6.9, 2.32), (7.05, 2.7), stroke: 0.8pt + ink)
  draw.line((4.65, 2.1), (4.25, 3.05), stroke: 0.8pt + ink)

  // 右侧补充坐着的人物，呼应原图多人围坐的场景（置于气泡下方，避免遮挡文字）
  seated(11.7, 1.75, blue)
  seated(13.0, 1.75, ochre)
  seated(14.05, 1.75, blue)

  // ---------- 底部词汇注释 ----------
  draw.line((0.55, 1.02), (15.05, 1.02), stroke: 0.5pt + rgb("#c9bfa9"))
  draw.content((0.6, 0.84), block(width: 14.2cm, {
    set par(justify: true, leading: 0.55em, first-line-indent: 0pt)
    set text(size: 6.6pt, fill: luma(70), font: ("Noto Serif SC", "Times New Roman"))
    [\* 注：“nomikai”意为饮酒会；“joshikai”是其变体，意为女子会；“obaakai”是仿其形式，戏称“奶奶会”。原图中的人物为参加健康检查的当地居民与志愿者。]
  }), anchor: "north-west")
})
