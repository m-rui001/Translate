// 图 1.12 碳粒式麦克风剖面示意图（左）与早期指向性麦克风实物（右，矢量示意近似）
#set page(width: 14cm, height: 5.55cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 450
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let grey = luma(225)
#let dgrey = luma(150)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧：碳粒麦克风剖面（约 x 40..560） ----
  // 最左侧同心圆（电极壳端视）
  draw.circle(P(96, 238), radius: 68 * u, stroke: 0.9pt + ink, fill: white)
  draw.circle(P(96, 238), radius: 46 * u, stroke: 0.8pt + ink, fill: white)
  draw.circle(P(96, 238), radius: 22 * u, stroke: 0.8pt + ink, fill: white)
  // 外壳轮廓
  draw.line(..(P(210, 92), P(250, 70), P(350, 60), P(360, 360), P(250, 350), P(210, 325)), close: true, fill: grey, stroke: 0.9pt + ink)
  // 后电极/碳粒腔体
  draw.rect(P(262, 150), P(330, 310), fill: rgb("#dddddd"), stroke: 0.8pt + ink)
  for i in range(6) {
    for j in range(7) {
      draw.circle(P(272 + i * 9, 165 + j * 20), radius: 2.2 * u, fill: ink, stroke: none)
    }
  }
  // 绝缘块、垫片
  draw.rect(P(345, 120), P(375, 340), fill: rgb("#cfcfcf"), stroke: 0.8pt + ink)
  draw.rect(P(300, 200), P(345, 260), fill: white, stroke: 0.8pt + ink)
  // 振膜（右侧锥形）
  draw.line(..(P(375, 150), P(470, 105), P(520, 95), P(520, 385), P(470, 370), P(375, 330)), close: true, fill: rgb("#f0f0f0"), stroke: 0.9pt + ink)
  for i in range(1, 6) {
    let t = i / 6
    draw.line(P(380, 150 + 180 * t), P(510, 100 + 280 * t), stroke: 0.4pt + luma(180))
  }
  // 口承（硬橡胶）外轮廓
  draw.line(P(470, 95), P(560, 72), stroke: 1.0pt + ink)
  draw.line(P(470, 385), P(560, 405), stroke: 1.0pt + ink)
  draw.line(P(560, 72), P(560, 405), stroke: 1.0pt + ink)
  // 外壳前端竖向厚壁
  draw.rect(P(360, 95), P(400, 365), fill: dgrey, stroke: 0.8pt + ink)
  // 中心夹紧螺栓
  draw.line(P(210, 235), P(360, 235), stroke: 1.6pt + ink)
  draw.circle(P(340, 235), radius: 10 * u, fill: white, stroke: 0.8pt + ink)
  // 前接头
  draw.rect(P(185, 140), P(250, 162), fill: white, stroke: 0.8pt + ink)
  // 底部支架
  draw.line(P(240, 330), P(310, 410), stroke: 0.9pt + ink)
  draw.line(P(310, 410), P(365, 415), stroke: 0.9pt + ink)

  // 标注引线
  let leader(pts, tx, ty, label, anchor: "center") = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.5pt + ink)
    draw.content(P(tx, ty), anchor: anchor, text(size: 6.4pt, fill: ink)[#label])
  }
  leader(((180, 128), (225, 70), (250, 45)), 250, 30, [绝缘块], anchor: "west")
  leader(((200, 150), (170, 115), (130, 95)), 120, 88, [前电极端子], anchor: "east")
  leader(((365, 125), (390, 85), (410, 62)), 415, 48, [软橡胶环], anchor: "west")
  leader(((330, 150), (250, 140), (180, 155)), 140, 148, [云母垫圈], anchor: "east")
  leader(((300, 185), (240, 195), (170, 200)), 130, 185, [碳粒], anchor: "east")
  leader(((470, 120), (460, 90), (430, 70)), 420, 88, [受声膜片], anchor: "west")
  leader(((520, 220), (480, 240), (430, 255)), 420, 265, [硬橡胶口承], anchor: "west")
  leader(((250, 310), (220, 335), (150, 350)), 130, 350, [电极外壳], anchor: "east")
  leader(((285, 340), (220, 390), (165, 405)), 120, 405, [支架], anchor: "west")
  leader(((280, 265), (220, 290), (150, 300)), 130, 295, [后电极], anchor: "east")
  leader(((345, 255), (400, 300), (430, 320)), 425, 325, [夹紧螺母], anchor: "west")
  leader(((350, 300), (400, 345), (430, 360)), 425, 362, [前电极], anchor: "west")
  leader(((235, 350), (180, 390), (150, 420)), 140, 430, [后壳], anchor: "east")
  leader(((385, 360), (410, 410), (430, 425)), 425, 430, [前壳], anchor: "west")

  // ---- 右侧：麦克风实物矢量示意 ----
  draw.rect(P(580, 0), P(W, H), fill: rgb("#e9ebee"), stroke: none)
  // 投影
  draw.line(..(P(680, 300), P(1040, 430), P(1070, 395), P(710, 268)), close: true, fill: luma(190), stroke: none)
  // 拾音头（深色）
  draw.line(..(P(648, 188), P(670, 164), P(1056, 352), P(1040, 382)), close: true, fill: rgb("#17181a"), stroke: none)
  // 网罩条纹
  for i in range(46) {
    let t = i / 46
    let x = 672 + t * 240
    let y = 172 + t * 126
    draw.line(P(x, y), P(x + 7, y - 12), stroke: 0.45pt + luma(115))
  }
  // 机身上的标签浅灰带与端盖
  draw.line(..(P(908, 292), P(946, 309), P(958, 292), P(920, 274)), close: true, fill: luma(80), stroke: none)
  draw.line(P(1038, 350), P(1058, 360), stroke: 1.2pt + luma(60))
})
