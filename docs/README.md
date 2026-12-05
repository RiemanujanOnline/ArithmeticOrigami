# Arithmetic Origami · Śūnya Conjecture

**Sambuddha Sarkar** · https://riemanujan.com

Arithmetic Origami is exact arithmetic derived from [0; *z*] = 1/*z*, in pure Integers (ℤ) and Rationals (ℚ). This record holds *Origami Arithmetica*, a three-page Gazette, with the Lean 4 proofs of its statements, the Foldcyclopedia's public entries and their term tables. 48 parameters and observables of the Standard Model and ΛCDM: 47 numerically computed, each an exact rational inside its measured 1σ interval. Nothing fitted. Selected by today's measurement; tested by the next.

## Contents

- `menu_tasting.pdf`: the opening, Riemanujan's Thanksgiving Tasting Menu.
- `gazette.pdf`: page 1, front page.
- `free_parameters.pdf`: page 2, Standard Model.
- `bigbang_fold.pdf`: page 3, ΛCDM and the Big Bang.
- `foldcyclopedia.pdf`: Foldcyclopedia, public entries.
- The live pages: https://gazette.riemanujan.com
- `lean/`: Lean 4 proofs, ten files in `lean/OrigamiArithmetica/`, each built on the ones before; the two numbers in a name are its depth from `0_0_Sunya.lean` and its branch (0 the trunk), so the names sorted give the build order: `0_0_Sunya.lean` (page 1: Axiom Ś first, as one structure: the given and two letters, with no number, and its three proved models; then the letters' action on a pair, which the later files compute with); `1_1_Nucleons.lean`, `1_2_Twistor.lean`, `1_3_Alkanes.lean` and `2_1_Electrons.lean` (the proofs behind the PDFs' nucleus, twistor, alkane and electron lines; in the nucleus, twistor and electron files, the J-fraction's rows and terms are computed by the axiom's steps from 0 = J̇(1/0); in `1_3_Alkanes.lean`, a free bond closes by the crease, 0 = J̇(1/0)); `1_4_FirstFoldCurvature.lean` (the first fold's form, defined by the pair action: Ricci = 0, Kretschmann scalar 48/r⁶); `3_0_Foldcyclopedia.lean` (the Foldcyclopedia: its operations; its objects, each defined as its step's fold of its parents from the axiom's unit, the sequence's published terms beside it and compared last; Euclid's division on the crease, keeping every remainder, each public entry under its ॐ address with its Hankel zeros, each fold stated as arithmetic on its parents' terms, and the hypergraph that joins the objects; Catalan's division from the empty tail 1/0, each step the axiom's word, keeps every remainder for every k, with its coefficients in closed form); `4_0_EveryLength.lean` (each of the Foldcyclopedia's statements on a list's first terms that has a law at every length, under its own name and proved from that law: the root is page 1's unit read as a series, every transformation step is stated on objects derived from it, each Hankel zero is an order the division's word skips, each object is its word acting on 0/1 and 1/0, and on 40 terms Catalan's series is the Catalan list the axiom's unit unfolds); `5_0_FreeParameters.lean` (page 2, each row's 1σ window stated as the row's formula on its printed value and uncertainty, each row's lock derived from that window by the fraction tree's descent and proved the least fraction inside, each spinor by Hermite–Serret's descent, each row's letters stated as the axiom's word on the given 1/0, with its β block: the one-loop slopes of QCD and QED, on A₂'s Cartan matrix 2 − J̇; and α at M_Z, on shell and MS-bar: the letters that the running's interval decides, the interval computed in the file from its named measured inputs by three continued fractions on the list's own letters, whose truncations lie between two consecutive ones at every depth, as `0_0_Sunya.lean` proves; `CLAIMS.md` says what stays a reading); `6_0_BigBang.lean` (page 3). Each of `gazette.pdf`, `free_parameters.pdf`, `bigbang_fold.pdf` and `foldcyclopedia.pdf` carries its own proof here: `0_0_Sunya.lean`, `5_0_FreeParameters.lean`, `6_0_BigBang.lean`, and `3_0_Foldcyclopedia.lean` with `4_0_EveryLength.lean`, in that order.
- `tables.zip`: term tables, one file a sequence, one line "n a(n)". The git repository holds none; each table is at `https://bfiles.riemanujan.com/<file name>`.
- `data/digits/`: each candidate's digits.
- `GLOSSARY.md`: every word defined. `CLAIMS.md`: every claim with its file and check.
- `SHA256SUMS`: every file.

## Checking

1. `shasum -a 256 -c SHA256SUMS`. Every line should print `OK`.
2. `unzip tables.zip && shasum -a 256 -c tables.SHA256SUMS`. Every line should print `OK`.
3. In `lean/` (Lean 4.34.1, Mathlib v4.34.1): `lake exe cache get`, then `lake build`. The output is the axiom report alone, 2,183 lines: 2,055 theorems, no statement written twice, and 128 aliases. An alias is one line naming a theorem again where a reader looks for it (a public row's address in `3_0_Foldcyclopedia.lean` or `4_0_EveryLength.lean`, a second address of the same object, a page's own file, a section that cites another); its statement stands once, in its own file. An error is a false statement. `3_0_Foldcyclopedia.lean`'s check takes about 6 minutes and peaks near 5 GB of memory (each check of a statement about a chain object recomputes that object from the unit); `4_0_EveryLength.lean`'s takes about 3 minutes and peaks near 3 GB. `grep -r sorry OrigamiArithmetica` should return no results.

## Scope

A Lean check shows that stated numbers follow from stated definitions. A definition read as a physical thing is a reading, marked as one on every page.

## Citing

Cite the DOI on this record's page; the concept DOI there resolves to the latest version. Sequence identifiers (A000012 and the like) are cross-references to the OEIS.

## Licence

CC BY-SA 4.0 for the files of this record. The Lean files also stand under the Apache License 2.0 (`LICENSE`, `NOTICE` at the git repository's root). Copyright and licence cover the files, never the mathematics they state.

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
