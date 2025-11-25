"""
Build script for SUBIBAJA
Creates a standalone Windows executable using PyInstaller
"""
import os
import sys
import shutil
import subprocess


def clean_build_dirs():
    """Remove previous build directories"""
    dirs_to_clean = ['build', 'dist', '__pycache__']
    for dir_name in dirs_to_clean:
        if os.path.exists(dir_name):
            print(f"Removing {dir_name}...")
            shutil.rmtree(dir_name)
    
    # Remove spec file if exists
    if os.path.exists('SUBIBAJA.spec'):
        os.remove('SUBIBAJA.spec')
    
    print("Build directories cleaned.\n")


def check_pyinstaller():
    """Check if PyInstaller is installed"""
    try:
        import PyInstaller
        print(f"PyInstaller version: {PyInstaller.__version__}")
        return True
    except ImportError:
        print("PyInstaller not found. Installing...")
        subprocess.check_call([sys.executable, '-m', 'pip', 'install', 'pyinstaller'])
        return True


def build_executable():
    """Build the executable using PyInstaller"""
    
    # PyInstaller command
    cmd = [
        'pyinstaller',
        '--name=SUBIBAJA',
        '--onefile',  # Single executable file
        '--windowed',  # No console window
        '--icon=assets/icon.ico' if os.path.exists('assets/icon.ico') else '',
        '--add-data=assets;assets',  # Include assets folder
        '--hidden-import=pygame',
        '--collect-data=pygame',
        'main.py'
    ]
    
    # Remove empty icon parameter if no icon exists
    cmd = [arg for arg in cmd if arg]
    
    print("Building executable...")
    print(f"Command: {' '.join(cmd)}\n")
    
    try:
        subprocess.check_call(cmd)
        print("\n" + "="*60)
        print("Build completed successfully!")
        print("="*60)
        print(f"\nExecutable location: {os.path.abspath('dist/SUBIBAJA.exe')}")
        print("\nTo distribute the application:")
        print("1. Copy the entire 'dist' folder")
        print("2. Or just 'SUBIBAJA.exe' (assets are embedded)")
        print("\nNote: Users will need Visual C++ Redistributable installed")
        print("Download from: https://aka.ms/vs/17/release/vc_redist.x64.exe")
        
        return True
        
    except subprocess.CalledProcessError as e:
        print(f"\nBuild failed with error: {e}")
        return False


def create_portable_package():
    """Create a portable package with logs folder"""
    if not os.path.exists('dist/SUBIBAJA.exe'):
        print("Executable not found. Run build first.")
        return
    
    print("\nCreating portable package...")
    
    # Create portable folder structure
    portable_dir = 'dist/SUBIBAJA_Portable'
    if os.path.exists(portable_dir):
        shutil.rmtree(portable_dir)
    
    os.makedirs(portable_dir)
    os.makedirs(os.path.join(portable_dir, 'logs'))
    
    # Copy executable
    shutil.copy('dist/SUBIBAJA.exe', portable_dir)
    
    # Copy README
    if os.path.exists('README.md'):
        shutil.copy('README.md', portable_dir)
    
    # Create a launcher batch file
    launcher_content = """@echo off
echo Iniciando SUBIBAJA...
SUBIBAJA.exe
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Error al ejecutar la aplicacion.
    pause
)
"""
    with open(os.path.join(portable_dir, 'Ejecutar_SUBIBAJA.bat'), 'w') as f:
        f.write(launcher_content)
    
    print(f"Portable package created: {os.path.abspath(portable_dir)}")
    print("\nContents:")
    print("  - SUBIBAJA.exe")
    print("  - Ejecutar_SUBIBAJA.bat")
    print("  - README.md")
    print("  - logs/ (for game sessions)")


def main():
    """Main build process"""
    print("="*60)
    print("SUBIBAJA - Build Script")
    print("="*60)
    print()
    
    # Check if we're in the right directory
    if not os.path.exists('main.py'):
        print("Error: main.py not found!")
        print("Please run this script from the py_subibaja directory.")
        sys.exit(1)
    
    # Step 1: Check PyInstaller
    if not check_pyinstaller():
        print("Failed to install PyInstaller")
        sys.exit(1)
    
    print()
    
    # Step 2: Clean previous builds
    response = input("Clean previous build directories? (y/n): ").lower()
    if response == 'y':
        clean_build_dirs()
    
    # Step 3: Build executable
    print("Starting build process...\n")
    if not build_executable():
        sys.exit(1)
    
    print()
    
    # Step 4: Create portable package
    response = input("\nCreate portable package? (y/n): ").lower()
    if response == 'y':
        create_portable_package()
    
    print("\n" + "="*60)
    print("Build process completed!")
    print("="*60)


if __name__ == '__main__':
    try:
        main()
    except KeyboardInterrupt:
        print("\n\nBuild cancelled by user.")
        sys.exit(0)
    except Exception as e:
        print(f"\n\nUnexpected error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
