# BLUQUORA
### Early Detection. Timely Action. Protected Vision.

BLUQUORA is a MATLAB-based **research prototype** for exploring image-quality assessment and explainable image processing for diabetic-retinopathy (DR) screening workflows. It is designed as an educational starting point for primary-care screening research.

> **Important medical disclaimer:** BLUQUORA is not a medical device and does not diagnose diabetic retinopathy. The current repository contains image-quality checks, preprocessing, and exploratory vessel-candidate visualization only. It does not contain a trained or clinically validated AI model. Results must not be used to make medical decisions. Clinical use requires appropriate datasets, expert annotation, validation, regulatory review, and clinician oversight.

## Current features

1. **Image input** – load a retinal fundus image from a local file.
2. **Image-quality assessment** – calculate simple indicators for brightness, contrast, and sharpness, and flag images that may need recapture.
3. **Preprocessing** – extract the green channel, apply contrast-limited adaptive histogram equalization (CLAHE), and reduce noise.
4. **Exploratory vessel visualization** – generate a preliminary vessel-candidate map for visual inspection.
5. **Explainable outputs** – save intermediate images and a quality report so the processing steps can be inspected.

## Repository structure

```text
BLUQUORA/
├── main.m
├── README.md
├── LICENSE
├── .gitignore
├── src/
│   ├── runBluquora.m
│   ├── analyzeFundus.m
│   ├── assessImageQuality.m
│   ├── preprocessFundus.m
│   └── detectVesselCandidates.m
├── data/
│   └── sample_images/
│       └── README.md
├── results/
│   └── README.md
└── tests/
    └── testBluquora.m
```

## Requirements

- MATLAB (R2021a or newer recommended)
- Image Processing Toolbox

The project does not include retinal images. Use images that you are permitted to access and process. Follow the dataset provider's licence and privacy requirements. Do not upload identifiable patient data to a public repository.

## Run the project

1. Download or clone this repository.
2. Open MATLAB.
3. Set MATLAB's Current Folder to the `BLUQUORA` project directory.
4. Run:

```matlab
main
```

5. Select a retinal fundus image when the file picker opens.
6. Inspect the generated figures and the saved output folder.

You can also run the pipeline directly:

```matlab
addpath('src');
results = runBluquora("path/to/your/fundus_image.jpg");
```

## Output

The pipeline creates a timestamped folder inside `results/` containing:
- `original.png` – input image
- `enhanced_green.png` – preprocessed green channel
- `vessel_candidates.png` – exploratory vessel-candidate map
- `quality_report.txt` – quality indicators and recapture suggestion

## How the current pipeline works

```text
Fundus image
    |
    v
Image-quality assessment
    |
    v
Green-channel extraction
    |
    v
CLAHE contrast enhancement + denoising
    |
    v
Exploratory vessel-candidate extraction
    |
    v
Visual outputs + quality report
```

The vessel-candidate map is a classical image-processing result, not a clinical segmentation result. It may contain false positives and missed vessels.

## Planned research development

These are future tasks, not completed features:

- Build and validate a DR grading model using a properly licensed, labelled dataset.
- Add lesion-candidate analysis for microaneurysms, haemorrhages, and hard exudates.
- Explore optic-disc and fovea localization.
- Add model explainability and confidence reporting.
- Evaluate sensitivity, specificity, precision, recall, F1-score, and AUC on patient-separated test data.
- Conduct expert review and appropriate clinical validation before any real-world use.

## Testing

In MATLAB, run:

```matlab
addpath('src');
addpath('tests');
testBluquora
```

## Contributing

Suggestions and educational contributions are welcome. Please do not submit private patient images, credentials, or data without permission.

## Project status

**Prototype / active development.** This repository is a transparent starting implementation. It should not be described as a completed AI diagnostic system.
