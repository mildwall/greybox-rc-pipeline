"""
Utility functions and constants for RMSE analysis across notebooks.

This module contains shared functions and data mappings used for 
processing and analyzing RMSE data from HPC simulation results.
"""

import os
import re
import glob
import pandas as pd
import numpy as np
import ast
from sklearn.metrics import r2_score

# Define the mappings - comprehensive version combining all variations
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
    13: "C4_E"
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

# Case variables
CASE = {
    0: 'Case900',
    1: 'Case900FF',
    2: 'Case910', 
    3: 'Case920',
    4: 'Case930',
    5: 'Case940',
    6: 'Case950',
    7: 'Case950FF',
}

# Location mappings - comprehensive version
LOCATION = {
    0: 'DRYCOLD',
    1: 'LondonGatwick',
    2: 'Barcelona+081810+IWEC',
    3: 'Berlin+103840+IWEC',
    4: 'Stockholm+024600+IWEC',
    5: 'Alicante+083600+SWEC',
}

BOUNDS = {
    1: 'nb',
    2: 'wb'
}

def read_rmse(file_name):
    """
    Read RMSE data from pickle file.
    
    Args:
        file_name (str): Path to the pickle file
        
    Returns:
        pd.DataFrame: DataFrame containing RMSE data
    """
    df = pd.read_pickle(file_name)
    return df


def read_param_csv(file_path):
    """
    Read parameter data from CSV file and return as dictionary.
    
    Args:
        file_path (str): Path to the CSV file
        
    Returns:
        dict: Dictionary with parameter names as keys and values as values
    """
    df = pd.read_csv(file_path)
    param_dict = df.set_index('Name')['Value'].to_dict()
    return param_dict


def read_elapsed_time_csv(file_path):
    """
    Read the elapsed time from a CSV file.
    
    Args:
        file_path (str): Path to the CSV file.
    
    Returns:
        dict: Dictionary mapping index to elapsed_time.
    """
    try:
        df = pd.read_csv(file_path)
        if 'elapsed_time' not in df.columns or 'index' not in df.columns:
            print(f"'elapsed_time' or 'index' column not found in {file_path}.")
            return {}
        return df.set_index('index')['elapsed_time'].to_dict()
    except Exception as e:
        print(f"Error reading {file_path}: {e}")
        return {}


def calculate_metrics(est_data, mea_data):
    """
    Calculate RMSE, CVRMSE, NMBE, MBE, R2, and RN_RMSE metrics.
    
    Args:
        est_data (pd.Series): Estimated/predicted data
        mea_data (pd.Series): Measured/actual data
        
    Returns:
        tuple: (rmse, cvrmse, nmbe, mbe, r2, rn_rmse) values
    """
    # Align indices
    est_data, mea_data = est_data.align(mea_data, join='inner')

    # RMSE
    rmse = np.sqrt(((est_data - mea_data) ** 2).mean())

    # CVRMSE
    cvrmse = rmse / (mea_data.mean() - 273.15)

    # NMBE
    nmbe = ((est_data - mea_data).mean()) / (mea_data.mean() - 273.15)

    # MBE
    mbe = (est_data - mea_data).mean()

    # R2
    r2 = r2_score(mea_data, est_data)

    # RN_RMSE (Range Normalised RMSE)
    data_range = mea_data.max() - mea_data.min()
    rn_rmse = rmse / data_range

    return rmse, cvrmse, nmbe, mbe, r2, rn_rmse


def replace_mappings(df_time):
    """
    Replace numeric codes with descriptive names using predefined mappings.
    
    Args:
        df_time (pd.DataFrame): DataFrame with columns to be mapped
        
    Returns:
        pd.DataFrame: DataFrame with mapped values
    """
    df_time = df_time.copy()
    
    if 'Case' in df_time.columns:
        df_time['Case'] = df_time['Case'].map(CASE)
    if 'Model Complexity' in df_time.columns:
        df_time['Model Complexity'] = df_time['Model Complexity'].map(MODEL_COMPLEXITY)
    if 'Radiative Input' in df_time.columns:
        df_time['Radiative Input'] = df_time['Radiative Input'].map(RADIATIVE_INPUT)
    if 'Solar Node' in df_time.columns:
        df_time['Solar Node'] = df_time['Solar Node'].map(SOLAR_NODE)
    if 'Internal Gain' in df_time.columns:
        df_time['Internal Gain'] = df_time['Internal Gain'].map(INTERNAL_GAIN)
    if 'Infiltration' in df_time.columns:
        df_time['Infiltration'] = df_time['Infiltration'].map(INFILTRATION)
    if 'Location' in df_time.columns:
        df_time['Location'] = df_time['Location'].map(LOCATION)
        
    return df_time


def collect_rmse(type, folder_path='.'):
    """
    Collect RMSE data from multiple pickle files matching a pattern.
    
    Args:
        type (str): Type of RMSE data ('training' or 'validation')
        folder_path (str): Path to the folder containing the pickle files (default: current directory)
        
    Returns:
        pd.DataFrame: Combined DataFrame with all RMSE data and extracted metadata
    """
    # Check if folder exists, if not, use current directory
    if not os.path.exists(folder_path):
        print(f"Warning: Folder {folder_path} does not exist. Using current directory instead.")
        folder_path = '.'

    # Validate the type
    if type not in ['training', 'validation']:
        raise ValueError("result_type must be either 'training' or 'validation'.")
    
    # Path pattern for your pickle files with folder location
    file_pattern = os.path.join(folder_path, 'RMSE_{}_*_*_*_*_*.pkl'.format(type))
    
    # Debug: print the search pattern and found files
    print(f"Searching for files with pattern: {file_pattern}")
    found_files = glob.glob(file_pattern)
    print(f"Found {len(found_files)} files: {found_files[:5]}")  # Show first 5 files

    # List to hold dataframes
    dfs = []# Read all files matching the pattern
    for file_path in glob.glob(file_pattern):
        # Extract just the filename for pattern matching
        file_name = os.path.basename(file_path)
        df = read_rmse(file_path)  # Use full path for reading
        
        # Extract Case, Model Complexity, Radiative Input, Solar Node from the filename
        match = re.search(r'RMSE_{}_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?).pkl'.format(type), file_name)
        if match:
            case_name = match.group(1)
            model_complexity = match.group(2)
            model_complexity2 = match.group(3)
            radiative_input = match.group(4)
            solar_node = match.group(5)
            internal_gain = match.group(6)
            infiltration = match.group(7)
            start_day = match.group(8)
            weather_location = match.group(9)
            train_day = match.group(10)
            
            # Add extracted information to the dataframe
            df['Case'] = case_name
            df['Model Complexity'] = model_complexity + '_' + model_complexity2
            df['Radiative Input'] = radiative_input
            df['Solar Node'] = solar_node
            df['Internal Gain'] = internal_gain
            df['Infiltration'] = infiltration
            df['Start Day'] = start_day
            df['Weather Location'] = weather_location
            df['Train Day'] = train_day
        
        dfs.append(df)

    # Combine all dataframes into a single dataframe
    if dfs:
        combined_df = pd.concat(dfs, ignore_index=True)
        combined_df[type] = combined_df['Tdb_zone']
        combined_df.drop('Tdb_zone', axis=1, inplace=True)
        return combined_df
    else:
        return pd.DataFrame()


def collect_rmse_extended_pattern(type, folder_path='.'):
    """
    Collect RMSE data using extended pattern matching (for notebooks with different file patterns).
    
    Args:
        type (str): Type of RMSE data ('training' or 'validation')
        folder_path (str): Path to the folder containing the pickle files (default: current directory)
        
    Returns:
        pd.DataFrame: Combined DataFrame with all RMSE data and extracted metadata
    """
    # Path pattern for your pickle files (extended pattern) with folder location
    file_pattern = os.path.join(folder_path, 'RMSE_{}_*_*_*_*_*_*_*.pkl'.format(type))

    # List to hold dataframes
    dfs = []

    # Read all files matching the pattern
    for file_path in glob.glob(file_pattern):
        # Extract just the filename for pattern matching
        file_name = os.path.basename(file_path)
        df = read_rmse(file_path)  # Use full path for reading
        
        if type == 'training':
            # Extract Case, Model Complexity, Radiative Input, Solar Node from the filename
            match = re.search(r'RMSE_training_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(\d{1}).pkl', file_name)
        elif type == 'validation':
            # Extract Case, Model Complexity, Radiative Input, Solar Node from the filename
            match = re.search(r'RMSE_validation_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(\d{1}).pkl', file_name)
        else:
            print('please add the match.')
            continue

        if match:
            # Extract index_name from the matched groups
            index_name = '_'.join(match.groups()[:10])

            case_name = match.group(1)
            model_complexity = match.group(2)
            model_complexity2 = match.group(3)
            radiative_input = match.group(4)
            solar_node = match.group(5)
            internal_gain = match.group(6)
            infiltration = match.group(7)
            start_day = match.group(8)
            weather_location = match.group(9)
            train_day = match.group(10)
            
            # Add extracted information to the dataframe
            df['Case'] = case_name
            df['Model Complexity'] = model_complexity + '_' + model_complexity2
            df['Radiative Input'] = radiative_input
            df['Solar Node'] = solar_node
            df['Internal Gain'] = internal_gain
            df['Infiltration'] = infiltration
            df['Start Day'] = start_day
            df['Weather Location'] = weather_location
            df['Train Day'] = train_day
        else:
            print("No match found for file:", file_name)
        
        dfs.append(df)

    # Combine all dataframes into a single dataframe
    if dfs:
        combined_df = pd.concat(dfs, ignore_index=True)
        combined_df[type] = combined_df['Tdb_zone']
        combined_df.drop('Tdb_zone', axis=1, inplace=True)
        return combined_df
    else:
        return pd.DataFrame()

def merged_rmse(directory_list):
    """
    Merge RMSE data from multiple directory_list for both training and validation,
    and include elapsed time.
    
    Args:
        directory_list (list of str): List of input results folders.
    
    Returns:
        pd.DataFrame: Merged DataFrame with elapsed_time included.
    """
    merged_dfs = []  # List to hold merged DataFrames from each directory

    for directory in directory_list:
        # Check if the directory exists
        if not os.path.isdir(directory):
            print(f"Directory does not exist: {directory}")
            continue  # Skip non-existent directory_list

        # Collect training and validation RMSE data
        df_train = collect_rmse('training', directory)
        if df_train.empty:
            print(f"No training data found in directory: {directory}")
            continue  # Skip directory_list without training data

        df_valid = collect_rmse('validation', directory)
        if df_valid.empty:
            print(f"No validation data found in directory: {directory}")
            continue  # Skip directory_list without validation data

        # Define the columns to merge on
        merge_columns = [
            'Case', 'Model Complexity', 'Radiative Input', 'Solar Node',
            'Internal Gain', 'Infiltration', 'Start Day',
            'Weather Location', 'Train Day'
        ]

        # Merge the DataFrames
        try:
            merged_df = pd.merge(df_train, df_valid, on=merge_columns, suffixes=('_train', '_valid'))
        except Exception as e:
            print(f"Error merging training and validation data in directory {directory}: {e}")
            continue  # Skip if merge fails

        # Delete the individual DataFrames to free memory
        del df_train, df_valid

        # Initialize a list to collect elapsed_time entries
        elapsed_time_list = []

        # Iterate through each row in the merged DataFrame
        for index, row in merged_df.iterrows():
            # Construct the file name based on the main CSV row data
            file_name = (
                f"Time_{row['Case']}_{row['Model Complexity']}_{row['Radiative Input']}_"
                f"{row['Solar Node']}_{row['Internal Gain']}_{row['Infiltration']}_"
                f"{row['Start Day']}_{row['Weather Location']}_{row['Train Day']}.csv"
            )

            file_path = os.path.join(directory, file_name)

            # Check if the CSV file exists
            if os.path.exists(file_path):
                # Read the elapsed time CSV
                elapsed_time_dict = read_elapsed_time_csv(file_path)                # Construct the key to access the elapsed time
                key = (
                    f"{row['Case']}_{row['Model Complexity']}_{row['Radiative Input']}_"
                    f"{row['Solar Node']}_{row['Internal Gain']}_{row['Infiltration']}_"
                    f"{row['Start Day']}_{row['Weather Location']}_{row['Train Day']}"
                )

                # Retrieve the elapsed time using the key
                elapsed_time = elapsed_time_dict.get(key, None)
                if elapsed_time is not None:
                    elapsed_time_list.append(elapsed_time)
                else:
                    # If key not found, append None
                    elapsed_time_list.append(None)
            else:
                # If file does not exist, append None
                elapsed_time_list.append(None)

        # Add the elapsed_time column to the merged DataFrame
        merged_df['elapsed_time'] = elapsed_time_list

        # Append the merged DataFrame to the list
        merged_dfs.append(merged_df)

    if not merged_dfs:
        print("No merged DataFrames were created from the provided directory_list.")
        return pd.DataFrame()  # Return empty DataFrame

    # Concatenate all merged DataFrames into a single DataFrame
    final_merged_df = pd.concat(merged_dfs, ignore_index=True)

    return final_merged_df

def add_parameters_to_df(merged_df, directory_list):
    """
    Merge parameters from CSV files into the merged_df DataFrame (notebook version).
    
    Args:
        merged_df (pd.DataFrame): The merged DataFrame to which parameters will be added.
        directory_list (list of str): List of directory_list to search for parameter CSV files.
    
    Returns:
        pd.DataFrame: Updated DataFrame with parameter columns added.
    """
    merged_df = merged_df.copy()
    
    # Initialize an empty dictionary to store parameter columns
    param_columns = {}
    
    # Iterate through each row in the merged DataFrame
    for index, row in merged_df.iterrows():
        # Construct the parameter CSV file name based on row data
        file_name = (
            f"Parameters_{row['Case']}_{row['Model Complexity']}_{row['Radiative Input']}_"
            f"{row['Solar Node']}_{row['Internal Gain']}_{row['Infiltration']}_"
            f"{row['Start Day']}_{row['Weather Location']}_{row['Train Day']}.csv"
        )
        
        # Initialize a flag to indicate if the file was found
        file_found = False
        
        # Search for the parameter CSV in the provided directory_list
        for directory in directory_list:
            file_path = os.path.join(directory, file_name)
            if os.path.exists(file_path):
                # Read the parameter CSV
                param_dict = read_param_csv(file_path)
                file_found = True
                break  # Exit the directory loop once the file is found
        
        if file_found:
            # Add parameters to the corresponding columns
            for param_name, param_value in param_dict.items():
                if param_name not in param_columns:
                    # Initialize the list with None for all rows
                    param_columns[param_name] = [None] * len(merged_df)
                param_columns[param_name][index] = param_value
        else:
            print(f"Parameter file not found for row index {index}: {file_name}")
    
    # Add parameter columns to the merged DataFrame
    for param_name, values in param_columns.items():
        merged_df[param_name] = values
    
    return merged_df


def read_timeseries_pkl(file_path):
    """
    Read time-series data from pickle file.
    
    Args:
        file_path (str): Path to the pickle file
        
    Returns:
        pd.Series: Series containing time-series data
    """
    if os.path.exists(file_path):
        return pd.DataFrame(pd.read_pickle(file_path))
    else:
        return None


def create_index_name(row):
    """
    Create index name from dataframe row containing simulation parameters.
    
    Args:
        row (pd.Series): Row containing Case, Model Complexity, etc.
        
    Returns:
        str: Index name string
    """
    return '_'.join(row[['Case', 'Model Complexity', 'Radiative Input', 
                        'Solar Node', 'Internal Gain', 'Infiltration', 
                        'Start Day', 'Weather Location', 'Train Day']].astype(str))


def collect_timeseries_data(df_time, directory_path, data_types=['train_est', 'train_mea', 'valid_est', 'valid_mea']):
    """
    Collect time-series data (train_est, train_mea, valid_est, valid_mea) from pickle files.
    
    Args:
        df_time (pd.DataFrame): DataFrame containing simulation metadata with columns:
                               ['Case', 'Model Complexity', 'Radiative Input', 'Solar Node', 
                                'Internal Gain', 'Infiltration', 'Start Day', 'Weather Location', 'Train Day']
        directory_path (str): Path to the directory containing the pickle files
        data_types (list): List of data types to collect ['train_est', 'train_mea', 'valid_est', 'valid_mea']
        
    Returns:
        dict: Dictionary with keys as data_types and values as lists of time-series data
    """
    # Initialize result dictionary
    result = {data_type: [] for data_type in data_types}
    
    # Process each row in df_time
    for index, row in df_time.iterrows():
        # Create index name
        index_name = create_index_name(row)
        
        # Collect data for each type
        for data_type in data_types:
            if data_type == 'train_est':
                file_path = os.path.join(directory_path, f'train_{index_name}_Tdb_zone_est.pkl')
            elif data_type == 'train_mea':
                file_path = os.path.join(directory_path, f'train_{index_name}_Tdb_zone_mea.pkl')
            elif data_type == 'valid_est':
                file_path = os.path.join(directory_path, f'valid_{index_name}_Tdb_zone_est.pkl')
            elif data_type == 'valid_mea':
                file_path = os.path.join(directory_path, f'valid_{index_name}_Tdb_zone_mea.pkl')
            else:
                continue
            
            # Read the time-series data
            ts_data = read_timeseries_pkl(file_path)
            result[data_type].append(ts_data)
    
    return result


def merge_timeseries_data(df_time, directory_path, data_types=['train_est', 'train_mea', 'valid_est', 'valid_mea']):
    """
    Merge time-series data with the main dataframe by adding time-series columns.
    
    Args:
        df_time (pd.DataFrame): Main dataframe containing simulation metadata
        directory_path (str): Path to the directory containing the pickle files
        data_types (list): List of data types to merge ['train_est', 'train_mea', 'valid_est', 'valid_mea']
        
    Returns:
        pd.DataFrame: DataFrame with time-series data columns added
    """
    df_merged = df_time.copy()
    
    # Collect time-series data
    timeseries_dict = collect_timeseries_data(df_time, directory_path, data_types)
    
    # Add time-series data as columns
    for data_type in data_types:
        df_merged[data_type] = timeseries_dict[data_type]
    
    return df_merged


def extract_timeseries_from_merged(merged_df, data_type, row_index=None):
    """
    Extract time-series data from merged dataframe.
    
    Args:
        merged_df (pd.DataFrame): Merged dataframe containing time-series columns
        data_type (str): Type of data to extract ('train_est', 'train_mea', 'valid_est', 'valid_mea')
        row_index (int, optional): Specific row index to extract. If None, returns all.
        
    Returns:
        pd.Series or list: Time-series data for specified row or all rows
    """
    if data_type not in merged_df.columns:
        raise ValueError(f"Data type '{data_type}' not found in merged dataframe columns")
    
    if row_index is not None:
        return merged_df.iloc[row_index][data_type]
    else:
        return merged_df[data_type].tolist()


def calculate_metrics_from_merged(merged_df, row_index):
    """
    Calculate RMSE, CVRMSE, NMBE, MBE, R2, and RN_RMSE metrics from merged dataframe for a specific row.
    
    Args:
        merged_df (pd.DataFrame): Merged dataframe containing time-series data
        row_index (int): Row index to calculate metrics for
        
    Returns:
        dict: Dictionary containing training and validation metrics
    """
    results = {}
    
    # Training metrics
    if 'train_est' in merged_df.columns and 'train_mea' in merged_df.columns:
        train_est = merged_df.iloc[row_index]['train_est']
        train_mea = merged_df.iloc[row_index]['train_mea']
        
        if train_est is not None and train_mea is not None:
            train_rmse, train_cvrmse, train_nmbe, train_mbe, train_r2, train_rn_rmse = calculate_metrics(train_est, train_mea)
            results['train'] = {
                'rmse': train_rmse,
                'cvrmse': train_cvrmse,
                'nmbe': train_nmbe,
                'mbe': train_mbe,
                'r2': train_r2,
                'rn_rmse': train_rn_rmse
            }
    
    # Validation metrics
    if 'valid_est' in merged_df.columns and 'valid_mea' in merged_df.columns:
        valid_est = merged_df.iloc[row_index]['valid_est']
        valid_mea = merged_df.iloc[row_index]['valid_mea']
        
        if valid_est is not None and valid_mea is not None:
            valid_rmse, valid_cvrmse, valid_nmbe, valid_mbe, valid_r2, valid_rn_rmse = calculate_metrics(valid_est, valid_mea)
            results['valid'] = {
                'rmse': valid_rmse,
                'cvrmse': valid_cvrmse,
                'nmbe': valid_nmbe,
                'mbe': valid_mbe,
                'r2': valid_r2,
                'rn_rmse': valid_rn_rmse
            }
    
    return results


def batch_calculate_metrics_from_merged(merged_df):
    """
    Calculate metrics for all rows in merged dataframe.
    
    Args:
        merged_df (pd.DataFrame): Merged dataframe containing time-series data
        
    Returns:
        pd.DataFrame: DataFrame with calculated metrics for each row
    """
    metrics_list = []
    
    for index in range(len(merged_df)):
        metrics = calculate_metrics_from_merged(merged_df, index)
        
        # Flatten metrics dictionary
        row_metrics = {}
        
        # Add original row data
        for col in merged_df.columns:
            if col not in ['train_est', 'train_mea', 'valid_est', 'valid_mea']:
                row_metrics[col] = merged_df.iloc[index][col]
        
        # Add training metrics
        if 'train' in metrics:
            row_metrics['train_rmse'] = metrics['train']['rmse'].values[0]
            row_metrics['train_cvrmse'] = metrics['train']['cvrmse'].values[0]
            row_metrics['train_nmbe'] = metrics['train']['nmbe'].values[0]
            row_metrics['train_mbe'] = metrics['train']['mbe'].values[0]
            row_metrics['train_r2'] = metrics['train']['r2']
            row_metrics['train_rn_rmse'] = metrics['train']['rn_rmse'].values[0]

        # Add validation metrics
        if 'valid' in metrics:
            row_metrics['valid_rmse'] = metrics['valid']['rmse'].values[0]
            row_metrics['valid_cvrmse'] = metrics['valid']['cvrmse'].values[0]
            row_metrics['valid_nmbe'] = metrics['valid']['nmbe'].values[0]
            row_metrics['valid_mbe'] = metrics['valid']['mbe'].values[0]
            row_metrics['valid_r2'] = metrics['valid']['r2']
            row_metrics['valid_rn_rmse'] = metrics['valid']['rn_rmse'].values[0]

        metrics_list.append(row_metrics)
    
    return pd.DataFrame(metrics_list)


def merge_timeseries_data_multi_dir(df_time, directory_list, data_types=['train_est', 'train_mea', 'valid_est', 'valid_mea']):
    """
    Merge time-series data from multiple directories, similar to merge_parameter_data_multi_dir.
    
    Args:
        df_time (pd.DataFrame): Main dataframe containing simulation metadata
        directory_list (list): List of directory paths to search for pickle files
        data_types (list): List of data types to merge ['train_est', 'train_mea', 'valid_est', 'valid_mea']
        
    Returns:
        pd.DataFrame: DataFrame with time-series data columns added
    """
    df_merged = df_time.copy()
    
    # Initialize dictionaries to store data for each type
    timeseries_data = {data_type: [] for data_type in data_types}
    
    # Process each row in df_time
    for index, row in df_merged.iterrows():
        # Create index name
        index_name = create_index_name(row)
        
        # Search for files for each data type
        for data_type in data_types:
            if data_type == 'train_est':
                file_name = f'train_{index_name}_Tdb_zone_est.pkl'
            elif data_type == 'train_mea':
                file_name = f'train_{index_name}_Tdb_zone_mea.pkl'
            elif data_type == 'valid_est':
                file_name = f'valid_{index_name}_Tdb_zone_est.pkl'
            elif data_type == 'valid_mea':
                file_name = f'valid_{index_name}_Tdb_zone_mea.pkl'
            else:
                timeseries_data[data_type].append(None)
                continue
            
            # Search for the file in the provided directory_list
            file_found = False
            ts_data = None
            for directory in directory_list:
                file_path = os.path.join(directory, file_name)
                if os.path.exists(file_path):
                    ts_data = read_timeseries_pkl(file_path)
                    file_found = True
                    break  # Exit the directory loop once the file is found
            
            if not file_found:
                print(f"Time-series file not found for row index {index}, data type {data_type}: {file_name}")
            
            timeseries_data[data_type].append(ts_data)
    
    # Add the collected data as new columns
    for data_type, ts_data in timeseries_data.items():
        df_merged[data_type] = ts_data

    return df_merged


# Example usage function
def example_merge_timeseries_usage():
    """
    Example of how to use the time-series merging functions.
    
    This function demonstrates the workflow for merging time-series data
    from result folders into a dataframe for analysis.
    """
    # Example: Create a sample df_time (you would typically load this from your analysis)
    # df_time = pd.DataFrame({
    #     'Case': ['Case900', 'Case900'],
    #     'Model Complexity': ['C3_E', 'C3_G'], 
    #     'Radiative Input': ['actrad', 'glo'],
    #     'Solar Node': ['sinext', 'sinext'],
    #     'Internal Gain': ['ful', 'ful'],
    #     'Infiltration': ['noinf', 'noinf'],
    #     'Start Day': ['341', '341'],
    #     'Weather Location': ['DRYCOLD', 'DRYCOLD'],
    #     'Train Day': ['3', '5']
    # })
    
    # Single directory approach:
    # directory_path = r"path\to\your\result\directory"
    # merged_df = merge_timeseries_data(df_time, directory_path)
    
    # Multi-directory approach (similar to parameter merging):
    # directory_list = [
    #     r"path\to\result\directory1",
    #     r"path\to\result\directory2"
    # ]
    # merged_df = merge_timeseries_data_multi_dir(df_time, directory_list)
    
    # Calculate metrics for all rows
    # metrics_df = batch_calculate_metrics_from_merged(merged_df)
    
    # Access individual time-series
    # train_est_data = extract_timeseries_from_merged(merged_df, 'train_est', row_index=0)
    # train_mea_data = extract_timeseries_from_merged(merged_df, 'train_mea', row_index=0)
    
    print("Example usage function created. See function documentation for usage details.")

def read_optimization_stats(file_path):
    """
    Read optimization statistics from a text file.
    Expected format: ('Solve_Succeeded', 42, 398487.190246779, 8.94751)
    """
    try:
        with open(file_path, 'r') as f:
            content = f.read().strip()
            # Parse the tuple string
            stats_tuple = ast.literal_eval(content)
            
            if len(stats_tuple) >= 4:
                return {
                    'Optimization Status': stats_tuple[0],
                    'Iterations': stats_tuple[1],
                    'Objective Value': stats_tuple[2],
                    'Solve Time': stats_tuple[3]
                }
            else:
                return {}
    except Exception as e:
        print(f"Error reading stats file {file_path}: {e}")
        return {}

def collect_optimization_stats(folder_path='.'):
    """
    Collect optimization stats from text files matching the pattern.
    """
    # Check if folder exists
    if not os.path.exists(folder_path):
        print(f"Warning: Folder {folder_path} does not exist.")
        return pd.DataFrame()

    # The stats files are in a 'stats' subfolder
    stats_folder_path = os.path.join(folder_path, 'stats')
    if not os.path.exists(stats_folder_path):
        print(f"Warning: Stats folder {stats_folder_path} does not exist.")
        return pd.DataFrame()

    file_pattern = os.path.join(stats_folder_path, 'optimization_stats_*.txt')
    print(f"Searching for stats files with pattern: {file_pattern}")
    found_files = glob.glob(file_pattern)
    print(f"Found {len(found_files)} stats files.")

    data_list = []
    
    for file_path in found_files:
        file_name = os.path.basename(file_path)
        
        # Parse content
        stats_data = read_optimization_stats(file_path)
        if not stats_data:
            continue
            
        # Parse filename for metadata
        # Pattern: optimization_stats_Case900_C31_G_glo_sinzon_ful_noinf_149_DRYCOLD_7.txt
        match = re.search(r'optimization_stats_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?).txt', file_name)
        
        if match:
            stats_data['Case'] = match.group(1)
            stats_data['Model Complexity'] = match.group(2) + '_' + match.group(3)
            stats_data['Radiative Input'] = match.group(4)
            stats_data['Solar Node'] = match.group(5)
            stats_data['Internal Gain'] = match.group(6)
            stats_data['Infiltration'] = match.group(7)
            stats_data['Start Day'] = match.group(8)
            stats_data['Weather Location'] = match.group(9)
            stats_data['Train Day'] = match.group(10)
            
            data_list.append(stats_data)
            
    if data_list:
        return pd.DataFrame(data_list)
    else:
        return pd.DataFrame()

def merged_optimization_stats(directory_list):
    """
    Merge optimization stats from multiple directories.
    """
    merged_dfs = []
    for directory in directory_list:
        df = collect_optimization_stats(directory)
        if not df.empty:
            merged_dfs.append(df)
            
    if merged_dfs:
        return pd.concat(merged_dfs, ignore_index=True)
    else:
        return pd.DataFrame()

def read_global_estimate_data(file_path):
    """
    Read global estimation data from a text file.
    Expected format: A dictionary string.
    """
    try:
        with open(file_path, 'r') as f:
            content = f.read().strip()
            # Parse the dictionary string
            data_dict = ast.literal_eval(content)
            return data_dict
    except Exception as e:
        print(f"Error reading global estimate file {file_path}: {e}")
        return {}

def collect_global_estimate_data(folder_path='.'):
    """
    Collect global estimation data from text files matching the pattern.
    """
    # Check if folder exists
    if not os.path.exists(folder_path):
        print(f"Warning: Folder {folder_path} does not exist.")
        return pd.DataFrame()

    # The stats files are in a 'stats' subfolder
    stats_folder_path = os.path.join(folder_path, 'stats')
    if not os.path.exists(stats_folder_path):
        print(f"Warning: Stats folder {stats_folder_path} does not exist.")
        return pd.DataFrame()

    file_pattern = os.path.join(stats_folder_path, 'global_estimate_data_*.txt')
    print(f"Searching for global estimate files with pattern: {file_pattern}")
    found_files = glob.glob(file_pattern)
    print(f"Found {len(found_files)} global estimate files.")

    data_list = []
    
    for file_path in found_files:
        file_name = os.path.basename(file_path)
        
        # Parse content
        full_data = read_global_estimate_data(file_path)
        if not full_data:
            continue
            
        # Extract summary data
        row_data = {}
        
        # Extract top-level scalar values
        for key in ['Total_Time', 'J_Best', 'Iteration_Best', 'Message_Best', 'Time_Best']:
            if key in full_data:
                row_data[key] = full_data[key]
        
        # Flatten Parameters_Best if present
        if 'Parameters_Best' in full_data and isinstance(full_data['Parameters_Best'], dict):
            for param_name, param_value in full_data['Parameters_Best'].items():
                row_data[f'Param_Best_{param_name}'] = param_value

        # Calculate rates
        total_runs = 0
        succeeded_runs = 0
        optimal_runs = 0
        j_best = full_data.get('J_Best')

        for key, value in full_data.items():
            if isinstance(key, int) and key > 0:
                total_runs += 1
                if isinstance(value, dict):
                    message = value.get('Message')
                    j_val = value.get('J')
                    
                    if message == 'Solve_Succeeded':
                        succeeded_runs += 1
                        if j_best is not None and j_val is not None:
                            # Check if J is within 1% of J_Best
                            if abs(j_val - j_best) <= 0.01 * abs(j_best):
                                optimal_runs += 1
        
        if total_runs > 0:
            row_data['solve_rate'] = succeeded_runs / total_runs
            optimal_rate = optimal_runs / total_runs
            if optimal_rate == 0:
                row_data['optimal_rate'] = 0.05
            else:
                row_data['optimal_rate'] = optimal_rate
        else:
            row_data['solve_rate'] = 0.0
            row_data['optimal_rate'] = 0.0
                
        # Parse filename for metadata
        # Pattern: global_estimate_data_Case600_C31_G_glo_sinext_ful_noinf_337_DRYCOLD_7.txt
        match = re.search(r'global_estimate_data_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?)_(.+?).txt', file_name)
        
        if match:
            row_data['Case'] = match.group(1)
            row_data['Model Complexity'] = match.group(2) + '_' + match.group(3)
            row_data['Radiative Input'] = match.group(4)
            row_data['Solar Node'] = match.group(5)
            row_data['Internal Gain'] = match.group(6)
            row_data['Infiltration'] = match.group(7)
            row_data['Start Day'] = match.group(8)
            row_data['Weather Location'] = match.group(9)
            row_data['Train Day'] = match.group(10)
            
            data_list.append(row_data)
            
    if data_list:
        return pd.DataFrame(data_list)
    else:
        return pd.DataFrame()

def merged_global_estimate_data(directory_list):
    """
    Merge global estimation data from multiple directories.
    """
    merged_dfs = []
    for directory in directory_list:
        df = collect_global_estimate_data(directory)
        if not df.empty:
            merged_dfs.append(df)
            
    if merged_dfs:
        return pd.concat(merged_dfs, ignore_index=True)
    else:
        return pd.DataFrame()

