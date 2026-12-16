#import "@preview/physica:0.9.8": *
#set document(
    title: [Truncated Majorana \
        #text(size: 0.8em, weight: "regular")[Progress Report 2]],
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
#let int = "int"

= Fermi-Dirac Statistics in Operator Language

In our notation:
$
    chi_a (t)= integral_0^infinity (dd(ω))/sqrt(2 pi)
 [
     a_a^(im)( ω)e^(-i ω t)
     +a_a^(im dagger)( ω)e^(i ω t)
 ], quad a=L,R
$

The occupation operator is:
$
    N = a_a^+ a_a 
$

The Fermi-Dirac statistics require:
$
    f_a (ω) = 1/(exp(β_a hbar ω) + 1)
$

So:
$
    expval(a_i^+(ω) a_j (ν)) = δ_(i j) δ(ω-ν) f_i (ω)\
    expval(a_i(ω) a_j^+ (ν)) = δ_(i j) δ(ω-ν) (1-f_i (ω))
$

We can use these to construct the correlation function:
$
    Γ_(i j)^im (ω, ω')
        &= expval(a_j^+ (ω') a_i (ω))\
        &= δ_(i j) δ(ω - ω') f_i (ω)\
    F_(i j)^im (ω, ω')
        &= expval(a_j (ω') a_i (ω))\
        &= 0
$<eq:in-thermal>

also note that:
$
  ⟨
    a_i (ω)
    a_j^+(ω')
  ⟩
  = delta_(i j) delta(ω - ω') [1 - f_i (ω)],
  $

Note that $Γ_(i i) (ω, ω)$ is equivalent to the occupation operator.

= Bogoliubov Transformation

$
    chi_our (t) = S(t) chi_im (t),\
    S(t) = R[θ(t)] = mat(cos θ(t), sin θ(t); -sin θ(t),cos θ(t)).
$

Which makes the corresponding transformation:
$ 
  a_i^our (ω)
  = sum_(j = R, L) integral_0^infinity dd(ν)
  [
    alpha_(i j)(ω, ν) a_j^im (ν)
    + beta_(i j)(ω, ν) a_j^(im dagger)(ν)
  ],\
  alpha(ω, ν)
  = frac(1, 2 pi)
  integral_(-infinity)^infinity
  dd(t) e^(i(ω - ν) t) S(t),\
  β(ω, ν)
  = frac(1, 2 pi)
  integral_(-infinity)^infinity
  dd(t) e^(i(ω+ ν) t) S(t)
$ <eq:annihilation-bogoliubov>

The conjugate version:
$
a_j^(upright("out") dagger)(ω')
  &= sum_(t=R,L) integral_0^infinity dif ν' [
    alpha_(j t)^*(ω', ν')
    a_t^(upright("in") dagger)(ν')
    &+ beta_(j t)^*(ω', ν')
    a_t^(upright("in"))(ν')
  ]
$

Since Bogoliubov transformations are all linear, if the incoming state
is Gaussian (ie. the state can be constructed from the two-point
correlations functions) then the outgoing state is Gaussian too.

// = Outgoing Thermal Spectrum

// $
//     N_(i j)^our (ω,ω') = expval(a_j^(our dagger)(ω') a_i^our (ω)) \
//     N_(i j)^our (ω,ω') = sum_(s=R,L) integral_0^infinity dd(ν)
// $

= Outgoing correlation functions

== The Normal Correlation Function: Γ

For clarity we denote:
$
    c_i := a_i^im, quad b_i := a_i^our
$

and rewrite the in and out correlation functions:
$
    Γ_(i j)^im (ω, ω')
        &= expval(c_j^+ (ω') c_i (ω))\
        &= δ_(i j) δ(ω - ω') f_i (ω)\
    F_(i j)^im (ω, ω')
        &= expval(c_j (ω') c_i (ω))\
        &= 0\
    Γ_(i j)^our (ω, ω')
        &= expval(b_j^+ (ω') b_i (ω))\
    F_(i j)^our (ω, ω')
        &= expval(b_j (ω') b_i (ω))\
$

We then expand the out-operators using @eq:annihilation-bogoliubov:
$
    Γ_(i j)^our (ω, ω')
        &= expval(b_j^+ (ω') b_i (ω))\
        &= expval(sum_(k=R,L) integral_0^infinity  dd(ν') [
    α_(j k)^*(ω', ν')
    c_k^+(ν')
    + β_(j k)^*(ω', ν')
    c_k (ν')
        ]\
        times &
        sum_(s = R, L) integral_0^infinity dd(ν)
  [
    α_(i s)(ω, ν) c_s (ν)
    + β_(i s)(ω, ν) c_s^+(ν)
  ]
  )
$

Since the integrals are over $dd(ν), dd(ν')$ which are independent, we can
distribute the integral over the multiplication:
$
    Γ_(i j)^our (ω, ω')
        &= expval(sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν) dd(ν') \ [
        &α_(j k)^*(ω', ν') α_(i s)(ω, ν) c_k^+(ν') c_s (ν)\ +
        &α_(j k)^*(ω', ν')β_(i s)(ω, ν) c_k^+(ν') c_s^+(ν)\ +
        &β_(j k)^*(ω', ν') α_(i s)(ω, ν)c_k (ν')c_s (ν)\ +
        &β_(j k)^*(ω', ν') β_(i s)(ω, ν)c_k (ν')c_s^+(ν)
        ]
        )\
        &= sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν) dd(ν') \ [
            &α_(j k)^*(ω', ν') α_(i s)(ω, ν) expval(c_k^+(ν') c_s (ν))\ +
                &α_(j k)^*(ω', ν')β_(i s)(ω, ν) expval(c_k^+(ν') c_s^+(ν))\ +
                &β_(j k)^*(ω', ν') α_(i s)(ω, ν) expval(c_k (ν')c_s (ν))\ +
                &β_(j k)^*(ω', ν') β_(i s)(ω, ν) expval(c_k (ν')c_s^+(ν))
        ]
$

Since $F_(i j)^im = 0$:
$
    Γ_(i j)^our (ω, ω')
        &= sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν) dd(ν') \ [
            &α_(j k)^*(ω', ν') α_(i s)(ω, ν) expval(c_k^+(ν') c_s (ν))\ +
                &β_(j k)^*(ω', ν') β_(i s)(ω, ν) expval(c_k (ν')c_s^+(ν))
        ]
$


Due to @eq:in-thermal:
$
    Γ_(i j)^our (ω, ω')
        &= sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν) dd(ν') \ [
            &α_(j k)^*(ω', ν') α_(i s)(ω, ν) δ_(s k) δ(ν - ν') f_s (ν) \ +
                &β_(j k)^*(ω', ν') β_(i s)(ω, ν) δ_(s k) δ(ν - ν') (1- f_s (ν))
        ]
$

By simplifying the $δ$s:
$
    Γ_(i j)^our (ω, ω')
        &= sum_(s=R,L) integral_0^infinity dd(ν) \ [
            &α_(j s)^*(ω', ν) α_(i s)(ω, ν) f_s (ν) \ +
                &β_(j s)^*(ω', ν) β_(i s)(ω, ν)  (1- f_s (ν))
        ]
$

== The Anomalous Correlation Function: F

Similar to the normal correlation function:
$
    F_(i j)^our (ω, ω') &= expval(b_j (ω') b_i (ω))\
        = expval(&sum_(s=R,L) integral_0^infinity  dd(ν') [
            α_(j s)(ω', ν')
            c_s (ν')
                &+ β_(j s)(ω', ν')
            c_s^+ (ν')
        ]\
        times &sum_(k=R,L) integral_0^infinity  dd(ν) [
            α_(i k)(ω, ν)
            c_k (ν)
                &+ β_(i k)(ω, ν)
            c_k^+ (ν)
        ]
        )
$

We can distribute the multiplication over the sum and the integral:
$
    F_(i j)^our (ω, ω') = expval(b_j (ω') b_i (ω))\
    = expval(sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν') dd(ν)[
        &α_(j s)(ω', ν')α_(i k)(ω, ν) c_s (ν') c_k (ν) \ +
            &   α_(j s)(ω', ν') β_(i k)(ω, ν) c_s (ν')c_k^+ (ν) \ +
            & β_(j s)(ω', ν')α_(i k)(ω, ν) c_s^+ (ν') c_k (ν)\ +
            & β_(j s)(ω', ν')β_(i k)(ω, ν) c_s^+ (ν') c_k^+ (ν)
        ])
$

Since $F_(i j)^im = 0$:
$
    F_(i j)^our (ω, ω') = expval(b_j (ω') b_i (ω))\
    = expval(sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν') dd(ν)[
            &   α_(j s)(ω', ν') β_(i k)(ω, ν) c_s (ν')c_k^+ (ν) \ +
            & β_(j s)(ω', ν')α_(i k)(ω, ν) c_s^+ (ν') c_k (ν)
        ])
$

Due to @eq:in-thermal:
$
    F_(i j)^our (ω, ω') =& sum_(s,k=R,L) integral_0^infinity integral_0^infinity dd(ν') dd(ν)[\
        &   α_(j s)(ω', ν') β_(i k)(ω, ν) δ_(k s) δ(ν - ν') (1-f_s (ν)) \ &+
                 β_(j s)(ω', ν')α_(i k)(ω, ν) δ_(k s) δ(ν - ν') f_s (ν)
    ]\
    =& sum_(s=R,L) integral_0^infinity dd(ν)\
        &    α_(j s)(ω', ν) β_(i s)(ω, ν) (1 - f_s (ν)) \ &+
                 β_(j s)(ω', ν)α_(i s)(ω, ν) f_s (ν)
$
