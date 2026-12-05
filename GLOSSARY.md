# Glossary

Domain terms for the Strata Bohemica museum.

**Epoch**
One time slice the museum shows, with its own village, homesteads, crafts and models (`museum/data/periods/<epoch>.json`). The epoch switch offers the epochs in `museum/data/periods/index.json`; the default is the Late Bronze Age. A scene label ("around 1100 BCE") is one moment, not a span of centuries.
In data and code an epoch is a "period" (`museum/data/periods/`); both words mean the same thing.

**Transition**
The animated move from one epoch to another (`museum/core/epoch.gd`): a pure function of (from, to, progress, seed).

**Village**
The whole settlement of one epoch: houses, fields, paths, water, trees. Our reconstruction, not a plan of the site.

**Homestead**
One working unit of the village: a house with its workplace and sleeping place, in which one craft is practised. Ids are per epoch (Late Bronze Age: `hs-01` to `hs-12`).
_Avoid_: "house" for the unit as a whole.

**House**
The building inside a homestead. In the Late Bronze Age there are two types: **type A** (about 15 × 5.5 m, three rooms) and **type B** (about 8.5 × 5 m, one room). Both are reconstructions, not plans of the Březnice houses.
_Avoid_: "homestead" for the building alone.

**Craft**
A skill practised in a homestead, such as ploughing, grinding, weaving or threshing. Each craft has its own card of evidence and sources (`museum/data/crafts/<epoch>/`).

**Evidence class**
The label on a claim about the reconstruction: **E** (attested), **R** (reconstruction after other sites), **F** (our own choice, no direct source). Labels change only when the cited source has been read.

**Asset**
A model package from the studio (`assets/<ID>/<rev>/`: GLBs, `asset.json`, `PROVENANCE.md`). **Anchor**: a named empty node in a GLB where a person stands, holds or works.

Late Bronze Age: each homestead is exactly one village house (1:1, 12 and 12). Craft names match after normalising short ids (`cook` to `cooking`, `plough` to `ploughing`). `hs-11` has no craft in its record and is matched to the village house with craft `pot` (inferred, not stated in the data).
