[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000867-blue)](https://doi.org/10.82901/nemar.nm000867)

# Neurophysiological Dataset of Stress Resilience During Human-Computer Interaction (prefrontal fNIRS)

This BIDS-NIRS derivative contains only the fNIRS concentration signals from the PhysioNet study by Roy and Nuamah. Participants performed the Multi-Attribute Task Battery-II (MATB-II) under stress.

## Recording inventory

Each of the 35 participants has one continuous SNIRF recording. The 35 recordings total 19.244 hours and have no separate session directories. The files are sampled at 250 Hz, the rate given by the source. The signal itself was updated more slowly: in all 560 channels the values change only about 30 to 50 times per second, and 80 to 88% of the samples repeat the one before.

The authors describe eight prefrontal fNIRS channels measured with a g.tec g.Nautilus fNIRS-32 at 760 and 850 nm. Each source–detector pair contributes two concentration signals, oxygenated haemoglobin (HbO) and deoxygenated haemoglobin (HbR). This gives 16 channels per recording in the SNIRF data, channel tables and NIRS sidecars.

The task label `matb` covers Resting Baseline, Working Baseline, Stress 1, Recovery 1, Stress 2 and Recovery 2.

## Source

- Dataset: Roy, S., & Nuamah, J. (2026). Neurophysiological Dataset of Stress Resilience During Human-Computer Interaction (version 1.0.0). PhysioNet.
- DOI: https://doi.org/10.13026/x3vc-p627
- URL: https://physionet.org/content/neuro-stress-resilience-hci/1.0.0/
- Version converted: 1.0.0

## What is included and what is not

For each of the 35 participants in the release, the conversion uses rows 18–33 of the multimodal table for concentration changes and the last row for event markers. The source authors excluded two additional participants because of missing values.

The original tables, EEG, optical density (rows 2–17), eye tracking, wristband measurements, task performance files and sensor coordinate files remain on PhysioNet. This copy includes no raw light intensities.

## File layout

- `sub-<label>/nirs/`: one folder per participant with the recording (`*_task-matb_nirs.snirf`), its description (`*_nirs.json`), the channel table (`*_channels.tsv`), the events (`*_events.tsv`), the optode table (`*_optodes.tsv`) and the coordinate system file (`*_coordsystem.json`).
- `task-matb_events.json`: description of the event columns and labels.
- `participants.tsv` and `participants.json`: participant table and column descriptions.
- `code/`: conversion code, facts and checks. `derivatives/neuralreport/`: signal quality report.

## Participants

`participants.tsv` has one row per participant with `sex`, `age_range` (5-year bands) and `cd_risc_score` (10-item Connor-Davidson Resilience Scale). The values come from the source table `demographicCDrisk.csv`. The source also gives ethnic background, which is not copied here.

## Conversion

- The released values were written to SNIRF unchanged: no filtering, resampling, cropping or rescaling.
- Channels are SNIRF processed data (dataType 99999, labels HbO and HbR) and BIDS types NIRSCWHBO and NIRSCWHBR.
- The archived converter in `code/` is incomplete. See `code/README` for the missing inputs and limits on reproducing the conversion.

## Facts derived from the data

The converter inferred the following details. The supporting calculations and layout assumptions are in `code/facts.json`.

- Row order (HbO then HbR for each successive pair): the concentration rows are an exact linear combination of the optical-density rows, and the coefficients match the 850 and 760 nm extinction of HbO and HbR.
- Channel pairs: channels 1 to 4 use sources S1 to S4 with detector D1 (right, AF6); channels 5 to 8 use sources S5 to S8 with detector D2 (left, AF5).

## Units

The source does not state the unit of the HbO and HbR values, and the unit could not be verified from the release. `*_channels.tsv` therefore gives n/a and the SNIRF files have no `dataUnit` field. Absolute amplitudes should be interpreted only if the unit can be established independently.

## Events

The event tables contain 179 markers from the last row of the source tables. The published phase order and depositor notes guide the interpretation of these unlabelled markers. The interval before `working_baseline` represents Resting Baseline. Durations are recorded as `n/a`.

The first four transitions each occur in 35 recordings. The early-ending recording lacks a Recovery 2 marker, leaving 34 such transitions. Five additional markers across four recordings have the label `unassigned_marker`. In one recording without a depositor note, the conversion set aside the first marker because the other five were spaced six minutes apart. The tables preserve irregular intervals.

## Known limitations

- The markers are in `*_events.tsv` only, not in the SNIRF files.
- `*_optodes.tsv` coordinates are n/a. The source has a coordinate file (`fNIRS_frontal.xyz`) that was not converted.
- Every recording starts with 24 to 44 zero-valued samples (0.10 to 0.18 seconds), kept as converted.
- Recording lengths range from 1260.66 to 2125.89 seconds.

## Quality report

`derivatives/neuralreport/` holds an automated signal quality report. `code/qc/` contains historical checks from before phase markers were added and the inferred concentration unit was withdrawn.

## Licence

ODbL-1.0, the licence stated by the PhysioNet record. See `LICENSE`.

## Ethics

From the PhysioNet ethics statement

> This study was approved by the Institutional Review Board at Oklahoma State University (IRB-23-326) and conducted in accordance with the Declaration of Helsinki ethical guidelines. All participants provided written informed consent before participation and were informed of their right to withdraw at any time without consequences.

## Citation

Please cite the PhysioNet release above.
