# Covering designs and sequence covering arrays

**by Alizade Laboratory SP11** · https://sp11planet.com

New upper bounds for two problems, with every design and array in full and two short programs that check them.

Every comparison below is with the best value **we could find** on 30 December 2026. We do not claim that our numbers are the smallest possible.

The same files are archived on Zenodo: [doi.org/10.5281/zenodo.25780441](https://doi.org/10.5281/zenodo.25780441).

## 1. Sequence covering arrays

SCA(N; t, n) is a list of N orders of n events in which any t events appear in every possible order. It is used to test systems where the order of events matters. Fewer rows are better.

| t | n | Our N | Best published before |
|---|---|---|---|
| 4 | 8 | **36** | 39 |
| 4 | 9 | **40** | 43 |
| 4 | 12 | **48** | 52 |
| 4 | 13 | **52** | 55 |
| 4 | 14 | **57** | 58 |
| 4 | 17 | **64** | 66 |
| 4 | 18 | **68** | 69 |
| 4 | 24 | **82** | 83 |
| 4 | 31 | **93** | 95 |
| 4 | 32 | **96** | 97 |
| 4 | 33 | **96** | 98 |
| 5 | 8 | **192** | 203 |
| 5 | 9 | **231** | 240 |
| 5 | 10 | **272** | 279 |
| 5 | 11 | **308** | 315 |
| 5 | 12 | **336** | 343 |
| 5 | 13 | **364** | 373 |
| 5 | 15 | **416** | 425 |

An array for n events also works for fewer events, so SCA(48; 4, 12) also gives 48 for n = 11, where the best published value was 49. In the same way SCA(96; 4, 32) follows from SCA(96; 4, 33) by leaving out one event, so these two are one result.

The earlier values are the lower of two sources: the [table of J. Torres-Jimenez and co-authors](https://jtjresearch.com/?type=SCA) and the [arrays of M. Al-Hudban](https://doi.org/10.5281/zenodo.25065973). Our arrays were built from scratch: a group of symmetries is chosen, a few rows are searched by simulated annealing, and the symmetries give the rest. In some cases rows were then removed one at a time and the gaps closed by local search.

## 2. Covering designs

A covering design C(v,k,3) is a set of blocks of k points out of v, such that every three points lie together in at least one block. Fewer blocks are better.

| Design | Our blocks | Best published before | Published by |
|---|---|---|---|
| C(62,11,3) | **320** | 321 | Ryan Burgess |
| C(63,11,3) | **326** | 327 | Ryan Burgess |
| C(66,11,3) | **350** | 351 | Ryan Burgess |
| C(75,12,3) | **376** | 377 | Ryan Burgess |
| C(80,14,3) | **320** | 321 | Vadym Korol |
| C(85,12,3) | **568** | 569 | Ryan Burgess and Vadym Korol |
| C(86,12,3) | **581** | 582 | Ryan Burgess and Vadym Korol |
| C(92,12,3) | **708** | 710 | Ryan Burgess |
| C(92,14,3) | **448** | 449 | Vadym Korol |

These designs start from the designs published by Ryan Burgess in [YourAverageJ0e/Covering-design-records](https://github.com/YourAverageJ0e/Covering-design-records) and by Vadym Korol in his [Zenodo archive](https://doi.org/10.5281/zenodo.25654452), which build on earlier work by others, among them Franco Atzeni. One block at a time was removed, and a local search swapped single points until every triple was covered again. Many blocks are unchanged from the starting designs.

## Correction: C(46,10,3)

On 29 December 2026 we listed C(46,10,3) <= 168 as a new best result. **That was wrong.** A design with **166** blocks by kd3625 had been published on [Cairn Commons, claim C-241](https://cairn-commons.com/claims/C-241), on 27 December 2026. We missed it, found it in a later check and verified it. Our design with 168 blocks is a valid covering, but it is not the best known. The file stays here for reference.

## Check it yourself

```
python verify.py designs/*.txt
python verify_sca.py sequence-covering-arrays/*.txt
```

Every line should end with `0 missing`. On Windows, name the files instead of using `*`. In `designs` each line is one block; in `sequence-covering-arrays` each line is one order of the events. Points and events are numbered from 1.

## A proof checked by Lean

For the smallest array, SCA(36; 4, 8), there is also a proof in [Lean](https://lean-lang.org), a language in which the computer checks every step. The file `lean/SCA_4_8_36.lean` proves that there are 36 rows, that every row is an ordering of all 8 events, and that any four events appear in every possible order. It does not prove that 36 is the smallest possible number. We checked it with Lean 4.37.1; no extra libraries are needed:

```
lean lean/SCA_4_8_36.lean
```

If you know an earlier result that is equal or better, please open an issue and we will correct this page.

## Licence

The designs, arrays, this text and the programs are published under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The starting designs by Ryan Burgess and Vadym Korol are also under CC BY 4.0; we changed them as described above.
