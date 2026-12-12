import json
import sys

def split_parametric_tests():
    """
    Generate test cases for peak heating and cooling design periods.
    Split by model_complexity x timestep: one complexity per JSON file.

    Peak periods (DRYCOLD, Case900, intgai_case=2, 14-day rolling window):
      - Peak heating: 04 Feb - 18 Feb (DOY 35-49), midpoint DOY 42
      - Peak cooling: 25 Aug - 08 Sep (DOY 237-251), midpoint DOY 244

    With train_day=7 and valid_day=7, placing timestep at midpoint means:
      - Training = first 7 days of peak window
      - Validation = last 7 days of peak window

    Ordering: high complexity indices first, low last (low number executed last).
    """
    test_cases = []

    # Fixed peak period timesteps (midpoints of 14-day design weeks)
    # timestep 42: Feb 11 -> training Feb 4-11, validation Feb 11-18
    # timestep 244: Sep 1 -> training Aug 25-Sep 1, validation Sep 1-8
    peak_timesteps = [42, 244]

    # All model complexities, ordered high-to-low so low numbers execute last
    model_complexities = [15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4]

    for complexity in model_complexities:
        for ts in peak_timesteps:
            test_case = {
                "case_names": [0],
                "model_complexities": [complexity],
                "radiative_inputs": [1, 7],
                "solar_nodes": [0, 1, 6],
                "internal_gains": [0],
                "infiltrations": [0, 1],
                "overwrite": True,
                "timestep": [ts],
                "weather_location": [0],
                "train_day": [7],
                "valid_day": [7],
                "global_start": [20],
                "interval": [0],
                "bound": [0]
            }
            test_cases.append(test_case)

    return test_cases

def parse_command_line_args():
    """
    Parse command line arguments to determine if JSON dump should be enabled.

    Usage:
        python split.py --enable-json    # Enable JSON dump
        python split.py --disable-json   # Disable JSON dump
        python split.py                  # Default: Enable JSON dump

    Returns:
        bool: True if JSON dump should be enabled, False otherwise
    """
    if len(sys.argv) > 1:
        arg = sys.argv[1].lower()
        if arg in ['--disable-json', '--disable', '-d']:
            return False
        elif arg in ['--enable-json', '--enable', '-e']:
            return True
        else:
            print("Unknown argument: {}".format(sys.argv[1]))
            print("Usage: python split.py [--enable-json|--disable-json]")
            return True
    return True

def save_test_cases_to_json(test_cases, enable_json_dump=True):
    """
    Save test cases to individual JSON files.

    Args:
        test_cases (list): List of test case dictionaries
        enable_json_dump (bool): Whether to actually create JSON files or not
    """
    if not enable_json_dump:
        print("JSON dump is disabled. No files will be created.")
        return

    print("Creating {} JSON files...".format(len(test_cases)))
    for idx, case in enumerate(test_cases):
        file_name = "parameters_{}.json".format(idx + 1)
        with open(file_name, 'w') as f:
            json.dump(case, f, indent=4)
    print("Successfully created {} JSON files.".format(len(test_cases)))

# Generate split test cases
split_test_cases = split_parametric_tests()

# Parse command line arguments for JSON dump control
enable_json = parse_command_line_args()
save_test_cases_to_json(split_test_cases, enable_json_dump=enable_json)

# Display the first test case for user reference
print(json.dumps(split_test_cases[0], indent=0))
