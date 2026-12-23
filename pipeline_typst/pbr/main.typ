#import "./coverkit.typ": cover-page-kit
// 基于物理的渲染：从理论到实现（第 4 版）中文译本
#import "cetz_figs.typ": *
#set document(title: "基于物理的渲染：从理论到实现（第 4 版）", author: "Matt Pharr, Wenzel Jakob, Greg Humphreys / 坟头草 译")
#set page(paper: "a4", margin: (x: 2.1cm, top: 2.2cm, bottom: 2.2cm), numbering: "1", footer: context align(center)[#text(size: 8pt)[#counter(page).display()]])
#set text(lang: "zh", font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 10pt, hyphenate: false)
#set par(justify: true, leading: 0.72em, spacing: 1.0em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show heading: set text(font: "Noto Sans SC")
#show heading: set block(sticky: true)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set text(size: 19pt, weight: "bold")
  block(above: 1.2em, below: 1.1em, it)
}
#show heading.where(level: 2): set text(size: 14pt, weight: "bold")
#show heading.where(level: 3): set text(size: 11.5pt, weight: "bold")
#show heading.where(level: 4): set text(size: 10.5pt, weight: "bold")
#show raw.where(block: true): it => block(width: 100%, fill: luma(247), inset: (x: 6pt, y: 5pt), radius: 1.5pt, breakable: true, text(size: 7.6pt, font: "Consolas")[#it])
#show raw.where(block: false): it => text(size: 0.92em, font: "Consolas")[#it]
#show figure.where(kind: table): set text(size: 8.5pt)
#show figure: set block(breakable: false)
#set table(stroke: 0.4pt + luma(180))


#cover-page-kit((
  layout: "dark", motif: "prism", seed: 4,
  bg: rgb("#1a1d21"), deep: rgb("#1a1d21"), panel: rgb("#24282d"), ink: rgb("#f5f1ea"), subink: rgb("#a9b3bf"), accent: rgb("#e88b3a"), accent2: rgb("#9fb3c8"), m1: rgb("#c9d3de"), m2: rgb("#e88b3a"), m3: rgb("#24282d"),
  size: 44pt,
  subsize: 18pt,
  series: "MIT PRESS · FOURTH EDITION",
  title: ("基于物理的渲染",),
  zhsub: "从理论到实现（第 4 版）",
  orig: "Physically Based Rendering: From Theory to Implementation, Fourth Edition",
  tags: "计算机图形学 · 渲染 · 光线追踪 · 蒙特卡洛",
  authors: "Matt Pharr　Wenzel Jakob　Greg Humphreys　著",
  authors_orig: "MIT Press · 2023",
  pub: "MIT Press　·　2023",
  foot: "中文全译本",
))

#set page(numbering: "i", footer: context align(center)[#text(size: 8pt)[#counter(page).display()]])
#outline(title: [目录], depth: 3)
#pagebreak()

#set page(numbering: "1", footer: context align(center)[#text(size: 8pt)[#counter(page).display()]])
#counter(page).update(1)

#include "chapters/00_preface.typ"
#include "chapters/01_introduction.typ"
#include "chapters/02_monte_carlo_integration.typ"
#include "chapters/03_geometry_and_transformations.typ"
#include "chapters/04_radiometry_spectra_and_color.typ"
#include "chapters/05_cameras_and_film.typ"
#include "chapters/06_shapes.typ"
#include "chapters/07_primitives_and_intersection_acceleration.typ"
#include "chapters/08_sampling_and_reconstruction.typ"
#include "chapters/09_reflection_models.typ"
#include "chapters/10_textures_and_materials.typ"
#include "chapters/11_volume_scattering.typ"
#include "chapters/12_light_sources.typ"
#include "chapters/13_light_transport_i_surface_reflection.typ"
#include "chapters/14_light_transport_ii_volume_rendering.typ"
#include "chapters/15_wavefront_rendering_on_gpus.typ"
#include "chapters/16_retrospective_and_the_future.typ"
#include "chapters/17_sampling_algorithms.typ"
#include "chapters/18_utilities.typ"
#include "chapters/19_processing_the_scene_description.typ"
#include "chapters/20_references.typ"
