# G-Code Generator - Build Instructions

## Current Status ✅

Your app is **already built and working!** 
- Located at: `dist/GCode Generator.app`
- Architecture: **ARM64 (Apple Silicon)**
- Built with: **One-file mode** (all dependencies bundled)

## Distribution Options

### Option 1: Use Current ARM64 Build (Recommended ⭐)

**Pros:**
- ✅ Already built and ready to distribute
- ✅ Runs natively on Apple Silicon Macs (M1, M2, M3, M4)
- ✅ Works on Intel Macs via Rosetta 2 translation
- ✅ Includes ALL dependencies (tkinter, tcl/tk, Python)

**Cons:**
- ⚠️ Intel Macs need Rosetta 2 installed (most already have it)
- ⚠️ Slightly slower on Intel Macs (translation overhead)

**How to distribute:**
```bash
# Zip the app
cd dist
zip -r "GCode-Generator-v3.0-ARM64.zip" "GCode Generator.app"
```

---

### Option 2: Build Universal Binary (Intel + Apple Silicon)

**Pros:**
- ✅ Runs natively on BOTH Intel and Apple Silicon
- ✅ No Rosetta 2 needed
- ✅ Best performance on all Macs

**Cons:**
- ⚠️ Requires Python from python.org (not Homebrew)
- ⚠️ Larger file size (~2x)

**Steps:**

1. **Download Universal Python:**
   - Go to: https://www.python.org/downloads/
   - Download the **macOS universal installer** (not Homebrew!)
   - Install it (will install to `/Library/Frameworks/Python.framework/`)

2. **Build Universal App:**
   ```bash
   cd /Users/ariellewolter/Desktop/the_final_g-code/the_final_g_code
   ./build_universal.sh
   ```

3. **Verify it's universal:**
   ```bash
   file "dist/GCode Generator.app/Contents/MacOS/GCode Generator"
   # Should show: Mach-O universal binary with 2 architectures
   ```

---

## Windows Build 🪟

### Option 1: Build on Windows without Admin (Recommended for Work Machines) ⭐

**Best for:** Windows machines where you don't have admin access

**Steps:**

1. **Install Python (user-space, no admin needed):**
   - Install Python from the **Microsoft Store** (often allowed without admin)
   - Or use an existing Python your organization provides

2. **Create a virtual environment in a writable folder:**
   ```cmd
   cd %USERPROFILE%\Documents
   mkdir gcode_build
   cd gcode_build
   py -m venv .venv
   .venv\Scripts\activate
   ```

3. **Copy project files to the build folder:**
   ```cmd
   REM Copy all project files to gcode_build folder
   ```

4. **Build using the user-space script:**
   ```cmd
   build_windows_user_space.bat
   ```
   
   **Or manually:**
   ```cmd
   python -m venv .venv
   .venv\Scripts\activate
   python -m pip install --upgrade pip
   pip install -r requirements.txt
   pip install pyinstaller
   build_windows.bat
   ```

5. **Find your executable:**
   - Location: `dist\GCode Generator.exe`
   - This is a standalone executable (no Python needed on target machines)

**Note:** If your org blocks pip or running unsigned executables, this may fail—but it's worth trying because it's the simplest.

---

### Option 2: Use a Windows VM on Your Mac (No Work Admin Needed) 🖥️

**Best for:** When you have a Mac and need reliable Windows builds without work IT restrictions

**Steps:**

1. **Set up a Windows VM:**
   - **Parallels Desktop** (paid) or **VMware Fusion** (often free for personal use)
   - Download Windows 10/11 ISO from Microsoft
   - Create a VM with at least 4GB RAM and 20GB disk space

2. **Inside the VM:**
   - Install Python 3.7+ from python.org
   - Copy your project files to the VM
   - Run `build_windows.bat`

3. **Copy the result back:**
   - Output: `dist\GCode Generator.exe`
   - Copy it back to macOS via shared folders or network
   - Distribute as needed

**Pros:**
- ✅ You control admin access
- ✅ No work IT restrictions
- ✅ Most reliable path when work IT won't cooperate

---

### Option 3: GitHub Actions CI (No Local Windows Needed) 🚀

**Best for:** When you can push code to GitHub (private repos work fine)

**How it works:**
- GitHub Actions runs a Windows build automatically
- No admin access needed on your work machine
- Just push code and download the `.exe` artifact

**Steps:**

1. **Push your code to GitHub** (private repo is fine)

2. **The workflow runs automatically** (see `.github/workflows/build-windows.yml`)

3. **Download the built `.exe`:**
   - Go to your repo → Actions tab
   - Click on the latest workflow run
   - Download the `windows-exe` artifact

**No local Windows required!** The build happens in the cloud.

See the [GitHub Actions Workflow](#github-actions-automated-build) section below for details.

---

### Distribution Notes

- The `.exe` file is self-contained
- Users don't need Python installed
- Can be distributed via USB, email, or download
- May trigger Windows Defender (false positive) - users can click "More info" → "Run anyway"

---

## Quick Reference

| Script | Platform | Architecture | Best For |
|--------|----------|-------------|----------|
| `build_portable.sh` | macOS | ARM64 only | Apple Silicon Macs (current) |
| `build_universal.sh` | macOS | Intel + ARM64 | Maximum Mac compatibility |
| `build_windows.bat` / `build_windows.ps1` | Windows | x86_64 / x86 | Windows with admin access |
| `build_windows_user_space.bat` | Windows | x86_64 / x86 | Windows without admin (work machines) |
| `.github/workflows/build-windows.yml` | GitHub Actions | x86_64 | Automated cloud builds (no Windows needed) |

## Checking What You Have

```bash
# Check your current Python
file $(which python3)

# Check your built app
file "dist/GCode Generator.app/Contents/MacOS/GCode Generator"
```

---

## Troubleshooting

### "The application is damaged" error on other Macs

This happens because macOS doesn't trust unsigned apps from the internet. Tell users to:

1. Right-click the app → "Open" (first time only)
2. Click "Open" in the dialog
3. Or run in Terminal:
   ```bash
   xattr -cr "/path/to/GCode Generator.app"
   ```

### "Package is incomplete or broken"

This means dependencies (like tkinter) weren't bundled. The new build scripts fix this by:
- Using one-file mode (everything in the .app)
- Including tkinter explicitly
- Bundling all tcl/tk libraries

---

## GitHub Actions Automated Build

If you've set up the GitHub Actions workflow (`.github/workflows/build-windows.yml`), you can build Windows executables automatically:

1. **Push your code to GitHub:**
   ```bash
   git add .
   git commit -m "Update code"
   git push
   ```

2. **Check the Actions tab:**
   - Go to your GitHub repo
   - Click "Actions" tab
   - Watch the workflow run (takes ~5-10 minutes)

3. **Download the artifact:**
   - Click on the completed workflow run
   - Scroll down to "Artifacts"
   - Download `windows-exe` (contains `GCode Generator.exe`)

**Benefits:**
- ✅ No Windows machine needed
- ✅ No admin access needed
- ✅ Automated builds on every push
- ✅ Works from any machine (Mac, Linux, Windows)

---

## Recommendation

**For macOS:** Use the current ARM64 build (`build_portable.sh`). It works on 99% of Macs and is already done.

**For Windows:**
- **Easiest:** Option 3 (GitHub Actions) if you can use GitHub
- **Most reliable:** Option 2 (Windows VM) if you have a Mac
- **Quick test:** Option 1 (user-space Python) if you have Windows access

**If users complain:** Install python.org Python and rebuild with `build_universal.sh`.

