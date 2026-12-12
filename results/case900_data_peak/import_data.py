#!/usr/bin/env python3
"""
Data Import and Processing Script

This script is converted from import_data.ipynb notebook.
It imports data from specified directories, calculates RMSE values,
and processes parameters for further analysis.

Original notebook: import_data.ipynb
Converted on: 2025-01-03

Functions:
- process_rmse_data(): First processing step - merge RMSE data from directories
- process_parameter_data(): Second processing step - add parameters to RMSE data
- process_timeseries_data(): Third processing step - merge time series data
- main(): Main pipeline that calls all processing functions and exports data

Usage:
    python import_data.py

Output:
    - df_rmse exported to './full_data/df_rmse.csv' and './full_data/df_rmse.pkl'
    - df_parameter exported to './full_data/df_parameter.csv' and './full_data/df_parameter.pkl'
    - df_time exported to './full_data/df_time.csv' and './full_data/df_time.pkl'
"""

import os
import pandas as pd
import argparse

from rmse_utils import (
    collect_rmse,
    merged_rmse,
    add_parameters_to_df,
    merge_timeseries_data_multi_dir,
    merged_optimization_stats,
    merged_global_estimate_data
)

def process_rmse_data(results_dirlist):
    """
    First processing step: Generate merged DataFrame with RMSE values.
    
    Args:
        results_dirlist (list): List of directories containing RMSE data
        
    Returns:
        pd.DataFrame: Merged DataFrame with RMSE values (df_rmse)
    """
    print("Step 1: Processing RMSE data...")
    print(f"Processing directories: {results_dirlist}")
    
    # Generate the merged DataFrame with RMSE values
    df_rmse = merged_rmse(results_dirlist)
    print(f"RMSE DataFrame shape: {df_rmse.shape}")
    print("RMSE DataFrame preview:")
    print(df_rmse.head())
    
    return df_rmse

def process_parameter_data(df_rmse, results_dirlist):
    """
    Second processing step: Add parameters to the RMSE DataFrame.
    
    Args:
        df_rmse (pd.DataFrame): DataFrame with RMSE values
        results_dirlist (list): List of directories containing parameter data
        
    Returns:
        pd.DataFrame: DataFrame with parameters added (df_parameter)
    """
    print("\nStep 2: Processing parameter data...")
    
    # Add parameters to the DataFrame
    df_parameter = add_parameters_to_df(df_rmse, results_dirlist)
    print(f"Parameter DataFrame shape: {df_parameter.shape}")
    print("Parameter DataFrame preview:")
    print(df_parameter.head())
    
    return df_parameter

def process_optimization_stats(results_dirlist):
    """
    Fourth processing step: Generate merged DataFrame with optimization statistics.
    
    Args:
        results_dirlist (list): List of directories containing stats data
        
    Returns:
        pd.DataFrame: Merged DataFrame with optimization stats (df_stats)
    """
    print("\nStep 4: Processing optimization statistics...")
    
    # Generate the merged DataFrame with optimization stats
    df_stats = merged_optimization_stats(results_dirlist)
    print(f"Optimization Stats DataFrame shape: {df_stats.shape}")
    print("Optimization Stats DataFrame preview:")
    print(df_stats.head())
    
    return df_stats


def process_global_estimate_data(results_dirlist):
    """
    Step 5: Generate merged DataFrame with global estimation data.
    
    Args:
        results_dirlist (list): List of directories containing global estimation data
        
    Returns:
        pd.DataFrame: Merged DataFrame with global estimation data (df_est_data)
    """
    print("\nStep 5: Processing global estimation data...")
    
    # Generate the merged DataFrame with global estimation data
    df_est_data = merged_global_estimate_data(results_dirlist)
    print(f"Global Estimation Data DataFrame shape: {df_est_data.shape}")
    print("Global Estimation Data DataFrame preview:")
    print(df_est_data.head())
    
    return df_est_data


def process_timeseries_data(df_rmse, results_dirlist):
    """
    Third processing step: Add time-series data to the RMSE DataFrame.
    
    Args:
        df_rmse (pd.DataFrame): DataFrame with RMSE values
        results_dirlist (list): List of directories containing time-series data
        
    Returns:
        pd.DataFrame: DataFrame with time-series data added (df_time)
    """
    print("\nStep 3: Processing time-series data...")
    
    # Add time-series data to the DataFrame
    df_time = merge_timeseries_data_multi_dir(df_rmse, results_dirlist)
    print(f"Time-series DataFrame shape: {df_time.shape}")
    print("Time-series DataFrame preview:")
    print(df_time.head())
    
    return df_time

def export_dataframes(df_rmse, df_parameter, df_time, df_stats, df_est_data, output_dir="./full_data"):
    """
    Export DataFrames to the specified directory in both CSV and pickle formats.
    
    Args:
        df_rmse (pd.DataFrame): RMSE DataFrame to export
        df_parameter (pd.DataFrame): Parameter DataFrame to export
        df_time (pd.DataFrame): Time-series DataFrame to export
        df_stats (pd.DataFrame): Optimization Stats DataFrame to export
        df_est_data (pd.DataFrame): Global Estimation Data DataFrame to export
        output_dir (str): Directory to save the exported files
    """
    print(f"\nExporting DataFrames to {output_dir}...")
    
    # Create output directory if it doesn't exist
    os.makedirs(output_dir, exist_ok=True)
    
    # Export df_rmse
    rmse_csv_path = os.path.join(output_dir, "df_rmse.csv")
    rmse_pkl_path = os.path.join(output_dir, "df_rmse.pkl")
    df_rmse.to_csv(rmse_csv_path, index=False)
    df_rmse.to_pickle(rmse_pkl_path)
    print(f"Exported df_rmse to: {rmse_csv_path} and {rmse_pkl_path}")
    
    # Export df_parameter
    param_csv_path = os.path.join(output_dir, "df_parameter.csv")
    param_pkl_path = os.path.join(output_dir, "df_parameter.pkl")
    df_parameter.to_csv(param_csv_path, index=False)
    df_parameter.to_pickle(param_pkl_path)
    print(f"Exported df_parameter to: {param_csv_path} and {param_pkl_path}")
    
    # Export df_time
    time_csv_path = os.path.join(output_dir, "df_time.csv")
    time_pkl_path = os.path.join(output_dir, "df_time.pkl")
    df_time.to_csv(time_csv_path, index=False)
    df_time.to_pickle(time_pkl_path)
    print(f"Exported df_time to: {time_csv_path} and {time_pkl_path}")

    # Export df_stats
    stats_csv_path = os.path.join(output_dir, "df_stats.csv")
    stats_pkl_path = os.path.join(output_dir, "df_stats.pkl")
    df_stats.to_csv(stats_csv_path, index=False)
    df_stats.to_pickle(stats_pkl_path)
    print(f"Exported df_stats to: {stats_csv_path} and {stats_pkl_path}")

    # Export df_est_data
    est_data_csv_path = os.path.join(output_dir, "df_est_data.csv")
    est_data_pkl_path = os.path.join(output_dir, "df_est_data.pkl")
    df_est_data.to_csv(est_data_csv_path, index=False)
    df_est_data.to_pickle(est_data_pkl_path)
    print(f"Exported df_est_data to: {est_data_csv_path} and {est_data_pkl_path}")

def parse_arguments():
    """
    Parse command-line arguments for input and output directories.
    
    Returns:
        argparse.Namespace: Parsed arguments containing input_dirs and output_dir
    """
    parser = argparse.ArgumentParser(
        description="Data Import and Processing Script for RMSE and Parameter Analysis",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
    python import_data.py
    python import_data.py --input-dir ../result/iden_2025/model_fullyear/
    python import_data.py --input-dir dir1 dir2 dir3 --output-dir ./output_data
    python import_data.py -i ../result/custom_dir/ -o ./custom_output/
        """
    )
    
    parser.add_argument(
        '-i', '--input-dir',
        nargs='+',
        default=[os.path.abspath(os.path.join(os.getcwd(), '../result/iden_2025/model_fullyear/'))],
        help='Input directory(ies) containing RMSE data (default: ../result/iden_2025/model_fullyear/)'
    )
    
    parser.add_argument(
        '-o', '--output-dir',
        default='./full_data',
        help='Output directory for exported data files (default: ./full_data)'
    )
    
    return parser.parse_args()

def main():
    """Main function to execute the complete data import and processing pipeline."""
    
    # Parse command-line arguments
    args = parse_arguments()
    
    # Configuration: Input and Output Directories
    RESULTS_DIRLIST = [os.path.abspath(path) for path in args.input_dir]
    OUTPUT_DIR = args.output_dir
    
    print("Starting data import and processing pipeline...")
    print(f"Input directories: {RESULTS_DIRLIST}")
    print(f"Output directory: {OUTPUT_DIR}")
    
    # Step 1: Process RMSE data
    df_rmse = process_rmse_data(RESULTS_DIRLIST)
    
    # Step 2: Process parameter data
    df_parameter = process_parameter_data(df_rmse, RESULTS_DIRLIST)
    
    # Step 3: Process time-series data
    df_time = process_timeseries_data(df_rmse, RESULTS_DIRLIST)

    # Step 4: Process optimization stats
    df_stats = process_optimization_stats(RESULTS_DIRLIST)

    # Step 5: Process global estimation data
    df_est_data = process_global_estimate_data(RESULTS_DIRLIST)
    
    # Step 6: Export all DataFrames
    export_dataframes(df_rmse, df_parameter, df_time, df_stats, df_est_data, OUTPUT_DIR)
    
    print("\nData processing pipeline completed successfully!")
    print(f"Final DataFrames: df_rmse ({df_rmse.shape}), df_parameter ({df_parameter.shape}), df_time ({df_time.shape}), df_stats ({df_stats.shape}), df_est_data ({df_est_data.shape})")
    
    return df_rmse, df_parameter, df_time, df_stats, df_est_data

if __name__ == "__main__":
    # Execute the main function when script is run directly
    df_rmse, df_parameter, df_time, df_stats, df_est_data = main()
