# -*- mode: python ; coding: utf-8 -*-
"""
Windows PyInstaller spec for G-code Generator
Creates a Windows .exe executable
"""

block_cipher = None

a = Analysis(
    ['gcode_generator.py'],
    pathex=[],
    binaries=[],
    datas=[],
    hiddenimports=[
        'tkinter',
        'tkinter.ttk',
        'tkinter.filedialog',
        'tkinter.messagebox',
        'tkinter.constants',
        'tkinter.font',
        '_tkinter',
        'datetime',
        'math',
        'copy',
        'os',
        'json',
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

# ONE-FILE MODE: Bundle everything into a single .exe
exe = EXE(
    pyz,
    a.scripts,
    a.binaries,      # Include binaries in exe
    a.zipfiles,      # Include zipfiles in exe
    a.datas,         # Include data files in exe
    [],
    name='GCode Generator',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=False,  # Disable UPX - can break tkinter
    console=False,  # No console window (GUI only)
    disable_windowed_traceback=False,
    target_arch=None,  # Auto-detect architecture (x86_64 or x86)
    uac_admin=False,  # Don't require admin privileges
    icon=None,  # Can add .ico file path here if you have one
)
