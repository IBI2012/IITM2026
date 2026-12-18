# IITM2026

Python basics for image analysis.

## Setup

### OPTION 1: PIXI

The environment is managed with [pixi](https://pixi.sh) and works on Windows, Linux, and macOS (Intel and Apple Silicon).

1. You will need to install [git](https://git-scm.com/install/). Choose the right one for your operating system.

2. Once git is installed, open a terminal. In Windows, you can press Start Button and type `PowerShell` to get access to a `terminal`. Type `git` and then press Enter to verify git is installed.

3. Once you are in your terminal, you can install pixi using the following commands:
   - **Windows:** `winget install prefix-dev.pixi`
   - **macOS / Linux:** `curl -fsSL https://pixi.sh/install.sh | sh`
   Restart the terminal after installing pixi.

4. Clone this repository and install the environment:

   ```bash
   git clone https://github.com/IBI2012/IITM2026.git
   ```
   ```bash
   cd IITM2026
   ```
   ```bash
   pixi install --all
   ```
   `--all` also installs the separate `tracks` environment used for the tracking notebook on Friday.

5. Before each session, get the latest version. In the `IITM2026` folder:

   ```bash
   git pull
   ```
   If git says that your local changes would be overwritten, save a copy of your notebook under another name and ask us for help.

6. Start JupyterLab:

   ```bash
   pixi run jupyter lab
   ```
   This will launch jupyter lab in your browser.
   Once you are in jupyter lab, open the notebooks in the `notebooks` folder

   For the tracking notebook (Friday), start it with this instead:

   ```bash
   pixi run -e tracks jupyter lab
   ```

### OPTION 2: CONDA (IF PIXI DOES NOT WORK)

Use this only if pixi gives you trouble. You still need git and the `IITM2026` folder (steps 1, 2 and the `git clone` line of step 4 above).

1. Install conda. If you do not have it yet, install [Miniforge](https://conda-forge.org/download/). If you already have Anaconda or Miniconda, you can use that.

2. Open a terminal:
   - **Windows:** press the Start button, type `Miniforge Prompt` (or `Anaconda Prompt` if you have Anaconda) and open it.
   - **macOS / Linux:** open the Terminal app.

   If you already had Anaconda or Miniconda, update conda first, or the install can take very long:

   ```bash
   conda update -n base conda
   ```

3. Go into the `IITM2026` folder. If you cloned it in your home folder, type:

   ```bash
   cd IITM2026
   ```
   If it is somewhere else, give the full path, for example `cd C:\Users\yourname\Documents\IITM2026` on Windows or `cd ~/Documents/IITM2026` on macOS. Then type `dir` (Windows) or `ls` (macOS / Linux) and press Enter: you should see `environment.yml` in the list.

4. Still in the `IITM2026` folder, create the two environments. Each one takes several minutes to install:

   ```bash
   conda env create -f environment.yml
   ```

   If you want to run the tracking notebook, install the following environment.

   ```bash
   conda env create -f environment-tracks.yml
   ```

5. Start JupyterLab. Every time: open the terminal (step 2), go into the `IITM2026` folder (step 3), then type:

   ```bash
   cd IITM2026
   ```

   ```bash
   conda activate iitm2026
   ```
   ```bash
   jupyter lab
   ```
   For the tracking notebook (Friday), type `conda activate iitm2026-tracks` instead of `conda activate iitm2026`.

When using conda, if notebooks say `pixi run jupyter lab`, use  step 5 from conda above instead.

## Notebooks

| Notebook | Topics |
|---|---|
| [01_python_basics](notebooks/01_python_basics.ipynb) | Variables, strings, lists, dictionaries, loops, functions, modules, errors, NumPy arrays |
| [02_image_analysis_basics](notebooks/02_image_analysis_basics.ipynb) | Loading and displaying images, data types, contrast, filtering, thresholding, morphology, labelling, measurement, saving results |
| [02_image_analysis_workshop_18_Dec_2026](notebooks/02_image_analysis_workshop_18_Dec_2026.ipynb) | The notebook we used on the day (18 Dec 2026) to walk through the concepts of notebook 02 together, with comments and outputs: opening an image with bioio, pixel size, histogram, cropping, Gaussian and median filters, Otsu thresholding |
| [03_batch_processing_optional](notebooks/03_batch_processing_optional.ipynb) (optional) | Running the workflow on a folder of images, one results table and a summary, comparing threshold methods, Z-stack max projection |
| [04_tracking_celltrackscolab](notebooks/04_tracking_celltrackscolab.ipynb) | Friday: looking at tracks from TrackMate and comparing two groups, with CellTracksColab. Start it with `pixi run -e tracks jupyter lab` |
| [05_napari](notebooks/05_napari.ipynb) | Viewing the workflow as layers in napari, measurements on hover, fixing labels by hand, multichannel and 3D images, tracks from TrackMate, plugins |

## Data

The example images are on Zenodo: **[Link](https://zenodo.org/records/25324183)**

Download them and put them in the `data` folder of this repository. Unzip `nuclei.zip` inside `data`, so that you have `IITM2026/data/nuclei/`, `IITM2026/data/hela-cells.tif` and so on. The notebooks look for the images there.

Sources and licences for each image are listed on the Zenodo page.

### Before Friday (tracking)

Please do this before the session, as the installation is slow when everyone starts at once.

1. Update the repository and install both environments. In the `IITM2026` folder:

   ```bash
   git pull
   ```
   ```bash
   pixi install --all
   ```

2. Check that these two files are in the `data` folder (they come with `git pull`):
   - `tcells_movie_crop.tif`: the movie we track in Fiji
   - `2_CellTracksColab_input.zip`: the tracks for notebook 04. Leave it zipped

3. Open [Fiji](https://fiji.sc) and check that *Plugins > Tracking > TrackMate* is there.

### Tracking links and credits

Notebook 04 is a small summary for the workshop. The full version and tutorials are here:

- [CellTracksColab](https://github.com/CellMigrationLab/CellTracksColab): [full notebook](https://github.com/CellMigrationLab/CellTracksColab/blob/main/notebooks/CellTracksColab_TrackMate/CellTracksColab_TrackMate.ipynb), [open it in Google Colab](https://colab.research.google.com/github/CellMigrationLab/CellTracksColab/blob/main/notebooks/CellTracksColab_TrackMate/CellTracksColab_TrackMate.ipynb), [guide](https://github.com/CellMigrationLab/CellTracksColab/wiki/The-TrackMate-notebook)
- [I2K 2024 workshop](https://github.com/CellMigrationLab/I2K_2024) with the same data, and a video
- [TrackMate tutorials](https://imagej.net/plugins/trackmate/)

Please cite these if you use them:

- CellTracksColab: Gómez-de-Mariscal et al., *PLoS Biology* 2024, [doi:10.1371/journal.pbio.3002740](https://doi.org/10.1371/journal.pbio.3002740). Notebook 04 uses cells from their TrackMate notebook v1.1.10 (MIT License, Copyright (c) 2023 Guillaume Jacquemet).
- TrackMate: Ershov et al., *Nature Methods* 2022, [doi:10.1038/s41592-022-01507-1](https://doi.org/10.1038/s41592-022-01507-1).
- T-cell movie and tracks: Pylvänäinen, *I2K 2024 - Object Tracking and Track Analysis using TrackMate and CellTracksColab*, [doi:10.5281/zenodo.14645477](https://doi.org/10.5281/zenodo.14645477), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). We cropped the movie to 512 x 512 pixels from `image_for_tracking_settings.tif`. For the napari notebook we also cut the tracks of that movie to the same area (`tcells_tracks_crop.csv`). The tracks in the zip file are unchanged.

## Where to go next

Start with one of these:

- New to Python: [Plotting and Programming in Python](https://swcarpentry.github.io/python-novice-gapminder/) (Software Carpentry)
- Image analysis in Python: [Bio-image Analysis Notebooks](https://haesleinhuepf.github.io/BioImageAnalysisNotebooks/intro.html) by Robert Haase, written for biologists. It starts with Python basics and goes on to segmentation, napari and tracking
- The ideas behind image analysis: [Introduction to Bioimage Analysis](https://bioimagebook.github.io/) by Pete Bankhead

More lessons:

- [Image Processing with Python](https://datacarpentry.github.io/image-processing/) (Data Carpentry)
- [Image Analysis for Microscopy](https://carpentries-incubator.github.io/napari-microscopy/), with napari (Carpentries Incubator)

For questions about Fiji, TrackMate or napari, ask on the [image.sc forum](https://forum.image.sc/).
