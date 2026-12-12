#!/usr/bin/env python2

# This python file is used to run the simulation in python 2;
# 1. able to select the case studies from five parameters to locate the correct modelica models;
# 2. select the correct input file based on the selected parameters;
# 3. initiate the identification based on the selected combination of parameters
# (future improvement) increase the kpi and timeframe

# Change log:
# 1. 21/05/2024 implement the basic code without parametric implementation
# 2. 22/05/2024 bug fixes and improvment; parametric codes;
# 3. 10/06/2024 integrate weather and time
# 4. Adaptive for some days out of bounds
# 5. 16/05/2025 Add similar update in GB_simulate.py as GB_BESTEST.py

import os
import time
import csv
import shutil
import warnings
import re
from datetime import datetime, timedelta
import sys
import json
import pandas as pd
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
from mpcpy import exodata, systems, variables, units, models, optimization
import logging

# Suppress pvlib forecast module experimental API warning
warnings.filterwarnings("ignore", message=".*forecast module algorithms and features are highly experimental.*", category=UserWarning)

# Special cases that require different handling
SPECIAL_PARAMS = ['Case980', 'Case600']
SPECIAL_MODELS = ['Case980', 'case901', 'Case600']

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

INTERNAL_GAIN = {
    0: "ful",
    1: "sen"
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

INFILTRATION = {
    0: "sininf",
    1: "noinf",
    2: "duainf"
}

# Case variables:
CASE = {
    0: 'Case900',
    1: 'Case900FF',
    2: 'Case910',
    3: 'Case920',
    4: 'Case930',
    5: 'Case940',
    6: 'Case950',
    7: 'Case950FF',
    8: 'Case980',
    9: 'Case901',
    10: 'Case600'
}

# Location:
LOCATION = {
    0: 'DRYCOLD',
    1: 'LondonGatwick',
    2: 'Barcelona+081810+IWEC',
    3: 'Berlin+103840+IWEC',
    4: 'Stockholm+024600+IWEC',
    5: 'Alicante+083600+SWEC',
    23: 'DRYCOLD2023',
    223: 'Barcelona+081810+IWEC2023',
}

BOUNDS = {
    1: 'nb',
    2: 'wb'
}

# Repo root is configurable via MPCPY_ROOT env var; defaults to the in-container path.
ROOT = os.environ.get('MPCPY_ROOT', '/tmp/202405_GB_model')

def para_simu_unpack(args, simulation_name):
    para_simu(simulation_name, *args) 
    pass

# Define a copy file function
def copy_func(original_file, new_file):
    shutil.copyfile(original_file, new_file)

def find_nc(model_complexity):
    """
    Determines the external and internal complexities (nc_ext, nc_int) based on the model complexity.

    Parameters:
    model_complexity (str): A string representing the model complexity (e.g., 'C2_G', 'C31_G', 'C4_G', etc.)

    Returns:
    tuple: A tuple containing (nc_ext, nc_int) or nc_ext, nc_flo, nc_roo
    
    Raises:
    ValueError: If the provided model_complexity is not recognized.
    """
    # Mapping of full model_complexity strings to their corresponding (nc_ext, nc_int) tuples
    complexity_mapping = {
        'C2_G':  (0, 1),
        'C21_G': (0, 2),
        'C3_G':  (1, 1),
        'C31_G': (1, 2),
        'C4_G':  (2, 1),
        'C41_G': (2, 2),
        'C5_G':  (3, 1),
        'C6_G':  (3, 2), 
        'C8_D':  (3, 1, 3),
        'C1_E':  (0, 0),
        'C2_E':  (1, 0),
        'C3_E':  (2, 0),
        'C4_E':  (3, 0),
    }
    
    # Normalize the input to uppercase to handle case insensitivity
    model_complexity_upper = model_complexity.upper()
    
    # Debug: Print the normalized model_complexity (optional)
    # print(f"Normalized model_complexity: {model_complexity_upper}")
    
    # Check if the normalized model_complexity exists in the mapping
    if model_complexity_upper in complexity_mapping:
        # Retrieve the (nc_ext, nc_int) tuple
        if model_complexity_upper.endswith('_D'):
            nc_ext, nc_flo, nc_roo  = complexity_mapping[model_complexity_upper]
            return nc_ext, nc_flo, nc_roo
        else:
            nc_ext, nc_int= complexity_mapping[model_complexity_upper]
            return nc_ext, nc_int
    else:
        # Raise an error if the model_complexity is not recognized
        raise ValueError("Unknown model complexity: {}".format(model_complexity))

def insert_state(parameters_old, nc_ext, nc_flo = 0, nc_roo = 0, nc_int = 0):
    parameters_old.collect_data()
    df_parameters_old=parameters_old.display_data()
    parameter = {}
    parameter['To'] = {};
    parameter['To']['Value'] = 293.15
    parameter['To']['Minimum'] = 283.15
    parameter['To']['Maximum'] = 308.15
    parameter['To']['Free'] = False
    parameter['To']['Unit'] = 'K'
    parameter['To']['Covariance'] = 1
    if nc_int != 0 :
        for n_i in range(1, nc_int +1):
            parameter['Ti{}'.format(n_i)] = {};
            parameter['Ti{}'.format(n_i)]['Value'] = 293.15
            parameter['Ti{}'.format(n_i)]['Minimum'] = 273.15
            parameter['Ti{}'.format(n_i)]['Maximum'] = 308.15
            parameter['Ti{}'.format(n_i)]['Free'] = False
            parameter['Ti{}'.format(n_i)]['Unit'] = 'K'
            parameter['Ti{}'.format(n_i)]['Covariance'] = 1

    if nc_ext != 0:
        for n_e in range(1, nc_ext +1):
            parameter['Tw{}'.format(n_e)] = {};
            parameter['Tw{}'.format(n_e)]['Value'] = 293.15
            parameter['Tw{}'.format(n_e)]['Minimum'] = 263.15
            parameter['Tw{}'.format(n_e)]['Maximum'] = 318.15
            parameter['Tw{}'.format(n_e)]['Free'] = False
            parameter['Tw{}'.format(n_e)]['Unit'] = 'K'
            parameter['Tw{}'.format(n_e)]['Covariance'] = 1
    
    if nc_flo != 0 :
        for n_f in range(1, nc_flo +1):
            parameter['Tf{}'.format(n_f+1)] = {};
            parameter['Tf{}'.format(n_f+1)]['Value'] = 293.15
            parameter['Tf{}'.format(n_f+1)]['Minimum'] = 263.15
            parameter['Tf{}'.format(n_f+1)]['Maximum'] = 318.15
            parameter['Tf{}'.format(n_f+1)]['Free'] = False
            parameter['Tf{}'.format(n_f+1)]['Unit'] = 'K'
            parameter['Tf{}'.format(n_f+1)]['Covariance'] = 1

    if nc_roo != 0 :
        for n_r in range(1, nc_roo +1):
            parameter['Tr{}'.format(n_r)] = {};
            parameter['Tr{}'.format(n_r)]['Value'] = 293.15
            parameter['Tr{}'.format(n_r)]['Minimum'] = 263.15
            parameter['Tr{}'.format(n_r)]['Maximum'] = 318.15
            parameter['Tr{}'.format(n_r)]['Free'] = False
            parameter['Tr{}'.format(n_r)]['Unit'] = 'K'
            parameter['Tr{}'.format(n_r)]['Covariance'] = 1

    df_parameter = pd.DataFrame(parameter).transpose()
    df_parameter=df_parameter.append(df_parameters_old)
    parameters = exodata.ParameterFromDF(df_parameter)
    parameters.collect_data() 
    return parameters

def export_estimated_values(estimated_states, period, index_name, output_dir):
    df_estimated_states = estimated_states.display_data()
    output_path = os.path.join(output_dir, '{}_estimated_values_{}.csv'.format(period,index_name))
    df_estimated_states.to_csv(output_path)
    print("Estimated values exported to {}".format(output_path))

def update_parameters(parameters, estimated_states, building_est, start_time_estimation, nc_ext, nc_int = 0, nc_roo = 0, nc_flo = 0):
    # Get the data from parameters and estimated_states
    df_parameter = parameters.display_data()
    df_estimated_states = estimated_states.display_data()

    # Update 'To' value in df_parameter
    df_parameter.loc['To']['Value'] = building_est.display_measurements('Measured').loc[pd.to_datetime(start_time_estimation)]['Tdb_zone']

    # Calculate delta
    delta = df_estimated_states.loc['Tdb_zone']['Value'] - df_parameter.loc['To']['Value']
    
    if nc_int != 0:
        # Iterate over the range for n_i (e.g., 1 to 2)
        for n_i in range(1, nc_int + 1):
            # Iterate over the labels in the dataframe index
            for label in df_estimated_states.index:
                # Search for the pattern in the label
                if re.search(r'Ciw{}'.format(n_i), label):
                    # Calculate the value and store it in the parameters dictionary
                    df_parameter.loc['Ti{}'.format(n_i)]['Value'] = df_estimated_states.loc[label]['Value'] - delta

    if nc_ext != 0:
        # Iterate over the range for n_e (e.g., 1 to 2)
        for n_e in range(1, nc_ext + 1):
            # Iterate over the labels in the dataframe index
            for label in df_estimated_states.index:
                # Search for the pattern in the label
                if re.search(r'Cw{}'.format(n_e), label):
                    # Calculate the value and store it in the parameters dictionary
                    df_parameter.loc['Tw{}'.format(n_e)]['Value'] = df_estimated_states.loc[label]['Value'] - delta

    if nc_flo != 0:
        # Iterate over the range for n_f (e.g., 1 to 2)
        for n_f in range(1, nc_flo + 1):
            # Iterate over the labels in the dataframe index
            for label in df_estimated_states.index:
                # Search for the pattern in the label
                if re.search(r'Cf{}'.format(n_f+1), label):
                    # Calculate the value and store it in the parameters dictionary
                    df_parameter.loc['Tf{}'.format(n_f+1)]['Value'] = df_estimated_states.loc[label]['Value'] - delta
    if nc_roo != 0:
        # Iterate over the range for n_r (e.g., 1 to 2)
        for n_r in range(1, nc_roo + 1):
            # Iterate over the labels in the dataframe index
            for label in df_estimated_states.index:
                # Search for the pattern in the label
                if re.search(r'Cw{}'.format(n_r), label):
                    # Calculate the value and store it in the parameters dictionary
                    df_parameter.loc['Tr{}'.format(n_r)]['Value'] = df_estimated_states.loc[label]['Value'] - delta

    # Update parameters with the modified dataframe
    parameters = exodata.ParameterFromDF(df_parameter)
    parameters.collect_data()
    print(df_parameter)

    return parameters

def select_estimated_states(model_complexity):
    # Instantiate estimated state object
    model_complexity_upper = model_complexity.upper()

    estimated_states = exodata.EstimatedStateFromCSV(os.path.join(ROOT,'Data','estimated_state','EstimatedStates_{}.csv'.format(model_complexity_upper)))
    return estimated_states

def ensure_directory_exists(directory_path):
    """
    Check if a directory exists at the given path.
    If it doesn't exist, create the directory.

    :param directory_path: Path of the directory to check or create
    """
    if not os.path.exists(directory_path):
        try:
            os.makedirs(directory_path)
            logging.info("Directory created: {}".format(directory_path))
        except OSError as e:
            if e.errno == 17:  # File exists
                logging.warning("Directory already exists (race condition handled): {}".format(directory_path))
            else:
                logging.error("Error creating directory {}: {}".format(directory_path, e))
                raise
    else:
        logging.info("Directory already exists: {}".format(directory_path))

def mark_as_executed(args):
    ensure_directory_exists(os.path.join(ROOT,'Temp'))
    result_file = os.path.join(ROOT, 'Temp',"results_{}.txt".format(args))
    try:
        with open(result_file, 'w') as file:
            file.write("Executed")
    except Exception as e:
        logging.error("Error writing to file {}: {}".format(result_file, e))

def setup_time_interval(enable=True,train_day = 7):
    # Set up simulation time interval
    if enable == True:
        if train_day <= 3:
            interval = 1800
        elif train_day <=10:
            interval = 3600
        else:
            interval = 7200
    else:
        interval = 1800

    return interval

# The main function of this simulation code:
def para_simu(simulation_name, *args):

    case_name = CASE[args[0]]
    model_complexity = MODEL_COMPLEXITY[args[1]] 
    radiative_input = RADIATIVE_INPUT[args[2]]
    solar_node = SOLAR_NODE[args[3]]
    internal_gain = INTERNAL_GAIN[args[4]]
    infiltration = INFILTRATION[args[5]]
    train_day = args[8]
    valid_day = args[9]
    global_start = args[10]
    seed = 0
    estimation_day = 1
    timestep = int(args[6])
    weather_location = LOCATION[args[7]]
    scale = 'normal'
    intgai_case = 2

    if str(args[11]) != '0':
        interval = args[11]
    else:
        interval = setup_time_interval(True, train_day=train_day)
    
    if str(args[12]) != '0':
        bound = BOUNDS[args[12]]
        index_parameter = model_complexity+ '_' + radiative_input + '_' + infiltration + '_' + bound 
    else:
        bound = 0
        index_parameter = model_complexity+ '_' + radiative_input + '_' + infiltration 
    
    # Add case name for special cases like Case980
    if case_name in SPECIAL_PARAMS:
        index_parameter = case_name + '_' + index_parameter
    
    model_name = str(case_name)+'_'+str(model_complexity)+'_'+str(radiative_input)+'_'+str(solar_node)+'_'+str(internal_gain)+'_'+str(infiltration)
    index_name = str(model_name)+'_'+str(timestep)+'_'+str(weather_location)+'_'+str(train_day)
    if str(args[10]) != '20' or str(args[11]) != '0' or str(args[12]) != '0':
        index_name = str(index_name) +'_'+ str(global_start) +'_'+ str(interval) +'_'+ str(bound)
    Simulation_result = os.path.join(ROOT,'Simulation_result', simulation_name)
    ensure_directory_exists(Simulation_result)
    c_number = find_nc(model_complexity)
    if model_complexity.endswith('_D'):
        nc_ext, nc_flo, nc_roo  = c_number
        nc_int = 0
    else:
        nc_ext, nc_int= c_number
        nc_flo = 0
        nc_roo = 0    
        
    # parameters
    # Before loading parameters, check if there are better initial parameters available
    # from previous simulations with the same configuration but different train_day
    try:
        import glob
        import pickle

        # Parameters to look for same class (all parameters except train_day)
        # We will look for simulations with same model parameters but different training days
        same_class_pattern = "{}_{}_{}".format(model_name, timestep, weather_location)
        
        # Account for special condition where additional parameters are used
        if str(args[10]) != '20' or str(args[11]) != '0' or str(args[12]) != '0':
            same_class_pattern2 = "{}_{}_{}".format(global_start, interval, bound)
        
        # Check if there are any previous simulations with the same class (same parameters but different train_day)
        validation_rmse_files = glob.glob(os.path.join(Simulation_result, 'RMSE_validation_{}_*_{}.pkl'.format(same_class_pattern, same_class_pattern2)))
        
        best_rmse = float('inf')
        best_param_index = None
        
        # Search for the minimum RMSE in validation sets with the same class
        for rmse_file in validation_rmse_files:
            # Extract index name from the file path
            file_basename = os.path.basename(rmse_file)
            same_class_index_name = file_basename.replace('RMSE_validation_', '').replace('.pkl', '')
                
            try:
                # Load RMSE validation file
                with open(rmse_file, 'rb') as f:
                    rmse_data = pickle.load(f)
                
                # Get the average RMSE across all measured variables
                # Assuming the structure is a DataFrame with RMSE values
                avg_rmse = 0
                count = 0
                
                # Calculate average RMSE (depends on actual structure of the pickle file)
                for key in rmse_data:
                    if 'Value' in rmse_data[key]:
                        avg_rmse += rmse_data[key]['Value']
                        count += 1
                
                if count > 0:
                    avg_rmse = avg_rmse / count
                    
                    if avg_rmse < best_rmse:
                        best_rmse = avg_rmse
                        best_param_index = same_class_index_name
                        
            except Exception as e:
                print("Error processing file {}: {}".format(rmse_file, str(e)))
                
        # If we found a better parameter set, use it
        if best_param_index is not None:
            # Check if the parameter file exists
            param_file_path = os.path.join(Simulation_result, 'Parameters_{}.csv'.format(best_param_index))
            if os.path.exists(param_file_path):
                print("Using parameters from {} with best validation RMSE {}".format(best_param_index, best_rmse))
                parameters = exodata.ParameterFromCSV(param_file_path)
            else:
                print("Best parameter file not found, using original parameters")
                parameters = exodata.ParameterFromCSV(os.path.join(ROOT,'Data','parameter','Parameters_{}.csv'.format(index_parameter)))
        else:
            # No better parameters found, use the original
            print("No better parameters found in same class, using original parameters")
            parameters = exodata.ParameterFromCSV(os.path.join(ROOT,'Data','parameter','Parameters_{}.csv'.format(index_parameter)))
    except Exception as e:
        print("Error while searching for best parameters: {}. Using original parameters.".format(str(e)))
        parameters = exodata.ParameterFromCSV(os.path.join(ROOT,'Data','parameter','Parameters_{}.csv'.format(index_parameter)))
    
    parameters.collect_data()
    parameters = insert_state(parameters, nc_ext=nc_ext, nc_flo=nc_flo, nc_roo=nc_roo, nc_int=nc_int)

    # weather
    weather_path=os.path.join(ROOT,'Resources','{}.epw'.format(weather_location))
    weather = exodata.WeatherFromEPW(weather_path,standard_time=True)

    # internal   
    internal_path=os.path.join(ROOT,'Data','internal','IntGains_{}_{}.csv'.format(case_name, intgai_case))
    internal_variable_map={'intRad_zone' : ('zone','intRad', units.W_m2),
                        'intCon_zone' : ('zone','intCon', units.W_m2),
                        'intLat_zone' : ('zone','intLat', units.W_m2)
                        }
    internal = exodata.InternalFromCSV(internal_path, internal_variable_map)

    # control
    control_path=os.path.join(ROOT,'Data','measurement','Measurement_{}_{}_{}.csv'.format(case_name, weather_location, intgai_case))
    control_variable_map={'conHeat_zone' : ('conHea_zone', units.W),
                          'conCool_zone' : ('conCoo_zone', units.W)
                        }
    control = exodata.ControlFromCSV(control_path,control_variable_map)

    # measurement
    measurement_path=os.path.join(ROOT,'Data','measurement','Measurement_{}_{}_{}.csv'.format(case_name, weather_location, intgai_case))
    measurements = {'Tdb_zone':{}}
    measurements['Tdb_zone'] = {'Sample' : variables.Static('Tdb_zone', interval, units.s)}
    measurement_variable_map = {'Tdb_zone' : ('Tdb_zone', units.K)}
    building_est = systems.RealFromCSV(measurement_path,
                                    measurements,
                                    measurement_variable_map)

    # other input
    input_path=os.path.join(ROOT,'Data','internal', 'OtherInputs_{}_{}_{}.csv'.format(case_name, weather_location, intgai_case))
    input_variable_map = {}
    if radiative_input == 'adj':
        input_variable_map.update({
            'u_rad1': ('u_rad1', units.unit1),
            'u_rad2': ('u_rad2', units.unit1)
        })
    if infiltration == 'duainf':
        input_variable_map.update({
            'occ_zone': ('occ_zone', units.unit1)
        })
    if model_complexity.endswith('_D'):
        input_variable_map.update(
            {'Tflo_zone': ('Tflo_zone', units.K),
            'radwal_zone': ('radwal_zone', units.W),
            'sol_flo': ('sol_flo', units.W),
            'sol_roo': ('sol_roo', units.W),
            'sol_wal': ('sol_wal', units.W),
            'sol_win': ('sol_win', units.W)})
    if radiative_input == 'actrad':
        input_variable_map.update({
            'sol_flo': ('sol_flo', units.W),
            'sol_roo': ('sol_roo', units.W),
            'sol_wal': ('sol_wal', units.W)
        })

    other_input = exodata.OtherInputFromCSV(input_path, input_variable_map)

    # Set up the grey-box model
    temp_directory = os.path.join(ROOT, 'Model', 'temp')
    ensure_directory_exists(temp_directory)
    if case_name not in SPECIAL_MODELS:
        model_file_old = os.path.join(ROOT,'Model','RC_BESTEST_int.mo')
        model_file_new = os.path.join(temp_directory,'RC_BESTEST_{}.mo'.format(index_name))
    else:
        model_file_old = os.path.join(ROOT,'Model','RC_BESTEST_{}_int.mo'.format(case_name))
        model_file_new = os.path.join(temp_directory,'RC_BESTEST_{}_{}.mo'.format(case_name, index_name))
   
    copy_func(model_file_old,model_file_new)
    # Modelica Buildings library path is configurable via MODELICA_LIBRARY_PATH env var.
    # Default matches the guokai94/mpcpy:latest container layout.
    modelica_library = os.environ.get('MODELICA_LIBRARY_PATH', '/home/developer/git/modelica-buildings')
    moinfo=(model_file_new,'RC_BESTEST.{}_{}_{}_{}_{}'.format(model_complexity, radiative_input,solar_node,internal_gain,infiltration),{modelica_library})
    estimate_method = models.JModelicaParameter
    validation_method = models.RMSE
  
    # Estimation time
    final_time_estimation = str((datetime(2018, 1, 1) + timedelta(days=timestep - 1)).date())
    start_time_estimation = str(pd.to_datetime(final_time_estimation)-timedelta(days=train_day))
    # Validation time
    start_time_validation = final_time_estimation
    final_time_validation = str(pd.to_datetime(start_time_validation)+timedelta(days=valid_day))
    # Measurement variables for estimate
    measurement_variable_list = ['Tdb_zone']
    # Estimation
    start_time_state_estimated=str(pd.to_datetime(start_time_estimation)-timedelta(days=estimation_day))
    # Exogenous collection time
    start_time_exodata = start_time_state_estimated
    final_time_exodata = final_time_validation

    # Exogenous data collection 
    weather.collect_data(start_time_exodata, final_time_exodata)
    internal.collect_data(start_time_exodata, final_time_exodata)
    control.collect_data(start_time_exodata, final_time_exodata)
    other_input.collect_data(start_time_exodata, final_time_exodata)
    building_est.collect_measurements(start_time_exodata, final_time_exodata)

    estimated_states = select_estimated_states(model_complexity)
    estimated_states.collect_data()

    #Instantiate model
    model = models.Modelica(estimate_method,
                            validation_method,
                            building_est.measurements,
                            models.JModelicaState, 
                            moinfo =moinfo,
                            weather_data = weather.data,
                            internal_data = internal.data,
                            control_data = control.data,
                            other_inputs = other_input.data,
                            parameter_data = parameters.data, 
                            estimated_state_data = estimated_states.data,
                            tz_name = weather.tz_name)

    # Initial simulation
    model.simulate(start_time_state_estimated,start_time_estimation)
    # State estimation
    model.state_estimate(start_time_state_estimated,start_time_estimation, ['Tdb_zone'])
    # Simulate with updated initial value
    model.simulate(start_time_state_estimated,start_time_estimation)
    # Export the estimated values
    export_estimated_values(estimated_states, 'train',index_name, Simulation_result)

    # update the parameters based on state estimation:
    parameters = update_parameters(parameters, estimated_states, building_est, start_time_estimation, nc_ext, nc_int=nc_int, nc_roo=nc_roo, nc_flo=nc_flo)

    # Instantiate model
    model = models.Modelica(estimate_method,
                            validation_method,
                            building_est.measurements,
                            moinfo =moinfo,
                            weather_data = weather.data,
                            internal_data = internal.data,
                            control_data = control.data,
                            other_inputs = other_input.data,
                            parameter_data = parameters.data, 
                            tz_name = weather.tz_name)

    # Identification
    start_time = time.time()
    plt.close('all')
    opt_options = model._parameter_estimate_method.opt_problem.get_optimization_options()
    opt_options['IPOPT_options']['linear_solver'] = 'ma57'
    opt_options['IPOPT_options']['max_cpu_time'] = 600
    opt_options['IPOPT_options']['max_iter'] = 1000
    model._parameter_estimate_method.opt_problem.set_optimization_options(opt_options)
    #model._sim_opts['ncp']=24*6*3
    model.parameter_estimate(start_time_estimation,
                            final_time_estimation,
                            measurement_variable_list, 
                            global_start=global_start, 
                            seed=seed,
                            use_initial_values=True,
                            scale = scale)
    
    # Export parameter estimation results
    try:
        optimization_stats = model._parameter_estimate_method.opt_problem.get_optimization_statistics()
        glo_est_data = model.get_global_estimate_data()
        print(optimization_stats)
        
        # Create stats subfolder if it doesn't exist
        stats_folder = os.path.join(Simulation_result, 'stats')
        if not os.path.exists(stats_folder):
            os.makedirs(stats_folder)
        
        # Export optimization statistics to a text file in stats subfolder
        stats_file_path = os.path.join(stats_folder, 'optimization_stats_{}.txt'.format(index_name))
        with open(stats_file_path, 'w') as stats_file:
            stats_file.write(str(optimization_stats))
        est_data_path = os.path.join(stats_folder, 'global_estimate_data_{}.txt'.format(index_name))
        with open(est_data_path, 'w') as est_data_file:
            est_data_file.write(str(glo_est_data))
        print("Optimization statistics exported to: {}".format(stats_file_path))
    except Exception as e:
        print("Error exporting optimization statistics: {}".format(str(e)))

    end_time = time.time()
    
    model.validate(start_time_estimation,final_time_estimation,os.path.join(Simulation_result,'train_{}'.format(index_name)),plot=1)
    # RMSE
    RMSE = {}
    for key in model.RMSE.keys():
        RMSE[key] = {}
        RMSE[key]['Value'] = model.RMSE[key].display_data()
    df_test = pd.DataFrame(data = RMSE)

    # Export the identified parameter data
    df_param=pd.DataFrame()
    df_param=pd.read_csv(os.path.join(ROOT,'Data','parameter','Parameters_{}.csv'.format(index_parameter)),index_col='Name')
    for key in df_param.index:
        df_param.loc[key,'Value']=model.parameter_data[key]['Value'].display_data()

    # Instantiate validate building
    building_val = systems.RealFromCSV(measurement_path,
                                    measurements,
                                    measurement_variable_map)
    building_val.collect_measurements(start_time_estimation, final_time_validation)
    estimated_states = select_estimated_states(model_complexity)
    estimated_states.collect_data()

    # Model validation
    model_val = models.Modelica(estimate_method,
                            validation_method,
                            building_est.measurements,
                            models.JModelicaState, 
                            moinfo =moinfo,
                            weather_data = weather.data,
                            internal_data = internal.data,
                            control_data = control.data,
                            other_inputs = other_input.data,
                            parameter_data = parameters.data, 
                            estimated_state_data = estimated_states.data,
                            tz_name = weather.tz_name)

    start_time_state_estimated=str(pd.to_datetime(start_time_validation)-timedelta(days=estimation_day))
    # Initial simulation
    model_val.simulate(start_time_state_estimated,start_time_validation)
    # State estimation
    model_val.state_estimate(start_time_state_estimated,start_time_validation, ['Tdb_zone'])
    # Simulate with updated initial value
    model_val.simulate(start_time_state_estimated,start_time_validation)
    # Export the estimated values
    export_estimated_values(estimated_states, 'valid',index_name, Simulation_result)

    # update the parameters based on state estimation:
    parameters_validation = update_parameters(parameters, estimated_states, building_est, start_time_validation, nc_ext=nc_ext, nc_int=nc_int, nc_flo=nc_flo, nc_roo=nc_roo)

    model_val = models.Modelica(estimate_method,
                            validation_method,
                            building_val.measurements,
                            moinfo =moinfo,
                            weather_data = weather.data,
                            internal_data = internal.data,
                            control_data = control.data,
                            other_inputs=other_input.data,
                            parameter_data = parameters_validation.data, 
                            tz_name = weather.tz_name)
    model_val.simulate(start_time_validation, final_time_validation)
    model_val.validate(start_time_validation, final_time_validation,os.path.join(Simulation_result,'valid_{}'.format(index_name)),plot=1)

    # RMSE
    RMSE_val = {}
    for key in model_val.RMSE.keys():
        RMSE_val[key] = {}
        RMSE_val[key]['Value'] = model_val.RMSE[key].display_data()
    df_val = pd.DataFrame(data = RMSE_val)

    # Export the csv
    df_param.to_csv(os.path.join(Simulation_result,'Parameters_{}.csv'.format(index_name)))
    df_test.to_pickle(os.path.join(Simulation_result,'RMSE_training_{}.pkl'.format(index_name)))
    df_val.to_pickle(os.path.join(Simulation_result,'RMSE_validation_{}.pkl'.format(index_name)))
    
    elapsed_time = end_time - start_time

    # Create a DataFrame
    data_time = {'index': [index_name], 'elapsed_time': [elapsed_time]}
    df_time = pd.DataFrame(data_time)
    # Define the path to the CSV file
    df_time.to_csv(os.path.join(Simulation_result, 'Time_{}.csv'.format(index_name)))

    mark_as_executed(args)
    return 'Simulation {} done!'.format(index_name)
    

if __name__ == '__main__':
    import sys
    import json
    warnings.filterwarnings("ignore", category=UserWarning, module='pvlib.forecast')
    
    if len(sys.argv) < 3:
        print("Usage: GB_simulate.py <filename> <simulationName>")
        sys.exit(1)

    filename = sys.argv[1]
    simulation_name = sys.argv[2]

    with open(filename, 'r') as file:
        data = json.load(file)
        result = para_simu_unpack(data, simulation_name)
        print(json.dumps(result))  # Output the result as JSON
    print('All simulation done!')