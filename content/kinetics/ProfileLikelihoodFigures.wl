(* ::Package:: 

 ::Title:: 

Profile likelihood for a saturating first-order response: a one-sided bound

Companion figures for the Kinetics article "Profile likelihood, and when a standard error lies"

 ::Text:: 

The model is y = A (1 - Exp[-k t]), observed only at t = 2 to 5 with sigma = 0.01. By t = 2 the response has

already saturated, so the data carry almost no information about k: every k above roughly 3 predicts the same

plateau. The consequences are worth stating in order.

  1. The least-squares fit lands at k = 19.3 when the truth is 3. The point estimate is arbitrary, not merely

     imprecise, because the sum of squares is flat in that direction.

  2. The Wald confidence interval for k has zero width. The linear approximation reads the local curvature,

     finds it numerically zero, inverts it, and reports perfect precision about a meaningless number.

  3. The profile likelihood recovers the honest answer: k >= 2.61, with no upper bound at all. Lambda falls

     through the threshold on the low side and never returns to it on the high side.

Lambda is n Log[SS_p / SS_min]. The threshold is chi-square with one degree of freedom because sigma is treated

as known here; where sigma is estimated from the fit the reference distribution is F instead, and the script

computes both so the two can be compared. At n = 61 they differ by about 4 percent, which is why the distinction

is easy to miss on a large design and not on a small one.

Figures are exported at 300 dpi in light and dark variants, individually rather than as a composite, so each can

be placed on its own in the article.*)


(* Theme is resolved first, because ClearAll below would otherwise remove it. "light" is the default; "dark"
   matches the website's dark tokens and appends "-dark" to every exported file name. From the command line:
     wolframscript -file ProfileLikelihoodFigures.wl dark
   From a notebook or a running kernel, set profileTheme = "dark" before Get[] on this file. *)

theme = Which[
   Length[$ScriptCommandLine] > 1 && MemberQ[{"light", "dark"}, Last[$ScriptCommandLine]], Last[$ScriptCommandLine],
   StringQ[profileTheme] && MemberQ[{"light", "dark"}, profileTheme], profileTheme,
   True, "light"
   ];

ClearAll[Evaluate[DeleteCases[Names["Global`*"], "theme" | "profileTheme"]]];


(* ::Section:: 

1. Simulated data*)


ATrue = 1.;
kTrue = 3.;
sigma = 0.01;

xs = Range[2, 5, 0.05];
nObs = Length[xs];

SeedRandom[123456];
yobs = Table[
   ATrue*(1 - Exp[-kTrue*t]) + RandomVariate[NormalDistribution[0, sigma]],
   {t, xs}
   ];

data = Transpose[{xs, yobs}];


(* ::Section:: 

2. The full fit, and the Wald interval that lies

 Both parameters free. The optimizer walks k up the flat ridge and stops wherever its tolerance runs out; the
 reported standard error for k is the inverse of a curvature that is numerically zero. *)


nlmFull = NonlinearModelFit[
   data,
   th1*(1 - Exp[-th2*t]),
   {th1, th2},
   t
   ];

{AHat, kHat} = {th1, th2} /. nlmFull["BestFitParameters"];
waldCI = nlmFull["ParameterConfidenceIntervals"];
ssemin = Total[nlmFull["FitResiduals"]^2];

Print["A hat   = ", AHat];
Print["k hat   = ", kHat, "   (true value 3)"];
Print["Wald CI = ", waldCI];
Print["SS min  = ", ssemin];


(* ::Section:: 

3. The profile

 k is fixed on a grid; A is re-optimized at each point. Lambda is referred to its value at the unconstrained
 minimum. *)


gridk = Range[1, 19, 0.1];

lambdaAt[kv_] := Module[{m, e},
   m = NonlinearModelFit[
     data,
     th1*(1 - Exp[-kv*t]),
     {th1},
     t
     ];
   e = m["FitResiduals"];
   nObs*Log[Total[e^2]/ssemin]
   ];

likratio = lambdaAt /@ gridk;

lamInt = Interpolation[
   Transpose[{gridk, likratio}],
   InterpolationOrder -> 3
   ];


(* ::Section:: 

4. The bound, on both calibrations

 chi-square(1) applies when sigma is known. When sigma is estimated from the same fit the correct reference is
 F(1, n - p); comparing Lambda directly against an F critical value mixes two scales. Lambda is converted back to
 an F statistic first, via F = (Exp[Lambda/n] - 1)(n - p). *)


chiCut = InverseCDF[ChiSquareDistribution[1], 0.95];
fCut = InverseCDF[FRatioDistribution[1, nObs - 2], 0.95];

kBoundChi = kk /. FindRoot[lamInt[kk] == chiCut, {kk, 2.6}];

fStat = (Exp[likratio/nObs] - 1) (nObs - 2);
fInt = Interpolation[
   Transpose[{gridk, fStat}],
   InterpolationOrder -> 3
   ];

kBoundF = kk /. FindRoot[fInt[kk] == fCut, {kk, 2.6}];

Print["chi2(1, 0.95)  = ", chiCut, "   ->  k >= ", kBoundChi];
Print["F(1, n-2, .95) = ", fCut, "   ->  k >= ", kBoundF];


(* ::Section:: 

5. Figures

 Palette tokens follow global.css: background #18191b, text #ece9e3, muted #9a988f, grid #2a2b2f on dark. The
 theme itself is resolved at the top of this file. *)


exportDir = Which[
   StringQ[$InputFileName] && $InputFileName =!= "", DirectoryName[$InputFileName],
   $FrontEnd =!= Null && Quiet[StringQ[NotebookDirectory[]]], NotebookDirectory[],
   True, Directory[]
   ];

{bgC, ink, inkMuted, gridC, frameC, guideC, bandC, suffix} = Switch[theme,
   "light", {White, GrayLevel[0.15], GrayLevel[0.45], GrayLevel[0.88], GrayLevel[0.55], GrayLevel[0.35],
     RGBColor[0.93, 0.95, 0.97], ""},
   "dark", {RGBColor["#18191b"], RGBColor["#ece9e3"], RGBColor["#9a988f"], RGBColor["#2a2b2f"], RGBColor["#7f7d75"],
     RGBColor["#9a988f"], RGBColor["#212226"], "-dark"}
   ];

exportFig[name_String, g_] := Export[
   FileNameJoin[{exportDir, StringReplace[name, ".png" -> suffix <> ".png"]}],
   g,
   ImageResolution -> 300,
   Background -> bgC
   ];

(* Data colors, shared with the Arrhenius figures so the section reads as one set. The blue is lightened on dark
   backgrounds, where the original sits at only 4:1 contrast. *)
cBound = RGBColor["#eb6834"];
cFit = RGBColor[If[theme == "dark", "#4a8fe7", "#2a78d6"]];
cTrue = RGBColor["#1baf7a"];

fl[xl_, yl_] := {Style[xl, 12, ink], Style[yl, 12, ink]};

style = {
   Frame -> {{True, False}, {True, False}},
   FrameStyle -> Directive[frameC, AbsoluteThickness[0.8]],
   FrameTicksStyle -> Directive[ink, 11],
   LabelStyle -> Directive[ink, 12, FontFamily -> "Helvetica"],
   GridLinesStyle -> Directive[gridC, AbsoluteThickness[0.6]],
   Background -> bgC,
   ImagePadding -> {{60, 20}, {50, 35}}
   };

key[c_, s_] := Row[{
    Graphics[{c, AbsoluteThickness[2.5], Line[{{0, 0}, {1, 0}}]}, ImageSize -> 22, AspectRatio -> 0.1],
    "  ",
    Style[s, 10, c]
    }];


(* ::Subsection:: 

Fig. 1  Where the information about k actually lives

 Three rate constants that the data cannot tell apart: the profile bound, the truth, and the value the fit
 returned. They separate only inside the shaded band, which is exactly where nothing was measured. *)


fig1 = Show[
   Plot[
    {ATrue (1 - Exp[-kBoundChi t]), ATrue (1 - Exp[-kTrue t]), ATrue (1 - Exp[-kHat t])},
    {t, 0, 5},
    PlotStyle -> {
      Directive[cBound, AbsoluteThickness[1.8]],
      Directive[cTrue, AbsoluteThickness[1.8], Dashing[{6, 4}]],
      Directive[cFit, AbsoluteThickness[1.8], Dashing[{2, 3}]]
      },
    PlotRange -> {{0, 5}, {0, 1.06}},
    Prolog -> {bandC, Rectangle[{0, 0}, {2, 1.06}]},
    FrameLabel -> fl["t", "y"],
    Evaluate[style]
    ],
   ListPlot[
    data,
    PlotStyle -> Directive[ink, PointSize[0.007]]
    ],
   Graphics[{
     Text[Style["the entire rise happens here,\nand is never observed", 11, ink], {1.15, 0.54}],
     Text[Style[Row[{"all ", nObs, " observations lie on the plateau"}], 11, ink], {3.4, 0.90}],
     Inset[
      Column[{
        key[cFit, Row[{"k = ", NumberForm[kHat, {3, 1}], "  (the fit)"}]],
        key[cTrue, "k = 3  (the truth)"],
        key[cBound, Row[{"k = ", NumberForm[kBoundChi, {3, 2}], "  (the bound)"}]]
        }, Spacings -> 0.35],
      {0.18, 0.32},
      {Left, Top}
      ]
     }],
   ImageSize -> 560
   ];

exportFig["Fig1_unobserved_rise.png", fig1];


(* ::Subsection:: 

Fig. 2  The profile, and the bound it gives

 Lambda crosses the threshold once, on the low side. On the high side it decays to zero and stays there, so there
 is no upper bound to report. The fitted value sits far out along the flat portion. *)


yLab = Row[{"\[CapitalLambda](k) = n ln(", Subscript["SS", "p"], " / ", Subscript["SS", "min"], ")"}];
chiLab = Row[{Subsuperscript["\[Chi]", 1, 2], " (0.95) = ", NumberForm[chiCut, {3, 2}]}];

fig2 = Show[
   Plot[
    lamInt[kv],
    {kv, 2., 19.},
    PlotStyle -> Directive[cFit, AbsoluteThickness[2]],
    PlotRange -> {{1.9, 19.9}, {0, 12}},
    GridLines -> {None, {chiCut}},
    FrameLabel -> fl["k", yLab],
    Evaluate[style]
    ],
   Graphics[{
     {cBound, AbsoluteThickness[1.4], Dashing[{5, 4}], Line[{{kBoundChi, 0}, {kBoundChi, chiCut}}]},
     {cBound, PointSize[0.013], Point[{kBoundChi, chiCut}]},
     {ink, PointSize[0.013], Point[{kHat, 0}]},
     Text[Style[chiLab, 11, inkMuted], {15.8, 4.5}],
     Text[Style[Row[{"crosses here:\nk \[GreaterEqual] ", NumberForm[kBoundChi, {3, 2}]}], 11, cBound], {4.3, 7.6}],
     Text[Style["flat from here on \[LongDash] no upper bound", 11, ink], {11.6, 2.4}],
     Text[Style[Row[{"the fit, ", OverHat["k"], " = ", NumberForm[kHat, {3, 1}], ","}], 10, inkMuted], {16.3, 1.25}],
     Text[Style["Wald interval of zero width", 10, inkMuted], {16.3, 0.72}]
     }],
   ImageSize -> 560
   ];

exportFig["Fig2_profile_lambda.png", fig2];

Print["wrote figures for theme: ", theme];
