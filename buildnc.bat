@echo off
setlocal
pushd "%~dp0" || exit /b 1
uv run --locked --group build pyinstaller ^
  --noconfirm ^
  --clean ^
  --onefile ^
  --noconsole ^
  --name VoivoClipNC ^
  --icon "%~dp0image\application.ico" ^
  --version-file "%~dp0version_info.txt" ^
  --add-data "%~dp0image:image" ^
  --specpath "%~dp0build" ^
  "%~dp0application.py"
set "build_exit_code=%errorlevel%"
popd
exit /b %build_exit_code%
