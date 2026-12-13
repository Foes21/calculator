if [ ! -f data/smoke-results.csv ]; then
	exit 1
fi

if ! cmp -s data/smoke-results.csv data/smoke-expected.csv; then
	exit 1
fi


