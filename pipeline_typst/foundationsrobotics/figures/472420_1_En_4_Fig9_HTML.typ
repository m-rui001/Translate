// 图 4.9  常用 git 命令及相对执行方向
// 原图 1358×651
#import "_kit.typ": *
#fig(1358, 651, wcm: 14, h => {
  let (P, rect, txt, pl, ln) = (h.P, h.rect, h.txt, h.pl, h.ln)
  let bcol = rgb("#2e6da4")
  let ocol = rgb("#d9793a")
  // 四条竖栏
  let bars = ((0, 46, "WORKING DIRECTORY"), (466, 526, "STAGING"), (878, 936, "LOCAL REPOSITORY"), (1290, 1358, "REMOTE REPOSITORY"))
  for (x0, x1, name) in bars {
    rect(x0, 0, x1, 651, fill: bcol, stroke: none)
    let c = rotate(-90deg, reflow: true, text(size: 9pt, fill: white, name))
    draw.content(P((x0 + x1) / 2, 300), anchor: "center", c)
  }
  // 橙色箭头（向右或向左）：(x0,x1,y,label,right?)
  let arrows = (
    (64, 400, 54, "git add", true),
    (520, 846, 96, "git commit", true),
    (960, 1274, 132, "git push", true),
    (520, 846, 246, "git checkout", false),
    (952, 1280, 210, "git pull", false),
    (952, 1280, 288, "git fetch", false),
    (76, 858, 398, "git reset --hard", false),
    (76, 410, 464, "git checkout", false),
    (76, 410, 548, "Git diff", false),
  )
  for (x0, x1, y, label, right) in arrows {
    let hh = 34
    if right {
      pl(((x0, y - 10), (x1 - 26, y - 10), (x1 - 26, y - 20), (x1, y), (x1 - 26, y + 20), (x1 - 26, y + 10), (x0, y + 10)), fill: ocol, stroke: none, close: true)
    } else {
      pl(((x1, y - 10), (x0 + 26, y - 10), (x0 + 26, y - 20), (x0, y), (x0 + 26, y + 20), (x0 + 26, y + 10), (x1, y + 10)), fill: ocol, stroke: none, close: true)
    }
    txt((x0 + x1) / 2, y, label, size: 9pt, fill: white, font: "Consolas")
  }
})
