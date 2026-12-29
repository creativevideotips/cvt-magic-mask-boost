# CVT Magic Mask Boost

Fusion macros for DaVinci Resolve Studio that give Magic Mask more pixels to
work with. They crop the part of the frame you care about, scale it up, run
Magic Mask on the enlarged crop, then shrink the mask and put it back in its
original place in the full frame.

From [Creative Video Tips](https://creativevideotips.com), created by Chadwick.
Free to use and share. **Not for sale**: please don't sell these macros or
redistribute them for payment.

![The Setup 1 (4K) node row in the Fusion node editor](images/magic-mask-boost-node-row.webp)

## Video walkthrough

Watch it on YouTube: [Resolve Magic Mask "Boost" Macro](https://youtu.be/R605dINlNYA)

[![Resolve Magic Mask "Boost" Macro on YouTube](https://img.youtube.com/vi/R605dINlNYA/maxresdefault.jpg)](https://youtu.be/R605dINlNYA)

## How it works

Each Setup macro drops one row of nodes inside a labelled underlay:

```
Image -> In (crop box + upscale) -> Magic Mask -> Out (downscale + place back) -> Saver
```

1. **In:** drag the crop box in the viewer around your subject. The box is
   cropped out and scaled up (Lanczos filter).
2. **Magic Mask:** works on the enlarged crop at stock Resolve settings.
3. **Out:** scales the mask back down (Linear filter), puts it back where the
   crop came from on a full-size frame, and outputs an alpha-only mask.
4. **Saver:** writes the result as an EXR sequence (DWAA, level 45).

| Setup | Upscales to | Underlay |
| --- | --- | --- |
| `cvt_MagicMask_1..10_Setup_4K` | 3840 wide (UHD) | teal |

The 10 rows are numbered so you can use several in one comp. Each Out finds
its matching In by number, so keep pairs together (In 2 with Out 2).

## Fusion Studio

The Setups above are for the Fusion page in DaVinci Resolve. For Fusion Studio
there is a separate set of the same 10, with its own installer for macOS.

1. Download `CVTMagicMaskBoostFusionStudio-<version>.pkg` from the latest
   [Release](https://github.com/creativevideotips/cvt-magic-mask-boost/releases/latest),
   run it and restart Fusion Studio.
2. Save your comp, then add Setups from
   **Macros > CVT Magic Mask Boost Fusion Studio**.
3. Before rendering, run **Script > Comp > cvt_magic_mask_fs_name_savers**.

Each Saver then writes, beside the comp,
`prerender/<comp>_saver<N>_vNNN/<comp>_saver<N>_vNNN.0000.exr`. Run the command
again after saving a new comp version. The files are also in `fusion-studio/`.

## Install in DaVinci Resolve

### macOS

1. Download `CVTMagicMaskBoost-Resolve-<version>.pkg` from the latest
   [Release](https://github.com/creativevideotips/cvt-magic-mask-boost/releases/latest).
2. Run it and restart DaVinci Resolve. It installs for the current user and
   removes older versions of these Setups, including the retired 6K one and
   Setups 11 to 60 from earlier releases.

### Windows and Linux, or by hand

1. Download the zip from the latest
   [Release](https://github.com/creativevideotips/cvt-magic-mask-boost/releases/latest).
2. Copy the `cvt_MagicMask_<n>_Setup_*.setting` files into the Fusion Macros
   folder:
   - macOS: `~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Macros/`
   - Windows: `%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Macros\`
   - Linux: `~/.local/share/DaVinciResolve/Fusion/Macros/`
3. When updating, remove the previous version's files first so the Effects
   library doesn't list both. The earlier 6K setup is retired (number 6 is now a
   4K setup), so remove `cvt_MagicMask_6_Setup_6K` too if you have it.
4. Restart DaVinci Resolve.

The files in `parts/` are the In and Out macros on their own. Every Setup
already contains them, so you don't need to install them. They're there if you
want to build your own chain, for example with a different keyer in the middle.

## Where the Saver writes

Nothing to set up. Each Saver writes into the current project's Media Storage:
`ProjectMedia:/VFX/Savers/<Timeline_Source_TimelineIndex>/`.

## Notes

- Magic Mask (and so these macros) needs DaVinci Resolve Studio.
- The Resolve Setups work on the Fusion page only; use the Fusion Studio set
  there.
- Nodes already in a comp keep their old settings after you update the files.
  Add a fresh Setup to get the new version.
- The version is in the file name. Version history is in
  `cvt_MagicMaskBoost_README_vX.YY.txt` and on the
  [Releases](https://github.com/creativevideotips/cvt-magic-mask-boost/releases) page.

## License

[Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/).
You may use, share and adapt these macros with credit to Chadwick / Creative
Video Tips, but not for commercial purposes such as selling them.
