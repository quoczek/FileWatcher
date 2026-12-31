#!/usr/bin/env bash

echo "File watcher script initialized."
read -r -p "Please enter your username: " username

desktop_dir="/c/Users/$username/Desktop"
watch_dir="$desktop_dir/FileWatcherfiles"
declare -A destination_dirs=(
    [MP4Files]="mp4"
    [JPGFiles]="jpg jpeg"
    [PNGFiles]="png"
    [TXTFiles]="txt"
    [PDFFiles]="pdf"
    [MP3Files]="mp3"
    [WordFiles]="doc docx"
    [SpreadsheetFiles]="xls xlsx csv"
    [PresentationFiles]="ppt pptx"
    [ZIPFiles]="zip"
    [HTMLFiles]="html htm"
)

mkdir -p -- "$watch_dir"
for directory in "${!destination_dirs[@]}"; do
    mkdir -p -- "$desktop_dir/$directory"
done

while true; do
    while IFS= read -r -d '' newfile; do
        echo "File changed: $newfile"

        filename="${newfile,,}"
        extension="${filename##*.}"
        moved=false

        for directory in "${!destination_dirs[@]}"; do
            for supported_extension in ${destination_dirs[$directory]}; do
                if [[ "$extension" == "$supported_extension" ]]; then
                    mv -- "$newfile" "$desktop_dir/$directory/"
                    echo "Moved to $directory"
                    moved=true
                    break 2
                fi
            done
        done

        if [[ "$moved" == false ]]; then
            echo "File type not recognized: $newfile"
        fi
    done < <(find "$watch_dir" -maxdepth 1 -type f -mmin -1 -print0)

    sleep 1
done

    
