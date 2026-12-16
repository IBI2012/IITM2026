# IITM2026

Python basics for image analysis.

## Setup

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
   pixi install
   ```

5. Start JupyterLab:

   ```bash
   pixi run jupyter lab
   ```
   This will launch jupyter lab in your browser.
   Once you are in jupyter lab, open the notebooks in the `notebooks` folder

## Notebooks

| Notebook | Topics |
|---|---|
| [01_python_basics](notebooks/01_python_basics.ipynb) | Variables, strings, lists, dictionaries, loops, functions, modules, errors, NumPy arrays |
| [02_image_analysis_basics](notebooks/02_image_analysis_basics.ipynb) | Loading and displaying images, data types, contrast, filtering, thresholding, morphology, labelling, measurement, saving results |
| [03_batch_processing_optional](notebooks/03_batch_processing_optional.ipynb) (optional) | Running the workflow on a folder of images, one results table and a summary, comparing threshold methods, Z-stack max projection |
| [04_napari](notebooks/04_napari.ipynb) | Viewing the workflow as layers in napari, measurements on hover, fixing labels by hand, multichannel and 3D images, tracks from TrackMate, plugins |

## Data

The example images are on Zenodo: **[Link](https://zenodo.org/records/24527947)**

Download them and put them in the `data` folder of this repository. Unzip `nuclei.zip` inside `data`, so that you have `IITM2026/data/nuclei/`, `IITM2026/data/hela-cells.tif` and so on. The notebooks look for the images there.

Sources and licences for each image are listed on the Zenodo page.
