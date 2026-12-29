cvt MagicMask Boost - v1.14
Created by Chadwick / Creative Video Tips (https://creativevideotips.com). Free to share, not for resale.

Install: copy only the cvt_MagicMask_<n>_Setup files into
~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Macros/
and restart DaVinci Resolve. Remove the previous version's files from Macros
first, so the Effects library doesn't list both.
The In and Out macros are not installed: each Setup file already contains its
own copy of both. Keep In/Out here as the source files for editing and for
building custom chains (copy one into Macros only when you need it).

Files
- cvt_MagicMaskBoost_In_1..5_v1.00, In_6_v1.02  (not installed) Crop box + upscale (STEP 1). Upscale filter defaults to Lanczos.
- cvt_MagicMaskBoost_Out_1..5_v1.00, Out_6_v1.01  (not installed) Downscale + place back + alpha-only bitmap (STEP 2). Downscale filter defaults to Linear.
- cvt_MagicMask_1..10_Setup_4K_v1.09 Drops In -> Magic Mask -> Out -> Saver in a row at defaults,
                                     inside a teal underlay labelled MagicMaskBoost_1..10_4K.
All setups upscale to 3840 wide (UHD). In/Out source files exist for pairs 1-6.

Notes
- For the Fusion page in DaVinci Resolve only; not for Fusion Studio.
- Each Saver writes to the current project's Media Storage, with nothing to set up:
  ProjectMedia:/VFX/Savers/<Timeline_Source_TimelineIndex>/..._saver<n>/..._saver<n>..exr
- Magic Mask node in the Setup files uses stock Resolve defaults (Faster, Use Legacy Magic Mask off).
- Existing nodes in a comp keep their old definitions; add fresh copies after updating files.
- The version is in the file name only. The nodes keep their names
  (cvt_MagicMaskBoost_In_1 etc.), so each Out still finds its In.

Changelog
v1.00: first versioned release; same macros as the 2026-10-15 backup, renamed
       with the version number.
v1.01: Setup macros only - each row now sits in a teal MagicMaskBoost_<n>
       underlay so it's clear which nodes belong together. In/Out stay v1.00.
v1.02: Setup macros only - the nodes now sit on the underlay's centre line
       instead of along its top edge.
v1.03: install change only - just the Setup macros go in Fusion/Macros. The
       separate In/Out macros are no longer installed, since every Setup
       already includes them. No macro files changed.
v1.04: pair 6 only - In_6 (v1.01) and Setup_6 (v1.03) now upscale to 6K
       (6144 wide) instead of 8K (7680 wide). Pairs 1-5 and Out_6 unchanged.
v1.05: pair 6 only - Setup_6 is renamed cvt_MagicMask_6_Setup_6K (v1.04) and
       its underlay is now navy, labelled MagicMaskBoost_6_6K, so the 6K row
       is easy to tell apart from the teal UHD rows.
v1.06: Setups 1-5 are renamed cvt_MagicMask_<n>_Setup_4K (v1.03) and their
       underlays are labelled MagicMaskBoost_<n>_4K, matching the 6K naming
       of pair 6. "4K" here means UHD, 3840 wide. Nodes and settings unchanged.
v1.07: Setups 1-6 are now v1.05. The Saver writes to ProjectMedia:/VFX/Savers/
       (the project's Media Storage), so no Fusion path map entry is needed.
       The folder name is now Timeline_Source_TimelineIndex (Clip Name is gone).
       Fusion page in DaVinci Resolve only. Nodes and settings unchanged.
v1.08: Setups 1-6 are now v1.06. The Saver's DWAB compression level is set to 100
       (it was left at the default of 45). Nothing else changed.
v1.09: the 4K Setups now run from 1 to 40 (v1.07). The 6K setup is retired:
       number 6 is now a normal 4K setup, and so are its In/Out sources.
v1.10: the 4K Setups now run from 1 to 60 (v1.08). Nodes and settings unchanged.
v1.11: adds CVT Magic Mask Boost Fusion Studio (v1.00): the 60 setups for
       Fusion Studio, a command that names their Savers from the comp name,
       and an installer. The Resolve setups are unchanged.
v1.12: adds a macOS installer for the Resolve setups. It also removes older
       versions, including the retired 6K setup. No macro files changed.
v1.13: the sets are cut down to 10 setups each, for Resolve and for Fusion
       Studio (v1.01). Setups 1 to 10 are unchanged. Comps that already use
       a higher number keep working: the nodes are saved in the comp.
v1.14: Setups 1-10 are now v1.09, and v1.02 for Fusion Studio. The Saver writes
       EXR DWAA level 45 (was DWAB level 100): closer to the original picture and
       faster to write and read. Files are larger. Nothing else changed.
