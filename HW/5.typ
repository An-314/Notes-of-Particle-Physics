#import "@preview/scripst:1.1.2": *
#import "figures/5-compton.typ": compton-corrections, compton-tree, compton-triangle

#import "figures/5-pair.typ": pair-diagrams
#import "figures/5-hadron.typ": hadron-diagrams
#import "figures/5-lepton-scattering.typ": lepton-diagrams

#show: scripst.with(
  title: [粒子物理第5次作业],
  author: "Anzreww",
  time: "2026年12月",
  cb-counter-depth: 1,
  matheq-depth: 1,
  font-size: 13pt,
  par-leading: 0.6em,
  counter-depth: 1,
)
#set math.equation(numbering: none)

// Bettini, Introduction to Elementary Particle Physics, 3rd ed. (2024),
// Chapter 5, Problems, pp. 222-223 (PDF pp. 240-241).
#let ex(num, body) = block(breakable: false)[
  #exercise(count: false, subname: [#num], body)
]

#ex("5.3")[
  Calculate the energy difference due to the spin–orbit coupling between the levels $P_(3/2)$ and $P_(1/2)$ for $n=2$ and $n=3$ for the hydrogen atom [$R h c=13.6 "eV"$].
]

#solution[
  对同一个 $n P$ 多重态，轨道角动量 $l=1$、电子自旋 $s=1/2$。

  自旋–轨道项正比于 $vb(L) dot vb(S)$，其两个本征值为
  $
    (⟨vb(L) dot vb(S)⟩)/(hbar^2)
    =1/2 (j(j+1)-l(l+1)-s(s+1))
    = cases(1/2 & quad j=3/2, -1 & quad j=1/2)
  $
  在固定的 $n,l$ 下，最低阶相对论动能修正只依赖轨道量子数，Darwin 项对 $P$ 态为零。因此对两个 $j$ 取差时只留下自旋–轨道贡献。

  用氢原子 Dirac 能级在 $alpha$ 下的展开，
  $
    E_(n,j) approx -frac(R h c, n^2)
    -frac(R h c alpha^2, n^3) (frac(1, j+1/2)-frac(3, 4n))
  $
  相减后得到
  $
    Delta E_n=E_(n,3/2)-E_(n,1/2)
    =frac(R h c alpha^2, 2n^3)
  $
  取 $R h c=13.6 "eV"$ 和 $alpha approx 1/137.036$，
  $
    Delta E_2 & approx 4.53 times 10^(-5) "eV" = 45.3 "μeV" \
    Delta E_3 & approx 1.34 times 10^(-5) "eV" = 13.4 "μeV"
  $
  正的分裂表示 $P_(3/2)$ 能级较高。上述结果保留最低阶精细结构，忽略辐射、反冲与超精细修正。
]

#ex("5.5")[
  Draw the tree-level diagrams for the Compton scattering $gamma+e^- -> gamma+e^-$.
]

#solution[
  沿电子箭头，先接入射光子是 $s$ 道，先接出射光子是 $u$ 道。$gamma_i$ 和 $gamma_f$ 分别表示入射和出射光子。
  #figure(compton-tree, caption: [Compton 散射的两张树图])
]

#ex("5.6")[
  Draw the diagrams at the next-to-tree-level order for the Compton scattering (17 in total).
]

#solution[
  对两张树图，分别沿电子线插入一条虚光子，有 $binom(4, 2)=6$ 种插法。再加两张外光子腿的真空极化图，每组共 8 张。
]

#figure(compton-corrections("s"), caption: [$s$ 道树图的 8 张四阶修正])
#figure(compton-corrections("u"), caption: [$u$ 道树图的 8 张四阶修正])

另有一个三光子费米子环拓扑。按拓扑计共有 $8+8+1=17$ 张图。环上三个矢量顶点在电荷共轭下给出 $(-1)^3$，因此两种环取向的振幅相消。

#figure(compton-triangle, caption: [第 17 个拓扑的两种费米子流向。])

#ex("5.7")[
  Give the values that the cross-section of $e^+e^- -> mu^+mu^-$ would have in the absence of resonance at the $rho$, the $psi$, the $Upsilon$ and the $Z$. What is the fraction of the angular cross-section $theta>90 degree$?
]

#solution[
  取 $s=E_"CM"^2$，令 $theta$ 是质心系入射 $e^-$ 与出射 $mu^-$ 的动量夹角。用固定 $alpha=1/137.036$ 的 Born 级单虚光子结果。

  忽略轻子质量时，
  $
    frac(dif sigma, dif Omega)=frac(alpha^2, 4s)(1+cos^2 theta),
    quad sigma=frac(4pi alpha^2, 3s)
  $
  用 $1 "GeV"^(-2)=3.89379 times 10^5 "nb"$，得 $sigma approx 86.85 "nb"/(E_"CM"/"GeV")^2$。
  #table(
    columns: (1fr, 1fr, 1.4fr),
    align: (left, center, center),
    inset: 5pt,
    table.header([能量点], [$sqrt(s)$/GeV], [$sigma_gamma$/nb]),
    [$rho^0$], [0.775], [144.6],
    [$J"/"psi$], [3.097], [9.06],
    [$Upsilon(1S)$], [9.460], [0.971],
    [$Z$], [91], [0.0105],
  )
  若保留 muon 质量，总截面还要乘 $beta_mu (1+2m_mu^2/s)$，其中 $beta_mu=sqrt(1-4m_mu^2/s)$。在 $rho$ 点相乘后约为 $144.3 "nb"$，其余点修正更小。这里在 $Z$ 点也只取纯 QED 的虚光子项。

  令 $x=cos theta$，后向条件 $theta>90 degree$ 即 $x<0$。由于 $1+x^2$ 是偶函数，
  $
    frac(integral_(-1)^0 (1+x^2) dif x, integral_(-1)^1(1+x^2) dif x)=1/2
  $
]

#ex("5.10")[
  Two photons flying in opposite directions collide. Let $E_1$ and $E_2$ be their energies.
  #enum(numbering: "(1)")[
    Find the minimum value of $E_1$ to allow the process $gamma_1+gamma_2 -> e^-+e^+$ to occur if $E_2=10 "eV"$.
  ][
    Answer the same question if $E_1=2E_2$.
  ][
    Find the centre of mass speed in the latter case.
  ][
    Draw the lowest-order Feynman diagram of the process.
  ]
]

#solution[

  取第一束光子沿 $+z$，令 $k_1=(E_1,0,0,E_1)$、$k_2=(E_2,0,0,-E_2)$。则
  $
    s=(k_1+k_2)^2=(E_1+E_2)^2-(E_1-E_2)^2=4E_1E_2
  $
  电子与正电子在质心系相对静止时达到阈值 $sqrt(s)=2m_e$，故 $E_1 E_2=m_e^2$。

  - *（1）给定 $E_2=10 "eV"$。* 取 $m_e=0.510999 "MeV"$，
    $
      E_(1,"th")=m_e^2/E_2=2.6112 times 10^10 "eV" approx 26.1 "GeV"
    $

  - *（2）给定 $E_1=2E_2$。* 因此 $E_1^2/2=m_e^2$，
    $
      E_(1,"th")=sqrt(2)m_e approx 0.7227 "MeV", quad E_(2,"th")=m_e/sqrt(2) approx 0.3613 "MeV"
    $

  - *（3）质心速度。* 沿第一束光子的方向，
    $
      beta_"CM"=P_z/E_"tot"=(E_1-E_2)/(E_1+E_2)=1/3
    $
    这个结果对保持 $E_1=2E_2$ 的任意共同能标都成立。

  - *（4）最低阶图。* 两个外光子可以按两种顺序接到同一条电子线上。若 $p_(e^-)$ 为出射电子的动量，两图中的传播子分别由 $p_(e^-)-k_1$ 和 $p_(e^-)-k_2$ 确定。两图是 5.5 树图交叉后得到的 $t,u$ 道。
  #figure(pair-diagrams, caption: [两个光子入射，电子与正电子出射])
]

#ex("5.11")[
  Calculate the reciprocal of the fine-structure constant at $Q^2=1 "TeV"^2$, knowing that $alpha^(-1)(M_Z^2)=129$ and that $M_Z=91 "GeV"$. Assume that no particles beyond the known ones exist.
]

#solution[
  每个活跃费米子的权重为 $N_c q_f^2$，其中 $q_f$ 以元电荷为单位，轻子取 $N_c=1$，夸克取 $N_c=3$。在一段活跃粒子种类固定的区间内，
  $
    alpha^(-1)(Q_2^2)-alpha^(-1)(Q_1^2)
    =-frac(z_f, 3pi) ln(frac(Q_2^2, Q_1^2)),
    quad z_f=sum_f N_c q_f^2
  $
  从 $M_Z=91 "GeV"$ 到顶夸克阈值前，活跃粒子为三种带电轻子及 $u,d,s,c,b$，
  $
    z_5=3+3(2 dot 4/9+3 dot 1/9)=20/3
  $
  取 $m_t=172.69 "GeV"$，按 $abs(Q)>2m_f$ 的近似判据，顶夸克从 $Q_t=2m_t approx 345.38 "GeV"$ 起活跃。过阈后 $z_6=z_5+3(2/3)^2=8$。将两段对数相加，
  $
    alpha^(-1)((1 "TeV")^2) & approx 129-frac(20/3, 3pi) ln(frac(345.38^2, 91^2))
                              -frac(8, 3pi) ln(frac(1000^2, 345.38^2)) \
                            & approx 125.3
  $
  逆耦合随能标增大而减小，对应真空屏蔽在短距离上减弱。
]

#ex("5.12")[
  If no threshold is crossed, $alpha^(-1)(Q^2)$ is a linear function of $ln(abs(Q)^2/mu^2)$. What is the ratio between the quark and lepton contributions to the slope of this linear dependence for $4<Q^2<10 "GeV"^2$?
]

#solution[

  斜率为 $-z_f/(3pi)$，因此贡献之比为 $z_q/z_l$。在 $2<abs(Q)<sqrt(10) "GeV"$ 中，电子和 muon 已越过阈值，$2m_tau approx 3.55 "GeV"$ 高于上端，所以 $z_l=2$。

  若按第 5.11 题的 $abs(Q)>2m_f$ 模型，取 $m_c approx 1.27 "GeV"$，则 $4m_c^2 approx 6.45 "GeV"^2$ 落在所给区间内，须分两段计算。
  #table(
    columns: (1.5fr, 1.1fr, 1.6fr, 1fr),
    align: (left, center, center, center),
    inset: 5pt,
    table.header([区间], [活跃夸克], [$z_q$], [斜率贡献比]),
    [$4 "GeV"^2 < Q^2 < 4m_c^2$], [$u,d,s$], [$3(4+1+1)/9=2$], [$1:1$],
    [$4m_c^2 < Q^2 < 10 "GeV"^2$], [$u,d,s,c$], [$3(4+1+1+4)/9=10/3$], [$5:3$],
  )
]

#ex("5.16")[
  Draw the (lowest-order) Feynman diagrams for
  $
    (a) & quad pi^0 -> gamma gamma, \
    (b) & quad Sigma^0 -> Lambda gamma, \
    (c) & quad e^- + e^- -> e^- + e^-, \
    (d) & quad e^+ + e^+ -> e^+ + e^+, \
    (e) & quad e^+ + e^- -> e^+ + e^-, \
    (f) & quad e^+ + e^- -> mu^+ + mu^-, \
    (g) & quad e^+ + mu^+ -> e^+ + mu^+.
  $
]

#solution[
  *（a）$pi^0 -> gamma gamma$。* 在夸克层次可用 $u,d$ 夸克三角环表示，两个外光子有两种排列。

  *（b）$Sigma^0 -> Lambda gamma$。* 强子层次用一个 $Sigma^0 Lambda gamma$ 电磁跃迁顶点表示。夸克层次两者都有 $u d s$ 价味组成，光子可接到各带电夸克线，振幅由初末态的强子波函数决定。
  #figure(hadron-diagrams, caption: [（a）两个夸克三角图及（b）强子有效电磁顶点])

  *（c）至（g）。* 每张图只有两个 QED 顶点，中间是一个虚光子。线条相交且无顶点黑点的地方表示外腿交换。
  #figure(
    lepton-diagrams,
    caption: [其余五种过程的最低阶图。箭头方向沿费米子数流，外部反费米子箭头因此与其运动方向相反],
  )
  // - （c）、（d）各有 $t,u$ 道。两张图由交换两个全同末态费米子得到，振幅按费米统计取相对负号。
  // - （e）Bhabha 散射有 $t$ 道光子交换和 $s$ 道湮灭。
  // - （f）$e^+e^- -> mu^+mu^-$ 由 $s$ 道虚光子湮灭给出。
  // - （g）电子味与 muon 味不同，且两粒子都带正电，所以只有 $t$ 道光子交换。
]
