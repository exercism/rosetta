@echo off

set "name=%~2"
if not defined name set "name=you"
echo "One for %name%, one for me."
