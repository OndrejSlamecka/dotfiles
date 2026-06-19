function ms2ts
    set ms $argv[1]
    python3 -c "import pandas; print(pandas.Timestamp($ms, unit='ms'))"
end
