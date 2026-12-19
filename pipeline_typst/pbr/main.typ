// 基于物理的渲染：从理论到实现（第 4 版）中文译本
#import "cetz_figs.typ": *
#set document(title: "基于物理的渲染：从理论到实现（第 4 版）", author: "Matt Pharr, Wenzel Jakob, Greg Humphreys / 坟头草 译")
#set page(paper: "a4", margin: (x: 2.1cm, top: 2.2cm, bottom: 2.2cm), numbering: "1", footer: context align(center)[#text(size: 8pt)[#counter(page).display()]])
#set text(lang: "zh", font: ("Times New Roman", "Noto Serif SC", "SimSun"), size: 10pt, hyphenate: false)
#set par(justify: true, leading: 0.72em, spacing: 1.0em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: none)
#show heading: set text(font: "Noto Sans SC")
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


#page(margin: 2cm, numbering: none, footer: none)[
  #set align(center)
  #v(2.4cm)
  #text(size: 29pt, weight: "bold", font: "Noto Sans SC")[基于物理的渲染]
  #v(0.5cm)
  #text(size: 17pt, font: "Noto Sans SC")[从理论到实现]
  #v(0.35cm)
  #text(size: 13pt)[第 4 版]
  #v(2.2cm)
  #text(size: 13pt)[Matt Pharr　Wenzel Jakob　Greg Humphreys　著]
  #v(0.7cm)
  #text(size: 13pt)[坟头草　译]
  #v(2.4cm)
  #text(size: 9pt)[原书：Physically Based Rendering: From Theory to Implementation, Fourth Edition (2023)]
  #v(0.25cm)
  #text(size: 8.5pt)[原文 © 2023 Matt Pharr, Wenzel Jakob, Greg Humphreys，依 CC BY-NC-ND 4.0 许可发布。]
  #v(0.25cm)
  #text(size: 8.5pt)[中文译本仅供非商业学习使用。]
]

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
