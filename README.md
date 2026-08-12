# Converter — All-in-one document/image converter (Python + PyQt)

Minimal scaffold providing a PyQt GUI and converter modules.

## Prerequisites
- Python 3.8+
- Tesseract OCR (for OCR features)
- On Windows, `docx2pdf` uses Word; alternatively install LibreOffice for headless conversions.

## Setup
From the project root in PowerShell:
```powershell
.\scripts\setup_venv.ps1
```

Then activate the virtual environment:
```powershell
. .venv\Scripts\Activate.ps1
```

## Install Tesseract on Windows
If Tesseract is not installed already, use `winget`:
```powershell
winget install --id UB-Mannheim.TesseractOCR -e --accept-package-agreements --accept-source-agreements
```

If you install Tesseract manually, make sure `tesseract.exe` is on your PATH or in one of these default locations:
- `C:\Program Files\Tesseract-OCR\tesseract.exe`
- `C:\Program Files (x86)\Tesseract-OCR\tesseract.exe`

## Install dependencies
```powershell
python -m pip install -r requirements.txt
```

## Run the GUI
```powershell
python run.py
```

## Run tests
```powershell
python -m pytest -q
```

## Notes
- This project supports OCR, image resizing, DOCX/Excel conversions, and PDF conversions.
- The `scripts/setup_venv.ps1` script creates `.venv`, installs dependencies, and prepares the environment.
- For OCR to work, Tesseract must be installed and accessible.

Install Python deps:
```bash
pip install -r requirements.txt
```

Run the GUI:
```bash
python run.py
```

Notes
- This scaffold implements image resize and OCR->DOCX/PDF features. Other converters are stubbed for later implementation.
- See `src/` for sources.

## Build an executable (Windows)

You can build a single-file Windows executable using PyInstaller. A helper PowerShell script is provided at `scripts/build_exe.ps1` which installs `pyinstaller` (into the active venv) and builds `run.py`.

From the project root in PowerShell (with your virtualenv activated):

```powershell
.\.venv\Scripts\Activate.ps1
.\scripts\build_exe.ps1
```

Or, if you prefer to install `pyinstaller` manually and run it directly:

```powershell
pip install pyinstaller
pyinstaller --onefile --name Converter run.py
```

After a successful build the executable will be in the `dist\` directory (`dist\Converter.exe`).

A portable installer can be built with NSIS. The installer script is `installer.nsi` and the GitHub Actions workflow `.github/workflows/build_windows_exe.yml` includes a manual `build-installer` job that installs NSIS and produces `dist\Converter-Installer.exe`.

If you have NSIS installed locally, you can build the installer with:

```powershell
choco install nsis -y
makensis installer.nsi
```

This creates `dist\Converter-Installer.exe` that installs `Converter.exe` into Program Files and adds a desktop shortcut.
