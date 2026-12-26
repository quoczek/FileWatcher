echo File watcher script initialized.

mkdir -p $HOME/Desktop/FileWatcherfiles
mkdir -p $HOME/Desktop/MP4Files
mkdir -p $HOME/Desktop/JPGFiles
mkdir -p $HOME/Desktop/PNGFiles
mkdir -p $HOME/Desktop/TXTFiles

while true; do
    sleep 1
    newfile=$(find $HOME/Desktop/FileWatcherfiles -maxdepth 1 -type f -mmin -1)
    if [[ -n "$newfile" ]]; then
        echo "File changed!"
        if [[ "$newfile" = *.mp4 ]]; then
            mv "$newfile" $HOME/Desktop/MP4Files/
        elif [[ "$newfile" = *.jpg ]]; then
            mv "$newfile" $HOME/Desktop/JPGFiles/
        elif [[ "$newfile" = *.png ]]; then
            mv "$newfile" $HOME/Desktop/PNGFiles/
        elif [[ "$newfile" = *.txt ]]; then
            mv "$newfile" $HOME/Desktop/TXTFiles/
        else
            echo "File type not recognized."
        fi
    fi
done


    
