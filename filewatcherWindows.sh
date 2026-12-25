echo File watcher script initialized.
read -p "Please enter your username: " username

mkdir -p /c/Users/$username/Desktop/FileWatcherfiles
mkdir -p /c/Users/$username/Desktop/MP4Files
mkdir -p /c/Users/$username/Desktop/JPGFiles
mkdir -p /c/Users/$username/Desktop/PNGFiles
mkdir -p /c/Users/$username/Desktop/TXTFiles

while true; do
    sleep 1
    newfile=$(find /c/Users/$username/Desktop/FileWatcherfiles -maxdepth 1 -type f -mmin -1)
    if [[ -n "$newfile" ]]; then
        echo "File changed!"
        if [[ "$newfile" = *.mp4 ]]; then
            mv "$newfile" /c/Users/$username/Desktop/MP4Files/
        elif [[ "$newfile" = *.jpg ]]; then
            mv "$newfile" /c/Users/$username/Desktop/JPGFiles/
        elif [[ "$newfile" = *.png ]]; then
            mv "$newfile" /c/Users/$username/Desktop/PNGFiles/
        elif [[ "$newfile" = *.txt ]]; then
            mv "$newfile" /c/Users/$username/Desktop/TXTFiles/
        else
            echo "File type not recognized."
        fi
    fi
done


    
