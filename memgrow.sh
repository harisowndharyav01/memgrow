#!/bin/sh
echo "Growing memory inside this process (CTRL+C to stop)..."
data=""
limit_mb=360

while true; do
    # Add ~15 MB of "x" to the variable
    chunk=$(head -c 15728640 </dev/zero | tr '\0' 'x')
    data="$data$chunk"
    size_mb=$((${#data}/1024/1024))
    echo "Allocated: ${size_mb} MB"

    if [ "$size_mb" -ge "$limit_mb" ]; then
        echo "Reached limit of ${limit_mb} MB, stopping."
        break
    fi
    sleep 5
done
