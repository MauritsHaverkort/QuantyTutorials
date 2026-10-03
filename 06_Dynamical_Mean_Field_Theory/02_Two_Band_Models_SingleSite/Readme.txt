Two band models in single-site DMFT
===================================

Findings from building the tutorials in this folder, 1 and 2 October 2026.
All timings are wall times on a laptop with a 2.3 GHz quad-core Intel Core i7
(i7-1068NG7), OpenMP build of Quanty.

Two models: the s-p chain (section 1) and the periodic Anderson model on the
simple cubic lattice (section 2).  Both are defined in
LatticeTightBinding.Quanty and drawn without interaction by GenerateG0.Quanty.


1. The s-p chain
================

The model
---------

A chain with an s and a p orbital per site (HTB.spchain), with the hopping of
GenerateG0.Quanty: epsilon_s = -1, epsilon_p = 1, sssigma = -1, ppsigma = 2,
spsigma = 0.5.  The s band runs from -3 to 1, the p band from -3 to 5.  At
two electrons per site the non-interacting chain is a topological insulator:
the two bands are inverted at the zone boundary and the s-p hopping opens a
gap from -1.25 to 0.5.

Interaction: Uss = Upp = U, Usp = U/2, density-density only.  The bands are
about 8 wide, four times the one band tutorial, so U = 4, 8 and 16 play the
part of U = 1, 2 and 4 there.  Two electrons in one orbital cost Uss, one in
each Usp < Uss, so a large U drives the chain towards one electron per
orbital.

s is even and p odd under inversion, so on a site they do not mix: G, the
hybridisation and Sigma come out diagonal in s and p, and up and down equal,
although none of the scripts assumes it.  That is deliberate: the same
scripts take magnetic fields, spin-orbit coupling or symmetry breaking
potentials without change.


The scripts
-----------

DMFTSelfConsistencyMesh_spchain.Quanty
    The loop of ../01_Single_Band_Hubbard_Model/DMFTSelfConsistencyMesh.Quanty
    with 2 x 2 matrices in s and p where the one band case has numbers.  The
    lattice Green function, the impurity propagator and the self-energy are on
    one equidistant energy mesh (Method "Mesh").

DMFTSelfConsistencyPoles_spchain.Quanty
    The same loop with the default routes: CalculateG diagonalises H(k) with
    the poles of Sigma embedded, the impurity propagator is a block Lanczos
    chain (NTriFull = 160, cut to NGtilde = 160 and downfolded as a chain), and
    Sigma goes back into the lattice as poles on a grid (SigmaGrid, spacing
    0.5).  Mixing 0.8 as in the one band Poles script.

CompareMeshPoles_spchain.Quanty
    Reads the last iteration of both and draws them together (see 1.2).

CompareU_spchain.Quanty
    The density of states of s and p at U = 0, 4 and 8 on one page (see 1.2).

DMFTSelfConsistencyMesh_spchain_U16HardToConverge.Quanty
    A working copy with everything that was tried at U = 16 (see 1.3).  A
    status block in its header lists what it adds.

Both DMFT scripts print three checks every iteration, which change nothing in
the result:
    cluster at mu = 0   E(N-1) - E(N) and E(N+1) - E(N) of the impurity
                        cluster; both have to be positive, N is then its ground
                        state.  At U = 16 one of them going to zero was the
                        first sign of trouble, one to three iterations before
                        the filling could no longer be met
    spectral weight     the weight of the particle and of the hole part of
                        step (4) against its exact value from psi, and the part
                        of it below zero
    density matrix      of the lattice, of the impurity from psi, and of the
                        impurity from Gtilde (weight below mu); at
                        self-consistency all three agree
and take SigmaStart, a self-energy to start from: read from a file an earlier
run wrote to OutputQData, or made by hand (the atomic Mott limit (U^2/4)/w is
given as an example).


What differs from the one band case
-----------------------------------

The filling, step (0).  The filling asked for (2) is reached for a whole range
of onsite energies because the chain has a gap.  The scripts take the middle
of the range, a shift of +0.375 of both onsite energies, which puts the
chemical potential in the middle of the gap; in a metal the range is a point.

The double counting, step (3a).  dE is one shift on the trace, added to both
orbitals alike, so the number of electrons per site is fixed and their
division over s and p is left to the interaction.  With Usp = U/2 the Hartree
shift is the same on both orbitals (U N/2), so the charge moved from s to p is
dynamic.

The restrictions.  After the rotation of step (3) the cluster has four groups,
each with four spin orbitals: the impurity orbitals (filled at U = 0), their
bath partners (empty), the kept site of the filled chain and the kept site of
the empty chain.  The ground state and the spectra of step (4) use the same
restrictions; a larger space for the excited states put weight on the wrong
side of the chemical potential in a test at U = 16 (E(N-1) fell 0.3 below
E(N)).  They also have to be wide enough for a and q acting on psi, or the
spectra lose weight:

    restrictions (holes imp, electrons partner,        weight lost      N = 8
                  holes filled site, electrons empty site)                 states
    2 holes / 2 electrons over all filled / all empty     about 10 %          849
    3, 3, 1, 1  (used)                                    5e-5 - 1e-3        1589
    3, 3, 2, 2                                            0.15 % (it. 1)     6833

The energy window.  The self-energy has much of its weight about U away from
the bands: [-7-U, 12+U].  The Hubbard peaks of G lie at about +-U/2, but a
window of [-7-U/2, 12+U/2] left up to 23 % of the weight of Sigma outside at
U = 16, on a few widely spaced wing poles that put sharp satellites into G.

Colours: s red, p blue, in G, Sigma and the bands.


1.2 Weakly correlated: U = 4 and U = 8
--------------------------------------

Both methods, 10 iterations each, restrictions 3, 3, 1, 1.  The mesh results
are at a mesh spacing of 0.25 (GammaG 0.4); the mesh script now has 0.5
(GammaG 0.8), which should be about twice as fast and is not tested yet.

Occupations and dE after 10 iterations (electrons per site, both spins):

                         U = 4                         U = 8
                         Mesh           Poles          Mesh           Poles
impurity n_s / n_p       1.1807/0.8193  1.1807/0.8193  1.1294/0.8706  1.1299/0.8701
lattice  n_s / n_p       1.1810/0.8192  1.1811/0.8195  1.1351/0.8647  1.1347/0.8659
double occupation of s   0.2825         0.2825         0.1994         0.2000
dE                       -4.087         -4.050         -8.227         -8.178
E(N-1)-E(N), E(N+1)-E(N)     -          +1.35, +1.05       -          +0.92, +0.93
weight lost in step (4)  5e-5           6e-5           1e-3           1e-3

Without interaction n_s = 1.202.  The two methods agree in the occupations to
about 1e-3.  In all four runs the occupations are stable to 3e-4 from
iteration 4 on.  dE keeps drifting slowly (0.001 - 0.006 per iteration) while the
occupations stay fixed: the impurity filling hardly depends on dE here, so dE
is only weakly determined, and it differs by 0.04 - 0.05 between the methods.

Time (10 iterations):

                         U = 4                         U = 8
                         Mesh           Poles          Mesh           Poles
first iteration          92 s           185 s          104 s          209 s
later iterations         148 - 207 s    182 - 280 s    193 - 247 s    217 - 282 s
10 iterations            27.5 min       36.2 min       34.7 min       39.6 min
of it step (4)           26.5 min       24.4 min       33.4 min       25.6 min
of it the bath (1)       8 s            4.8 min        6 s            7.2 min

In the Poles version the bath function of step (1) costs minutes: the
augmented propagator from the default CalculateG route has many poles before
it is cut to a chain.

Physics.  Both U stay topological band insulators with the inverted orbital
order (p on top at Gamma, s on top at X).  The gap shrinks from about 1.5
(U = 4) to 1.2 (U = 8), charge moves from s to p, and the s band gains
incoherent side bands near -6 and +4.

The results of iteration 10 of the four runs are in this folder:
    OutputQData/G_..._10, Sigma_..._10      io.put files, to read with io.get
                                            or to start from (SigmaStart)
    OutputData/G_..._10.dat, Sigma_..._10.dat   the same as text
and CompareMeshPoles_spchain.Quanty draws from them, in OutputPlots:
    Compare_G_U4, _U8          density of states of s and p, both methods
    Compare_Sigma_U4, _U8      -Im Sigma of s and p, both methods
    Compare_Gamma_U4, _U8      spectral function at Gamma, both methods
    Compare_X_U4, _U8          spectral function at X, both methods
    Band_U4_Mesh, _Poles, Band_U8_Mesh, _Poles   the bands with the self-energy
and CompareU_spchain.Quanty draws Compare_G_U0_U4_U8: the density of states of
s (top) and p (bottom) at U = 0, 4 and 8 (mesh version) on one page.  With U
the quasiparticle peaks of s move towards the chemical potential, the top of
the p band comes down from 5 to 3.3, and side bands grow near -6 and +4 (s)
and -8 and +10 (p).
The density of states and the spectral functions of the two methods lie on top
of each other; the self-energies differ in the details of their peaks away
from the chemical potential, which the lattice hardly feels.  The Poles
self-energy has weight piled up at the lower end of SigmaGrid (-11 at U = 4):
the weight beyond the grid is put on its last point.


1.3 Strongly correlated, not converged: U = 16 and beyond
---------------------------------------------------------

The cost of step (4).  CreateSpectra with Method "Mesh" and d = 1 costs, per
mesh point and per node of the y integral, (bath block 4) x (intermediate
cluster space) x (Krylov space)^2, the Krylov space being NLanczos x 8
operators.  On the first iteration at U = 4 (old restrictions, spacing 0.05):

    NLanczos     5       10      15
    step (4)    31 s    126 s   270 s

Sigma at NLanczos = 5 differs from 15 by 35 % (its main s peak near +3.5 is
split in two), 10 differs from 15 by 6 %; NLanczos = 10 is used.  The cost
grows from iteration to iteration because CreateSpectra extends its mesh, at
the same spacing, to a bound on the spectrum, and that bound grows as Sigma
widens.  It is not set by the window: [-6, 8] (56 points) was not cheaper
than [-23, 28] (204 points).  Limiting Accelerate to one thread does not help.

U = 16, Uss = Upp = 16, Usp = 8.  None of these runs converged:

  1. The tutorial as for U = 4 and 8.  The lattice filling runs away from the
     impurity filling, 2.000 -> 2.011 -> 2.209 in three iterations, and the
     gap at the chemical potential closes.
  2. Ten iterations on a small window, then three on a wide one (70 min).  The
     loop converged to an inconsistent point: lattice 2.74, impurity 2.00.
  3. A logarithmic grid (0, +-0.1, +-0.2, ..., +-25.6, 19 points) with step (4)
     by Lanczos and the hybridisation binned onto the grid (CreateSpectra
     GridPoints; Method "Mesh" takes only an equidistant mesh).  About three
     times faster (4 iterations 3:13 against 9:23); the occupations follow
     nearly the same path.
  4. The lattice filling pinned by a constant added to Sigma.  Works: the
     lattice holds 2.000 every turn and no longer runs away.
  5. With the old restrictions step (4) lost 10 % of the spectral weight, the
     mismatch of 0.08 electrons per spin between psi and Gtilde.
  6. A correction of the ground state energy by the bath tails
     (Brillouin-Wigner, passed as E0 to CreateSpectra): -0.002 to -0.04 with
     the old restrictions, up to -0.4 with 3,3,2,2; it moved no weight across
     the chemical potential.  The last kept sites are nearly full or empty, so
     single excitations of psi into the tails are largely Pauli blocked.
  7. Restrictions 3,3,2,2 everywhere, Mixing 1.0 (27 min): the weight is mostly
     kept and at the end the orbital split of impurity and lattice agrees
     (1.00/1.00), but the loop swings with a period of about four iterations.
  8. Ground state 2,2,1,1, photoemission 3,2,1,1, inverse photoemission
     2,3,1,1, Mixing 0.5 (7.5 min): weight exact, no swings, but E(N-1) of the
     larger photoemission space falls 0.3 below E(N).
  9. 3,3,2,2 with Mixing 0.5 (23 min), and with Mixing 0.25, 16 secant steps
     and dE moved to the middle of the charge gap of the cluster when N is not
     its ground state (19 min): both still swing; the gap centring puts 2.6 -
     2.8 electrons on the impurity against 2.0 in the lattice.
 10. EffectivekBT = 0.1 for the natural orbital split, kBT = 0.001 for the
     fillings (29 min): N - 1 falls below N only once, but the loop still
     swings.
 11. A start from a Mott insulator, Sigma = (U^2/4)/w and dE = -U/2 (26 min):
     the first iteration is a clean Mott insulator (gap about 8, one electron
     per orbital), but the gap closes within six iterations.

Two checks on the bath of a failing iteration show what goes wrong:
  - The impurity filling jumps with dE: 2.063 at dE = -17.7, 2.004 at -17.6,
    and changes by only 0.03 per unit of dE on either side.  The ground state
    of the cluster at fixed N switches; no dE gives exactly 2.
  - When E(N-1) < E(N), the missing electron comes from the bath partner of
    the impurity (1.98 -> 1.02 electrons), not from the impurity (2.000 ->
    1.998).  The natural impurity orbitals belong to the filling N; at other
    fillings holes and electrons spread over the whole cluster.

U = 20, mesh version from the Mott start (Uss = Upp = 20, Usp = 10, spacing
0.25).  The first iteration is a clean Mott insulator: cluster gaps +6.6 and
+7.5, one electron per orbital (1.001/0.999), spectral weight exact (3 min).
In the second iteration E(N+1) falls 0.16 below E(N), 12 % of the particle
weight lies below zero, and the iteration takes 16 min.  Stopped.

U = 32, mesh version from the Mott start with a mesh spacing of 2: wrong in
the first iteration.  The band edges at -+0.875 fall on the mesh point 0, the
lattice filling without interaction reads 2.038 instead of 2, and the
impurity ends with s doubly occupied (1.993/0.045).  A large U needs a grid
that is fine near the chemical potential and coarse far from it; CalculateG
and Downfold take one (EnergyGrid), CreateSpectra with Method "Mesh" does not.


Open
----

  - U >= 16: a converging scheme.  Larger Nval and Ncon are the convergence
    test of a real calculation, not of a tutorial run in real time, but need a
    good start from the fast small calculation.
  - A non-uniform grid for CreateSpectra Method "Mesh".
  - The mesh script at spacing 0.5 (its new default) at U = 4 and 8.
  - A periodic ripple in G_p (period 0.12 - 0.15) seen at a mesh spacing of
    0.05; hidden at the current broadening.


2. The periodic Anderson model on the simple cubic lattice
==========================================================

Not done yet.  The model (HTB.PAMsc, parameters of GenerateG0.Quanty): two
even orbitals per site, a narrow band (epsilon1 = 0, t1 = -0.01) and a wide
one (epsilon2 = 1, t2 = -1), coupled by t12 = -0.2 to the neighbours; only U11
on the narrow band.  Both orbitals are even, so unlike the s-p chain they mix
on a site through t12 and the local G and Sigma have off-diagonal elements.
Planned: DMFTSelfConsistencyMesh_PAMsc.Quanty and
DMFTSelfConsistencyPoles_PAMsc.Quanty, built like the s-p chain scripts.
