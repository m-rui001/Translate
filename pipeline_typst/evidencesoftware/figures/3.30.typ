// 图 3.30 —— 各云厂商在不同发布版本中的开发者占比（%）
// 原图：figures/3.30.png（761×773）
#import "hug13_kit.typ": *

#fig(761, 773, wcm: 11.0, (u, P) => {
  let rel = ("Bexar", "Cactus", "Diablo", "Essex", "Folsom", "Grizzly", "Havana", "Icehouse")
  let X(i) = 150 + i * 76
  let Y(v) = 655 - v / 80 * 590
  // 各厂商曲线（按发布序号）
  let series = (
    (red, (0, 8, 5, 8, 3, 8, 2, 0), "规范的"),
    (rgb("#ff8000"), (21, 24, 12, 14, 5, 4, 2, 0), "citrix"),
    (rgb("#e8e000"), (4, 3, 2, 2, 5, 2, 1, 0), "cloudscale"),
    (rgb("#00cc00"), (0, 0, 8, 16, 18, 16, 13, 12), "hp"),
    (rgb("#00b800"), (0, 0, 0.5, 1, 21, 26, 31, 32), "ibm"),
    (rgb("#00e0e0"), (0, 0, 0.5, 0, 0.3, 0.2, 9, 10), "mirantis"),
    (blue, (0, 0, 0, 0, 0, 0, 0, 11), "星云"),
    (rgb("#4040ff"), (78, 71, 69, 39, 24, 16, 13, 12), "rackspace"),
    (rgb("#c000c0"), (0, 0, 0, 16, 13, 19, 13, 17), "redhat"),
    (rgb("#ff00a0"), (0, 0, 0, 0, 2, 1, 5, 12), "vmware"),
  )
  for s in series {
    let d = s.at(1)
    let pts = ()
    for i in range(d.len()) {
      if d.at(i) > 0 or i < 3 {
        pts.push((X(i), Y(d.at(i))))
      }
    }
    line(u, pts, color: s.at(0), w: 1.9pt)
  }
  line(u, ((130, 20), (130, 655)), color: ink, w: 1.8pt)
  line(u, ((130, 655), (735, 655)), color: ink, w: 1.8pt)
  for i in range(rel.len()) {
    line(u, ((X(i), 655), (X(i), 665)), color: ink, w: 1.3pt)
    txt(u, X(i), 690, rel.at(i), size: 8.5pt, rot: 35deg)
  }
  for v in (0, 20, 40, 60, 80) {
    line(u, ((130, Y(v)), (142, Y(v))), color: ink, w: 1.3pt)
    txt(u, 118, Y(v), str(v), size: 9.33pt, anchor: "east")
  }
  txt(u, 380, 755, [发布版本], size: 11pt)
  txt(u, 48, 340, [开发者（%）], size: 10.17pt, rot: -90deg)
  // 图例
  for i in range(series.len()) {
    let yy = 32 + i * 42
    swatch(u, 455, yy, 24, fill: series.at(i).at(0), color: ink, w: 1.8pt)
    txt(u, 515, yy + 15, series.at(i).at(2), size: 10.17pt, anchor: "west")
  }
})
