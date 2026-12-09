# Diagnosis (leaf check) — vandana

Check a leaf photo on the phone with the team leaf model and show a report from the sourced causes table.
Figma: 984:5536 / 362:3663 / 362:3701 / 362:3758 / 896:5582 / 595:5336 / 604:5304.

| File | What it is |
|---|---|
| `DiagnosisView.swift` | Diagnosis tab start: search, "Not diagnosed in a while", plants by space, past reports, empty state |
| `DiagnoseFlow.swift` | Camera / photo library → Analysing → Report, or "can't see a leaf clearly" |
| `DiagnosisReportView.swift` | The report: problem, how sure, causes, first steps, when to get help |
| `LeafDiagnoser.swift` | `LeafDiagnoser` protocol + `CoreMLLeafDiagnoser` (Vision, short side 224 + centre crop, no network) |
| `../Model/LeafProblem.swift` | Data model: the model's 14 classes + `LeafCause` rows |
| `../Model/LeafDiagnosis.swift` | Data model: the model's answer (`LeafGuess`, `LeafDiagnosis`, 0.6 "sure" threshold) |
| `../Model/DiagnosisHistory.swift` | Data model: saved reports (`diagnoses.json`, on the phone only) |
| `../Resources/leaf_causes.json` | Causes and steps, made by `tools/import_leaf_causes.py` from `02_Data/Kyari_causes_solutions.csv` |
| `../MLModels/MODEL_SETUP.md` | How to add the 291 MB Core ML model (not in git) |
| `../../tools/leaf_check_swift.swift` | Mac re-check of the same Vision code on the team phone photos |

Uses from the rest of the app: `App/Theme.swift` colours and button styles, `Home/PlantThumb.swift`, `HomeHeaderArt`,
`ProfileButton`, `ShellModel` (Add plant from the empty state), `Model/Garden.swift`, `Model/PlantStore.swift`,
and `Identify/CameraView.swift` with its optional `hint`. The tab is `case .diagnosis: DiagnosisView()` in `App/KyariApp.swift`.

Checked (9 Dec, on the Mac): Simulator build and the full flow with the real model; 88 team phone photos 92.0% top-1,
same answer as the Python Core ML check on 85/88.
