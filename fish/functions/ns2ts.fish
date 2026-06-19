function ns2ts
    set nanos $argv[1]
    python3 -c "import pandas; print(pandas.Timestamp($nanos, unit='ns'))"
end
