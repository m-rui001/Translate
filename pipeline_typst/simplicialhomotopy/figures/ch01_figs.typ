#import "lib.typ": *

// 树节点写法：(顶点标签或 none, ((边标签或 none, 子节点), ...))

// 1.3 节：带顶点 t,u,v,w 的树
#let tree13() = tdraw(("r", (
  ("c", ("u", (("a", (none, ())), ("b", ("t", ()))))),
  ("d", ("v", ())),
  ("e", (none, ()))
)), step: 0.95, level: 0.72, length: 0.62cm)

// 同一棵树的不同平面结构
#let tree13b() = tdraw(("r", (
  ("d", ("v", ())),
  ("c", ("u", (("b", ("t", ())), ("a", (none, ()))))),
  ("e", (none, ()))
)), step: 0.95, level: 0.72, length: 0.62cm)

// 单边单顶点的最小树
#let tree-vertex() = canvas({
  import draw: *
  draw.line((0, -0.5), (0, 0.35), stroke: (paint: ink, thickness: 0.95pt))
  draw.circle((0, 0), radius: 0.04, fill: ink)
  draw.content((0.22, -0.48), [$r$])
}, length: 0.62cm)

// 1.5 节示例树（k,l 标号）
#let tree-free() = tdraw(("a", (
  ("c", ("k", (("b", ("l", (("c", (none, ())), ("d", (none, ()))))), ("e", (none, ()))))),
)), step: 0.95, level: 0.72, length: 0.62cm)

// 1.5 节 F(K) 的示例：k,l,m
#let tree-fk() = tdraw(("a", (
  ("b", ("k", (("f", ("l", (("c", (none, ())), ("d", (none, ()))))), ("e", (none, ()))))),
  ("g", ("m", ())),
)), step: 0.95, level: 0.72, length: 0.62cm, vpos: "left")

// 1.4 节：平面树标号示例（O(2,3;4)）
#let tree-o234() = tdraw(("", (
  (none, ("1", ((none, (none, ())), (none, (none, ()))))),
  (none, ("2", ((none, (none, ())), (none, (none, ()))))),
)), step: 0.8, level: 0.7, length: 0.58cm, vlabels: false)

// 1.5 节：线性树
#let tree-linear() = canvas({
  import draw: *
  draw.line((0, 0), (3.6, 0), stroke: (paint: ink, thickness: 0.95pt))
  for x in (0, 0.9, 1.8, 2.7, 3.6) { draw.circle((x, 0), radius: 0.04, fill: ink) }
  draw.content((0, -0.3), [$0$])
  draw.content((0.9, -0.3), [$1$])
  draw.content((1.8, -0.3), [$dots.c$])
  draw.content((2.7, -0.3), [$n-1$])
  draw.content((3.6, -0.3), [$n$])
}, length: 0.55cm)

// 1.7 节：树 T（u,v,w 顶点）
#let tree17a() = tdraw(("r", (
  ("c", ("v", (("a", (none, ())), ("b", ("u", ()))))),
  ("d", ("w", ())),
  ("e", (none, ()))
)), step: 0.95, level: 0.72, length: 0.62cm)

// 1.7 节：W(P) 中边 c 长度为零的树（r,q,s,p 顶点）
#let tree-wzero() = tdraw(("a", (
  ("", ("p", (("b", ("s", ())), ("c", ("q", (("d", (none, ())), ("", ("r", ())))))))),
)), step: 0.95, level: 0.72, length: 0.62cm, vpos: "left")

// 1.7 节：单位顶点消去的树
#let tree-wunit() = tdraw(("a", (
  ("", ("p", (("c", ("q", (("b", ("id_b", ())),)),),))),
)), step: 0.95, level: 0.72, length: 0.62cm)

// 1.7 节：带长度的树（a,b,c,d,e,f）
#let tree-wlen() = tdraw(("f", (
  ("b", ("", ())),
  ("c", ("", ())),
  (none, ("", ())),
)), step: 0.95, level: 0.72, length: 0.62cm)
