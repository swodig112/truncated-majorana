#import "@preview/physica:0.9.8": *
#set document(
    title: [Truncated Majorana #sym.dash.em Progress Report 1],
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

Let's assume only two incoming fermionic modes:
$
    {c_i,c_j^dagger} = delta_(i j), quad
    {c_i,c_j} = 0
$

Our states are:
$
    ket(0)  &= ket(0)
    \
    ket(R)  &= c_R^+ ket(0)
    \
    ket(L)  &= c_L^+ ket(0)
    \
    ket(R L) &= c_R^+ c_L^+ ket(0)
$

We also assume a simple Bogoliubov transformation:
$
    // vec(a_R^im, a_L^im) =
    // mat(alpha, beta;
    // beta, alpha)
    // vec(c_R, c_L)\
    // alpha =
    a_R = u c_R + v c_L^dagger\
    a_L = u c_L - v c_R^dagger
$<bogoliubov>
Where $u,v in RR$.

The vacuum is defined by:
$
    a_R ket(Omega) = 0 \
    ket(Omega) = C_0 ket(0) + C_R ket(R) +C_L ket(L) + C_(R L) ket(R L)
$

thus:
$
    c_R ket(Omega) &= C_R ket(0) + C_(R L) ket(L) \
    c_L^+ ket(Omega) &= C_0 ket(L) -C_R ket(R L)
    // \
    // a_R ket(Omega) &= u c_L + v c_L^+
$

thus:
$
    a_R ket(Omega) = &u C_R ket(0) \
    + &(u C_(R L) + v C_0) ket(L) \
    - &v C_R ket(R L) = 0
$

$
    arrow.r cases(u c_R = 0,
    u C_(R L) + v C_0 = 0,
    v C_R = 0)
$

Assuming $u,v != 0$:
$
    C_R = 0
$

By repeating this process for $a_L$:
$
    cases(C_L = 0,
    u C_(R L) + v C_0 = 0)
$

Combining results:
$
    ket(Omega) = u ket(0) - v ket(R L)
$<outvac>

Now we will see what happens if the in-state is a right-moving particle:
$
    ket(R) = c_R^+ ket(0)
$

from @bogoliubov we can find $c_R^+$:
$
    c_R^+ &= (u a_R^+ - v a_L)/(u^2 + v^2) \ &= u a_R^+ - v a_L
$

and from @outvac:
$
    ket(0_im) &= u ket(0_our) + v ket(R_our L_our) \
        &= u ket(0_our) + v a_R^+ a_L^+ ket(0_our) \
        &= (u + v a_R^+ a_L^+)ket(0_our)
$

Putting these two results together:
$
    ket(R_im) &= c_R^+ ket(0_im) \
        &= (u a_R^+ - v a_L)(u + v a_R^+ a_L^+)ket(0_our) \
        &= (u^2 a_R^+ +u v a_R^+a_R^+a_L^+ - u v a_L -v^2 a_L a_R^+ a_L^+) ket(0_our) \
$

By using CAR:
$
    ket(R_im) &= (u^2 a_R^+ + v^2 a_R^+) ket(0_our) \
        &= a_r^+ ket(0_our)\
        &= ket(R_our)
$

// $
    // {a_R, a_R^dagger} = R
// $

