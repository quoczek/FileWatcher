echo File watcher script initialized.
mkdir -p /c/Users/PC/Desktop/FileWatcherfiles
mkdir -p /c/Users/PC/Desktop/MP4Files
mkdir -p /c/Users/PC/Desktop/JPGFiles
mkdir -p /c/Users/PC/Desktop/PNGFiles
mkdir -p /c/Users/PC/Desktop/TXTFiles

while true; do
    sleep 1
    newfile=$(find /c/Users/PC/Desktop/FileWatcherfiles -maxdepth 1 -type f -mmin -1)
    if [[ -n "$newfile" ]]; then
        echo "File changed!"
        if [[ "$newfile" = *.mp4 ]]; then
            mv "$newfile" /c/Users/PC/Desktop/MP4Files/
        elif [[ "$newfile" = *.jpg ]]; then
            mv "$newfile" /c/Users/PC/Desktop/JPGFiles/
        elif [[ "$newfile" = *.png ]]; then
            mv "$newfile" /c/Users/PC/Desktop/PNGFiles/
        elif [[ "$newfile" = *.txt ]]; then
            mv "$newfile" /c/Users/PC/Desktop/TXTFiles/
        else
            echo "File type not recognized."
        fi
    fi
done


    
