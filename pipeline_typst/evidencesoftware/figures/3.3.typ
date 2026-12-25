// 图 3.3 —— 七家软件公司员工数量的增长（1975—2000）
// 原图：figures/3.3.png（759×729）
#import "hug13_kit.typ": *

#fig(759, 729, wcm: 11.0, (u, P) => {
  let X(year) = 110 + (year - 1975) * 10.0
  let Y(v) = 655 - calc.log(v / 5, base: 10) * 145
  let series = (
    (rgb("#40e040"), ((1976,8),(1980,25),(1985,200),(1990,1800),(1995,8000),(2000,40000))),
    (rgb("#10b010"), ((1983,8),(1985,20),(1990,500),(1995,3000),(2000,8000))),
    (rgb("#e0e000"), ((1985,50),(1990,700),(1995,2000),(2000,3500))),
    (rgb("#ff2020"), ((1975,6),(1980,40),(1985,1000),(1990,4000),(1995,18000),(2000,40000))),
    (blue, ((1980,60),(1985,500),(1990,6000),(1995,25000),(2000,45000))),
    (rgb("#8000e0"), ((1980,150),(1985,800),(1990,8000),(1995,9000),(2000,14000))),
    (magenta, ((1975,30),(1980,200),(1985,1500),(1990,6000),(1995,15000),(2000,25000))),
  )
  for s in series {
    line(u, s.at(1).map(p => (X(p.at(0)), Y(p.at(1)))), color: s.at(0), w: 1.8pt)
  }
  line(u, ((105, 20), (105, 655)), color: ink, w: 1.6pt)
  line(u, ((105, 655), (700, 655)), color: ink, w: 1.6pt)
  for y in (1975, 1980, 1985, 1990, 1995, 2000) {
    line(u, ((X(y), 655), (X(y), 645)), color: ink, w: 1.4pt)
    txt(u, X(y), 682, str(y), size: 9.75pt)
  }
  for v in (5, 10, 50, 100, 500, 1000, 5000, 10000, 50000) {
    line(u, ((105, Y(v)), (117, Y(v))), color: ink, w: 1.3pt)
    txt(u, 92, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 400, 715, [年份], size: 11pt)
  txt(u, 48, 330, [员工], size: 11pt, rot: -90deg)
  // 图例
  let names = ("Lotus", "Intuit", "Autodesk", "Microsoft", "Oracle", "Computer Associates", "SAP")
  for i in range(7) {
    let yy = 45 + i * 39
    swatch(u, 70, yy, 20, fill: series.at(i).at(0), color: ink, w: 1.7pt)
    txt(u, 128, yy + 15, names.at(i), size: 9.75pt, anchor: "west")
  }
})
