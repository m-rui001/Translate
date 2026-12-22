#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(57, "注释列表", "Lists of notes")

本部分按主题汇总书中各类注释的标题与原著页码。

== 1　MPI-4 注释（MPI-4 notes）
#columns(2, gutter: 1.6em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.4pt)
Non-blocking/persistent sendrecv #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 109 \
Persistent collectives #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 141 \
Neighborhood collectives, init #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 143 \
Partitioned communication #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 143 \
Buffer per communicator/session #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 147 \
Buffer on communicator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 148 \
U #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 148 \
MPI Count type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 179 \
No more x routines #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 182 \
Extent result as count #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 186 \
Split by guided types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 207 \
Session model #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 224 \
Info key for alignment #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 232 \
Memory allocation kinds #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 252 \
Window memory alignment #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 289 \
Tools callback interface #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 297 \
Info with null terminator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 303 \
Memory alignment #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 304 \
Error code for aborted process #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 309 \
Error handler for session #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 309 \
Abort on communicator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 310 \
]

== 2　Fortran 注释（Fortran notes）
#columns(2, gutter: 1.6em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.4pt)
MPI #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 14 \
Formatting of Fortran notes #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 18 \
MPI module #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 26 \
Processor name #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 31 \
Communicator type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 32 \
MPI send/recv buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 45 \
In-place operations #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 50 \
Min/maxloc types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 76 \
Index of requests #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 118 \
Status object in f08 #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 125 \
Derived types for handles #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 151 \
Byte counting types in Fortran #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 157 \
Subarrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 170 \
Extent as Aint #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 190 \
Displacement unit #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 238 \
Offset literals #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 267 \
Attribute querying #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 306 \
Fortran-only compile-time constants #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 321 \
18 OpenMP version #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 332 \
OpenMP sentinel #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 333 \
OMP do pragma #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 346 \
Missing sentinel for loops #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 346 \
Reduction declaration #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 369 \
Reductions on derived types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 371 \
Private variables in parallel region #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 380 \
Saved variables #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 381 \
Private common blocks #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 387 \
Array sizes in map clause #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 425 \
28 Petsc Initialization #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 455 \
Setting values #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 467 \
F90 array access through pointer #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 469 \
Backtrace on error #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 512 \
Error code handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 513 \
Print string construction #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 514 \
Printing and newlines #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 514 \
]

== 3　C++ 注释（C++ notes）
#columns(2, gutter: 1.6em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.4pt)
MPI #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 14 \
Buffer treatment #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 44 \
2 Bracket syntax #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 333 \
Output streams in parallel #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 340 \
Parallel regions in lambdas #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 340 \
Dynamic scope for class methods #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 343 \
Custom iterators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 347 \
Range syntax #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 351 \
C++20 ranges header #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 351 \
C++20 ranges speedup #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 352 \
Ranges and indices #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 352 \
Parallel standard algorithms #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 356 \
Performance comparison #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 357 \
Reductions on vectors #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 367 \
Lambda expressions in declared reductions #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 370 \
Reduction over iterators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 370 \
Templated reductions #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 371 \
Example: reduction over a map #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 371 \
Reduction on class objects #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 372 \
Reductions on parallel standard algorithms #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 373 \
Privatizing class members #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 380 \
Vectors are copied, unlike arrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 385 \
Threadprivate random number generators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 388 \
Threadprivate random use #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 388 \
Lock inside overloaded operator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 396 \
Use mdspan for submatrices #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 407 \
Uninitialized containers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 413 \
Device I/O #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 424 \
List filtering example #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 444 \
29 Exception handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 513 \
]

== 4　MPL C++ 接口（The MPL C++ interface）
#columns(2, gutter: 1.6em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.4pt)
Notes format #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 18 \
Header file #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 26 \
Init, finalize #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 27 \
Processor name #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 30 \
World communicator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 32 \
Communicator copying #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 32 \
Communicator passing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 32 \
Rank and size #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 35 \
Allreduce operator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 43 \
Scalar buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 46 \
Vector buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 46 \
Array buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 46 \
Iterator buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 46 \
Send vs recv buffer #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 47 \
Reduce in place #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 51 \
Broadcast #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 53 \
Scan operations #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 56 \
Gather/scatter #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 61 \
Gather on nonroot #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 61 \
Operators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 77 \
User-defined operators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 78 \
Lambda operator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 78 \
Nonblocking collectives #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 82 \
Null processor #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 97 \
Buffer type safety #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 97 \
Blocking send and receive #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 97 \
Sending automatic arrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 97 \
Sending arrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 98 \
Iterator layout #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 98 \
Any source #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 98 \
Send-recv call #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 107 \
Requests from nonblocking calls #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 114 \
Request pools #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 118 \
Request pool status #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 118 \
Wait any #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 119 \
Request handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 119 \
Status object #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 126 \
Status querying #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 127 \
Message tag #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 127 \
Victor Eijkhout 643 40 Tag types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 127 \
Receive count #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 129 \
Persistent requests #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 138 \
Buffered send #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 149 \
Buffer attach and detach #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 149 \
Datatype handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 152 \
Native MPI data types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 152 \
Derived type handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 161 \
Layouts #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 161 \
Contiguous type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 164 \
Contiguous composing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 164 \
Vector type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 167 \
Subarray layout #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 170 \
Indexed type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 174 \
Layouts for gatherv #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 174 \
Indexed block type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 175 \
Struct type scalar #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 179 \
Struct type general #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 179 \
Large counts #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 179 \
Extent resizing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 191 \
Predefined communicators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 198 \
Raw communicator handles #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 198 \
Communicator duplication #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 199 \
Communicator comparing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 200 \
Communicator splitting #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 206 \
Raw group handles #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 210 \
File opening #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 260 \
File writing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 263 \
Cartesian communicator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 272 \
Dims create #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 272 \
Cartesian communicator create #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 273 \
Get the dimensions object #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 274 \
Rank to coord translation #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 275 \
Cartesian shifting #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 276 \
Distributed graph creation #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 279 \
Graph communicators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 282 \
Graph communicator querying #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 282 \
Split by shared memory #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 287 \
Threading support #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 293 \
Info objects #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 303 \
Communicator errhandler #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 311 \
Timing #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 314 \
]

== 5　Python 注释（Python notes）
#columns(2, gutter: 1.6em)[
#set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
#set text(size: 8.4pt)
MPI #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 14 \
Running mpi4py programs #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 18 \
Python notes #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 19 \
Import mpi module #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 26 \
Initialize/finalize #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 27 \
Communicator objects #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 32 \
Communicator rank and size #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 34 \
Buffers from numpy #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 45 \
Buffers from subarrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 45 \
In-place collectives #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 51 \
Sending objects #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 52 \
Define reduction operator #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 77 \
Reduction function #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 78 \
Message tags #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 99 \
Handling a single request #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 116 \
Request arrays #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 117 \
Status object #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 125 \
Data types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 151 \
Predefined data types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 156 \
Size of numpy types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 158 \
Derived type handling #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 161 \
Vector type #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 167 \
Sending from the middle of a matrix #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 169 \
Big data #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 183 \
Communicator types #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 198 \
Communicator duplication #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 198 \
Comm split key is optional #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 205 \
Displacement byte computations #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 231 \
Window buffers #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 233 \
MPI one-sided transfer routines #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 239 \
File open is class method #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 261 \
Graph communicators #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 282 \
Thread level #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 292 \
Universe size #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 306 \
MPI Version #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 307 \
Utility functions #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 308 \
Error policy #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 309 \
OpenMP #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 328 \
PETSc #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 450 \
37 Init, and with commandline options #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 455 \
Communicator object #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 456 \
petsc4py interface #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 457 \
Vector creation #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 461 \
Vector size #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 463 \
Vector operations #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 465 \
Setting vector values #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 467 \
Vector access #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 470 \
Petsc print and python print #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 514 \
HDF5 file generation #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 516 \
Petsc options #box(width: 1fr, repeat(gap: 0.25em)[.]) #h(0.25em) 517 \
]
