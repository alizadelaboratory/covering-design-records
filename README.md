# Covering design records

**by Alizade Laboratory SP11** · https://sp11planet.com

A covering design C(v,k,t) is a set of blocks of k points, chosen from v points, such that every t points lie together in at least one block. The aim is to use as few blocks as possible.

| Design | Blocks | Best published before, as far as we could find | Found (UTC) | Page |
|---|---|---|---|---|
| C(46,10,3) | **168** | 169, Ryan Burgess, 27 December 2026 | 29 December 2026 | [record-168](https://sp11planet.com/record-168/) |
| C(62,11,3) | **320** | 321, Ryan Burgess, 27 December 2026 | 29 December 2026 | [record-320](https://sp11planet.com/record-320/) |

These are upper bounds. We do not claim that the numbers are the smallest possible.

## Check it yourself

```
python verify.py designs/46-10-3-b168.txt designs/62-11-3-b320.txt
```

Expected output:

```
C(46,10,3) <= 168: 15180 of 15180 3-sets covered, 0 missing
C(62,11,3) <= 320: 37820 of 37820 3-sets covered, 0 missing
```

Each file in `designs` holds one block in each line, points are numbered from 1.

## How they were found

We started from the designs with 169 and 321 blocks published by Ryan Burgess in [YourAverageJ0e/Covering-design-records](https://github.com/YourAverageJ0e/Covering-design-records), which build on earlier work by others, among them Franco Atzeni. One block was removed, and a local search swapped single points to close the gaps: it takes a triple that never meets, finds a block that already holds two of its points, and brings in the third. 131 of our 168 blocks and 132 of our 320 blocks are unchanged from the starting designs.

If you know an earlier design with the same number of blocks or fewer, please open an issue and we will correct this page.

## Licence

The designs, this text and `verify.py` are published under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The starting designs by Ryan Burgess are also under CC BY 4.0; we changed them as described above.
