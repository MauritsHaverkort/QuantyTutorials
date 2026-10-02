Two band DMFT: the s-p chain on an energy mesh
==============================================

Findings from building DMFTSelfConsistencyMesh_spchain.Quanty, 1 and 2 October
2026.  All timings are wall times on a laptop with a 2.3 GHz quad-core Intel
Core i7 (i7-1068NG7), OpenMP build of Quanty.


The model
---------

A chain with an s and a p orbital per site (LatticeTightBinding.Quanty,
HTB.spchain), with the hopping of GenerateG0.Quanty: epsilon_s = -1,
epsilon_p = 1, sssigma = -1, ppsigma = 2, spsigma = 0.5.  The s band runs from
-3 to 1, the p band from -3 to 5.  At two electrons per site the
non-interacting chain is a topological insulator: the two bands are inverted at
the zone boundary and the s-p hopping opens a gap from -1.25 to 0.5.

Interaction: Uss = Upp = U, Usp = U/2, density-density only.  The bands are
about 8 wide, four times the one band tutorial, so U = 4, 8 and 16 play the
part of U = 1, 2 and 4 there.


The scripts
-----------

DMFTSelfConsistencyMesh_spchain.Quanty
    The tutorial.  It follows ../01_Single_Band_Hubbard_Model/
    DMFTSelfConsistencyMesh.Quanty step by step, with 2 x 2 matrices in s and p
    where the one band case has numbers.  Converges at U = 4 and 8.

DMFTSelfConsistencyMesh_spchain_U16HardToConverge.Quanty
    A working copy with everything that was tried to make U = 16 converge.
    It does not converge yet.  A status block in its header lists what it adds.


What differs from the one band case
-----------------------------------

The filling, step (0).  The filling asked for (2) is reached for a whole range
of onsite energies because the chain has a gap.  The one band bisection would
put the chemical potential 0.03 above the valence band.  The script takes the
middle of the range, a shift of +0.375 of both onsite energies, which puts the
chemical potential in the middle of the gap.  In a metal the range is a point
and nothing changes.

The double counting, step (3a).  dE is one shift on the trace, added to both
orbitals alike, so the number of electrons per site is fixed and their division
over s and p is left to the interaction.  With Usp = U/2 the Hartree shift is
the same on both orbitals (U N/2), so the charge moved from s to p is dynamic.

The restrictions.  After the rotation of step (3) the cluster has four groups:
the impurity orbitals (filled at U = 0), their bath partners (empty), the kept
site of the filled chain and the kept site of the empty chain, each with four
spin orbitals.  The ground state and the spectra of step (4) must use the same
restrictions; a larger space for the excited states puts weight on the wrong
side of the chemical potential (seen, see below).  They also have to be wide
enough for a and q acting on psi, or the spectra lose weight:

    restrictions (holes imp, electrons partner,        weight lost   N = 8 states
                  holes filled site, electrons empty site)
    2 holes / 2 electrons over all filled / all empty     about 10 %       849
    3, 3, 1, 1  (used in the tutorial)                    5e-5 - 1e-3     1589
    3, 3, 2, 2                                            0.15 % (it. 1)  6833

The energy mesh.  The self-energy has much of its weight about U away from the
bands.  With a window of [-6, 8], 63 % of it lay outside, on a few widely
spaced wing poles (the spacing doubles beyond the window), which put sharp
satellites into G.  The window is now [-7-U, 12+U] at a spacing of 0.25 and
holds all but 0.1 - 0.8 % of Sigma.  The plots need GammaG = 0.4, wider than
the spacing, or the poles on the mesh show as a comb.

Colours: s red, p blue, in G, Sigma and the bands (three characters in
CalculateBands and PlotBands).


Results of the tutorial (10 iterations each)
--------------------------------------------

                          U = 4                 U = 8
converged after           about 4 iterations    about 4 iterations
impurity n_s / n_p        1.1807 / 0.8193       1.1294 / 0.8706
lattice  n_s / n_p        1.1810 / 0.8192       1.1351 / 0.8647
dE (iteration 10)         -4.087                -8.227
weight lost in step (4)   5e-5                  1e-3
weight below zero         1e-6                  1e-6
first iteration           92 s                  104 s
later iterations          150 - 207 s           193 - 247 s
10 iterations             27.5 min              34.7 min

Without interaction n_s = 1.202.  Both U stay topological band insulators with
the inverted orbital order (p on top at Gamma, s on top at X); the gap shrinks
from about 1.5 (U = 4) to 1.2 (U = 8) and the s band gains incoherent side
bands near -6 and +4.  At U = 4, dE still drifts by 0.0017 per iteration while
all occupations are constant to 1e-5.

Where the time goes (U = 4, 10 iterations): step (4), the augmented propagator,
26:33 of 27:31.  The lattice Green function, bath, natural orbitals, impurity
ground state and dE together take under 20 s; output and bands about 1 min.


The cost of step (4)
--------------------

CreateSpectra with Method "Mesh" and d = 1 costs, per mesh point and per node
of the y integral, (bath block 4) x (intermediate cluster space) x (Krylov
space)^2, the Krylov space being NLanczos x 8 operators.  Measured on the first
iteration at U = 4 with the old restrictions and a spacing of 0.05:

    NLanczos     5       10      15
    step (4)    31 s    126 s   270 s

Sigma at NLanczos = 5 differs from 15 by 35 % (its main s peak near +3.5 is
split in two); 10 differs from 15 by 6 %.  NLanczos = 10 is used.

The cost grows from iteration to iteration because CreateSpectra extends its
mesh, at the same spacing, to a bound on the spectrum, and that bound grows as
Sigma widens.  It is not set by the window: a run on [-6, 8] (56 points) was
not cheaper than one on [-23, 28] (204 points).  Limiting Accelerate to one
thread (VECLIB_MAXIMUM_THREADS = 1) does not help.


U = 16: what was tried
----------------------

All runs on U = 16, Uss = Upp = 16, Usp = 8.  None converged.

  1. The tutorial as for U = 4 and 8.  The lattice filling runs away from the
     impurity filling, 2.000 -> 2.011 -> 2.209 in three iterations, and the
     gap at the chemical potential closes.

  2. Ten iterations on a small window, then three on a wide one (70 min).  The
     small window was not cheaper (see above).  The loop converged to an
     inconsistent point: lattice 2.74 electrons, impurity 2.00.

  3. A logarithmic grid (0, +-0.1, +-0.2, ..., +-25.6, 19 points) for the first
     iterations, with step (4) by Lanczos and the hybridisation binned onto the
     grid (CreateSpectra GridPoints; Method "Mesh" takes only an equidistant
     mesh).  About three times faster than the equidistant mesh (4 iterations
     3:13 against 9:23) and the occupations follow nearly the same path.

  4. The lattice filling pinned by a constant added to Sigma (step 1a).  Works:
     the lattice holds 2.000 every turn and no longer runs away.

  5. Spectral weight: with the old restrictions step (4) lost 10 % of the
     weight at U = 16.  That, not weight on the wrong side, was the mismatch
     of 0.08 electrons per spin between psi and Gtilde.

  6. A correction of the ground state energy by the bath tails (step 4a,
     Brillouin-Wigner, passed as E0 to CreateSpectra): -0.002 to -0.04 with
     the old restrictions, up to -0.4 with 3,3,2,2; it moved no weight across
     the chemical potential.  The last kept sites are nearly full or empty, so
     single excitations of psi into the tails are largely Pauli blocked.

  7. Restrictions 3,3,2,2 everywhere, Mixing 1.0 (27 min): the weight is
     mostly kept (in some iterations up to 10 % is lost again) and at the end
     the orbital split of impurity and lattice agrees (1.00/1.00), but the
     loop swings with a period of about four iterations.

  8. Ground state 2,2,1,1, photoemission 3,2,1,1, inverse photoemission
     2,3,1,1, Mixing 0.5 (7.5 min): weight exact, no swings, but E(N-1) of the
     larger photoemission space drops 0.3 below E(N): the wrong ground state
     energy expected from a larger space for the excited states.

  9. 3,3,2,2 with Mixing 0.5 (23 min), and with Mixing 0.25, 16 secant steps
     and dE moved to the middle of the charge gap of the cluster when N is not
     its ground state (19 min): both still swing; the gap centring puts 2.6 -
     2.8 electrons on the impurity against 2.0 in the lattice.

 10. EffectivekBT = 0.1 for the natural orbital split, kBT = 0.001 for the
     fillings (29 min): N - 1 drops below N only once instead of every
     iteration, but the loop still swings.

 11. A start from a Mott insulator, Sigma = (U^2/4)/w and dE = -U/2 (26 min):
     the first iteration is a clean Mott insulator (gap about 8, one electron
     per orbital), but the gap closes within six iterations and the swings
     return.

Two checks on the bath of a failing iteration show what goes wrong:

  - The impurity filling jumps with dE: 2.063 at dE = -17.7, 2.004 at -17.6,
    and changes by only 0.03 per unit of dE on either side.  The ground state
    of the cluster at fixed N switches; no dE gives exactly 2, and the secant
    search hops across the jump.

  - When E(N-1) < E(N), the missing electron comes from the bath partner of
    the impurity (1.98 -> 1.02 electrons), not from the impurity (2.000 ->
    1.998).  The natural impurity orbitals belong to the filling N; at other
    fillings holes and electrons spread over the whole cluster.


Open
----

  - U = 16: a converging scheme.  Larger Nval and Ncon are the convergence
    test of a real calculation, not of a tutorial run in real time, but need a
    good start from the fast small calculation.
  - A periodic ripple in G_p (period 0.12 - 0.15) seen at a mesh spacing of
    0.05; hidden at the current GammaG.
  - The Poles version of the s-p chain, and the PAMsc model (both versions).
