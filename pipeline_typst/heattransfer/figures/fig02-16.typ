// =====================================================================
// 图 2.16 —— 接触热阻：固体粗糙界面处的微观间隙与温度梯度
// 原图：figures/fig02-16.png（1745×1567 px，含正文段落与图）
// 说明：整幅截图（顶部时间行 + Contact resistance 正文 + 示意图）重排。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 1567
#let u = W / 1745
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1745, 1567), fill: white, stroke: none)

  // 顶部时间行
  draw.content(P(510, 95), text(size: fs(26), style: "italic")[$t = 3 T = 159 thin "s."$], anchor: "center")
  draw.rect(P(1120, 80), P(1150, 105), fill: black, stroke: none)

  // 标题
  draw.content(P(260, 155), text(size: fs(32), weight: "bold")[接触热阻], anchor: "west")

  // 正文第一段
  draw.content(
    P(260, 200),
    block(width: 1180 * u * 1cm, {
      set text(size: fs(24))
      par(justify: true, leading: 0.72em)[
        电阻比拟的实用性在两种导热介质的界面上尤为明显。两固体表面压紧时，由于表面不可避免的粗糙度形成微小间隙，永远无法达到完全热接触。图 2.16 给出了两表面间典型接触平面，其竖向比例被大幅夸大。
      ]
    }),
    anchor: "north-west",
  )

  // 正文第二段
  draw.content(
    P(260, 455),
    block(width: 1160 * u * 1cm, {
      set text(size: fs(24))
      par(justify: true, leading: 0.72em)[
        通过该界面的传热有两条路径。固体接触点处的导热十分有效，而充满气体的间隙处导热效率较低。间隙通常很小，但气体热导率低。若温度不高，跨间隙的热辐射完全可以忽略。
      ]
    }),
    anchor: "north-west",
  )

  // ---------- 接触界面示意图 ----------
  let x0 = 120
  let x1 = 1070
  let ym = 920
  // 上下两块固体（斜线填充）
  // 上块
  for i in range(-4, 34) {
    let xa = x0 + i * 34
    let xc = calc.max(x0, xa)
    let yc = 690 + (xc - xa)
    let xd = calc.min(x1, xa + (ym - 690))
    let yd = 690 + (xd - xa)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.0pt)
    }
  }
  // 下块
  for i in range(-4, 34) {
    let xa = x0 + i * 34
    let xc = calc.max(x0, xa)
    let yc = ym + (xc - xa)
    let xd = calc.min(x1, xa + 230)
    let yd = ym + (xd - xa)
    if xd > xc and yd < 1150 {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.0pt)
    }
  }
  // 上下边界
  draw.line(P(x0, 690), P(x1, 690), stroke: 1.6pt)
  draw.line(P(x0, 1150), P(x1, 1150), stroke: 1.6pt)
  draw.line(P(x0, 690), P(x0, 1150), stroke: 1.4pt)
  draw.line(P(x1, 690), P(x1, 1150), stroke: 1.4pt)

  // 粗糙接触界面（上下两条起伏曲线，中间为间隙）
  let upper = ()
  let lower = ()
  for i in range(61) {
    let t = i / 60
    let x = x0 + t * (x1 - x0)
    let base = 920
    let w1 = 14 * calc.sin(t * 22) + 8 * calc.sin(t * 51)
    let w2 = 12 * calc.sin(t * 19 + 0.8) + 7 * calc.sin(t * 43 + 0.3)
    upper.push(P(x, base - 18 + w1 - w2))
    lower.push(P(x, base + 14 - w1 + w2 * 0.8))
  }
  draw.line(..upper, curve: "catmull-rom", stroke: 1.8pt)
  draw.line(..lower, curve: "catmull-rom", stroke: 1.8pt)
  // 若干接触点（两曲线相遇处）
  for cx in (250, 410, 600, 780, 920) {
    let cyv = 905 + 10 * calc.sin(cx * 0.02)
    draw.line(P(cx - 10, cyv), P(cx + 10, cyv + 8), stroke: 2.6pt)
  }

  // 阴影区域（间隙内）
  for i in range(30) {
    let x = x0 + 240 + i * 26
    draw.circle(P(x, 940 + calc.rem(i * 12, 30)), radius: 1.4 * u * 1cm, fill: black, stroke: none)
  }

  // 垂直传热箭头（间隙间热流）
  for x in (350, 480, 650, 770, 880) {
    draw.line(P(x, 765), P(x, 905), stroke: 2pt)
    draw.line(P(x, 905), P(x - 8, 885), stroke: 2pt)
    draw.line(P(x, 905), P(x + 8, 885), stroke: 2pt)
  }
  // 固体接触导热箭头（向下）
  for x in (280, 560, 840) {
    draw.line(P(x, 960), P(x, 1110), stroke: 2pt)
    draw.line(P(x, 1110), P(x - 8, 1090), stroke: 2pt)
    draw.line(P(x, 1110), P(x + 8, 1090), stroke: 2pt)
  }

  // 文字标注
  draw.content(P(410, 720), text(size: fs(18))[间隙], anchor: "center")
  draw.content(P(410, 750), text(size: fs(18))[传热], anchor: "center")
  draw.content(P(750, 720), text(size: fs(18))[间隙], anchor: "center")
  draw.content(P(750, 750), text(size: fs(18))[传热], anchor: "center")
  draw.content(P(280, 1080), text(size: fs(18))[固体], anchor: "center")
  draw.content(P(280, 1112), text(size: fs(18))[导热], anchor: "center")
  draw.content(P(560, 1080), text(size: fs(18))[固体], anchor: "center")
  draw.content(P(560, 1112), text(size: fs(18))[导热], anchor: "center")
  draw.content(P(840, 1080), text(size: fs(18))[固体], anchor: "center")
  draw.content(P(840, 1112), text(size: fs(18))[导热], anchor: "center")

  // 右侧温度分布曲线（x 竖轴向上，T 横轴向右）
  let tx = 1170
  draw.line(P(tx, 690), P(tx, 1080), stroke: 2pt)
  draw.line(P(tx, 1080), P(1420, 1080), stroke: 2pt)
  draw.line(P(tx, 690), P(tx - 8, 715), stroke: 2pt)
  draw.line(P(tx, 690), P(tx + 8, 715), stroke: 2pt)
  draw.line(P(1420, 1080), P(1395, 1072), stroke: 2pt)
  draw.line(P(1420, 1080), P(1395, 1088), stroke: 2pt)
  draw.content(P(tx - 25, 675), text(size: fs(20))[$x$], anchor: "center")
  draw.content(P(1440, 1080), text(size: fs(20))[$T$], anchor: "center")
  // 温度剖面：固体中缓降，界面处陡降后继续缓降
  draw.line(
    ..(P(1240, 760), P(1290, 850), P(1310, 900), P(1330, 990), P(1360, 1040), P(1405, 1070)),
    curve: "catmull-rom", stroke: 2.2pt,
  )
  // 温度梯度标注
  draw.line(P(1310, 880), P(1370, 810), stroke: 1.4pt)
  draw.content(P(1385, 790), text(size: fs(18))[温度], anchor: "west")
  draw.content(P(1385, 820), text(size: fs(18))[梯度], anchor: "west")
})
