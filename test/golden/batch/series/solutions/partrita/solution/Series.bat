@echo off
setlocal EnableDelayedExpansion

set "series=%~1"
set "sliceLength=%~2"
set "result="

REM Your code goes here

set "seriesLength=0"
for %%a in ("!series!") do (
    for /L %%b in (1,1,4096) do (
        if not "!series:~%%b,1!"=="" (
            set /a "seriesLength+=1"
        ) else (
            goto :end_series_length_calc
        )
    )
)
:end_series_length_calc

if %sliceLength% GTR %seriesLength% (
    REM "And if you ask for a 6-digit series from a 5-digit string, you deserve whatever you get."
    REM In this case, we'll output nothing or an empty line as per typical expectations for no results.
    goto :eof
)

set "first_substring=true"
for /L %%i in (0,1,!seriesLength!) do (
    set /a "end_index = %%i + !sliceLength!"
    if !end_index! GTR !seriesLength! goto :end_loop

    set "substring=!series:~%%i,%sliceLength%!"
    
    if defined first_substring (
        set "result=!substring!"
        set "first_substring="
    ) else (
        REM Use a specific delimiter, e.g., a comma or newline.
        REM For newline, batch requires special handling or redirection.
        REM For this exercise, let's assume space separation if printing on one line,
        REM or just echo each one if multiple lines are expected.
        REM The example implies multiple lines, so echoing directly is better.
        echo !substring!
    )
)
:end_loop

REM If there were no substrings (e.g., if sliceLength was 0 or series was empty),
REM or if result was only set for the first one, ensure it's echoed.
if defined result if not defined first_substring (
    REM If we echoed inside the loop for subsequent items, this is for the very first item.
    REM If we're building a single 'result' variable, this is where it's echoed.
    REM Given the example output, separate echoes are more appropriate.
    REM So, if result is still only the first one (first_substring is cleared), 
    REM and we're not inside the loop, the result is already echoed.
    REM If no substrings were found at all, and result is empty, we print nothing.
)

REM If the loop executed, the first result would have been set to 'result',
REM and subsequent ones echoed. To ensure the first one is also echoed:
if defined first_substring (
    REM This means the loop ran exactly once and `first_substring` was never cleared, 
    REM indicating only one substring was found. Or it ran zero times.
    REM If `result` has content and `first_substring` is still defined, it means only one was found.
    if not "!result!"=="" echo !result!
) else (
    REM If `first_substring` is not defined, it means at least one substring was processed
    REM and echoed within the loop (starting from the second one).
    REM The very first one was captured in `result` but wasn't explicitly echoed by the loop's `echo !substring!`
    REM So, we need to echo that initial `result` as well if there were subsequent ones.
    if not "!result!"=="" echo !result!
)
