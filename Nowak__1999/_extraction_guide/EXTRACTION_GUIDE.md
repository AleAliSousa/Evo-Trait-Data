# Nowak 1999 complete-extraction guide (Step 1)

Companion to `PLAN_nowak1999_complete_extraction.md`. This guide fixes, once, the
target variable list for extracting Nowak 1999 (Walker's Mammals of the World,
6th ed.) against the datasets the values will check, and tells a builder where
each variable lives in a genus account and what Nowak calls it. The
machine-readable version is `variable_map.csv` in this folder.

> **Plan files (step 50, 16 December 2026).** `PLAN_nowak1999_complete_extraction.md`, named above, and the `FILING_PLAN.md` that 31 Nowak order scripts and READMEs name are in no repository (searched in the public, restricted and sources trees); this guide and `variable_map.csv` stand without them.

> **Where captures are filed (step 48, 15 December 2026).** A capture is verbatim book text: file it in the private repository `Evo-Trait-Data-sources` under `Nowak__1999/_capture_transcriptions/` (Literature Cited pages under `Nowak__1999/_references/`), never in this one, and point the capture tool's output folder there.
> The genus `_snapshot.R` and `_snapshot.csv` are made in the private mirror; this repository holds only their redacted twins (`sha256:` tokens), and the genus reader reads the private snapshot through `evom1_verbatim_file()`.
> `.gitignore` and `_checks/check_no_publisher_files.py` (R11) keep transcriptions out of this repository; the working folders `<genus>/root/` hold unredacted text and are never committed here.

> **Naming decisions (14 December 2026).** The database is **Evo Trait**
> (the repositories are Evo-Trait-Data, Evo-Trait-Data-restricted and
> Evo-Trait-Data-sources). "Evo M1" refers only to the M1 cohort; the
> dataset value is "Evo Trait table" and the cohort key is M1. Mentions
> in this guide that describe the database itself therefore read
> "Evo Trait" — "Evo Trait vocabulary", "the Evo Trait compiled
> dataset". Citations of individual forms as they stand in the existing
> dataset keep the legacy prefix: those forms were called Evo-M1 until
> 14 December 2026, and renaming them here would describe the legacy
> vocabulary wrongly.
>
> **Standard definitions sentence.** The `variable` row of every
> definitions file built from this guide reads: "The Evo Trait
> comparative variable the row states (target-variable list of the
> extraction guide)." — the wording the repository's Step 47 set, so
> new builds match existing rows.

## How the list was built

- **PanTHERIA** — from the held file `pantheria_wr05.csv` (104,306 rows):
  49 published variables = 30 source variables, 4 `_EXT` model-fitted variants,
  15 spatial derivatives. Every one is disposed of below: a target, or an
  explicit "never in Nowak" with the reason.
- **Ernest 2003** — from the held file `ernest_data.csv` (1,440 species):
  9 data fields, all 9 mapped.
- **AnAge** — AnAge itself is not held locally as a standalone dataset. Its
  variable set here is the one the Evo Trait compiled dataset already
  carries: the AnAge build-2009
  item in the compiled dataset (`AnAgebuild2009` public TSV, 4,095 rows),
  whose fields are the published AnAge fields (female/male maturity,
  gestation, weaning, litter size and frequency, interbirth interval, birth /
  weaning / adult weight, growth rate, maximum longevity, IMR, MRDT,
  metabolic rate). Where this guide says "AnAge", it means that field set.
- **Evo Trait vocabulary** (called Evo-M1 until 14 December 2026) — the
  measure forms actually used across the 83 built
  `Nowak__1999` genera on main (1,767 rows, 199 distinct variable strings),
  plus the Evo Trait compiled dataset's variable catalog. The built forms are the
  default names; the guide regularises them where they conflict (see
  "Vocabulary conflicts" at the end).

**31 target variables** result (`variable_map.csv`, target = yes): most are
carried by Nowak at least occasionally; a few (basal metabolic rate, body
temperature) are rare, and activity cycle is carried as a prose category
rather than a number. A further 12 map rows are explicit non-targets —
dataset variables that are derived, modelled or covariates (PanTHERIA's 19
spatial/`_EXT` variables, bundled into 5 rows; AnAge's IMR/MRDT and growth
rate; PanTHERIA's coded diet/habitat variables) — listed so a builder
records their absence deliberately rather than hunting for them.

Every extracted row also carries the plan's Step 3 population-form qualifier
(`wild` / `domestic` / `feral` / `unspecified`, captivity as a separate axis).
That labelling is specified in the plan, not repeated here, but it is part of
what "extracted" means from now on.

## Anatomy of a Nowak genus account — where things live

A genus account runs in a fairly fixed order. Builders should read it in this
order and lift in this order:

1. **Heading and taxonomy** — species list, synonyms, distribution prose.
   No target variables, except that the species list defines the scope of
   pooled statements later in the account.
2. **Morphology / measurements paragraph** — usually the first prose
   paragraph. Carries the measurement set in a stereotyped sentence:
   *"In S. salvanius head-body length is 500–710 mm, tail length is about
   30 mm, shoulder height is 250–300 mm, weight is 6.6–9.7 kg."*
   Body mass, head-body length, tail length, shoulder height, forearm
   length (bats), total length, and teat number ("three pairs of mammae")
   all live here.
3. **Life-history paragraph(s)** — reproduction and development, often
   opening with the breeding season. Carries gestation, litter size,
   litters per year, interbirth interval, weaning age, sexual maturity,
   age at first breeding, estrous cycle, estrus duration, eye opening,
   independence and pouch/nest milestones, and — frequently as the
   account's last factual sentence — longevity.
4. **Ecology / behaviour paragraphs** — habitat, activity, diet, social
   organisation, movements. Carries home range, population density,
   social and population group size, activity cycle (usually stated
   early: "nocturnal", "mainly diurnal"), dispersal, and diet prose.
5. **Tables** — rare in genus accounts; when a table exists it is built
   whole (standing no-partial-tables rule), and its values take the same
   variable names as the prose equivalents.

Pooled statements are the norm, not the exception: Nowak constantly gives a
figure for a named subset of species ("in the other seven species…"), for
one sex, or for the genus as a whole. Standing build rules apply: pooled
multi-species values sit at genus scope with the member species named in
the qualifier; a sentence naming several species jointly is split under
each named species.

## Target variables

### A. Measurements paragraph

**Adult body mass** — PanTHERIA `5-1_AdultBodyMass_g`; Ernest
`Adult_mass_g`; AnAge `Adult_weight_g`; Evo-M1 `AdultBodyMass_kg`
(dominant in builds) / `AdultBodyMass_g`, with `_male_`, `_female_`,
`_mean_male_`, `_mean_female_`, `_max_` forms. Unit follows the printed
value (kg in most large-mammal accounts, g in small ones); never convert
silently. Phrasings: "weight is 40–350 kg", "weighs about 500 g", "males
usually are larger than females" (a relative statement — not a datapoint).

**Head-body length** — PanTHERIA `13-1_AdultHeadBodyLen_mm`; Evo-M1
`HeadBodyLen_mm` (+ `_male_mm`, `_female_mm`, `_mean_mm`). No Ernest or
AnAge counterpart: Ernest and AnAge carry mass only, so every Nowak
head-body length is a value those datasets cannot check — capture it
anyway; PanTHERIA can.

**Tail length** — no counterpart in any of the three datasets. Evo-M1
`TailLen_mm` (+ sex forms), 95 built rows. A Nowak-only capture; it is in
nearly every measurements paragraph ("tail length is about 300 mm",
sometimes "tail 150 mm" in the compressed measurement string).

**Shoulder height** — no dataset counterpart. Evo-M1 `ShoulderHeight_mm`
(25 built rows), ungulates and other large mammals. Macropus builds also
established `StandingHeight_male_m` — order-specific, keep as is.

**Forearm length** — PanTHERIA `8-1_AdultForearmLen_mm` only. No bat
genus has been built yet, so no Evo Trait form exists; coin `ForearmLen_mm`
on the first Chiroptera build and record the coinage. Bat accounts print
forearm length in the measurements string.

**Total length** — Evo-M1 `TotalLen_mm` (2 built rows). Lift as printed
when Nowak gives total length instead of head-body + tail; never derive
head-body length from it.

**Teat number** — PanTHERIA `24-1_TeatNumber`; Evo-M1 `TeatNumber`.
Nowak prints **pairs** of mammae; PanTHERIA counts individual teats.
Rule (Sus precedent): value = pairs × 2, with the printed form preserved
in the qualifier ("usually six pairs"). Phrasings: "there are three pairs
of mammae", "females have four teats" (already individual — no doubling).

### B. Life-history paragraph

**Gestation length** — PanTHERIA `9-1_GestationLen_d`; Ernest
`Gestation_mo`; AnAge `Gestation_Incubation_days`; Evo-M1
`GestationLen_d` (104 built rows) / `_mo` / `_wk` as printed. Phrasings:
"gestation period is 114 days", "pregnancy lasts about 9 months",
"after a gestation of 31–32 days". Marsupials: gestation is the short
uterine phase only; pouch life (`PouchLife_d/_mo/_wk`, established) is a
separate variable — never add them.

**Litter size** — PanTHERIA `15-1_LitterSize`; Ernest `Litter_size`;
AnAge `Litter_Clutch_size`; Evo-M1 `LitterSize` (89 built rows),
`LitterSize_mean` / `LitterSize_max` only when Nowak labels the figure an
average or a maximum. Phrasings: "litter size is 2–4", "one young is
born" (= 1), "usually twins". Embryo counts (`EmbryoCount`, built) are
not litter size.

**Litters per year** — PanTHERIA `16-1_LittersPerYear`; Ernest
`Litters_per_year`; AnAge `Litters_Clutches_per_year`; Evo-M1
`LittersPerYear` (7 built rows). Nowak usually gives a breeding season
instead; lift a rate only when Nowak states one ("two litters a year").
Never derive a rate from season length. `YoungPerYear` (1 built row) is
the fallback when Nowak counts young, not litters.

**Interbirth interval** — PanTHERIA `14-1_InterbirthInterval_d`; AnAge
`Inter_litter_Interbirth_interval_days`; Evo-M1 `InterbirthInterval_d`
/ `_mo` / `_yr`. Ernest has no field. Phrasings: "calves are born at
intervals of 3–5 years", "a female breeds every other year".

**Weaning age** — PanTHERIA `25-1_WeaningAge_d`; Ernest
`Weaning_age_mo`; AnAge `Weaning_days`; Evo-M1 `WeaningAge_d` / `_mo` /
`_wk` / `_yr` as printed. **Lactation rule:** a duration Nowak calls
"lactation" is carried under `WeaningAge_mo` with the printed word
"lactation" in the qualifier (Macaca/Colobus precedent). Do not coin
`Lactation*` measures — see the conflict note at the end. Phrasings:
"weaned at 6 months", "nursed for about a year", "lactation lasts
8 weeks" (→ WeaningAge form, qualifier keeps "lactation").

**Sexual maturity age** — PanTHERIA `23-1_SexualMaturityAge_d` (pooled,
days); AnAge `Female_maturity_days` + `Male_maturity_days`
(sex-specific); Evo-M1 sex-specific forms `SexualMaturityAge_female_*`
and `SexualMaturityAge_male_*` in `_d` / `_mo` / `_yr`, plus pooled
`SexualMaturityAge_mo` / `_yr`. **There is no pooled
`SexualMaturityAge_d` in the Evo Trait vocabulary and none may be coined** — PanTHERIA's
pooled days figure is checked against the sex-specific or pooled mo/yr
rows. Lift sex-specific values whenever Nowak separates the sexes
("females mature at 18 months, males at 2 years"); pool only when Nowak
pools. On year forms, see the conflict note.

**Age at first reproduction / first breeding** — Ernest `AFR_mo`
(female age at first reproduction); Evo-M1 `AgeAtFirstBreeding_mo` /
`AgeAtFirstBreeding_yr` (18 built rows). **Age at first birth** —
PanTHERIA `3-1_AgeatFirstBirth_d`; Evo-M1 `AgeAtFirstBirth_mo` (1 built
row). These are three related but distinct concepts — first reproduction
(Ernest), first breeding (built form), first birth (PanTHERIA). Keep the
measure that matches what Nowak actually states ("first breeds at
3 years" vs "first gives birth at 3 years"); when Nowak's wording is
ambiguous, use AgeAtFirstBreeding and say so in the qualifier. See the
conflict note.

**Maximum longevity** — PanTHERIA `17-1_MaxLongevity_m` (months); Ernest
`Max_lifespan_mo`; AnAge `Maximum_longevity_yrs`; Evo-M1
`MaxLongevity_yr` (49 built rows), `MaxLongevity_yr_mo` (67),
`MaxLongevityCaptive_yr`, `MaxLongevityWild_yr`. `MaxLongevity_yr_mo` is
the as-printed compound form — "a captive specimen lived 21 years and
3 months" — keep it when Nowak prints years and months together; do not
convert to decimal years. Always record captive vs wild as Nowak states
it: AnAge longevity is predominantly captive, and the captive/wild split
(measure form or qualifier, plus the Step 3 captivity axis) is what
makes the cross-check honest. Phrasings: "longevity in captivity is
25 years", "one individual survived 16 years in the wild", "life span
about 12 years".

**Age at eye opening** — PanTHERIA `2-1_AgeatEyeOpening_d` (476 values).
Nowak prints "the eyes open at 10 days" for many altricial young, but no
built genus has used the measure. Coin `AgeAtEyeOpening_d` (PanTHERIA
stem, Evo Trait casing) on first use and record the coinage in the item
README.

**Estrous cycle length** — in none of the three datasets; Evo-M1
`EstrousCycle_d` (57 built rows) / `EstrousCycle_wk`. One of the
largest Nowak-only captures. Phrasings: "estrous cycle is 28 days",
"females come into estrus every 35–40 days", "polyestrous, cycling
every 18 days".

**Estrus duration** — Evo-M1 `EstrusDuration_d` (24) / `EstrusDuration_h`.
"estrus lasts 1–3 days", "receptive for 12 hours". Distinct from cycle
length; `ReceptivePeriod_d` (1 built row) is a synonym risk — prefer
the EstrusDuration forms.

**Dispersal age** — PanTHERIA `7-1_DispersalAge_d` (144 values);
Evo-M1 `DispersalAge_mo` / `DispersalAge_yr` (2 built rows). Ecology or
life-history paragraphs: "young males leave the natal group at about
2 years". Record the sex in the qualifier when Nowak specifies it.
`DispersalDistance_km` is a different variable.

**Independence age** — Evo-M1 `IndependenceAge_mo` / `_wk` / `_yr`
(3 built rows). "young become independent at 6 months". Distinct from
weaning and from the marsupial pouch-departure milestones
(`PermanentPouchDepartureAge_*`, `PouchEmergenceAge_*` — established
order-specific forms, used as they stand).

**Neonate body mass** — PanTHERIA `5-3_NeonateBodyMass_g`; Ernest
`Newborn_mass_g`; AnAge `Birth_weight_g`; Evo-M1 `NeonateBodyMass_kg`
(48 built rows) / `_g`. "at birth the young weigh 60–90 g", "birth
weight about 5 kg".

**Weaning body mass** — PanTHERIA `5-4_WeaningBodyMass_g`; Ernest
`Weaning_mass_g`; AnAge `Weaning_weight_g`; Evo-M1 `WeaningBodyMass_g`
(1 built row). Nowak seldom weighs young at weaning; lift it when
printed and do not treat its absence as noteworthy.

**Neonate head-body length** — PanTHERIA `13-2_NeonateHeadBodyLen_mm`;
Evo-M1 `NeonateBodyLen_mm` (1 built row). Rare in Nowak.

### C. Ecology / behaviour paragraphs

**Home range** — PanTHERIA `22-1_HomeRange_km2` and
`22-2_HomeRange_Indiv_km2`; Evo-M1 forms by printed unit:
`HomeRange_ha` (90 built rows), `HomeRange_km2` (42), and sex-specific
`HomeRange_female_ha` / `HomeRange_male_ha`. The **canonical
sex-specific forms are `HomeRange_female_sqkm` / `HomeRange_male_sqkm`**
— use them when Nowak prints km²; when Nowak prints hectares (the usual
case), the `_ha` forms are correct and the value is not converted.
PanTHERIA's individual home range (22-2) maps to the same forms with an
"individual" qualifier. Phrasings: "home ranges average 15 ha",
"each group occupies about 0.5 sq km", "home range diameter…" (→
`HomeRangeDiameter_m`, built, keep separate). A defended territory is
`TerritorySize_ha`, not a home range.

**Population density** — PanTHERIA `21-1_PopulationDensity_n/km2`;
Evo-M1 `PopulationDensity_n_per_km2` (104 built rows),
`PopulationDensity_n_per_ha`, `_mean_` / `_max_` forms. Phrasings:
"density was estimated at 3.2 per square kilometer", "populations of
10–20 per hectare". **Never bake the locality into the measure name** —
two built rows do this (`…_n_per_ha_Malaysia`, `…_n_per_ha_Thailand`);
locality belongs in the qualifier.

**Social group size** — PanTHERIA `10-2_SocialGrpSize`; Evo-M1
`SocialGroupSize` (135 built rows, the most frequent Nowak variable).
Phrasings: "groups of 5–15", "troops average 40 individuals", "herds of
up to 200". Averages and ranges are separate rows.

**Population group size** — PanTHERIA `10-1_PopulationGrpSize`; Evo-M1
`GroupSize` and the `SocialAggregation_*` forms. The whole local
aggregation — a bat colony, a seal rookery, a migratory concentration —
as distinct from the social group that forages together. Lift when Nowak
counts the aggregation itself ("the colony numbered about 20,000").

**Activity cycle** — PanTHERIA `1-1_ActivityCycle` (coded). Nowak
states it in prose, usually in the first ecology sentence: "nocturnal",
"diurnal", "crepuscular", "active both day and night". Record Nowak's
printed category verbatim (value_as_printed / qualifier); do not invent
a numeric code — the coding is PanTHERIA's and is applied, if at all,
at comparison time.

### D. Kept on the list, but Nowak essentially never carries them

These stay as targets only so the nil is deliberate:

- **Diet breadth** (PanTHERIA `6-1_DietBreadth`) and **trophic level**
  (`6-2_TrophicLevel`) — PanTHERIA counted/coded diet categories from
  prose across many sources. Nowak's diet prose is rich, but a count
  cannot be lifted without re-applying PanTHERIA's scheme; that is a
  Step 6 comparison task, not extraction. Do not coin counts or codes.
- **Habitat breadth** (PanTHERIA `12-1_HabitatBreadth`) — derived by
  PanTHERIA from range/habitat-layer data; nothing in an account
  corresponds.
- **Terrestriality** (PanTHERIA `12-2_Terrestriality`) — PanTHERIA's
  coding of substrate prose. Extract nothing under this variable.
- **Weaning head-body length** (PanTHERIA `13-3_WeaningHeadBodyLen_mm`,
  47 values in all PanTHERIA) — Nowak essentially never prints it.
- **Basal metabolic rate** (PanTHERIA `18-1_BasalMetRate_mLO2hr`; AnAge
  `Metabolic_rate_W`) — a target only in the rare account that cites a
  measured value; lift it then, with the mass at measurement in the
  qualifier. PanTHERIA's `5-2_BasalMetRateMass_g` is that mass — a
  covariate, never extract it as body mass.
- **Growth rate** (AnAge `Growth_rate_per_day`) — AnAge derives it;
  Nowak prints weights at stated ages, which are lifted as the
  age-specific mass variables, never converted to a rate.
- **Body temperature** (Evo-M1 `BodyTemp_C`, 1 built row) — lift only
  explicit body-temperature values; AnAge's `Temperature_K` is a
  metabolic-rate covariate, not this variable.

### E. Non-targets — do not hunt for these

PanTHERIA's 15 spatial derivatives (`26-*` range area/latitude/longitude,
`27-*` human population density, `28-*` precipitation/temperature,
`30-*` AET/PET) are GIS computations over range maps; its 4 `_EXT`
variables are GLM-fitted values for species with no published data. None
is printed in any book. AnAge's `IMR_per_yr` and `MRDT_yrs` are
actuarial fits. All are disposed of in `variable_map.csv` with
target = no. (Nowak's own distribution prose, `AltitudinalRange_m` and
`MaxElevation_m` are real built variables — just different ones.)

## Coining a new measure

A new measure may be coined only when no existing form fits, in this
order of checks:

1. **Search first**: the built Nowak vocabulary (this guide's map), then
   the compiled dataset's variable catalog. Most "new" Nowak quantities
   already have a form somewhere in the 199 built strings.
2. **Follow the grammar**: `Concept[_sex][_stat]_unit` — CamelCase
   concept, sex as `_female` / `_male`, statistic as `_mean` / `_max`
   only when Nowak labels it, unit suffix matching the printed unit
   (`_d`, `_wk`, `_mo`, `_yr`, `_g`, `_kg`, `_mm`, `_ha`, `_sqkm`,
   `_n_per_km2`, …). One concept, one family of forms.
3. **Never coin a pooled form where the vocabulary is sex-specific
   only** — the standing case is sexual maturity: no pooled
   `SexualMaturityAge_d` may be created to match PanTHERIA.
4. **Never bake context into the name**: no locality, specimen,
   population or method suffixes (the Malaysia/Thailand density forms
   are the anti-pattern). Context goes in the qualifier.
5. **Never coin a derived statistic**: a value Nowak does not print
   (a rate from two printed values, a count from prose, a converted
   decimal) is not a datapoint. Conversions belong to the compiled
   dataset's conventions, not to extraction; the printed value and unit
   are what get rows.
6. **Record the coinage** in the item README: the measure, the printed
   phrasing that forced it, and why no existing form fit. Coinages are
   how this guide grows; an unrecorded coinage is an error.

## What a nil return means

For Tier 4 screening (and any genus, once read): a **nil return** means
the whole account was read against this guide and **no printed value
matches any target variable** — not that the account is empty. An
account full of taxonomy, distribution and pelage prose with no
measurement, life-history or ecology figure is a nil return. So is an
account whose only numbers are relative statements ("larger than
*X. minor*"), individual anecdotes (one named specimen's fate), or
values for non-target variables. Nil returns are recorded explicitly
per genus, so "Nowak has nothing for this genus" is always
distinguishable from "not yet looked". A genus with even one target
value is not a nil return, however many other variables are absent —
per-variable absence inside a built item is normal and needs no
annotation.

## Vocabulary conflicts found, and how the guide resolves them

1. **Lactation.** The established rule (Macaca/Colobus precedent) carries
   lactation durations under `WeaningAge_mo` with "lactation" in the
   qualifier. But built items also contain `LactationDuration_mo`
   (7 rows) and `Lactation_mo` (1 row). The guide follows the
   established rule; the built `Lactation*` rows stand as built and are
   flagged here for Michael's call — they were not renamed.
2. **Sexual-maturity year forms.** The Gorilla build coined sex-specific
   year forms (`SexualMaturityAge_female_yr` / `_male_yr`, 15 built rows,
   with 26 more in the pooled `SexualMaturityAge_yr` form) and later
   builds reused them; the
   Ateles build instead converted printed years into month forms. The
   guide lists both families and instructs: keep the unit Nowak prints.
   The underlying inconsistency in the built items is Michael's open
   question, not settled here.
3. **First breeding vs first birth vs first reproduction.**
   `AgeAtFirstBreeding_mo/_yr` (built, 18 rows), `AgeAtFirstBirth_mo`
   (built, 1 row), Ernest's `AFR_mo` and PanTHERIA's
   `AgeatFirstBirth_d` name three distinct concepts with overlapping
   words; one build (Otolemur) recorded that no AgeAtFirstBreeding form
   exists in the wider vocabulary. The guide keeps all three, matched to
   Nowak's wording (Section B). Whether the built AgeAtFirstBreeding
   family should exist at all is Michael's open question.
4. **MaxLongevity_yr_mo.** 67 built rows use this as-printed compound
   form alongside `MaxLongevity_yr` (49). The guide keeps both with a
   bright rule: `_yr_mo` only when Nowak prints years and months
   together; never convert either way.
5. **Home-range units.** Builds defaulted to hectares because Nowak
   prints hectares (`HomeRange_ha`, 90 rows), while the canonical
   sex-specific forms are the `_sqkm` pair. Both stand; the guide's rule
   is unit-as-printed, with `_sqkm` sex-specific forms used when km² is
   printed. No retro-conversion.
6. **Body-mass units.** `AdultBodyMass_kg` (129 rows) vs `_g` forms —
   same rule: unit as printed.
7. **Locality in measure names.** `PopulationDensity_n_per_ha_Malaysia`
   and `_Thailand` (1 row each) bake place into the variable. Kept as
   built; the guide forbids the pattern for new builds (coining rule 4).
8. **Teat-number units.** Built rows carry unit "teats" or "pairs of
   mammae" as printed. The guide normalises the *value* to teats
   (pairs × 2, Sus precedent) with the printed form in the qualifier, so
   Nowak values are comparable to PanTHERIA's counts.
