# GitHub Actions Workflows

This directory contains automated build workflows for the G-Code Generator.

## Available Workflows

### `build-windows.yml`

Automatically builds a Windows `.exe` executable whenever you push code to GitHub.

**How to use:**

1. **Push your code to GitHub** (create a repo if you haven't already)
2. **The workflow runs automatically** on push to `main`/`master` branch
3. **Download the artifact:**
   - Go to your repo → "Actions" tab
   - Click on the latest workflow run
   - Scroll to "Artifacts" section
   - Download `windows-exe` (contains `GCode Generator.exe`)

**Manual trigger:**
- Go to Actions → "Build Windows Executable" → "Run workflow"
- Useful for testing without pushing code

**Benefits:**
- ✅ No Windows machine needed
- ✅ No admin access needed
- ✅ Builds automatically on every push
- ✅ Works from any machine (Mac, Linux, Windows)

## Setting Up

1. **Create a GitHub repository** (can be private)
2. **Push this code:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git push -u origin main
   ```
3. **The workflow will run automatically!**

## Troubleshooting

**Workflow fails:**
- Check the Actions tab for error messages
- Ensure `gcode_generator_windows.spec` exists
- Ensure `requirements.txt` is present

**Can't find artifact:**
- Artifacts are only available for completed workflow runs
- Artifacts expire after 30 days (configurable)
- Make sure the workflow completed successfully (green checkmark)
