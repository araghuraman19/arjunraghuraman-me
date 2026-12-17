(* About-page visual: three technical disciplines with Mathematical Modeling & Statistics at their
   shared center, pharma training stated above them, and Industrial Technology Platform Leadership
   (making technologies viable and commercial within industrial constraints).

   Usage:
     wolframscript -file content/about/expertise_venn.wl light|dark [outDir] [options...]
   Writes expertise_venn.png (light) or expertise_venn-dark.png (dark) into outDir
   (default: this script's folder).
   Options (any order, after outDir):
     frame    leadership drawn as a frame enclosing the three disciplines (default)
     four     leadership drawn as a fourth, equal circle
     details  add one line of specifics under each discipline

   Style: Quantitative Minimalism -- thin lines, flat translucent fills, no
   gradients/shadows; Helvetica; transparent background for either site theme. *)

args = If[ListQ[$ScriptCommandLine], Rest[$ScriptCommandLine], {}];
theme = If[Length[args] >= 1, args[[1]], "light"];
outDir = If[Length[args] >= 2, args[[2]], DirectoryName[$InputFileName]];
opts = Drop[args, UpTo[2]];
layout = If[MemberQ[opts, "four"], "four", "frame"];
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
leadSub = "making technologies viable and commercial";

discNames = {
   {"Catalysis &\nMacromolecules", "Lewis" <> hy <> "acid catalysis\npolyether polyols", teal},
   {"Reaction Kinetics\n& Transport", "kinetics" <> dot <> "mass & energy\nparameter estimation", blue},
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
 frameTop = yTopC + 0.14; frameBot = yBotC - 0.50;
 body = {
   MapThread[disc[#1, r, #2] &, {centers, discNames[[All, 3]]}],
   coreGraphics[centers, r],
   MapIndexed[label[lobe[First[#2]], #1[[1]], #1[[2]], #1[[3]]] &, discNames],
   (* the frame: everything inside happens within industrial constraints *)
   FaceForm[None], EdgeForm[Directive[inkMuted, AbsoluteThickness[1.2]]],
   Rectangle[{-xHalf, frameBot}, {xHalf, frameTop}, RoundingRadius -> 0.12],
   Text[Style[leadTitle, ink, Bold, 17, FontFamily -> font], {0, frameBot + 0.32}],
   Text[Style[leadSub, inkMuted, 14, FontFamily -> font], {0, frameBot + 0.13}]};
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
 yLine = a + r + 0.10; yMin = -a - r - 0.04
 ];

(* ---- pharma training: header above everything ---- *)
header = {
   Text[Style["Trained in Pharmaceutical Sciences", ink, Bold, 17, FontFamily -> font], {0, yLine + 0.36}],
   Text[Style["PhD, medicinal chemistry" <> dot <> "drug" <> hy <> "design postdoc",
     inkMuted, 15, FontFamily -> font], {0, yLine + 0.19}],
   inkMuted, AbsoluteThickness[1.],
   Line[{{-xHalf, yLine}, {xHalf, yLine}}]};

g = Graphics[{body, header},
   PlotRange -> {{-xHalf - 0.05, xHalf + 0.05}, {yMin, yLine + 0.47}},
   ImageSize -> 640, Background -> None, ImagePadding -> 4];

file = FileNameJoin[{outDir, "expertise_venn" <> suffix <> ".png"}];
Export[file, g, ImageResolution -> 200, Background -> None];
Print["Exported ", theme, " (", layout, If[showDetails, ", details", ""], ") -> ", file];
