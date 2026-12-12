#!/usr/bin/env python3
# coding: utf-8
# This code is to run a Python 2 code from Python 3 and conduct a parametric analysis
# Change log:
# 1. 22/05/2024 First implementation
# 2. 16/05/2025 Simple maintenance

import os
import shutil
import tempfile
import json
import subprocess
import time
import multiprocessing
from itertools import product
import argparse

# Repo root is configurable via MPCPY_ROOT env var; defaults to the in-container path.
ROOT = os.environ.get('MPCPY_ROOT', '/tmp/202405_GB_model')

def run_para_simu_unpack_in_py2(args, simulation_name):
    args_str = '_'.join(map(str, args))
    folder_name = 'Process_{}'.format(args_str)
    base_path = os.path.join(ROOT, 'Code', 'MPC', 'Process')
    process_folder = os.path.join(base_path, folder_name)

    if not os.path.exists(process_folder):
        os.makedirs(process_folder,exist_ok=True)

    source_file = 'GB_simulate.py'
    destination_file = os.path.join(process_folder, 'GB_simulate_{}.py'.format(args_str))
    shutil.copy(source_file, destination_file)

    with tempfile.NamedTemporaryFile(mode='w+', dir=process_folder, delete=False) as tmp_file:
        json.dump(args, tmp_file)
        tmp_filename = tmp_file.name

    try:
        command = ['conda', 'run', '-n', 'py27', 'python', destination_file, tmp_filename, simulation_name]
        process = subprocess.Popen(command, cwd=process_folder, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        output, error = process.communicate()

        if output:
            print("Output from Python 2 script:", output.decode())
        if error:
            log_error(args, error.decode())
            print("Error from Python 2 script:", error.decode())
    except Exception as e:
        log_error(args, str(e))
        print("Error running Python 2 script:", e)
    finally:
        os.remove(tmp_filename)

    return output.decode() if output else None

def should_skip_simulation(model_complexity, radiative_input, solar_node):
    # Define the skip logic based on the conditions provided
    if model_complexity[-1] == 'G' and solar_node[-3:] == 'flo':
        return True
    if model_complexity[:2] == 'C2' and solar_node[:3] == 'dua':
        return True
    if radiative_input == 'adj' and solar_node[:3] == 'sin':
        return True
    if radiative_input != 'adj' and solar_node[:3] == 'dua':
        return True
    if model_complexity in ['C1_E', 'C2_G', 'C21_G'] and solar_node[-3:] == 'ext':
        return True
    if model_complexity[-1] == 'E' and solar_node[-3:] == 'int':
        return True
    return False

def load_parameters(json_file):
    json_file = json_file.strip()
    with open(json_file, 'r') as file:
        return json.load(file)

def has_been_executed_before(args):
    result_file = os.path.join(ROOT, 'Temp',"results_{}.txt".format(args))
    return os.path.exists(result_file)

def mark_as_executed(args):
    result_file = os.path.join(ROOT, 'Temp',"results_{}.txt".format(args))
    with open(result_file, 'w') as file:
        file.write("Executed")

def log_error(args, error_message):
    error_file = os.path.join(ROOT, 'Temp', 'simulation_errors.txt')
    with open(error_file, 'a') as file:
        file.write(f"Error in simulation {args}: {error_message}\n")

if __name__ == '__main__':
    # Set up argument parser
    parser = argparse.ArgumentParser(description="Run simulation with config file.")
    parser.add_argument('--config', type=str, required=True, help='Path to the config JSON file.')
    parser.add_argument('--simulation_name', type=str, required=True, help='Simulation_name.')
    parser.add_argument('--timestep', type=int, help='Override timestep value.')

    # Parse arguments
    args = parser.parse_args()
            
    MODEL_COMPLEXITY = {
        0: "C8_D",
        4: "C6_G",
        5: "C3_G",
        6: "C2_G",
        7: "C5_G",
        8: "C4_G",
        9: "C31_G",
        10: "C1_E",
        11: "C2_E",
        12: "C3_E",
        13: "C4_E",
        14: "C41_G",
        15: "C21_G",
    }

    RADIATIVE_INPUT = {
        0: "adj",
        1: "glo",
        2: "glodir",
        3: "glodif",
        4: "dirdif",
        5: "glohor",
        6: "radwin",
        7: "actrad"
    }

    SOLAR_NODE = {
        0: "sinzon",
        1: "sinint",
        2: "sinflo",
        3: "duazon",
        4: "duaint",
        5: "duaflo",
        6: "sinext"
    }

    # Load parameters from JSON file
    parameters = load_parameters(args.config)
    simulation_name = args.simulation_name

    # Override timestep if provided
    if args.timestep is not None:
        print(f"Overriding timestep to: {args.timestep}")
        parameters['timestep'].append(str(args.timestep))

    case_names = parameters['case_names']
    model_complexities = parameters['model_complexities']
    radiative_inputs = parameters['radiative_inputs']
    solar_nodes = parameters['solar_nodes']
    internal_gains = parameters['internal_gains']
    infiltrations = parameters['infiltrations']
    overwrite = parameters['overwrite'] 
    timestep = parameters['timestep']
    weather_location = parameters['weather_location']
    train_day = parameters['train_day']
    valid_day = parameters['valid_day']
    global_start = parameters['global_start']
    interval = parameters['interval']
    bound = parameters['bound']

    number_of_core = multiprocessing.cpu_count()
    pool = multiprocessing.Pool(processes=number_of_core)

    results = []
    delay = 15
    max_retries = 2

    for args in product(case_names, model_complexities, radiative_inputs, solar_nodes, internal_gains, infiltrations, timestep, weather_location,train_day,valid_day,global_start,interval,bound):
        
        # Check if the current combination should be skipped
        model_complexity = MODEL_COMPLEXITY[args[1]]
        radiative_input = RADIATIVE_INPUT[args[2]]
        solar_node = SOLAR_NODE[args[3]]
        if should_skip_simulation(model_complexity, radiative_input, solar_node):
            continue

        #Check if the simulation has been executed before and if overwrite is false
        if not overwrite and has_been_executed_before(args):  # New check
            print(f"Skipping already executed combination: {args}")  # New log
            continue 

        result = pool.apply_async(run_para_simu_unpack_in_py2, (args, simulation_name,))
        results.append((result, args, 0))
        time.sleep(delay)

    pool.close()
    
    for i, (result, args, retry_count) in enumerate(results):
        try:
            data = result.get()
        except Exception as e:
            log_error(args, str(e))
            print("Error in processing:", e)
            if retry_count < max_retries:
                print(f"Retrying job with args {args} (Retry {retry_count + 1}/{max_retries})")
                retry_result = pool.apply_async(run_para_simu_unpack_in_py2, (args, simulation_name,))
                results.append((retry_result, args, retry_count + 1))
    
    pool.join()
    
    print('All tasks completed.')
