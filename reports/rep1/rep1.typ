#import "@preview/physica:0.9.8": *
#set document(
    title: [Truncated Majorana \
        #text(size: 0.8em, weight: "regular")[Progress Report 1]],
    author: "Soroush Seirani G.",
    date: datetime.today()
)
#align(center)[
    #title()
    #context document.author.join("")
    #context document.date.display()
]
#set math.equation(numbering: "(1)")
#show title: set align(center)
#show: super-plus-as-dagger
#let im = "in"
#let our = "out"

= Toy Example
== The Bogoliubov Transformation
Let $a_R,a_L$ be the annihilation operators for our in-modes and $c_R,c_L$ for our out-modes. We also let the Bogoliubov transformation to be:
$
    cases(
    a_R = u c_R + v c_L^+,
    a_L = u c_L - v c_R^+,
    ) quad "where" u,v in RR
$<bogoliubov>

and the inverse:
$
    cases(
    c_R = u a_R - v a_L^+,
    c_L = u a_L + v a_R^+,
    )
$

Both sides follow the CAR:
$
    {c_i,c_j^+} = δ_(i j), quad
    {c_i,c_j} = 0\
    -> c_i c_i = - c_i c_i = 0
$

By writing the Bogoliubov transformation in the standard notation:
$
    α = mat(u, 0; 0, u), quad β = mat(0, v;-v,0)\
    -> a = α c + β c^+
$

We can see our transformation follows the requirements:
$
    α α^+ + β β^+ = 1, quad α β^T + β α^T = 0
$

and thus:
$
    u^2 + v^2 = 1
$


== In and Out States
We let the in and out vacuum:
$
    ket(0) := ket(0_im), quad ket(Ω) := ket(0_our)
$

We define the in-states as follows:
$
    ket(0), quad ket(R_im) = a_R^+ ket(0), quad
    ket(L_im) = a_L^+ ket(0)\
    ket(R L_im) = a_R^+ a_L^+ ket(0)
$<instatedef>

== Finding Out-Vacuum
The out-vacuum is defined by:
$
    c_R ket(Ω) = c_L ket(Ω) = 0
$

Using the LHS and the Bogoliubov transformation:
$
    c_R ket(Ω) = (u a_R - v a_L^+) ket(Ω)
$

We then expand the out-vacuum in the in-basis:
$
    (u a_R - v a_L^+) ket(Ω) =&\ &
    (u a_R - v a_L^+) (B_0 ket(0) + B_L ket(L_im) + B_R ket(R_im)
    +B_(R L) ket(R L_im))
$


Using @instatedef:
$
    a_R ket(0) &= 0\
    a_R a_L^+ ket(0) &= -a_L^+ a_R ket(0) = 0\
    a_R a_R^+ ket(0) &= (1 - a_R^+ a_R) ket(0) = ket(0)\
    a_R a_R^+ a_L^+ ket(0) &= (1 - a_R^+ a_R) a_L^+ ket(0)
    = ket(L_im) + a_R^+ a_L^+ a_R ket(0) = ket(L_im)\

    a_L^+ ket(0) &= ket(L_im)\
    a_L^+ a_L^+ ket(0) &= 0\
    a_L^+ a_R^+ ket(0) &= - ket(R L_im)\
    a_L^+ a_R^+ a_L^+ ket(0) &= -a_R^+ a_L^+ a_L^+ ket(0) = 0
$

Inserting these into the previous Equation:
$
    c_R ket(Ω) &= u B_L ket(0) + u B_(R L) ket(L_im)
    -v B_0 ket(L_im) + v B_R ket(R L_im)\
        &= 0
$

Since our basis is orthonormal:
$
    B_L &=0\
    u B_(R L) - v B_0 &= 0\
    B_R &=0
$

Let $B_0 = B$:
$
    v B = u B_(R L) -> B_(R L) = v/u B\
    ->
    ket(Ω) = B(ket(0) + v/u ket(R L_im))
$

Normalization requires:
$
    ||B||^2 (1 + v^2/u^2)  = 1\
    ->
    ||B||^2 = u^2\
    B = u e^(i θ)
$

// Which means $B$ is just a phase factor.

Finally we arrive at this expression for the out-vacuum:


$ #box(stroke: 1pt + black,inset:8pt,
    [$ket(Ω) = e^(i θ)(u ket(0) + v ket(R L_im))$]) $
<outvac>


== The In-Vacuum and Anomaly

// By inserting @bogoliubov into @outvac:
// $
//     ket(Ω) &= (u + v a_R^+ a_L^+) ket(0)\
//         &= (u - v a_L^+ a_R^+) ket(0) \
//         &= u ket(0) - v ket(R L_im)
//         // &= (u + v u c_R^+ + v^2 c_L) ket(0)
// $

We take the two-particle out mode:
$
    ket(R L_our)
        &= c_R^+ c_L^+ ket(Ω)\
        &= e^(i θ)(u a_R^+ - v a_L) (u a_L^+ + v a_R) (u ket(0) + v ket(R L_im))\
        &= e^(i θ)(u a_R^+ - v a_L) (u^2 a_L^+ + v^2 a_R a_R^+ a_L^+) ket(0)\
        &= e^(i θ)(u a_R^+ - v a_L) (u^2 a_L^+ + v^2 a_L^+) ket(0)\
        &= e^(i θ)(u a_R^+ - v a_L) a_L^+ ket(0)\
        &= e^(i θ) (u a_R^+ a_L^+ - v a_L a_L^+) ket(0)\
        &= e^(i θ) (u ket(R L_im) - v ket(0))
$

Together with @outvac, we have a system of linear equations:
$
    cases(
    ket(Ω) &= e^(i θ)(u ket(0) + v ket(R L_im)),
    ket(R L_our) &= e^(i θ) (u ket(R L_im) - v ket(0))
    )
$

By solving it we find:
$
    #box(stroke: 1pt + black,inset:8pt,[$ket(0) &= e^(-i θ) (u ket(Ω) - v ket(R L_our))\
    ket(R L_im) &= e^(-i θ) (v ket(Ω) + u ket(R L_our))$])
$

This shows that if our initial states are $ket(0), ket(R L_im)$ we will see particles after the transformation.

== One Particle States
 
We want to see which out-state a one-particle in-state corresponds to:
$
    ket(R_im)
        &= a_R^+ ket(0)\
        &= e^(-i θ)(u c_R^+ + v c_L) (u ket(Ω) - v ket(R L_our))\
        &= e^(-i θ) (u^2 c_R^+ - v^2 c_L c_R^+ c_L^+) ket(Ω)\
        &= e^(-i θ) (u^2 c_R^+ + v^2 c_R^+ c_L c_L^+) ket(Ω)\
        &= e^(-i θ) (u^2 c_R^+ + v^2 c_R^+) ket(Ω)\
        &= e^(-i θ) ket(R_our)
$

Through a similar procedure we can find $L_im$ as well and arrive at the following results:
$
    #box(stroke: 1pt + black,inset:8pt,
        [$ket(R_im) = e^(-i θ) ket(R_our)\
        ket(L_im) = e^(-i θ) ket(L_our)$])
$
