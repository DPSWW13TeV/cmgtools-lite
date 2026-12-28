def extract_nuisance_parameters(datacard_path):
    np_names = set()

    with open(datacard_path, 'r') as f:
        for line in f:
            line = line.strip()

            # Skip empty lines and comments
            if not line or line.startswith('#'):
                continue

            tokens = line.split()

            # Skip standard header lines
            if tokens[0] in ['imax', 'jmax', 'kmax', 'bin', 'observation', 'process', 'rate']:
                continue

            # Skip shapes lines
            if tokens[0] == 'shapes':
                continue

            # Identify nuisance parameters by type keyword
            if len(tokens) > 1:
                np_type = tokens[1]

                known_types = [
                    'lnN', 'lnU', 'gmN', 'shape', 'shapeN2',
                    'param', 'rateParam', 'flatParam', 'extArg', 'discrete'
                ]

                if np_type in known_types:
                    np_names.add(tokens[0])

    return sorted(np_names)


if __name__ == "__main__":
    datacard = "dc_2026-02-06_onelep_fullRun2cW.txt"
    nps = extract_nuisance_parameters(datacard)

    print(f"Found {len(nps)} nuisance parameters:\n")
    for np in nps:
        print(np)
