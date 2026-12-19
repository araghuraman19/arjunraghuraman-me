(* About-page visual: three technical disciplines with Mathematical Modeling & Statistics at their
   shared center, pharma training stated above them, and Industrial Technology Platform Leadership
   (making technologies viable and commercial within industrial constraints).

   Usage:
     wolframscript -file content/about/expertise_venn.wl light|dark [outDir] [options...]
   Writes expertise_venn.png (light) or expertise_venn-dark.png (dark) into outDir
   (default: this script's folder).
   Options (any order, after outDir):
     frame    tall layout: leadership frame with its label under the circles (default;
              used on phones)
     wide     landscape layout for desktop: leadership label and caption to the right
              of the circles; writes expertise_venn_wide.png / expertise_venn_wide-dark.png
     four     leadership drawn as a fourth, equal circle (alternative, not used on the site)
     layers   also export the frame/wide layout as separate transparent layers for the
              site's animation, into outDir/venn/: <wide|tall>-<light|dark>-<base|c1|c2|c3|core>.png
              (c1 teal, c2 blue, c3 orange; all share one canvas so they stack exactly)
     details  add one line of specifics under each discipline

   Style: Quantitative Minimalism -- thin lines, flat translucent fills, no
   gradients/shadows; Helvetica; transparent background for either site theme. *)

args = If[ListQ[$ScriptCommandLine], Rest[$ScriptCommandLine], {}];
theme = If[Length[args] >= 1, args[[1]], "light"];
outDir = If[Length[args] >= 2, args[[2]], DirectoryName[$InputFileName]];
opts = Drop[args, UpTo[2]];
layout = Which[MemberQ[opts, "four"], "four", MemberQ[opts, "wide"], "wide", True, "frame"];
exportLayers = MemberQ[opts, "layers"];
showDetails = MemberQ[opts, "details"];
dark = theme === "dark";
suffix = If[dark, "-dark", ""];

(* ---- site palette ---- *)
ink      = RGBColor[If[dark, "#ece9e3", "#232323"]];
inkMuted = RGBColor[If[dark, "#9a988f", "#5c5c58"]];
teal     = RGBColor[If[dark, "#4f9c8c", "#2e7d6e"]];
blue     = RGBColor[If[dark, "#6699ff", "#4a70ba"]];
orange   = RGBColor[If[dark, "#fa8f2b", "#a7601d"]];
bg       = RGBColor[If[dark, "#18191b", "#f7f7f5"]];  (* only used to fill the core *)
font = "Helvetica";
hy = "\:2010";      (* true hyphen; a plain "-" can render as a minus *)
dot = " \[CenterDot] ";
fillOpacity = If[dark, 0.115, 0.085];

title[s_, col_] := Style[s, col, Bold, 19, FontFamily -> font];
detail[s_] := Style[s, inkMuted, 13, FontFamily -> font];
label[pos_, t_, d_, col_] := Text[
   If[showDetails && d =!= None,
    Column[{title[t, col], detail[d]}, Alignment -> Center, Spacings -> 0.35],
    title[t, col]], pos];

disc[c_, r_, col_] := {FaceForm[Directive[col, Opacity[fillOpacity]]],
   EdgeForm[Directive[col, AbsoluteThickness[1.6]]], Disk[c, r]};

(* region shared by all disks: sample each boundary, keep points inside every
   other disk, order by angle about the origin (the region is star-shaped) *)
leadCoreShape[cs_, r_] := Polygon@SortBy[
    Flatten[Table[
      Select[Table[cs[[i]] + r {Cos[t], Sin[t]}, {t, 0., 2 Pi, 2 Pi/2000}],
       Function[p, AllTrue[Delete[cs, i], Norm[p - #] <= r + 10^-9 &]]],
      {i, Length[cs]}], 1],
    ArcTan @@ # &];

coreGraphics[cs_, r_] := {
   FaceForm[bg], EdgeForm[Directive[ink, AbsoluteThickness[1.4]]], leadCoreShape[cs, r],
   Text[Column[{
      Style["Mathematical\nModeling", ink, Bold, 16, FontFamily -> font,
       TextAlignment -> Center, LineSpacing -> {1.15, 0}],
      Style["Statistics", ink, Bold, 16, FontFamily -> font]},
     Alignment -> Center, Spacings -> 1.5], {0, -0.01}]};

leadTitle = "Industrial Technology Platform Leadership";
leadCaption = "I enjoy working across these intersections to make technologies viable and commercial.";
(* desktop only; on phones the page shows this as HTML text under the tall figure *)
storyLines = "Biomacromolecules and catalysis began\nwith my PhD and postdoc. Synthetic\nmacromolecules, reaction engineering\nand scale" <> hy <> "up came with industry. Along\nthe way, I came to see mathematical\nmodeling and statistics as the core, and\nthey matter even more in the age of AI.";

discNames = {
   {"Macromolecules &\nBiomacromolecules", "polyether polyols\nprotein" <> hy <> "targeted design", teal},
   {"Catalysis &\nReaction\nEngineering", "catalysis" <> dot <> "kinetics\nmass & energy transport", blue},
   {"Process Chemistry\n& Scale" <> hy <> "up", "design of experiments\nlab to plant", orange}};

r = 1.;
Switch[layout,

 "frame",
 (* three circles on an equilateral triangle, enclosed by the leadership frame *)
 dd = 1.12;
 centers = {{-dd/2, dd/(2 Sqrt[3])}, {dd/2, dd/(2 Sqrt[3])}, {0, -dd/Sqrt[3]}};
 (* label anchors, kept clear of the neighbouring circles' edges *)
 lobePos = {{-1.02, 0.40}, {1.02, 0.40}, centers[[3]] + {0, -0.40}};
 lobe[i_] := lobePos[[i]];
 xHalf = dd/2 + r + 0.16;
 yTopC = centers[[1, 2]] + r; yBotC = centers[[3, 2]] - r;
 frameTop = yTopC + 0.14; frameBot = yBotC - 0.68;
 (* each circle's layer carries its own label (labels sit in lobes no other circle covers) *)
 discLayers = Table[{disc[centers[[i]], r, discNames[[i, 3]]],
    label[lobe[i], discNames[[i, 1]], discNames[[i, 2]], discNames[[i, 3]]]}, {i, 3}];
 coreLayer = coreGraphics[centers, r];
 (* the frame: everything inside happens within industrial constraints *)
 frameLayer = {
   FaceForm[None], EdgeForm[Directive[inkMuted, AbsoluteThickness[1.2]]],
   Rectangle[{-xHalf, frameBot}, {xHalf, frameTop}, RoundingRadius -> 0.12],
   Text[Style[leadTitle, ink, Bold, 17, FontFamily -> font], {0, frameBot + 0.47}],
   (* the caption is the takeaway on phones: set in the site's teal accent *)
   Text[Style["I enjoy working across these intersections\nto make technologies viable and commercial.",
     teal, 14, FontFamily -> font, TextAlignment -> Center, LineSpacing -> {1.15, 0}],
    {0, frameBot + 0.21}]};
 body = {discLayers, coreLayer, frameLayer};
 xL = -xHalf; xR = xHalf; imgSize = 640; baseName = "expertise_venn"; layerTag = "tall";
 yLine = frameTop + 0.10; yMin = frameBot - 0.03,

 "wide",
 (* landscape: same circles, leadership label and caption in a column to the right *)
 dd = 1.12;
 centers = {{-dd/2, dd/(2 Sqrt[3])}, {dd/2, dd/(2 Sqrt[3])}, {0, -dd/Sqrt[3]}};
 lobePos = {{-1.00, 0.40}, {1.02, 0.40}, centers[[3]] + {0, -0.40}};
 lobe[i_] := lobePos[[i]];
 yTopC = centers[[1, 2]] + r; yBotC = centers[[3, 2]] - r;
 xL = -(dd/2 + r + 0.20); xR = 4.15; xText = 1.95;
 frameTop = yTopC + 0.18; frameBot = yBotC - 0.18;
 discLayers = Table[{disc[centers[[i]], r, discNames[[i, 3]]],
    Text[Style[discNames[[i, 1]], discNames[[i, 3]], Bold, If[i == 1, 17, 18], FontFamily -> font,
      TextAlignment -> Center], lobe[i]]}, {i, 3}];
 coreLayer = coreGraphics[centers, r];
 frameLayer = {
   FaceForm[None], EdgeForm[Directive[inkMuted, AbsoluteThickness[1.2]]],
   Rectangle[{xL, frameBot}, {xR, frameTop}, RoundingRadius -> 0.12],
   Text[Column[{
      Style["Industrial Technology\nPlatform Leadership", ink, Bold, 20, FontFamily -> font,
       TextAlignment -> Left, LineSpacing -> {1.1, 0}],
      Style["I enjoy working across\nthese intersections to\nmake technologies\nviable and commercial.",
       ink, 16, FontFamily -> font, TextAlignment -> Left, LineSpacing -> {1.25, 0}],
      Style[storyLines, inkMuted, 13.5, FontFamily -> font, TextAlignment -> Left,
       LineSpacing -> {1.3, 0}]},
     Alignment -> Left, Spacings -> {0, {0, 1.1, 1.7}}], {xText, (frameTop + frameBot)/2 + 0.02}, {-1, 0}]};
 body = {discLayers, coreLayer, frameLayer};
 imgSize = 960; baseName = "expertise_venn_wide"; layerTag = "wide";
 yLine = frameTop + 0.10; yMin = frameBot - 0.03,

 "four",
 (* four equal circles on a square; all four share the center *)
 a = 0.46;
 centers = {{-a, a}, {a, a}, {a, -a}, {-a, -a}};
 names4 = Append[discNames, {"Program &\nPlatform\nLeadership", None, inkMuted}];
 lobe[i_] := centers[[i]] + 0.50 Normalize[centers[[i]]];
 xHalf = a + r + 0.04;
 body = {
   MapThread[disc[#1, r, #2] &, {centers, names4[[All, 3]]}],
   coreGraphics[centers, r],
   MapIndexed[label[lobe[First[#2]], #1[[1]], #1[[2]], #1[[3]]] &, names4],
   Text[Style["within industrial constraints", inkMuted, 13, FontFamily -> font],
    lobe[4] + {0, -0.36}]};
 xL = -xHalf; xR = xHalf; imgSize = 640; baseName = "expertise_venn";
 yLine = a + r + 0.10; yMin = -a - r - 0.04
 ];

(* ---- pharma training: header above everything ---- *)
header = {
   Text[Style["Trained in Pharmaceutical Sciences", ink, Bold, 17, FontFamily -> font], {(xL + xR)/2, yLine + 0.36}],
   Text[Style["PhD, medicinal chemistry" <> dot <> "drug" <> hy <> "design postdoc",
     inkMuted, 15, FontFamily -> font], {(xL + xR)/2, yLine + 0.19}],
   inkMuted, AbsoluteThickness[1.],
   Line[{{xL, yLine}, {xR, yLine}}]};

g = Graphics[{body, header},
   PlotRange -> {{xL - 0.05, xR + 0.05}, {yMin, yLine + 0.47}},
   ImageSize -> imgSize, Background -> None, ImagePadding -> 4];

file = FileNameJoin[{outDir, baseName <> suffix <> ".png"}];
Export[file, g, ImageResolution -> 200, Background -> None];

(* animation layers: same PlotRange/ImageSize as g, so they stack pixel for pixel *)
If[exportLayers && layout =!= "four",
  layerDir = FileNameJoin[{outDir, "venn"}];
  If[! DirectoryQ[layerDir], CreateDirectory[layerDir]];
  layerParts = <|"base" -> {frameLayer, header}, "c1" -> discLayers[[1]],
    "c2" -> discLayers[[2]], "c3" -> discLayers[[3]], "core" -> coreLayer|>;
  KeyValueMap[
   Export[FileNameJoin[{layerDir,
       layerTag <> "-" <> If[dark, "dark", "light"] <> "-" <> #1 <> ".png"}],
     Graphics[#2, PlotRange -> {{xL - 0.05, xR + 0.05}, {yMin, yLine + 0.47}},
      ImageSize -> imgSize, Background -> None, ImagePadding -> 4],
     ImageResolution -> 200, Background -> None] &, layerParts];
  Print["  layers -> ", layerDir]];
Print["Exported ", theme, " (", layout, If[showDetails, ", details", ""], ") -> ", file];
