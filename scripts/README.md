# scripts/

- `_make_folders_and_files.sh`: creates `LW###/_step1_process_transcriptome/` and `LW###/_step2_demux/` folders for a
  range of library IDs and copies/renames the matching templates from `demux_scripts/` into each one (substituting the
  `LWxxx` placeholder with the real library ID, e.g. `LW001`). Edit the library ID range and the template filenames at
  the top of the loop before running.
  
- `demux_scripts/`: the canonical, version-controlled copies of the Step 1 and Step 2 template scripts that
  `_make_folders_and_files.sh` copies from. Keep this folder in sync with `_step1_process_transcriptome/` and
  `_step2_demux/` at the repo root.
  
- `batch_submission/`: example SLURM batch-submission loops showing how to submit each step across a range of
  already-created `LW###` library folders (see `_step1_process_transcriptome/` / `_step2_demux/` for the per-library
  job scripts these submit).
