#!/usr/bin/env python2

import os
import sys
import argparse
from mopy import open_modelica
from mopy import add_connection
from mopy import save_changes
from mopy import generate_new_model
from mopy import extend_old_model
from mopy import add_component, add_parameter

MODEL_COMPLEXITY = {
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
    1: "glo",
    2: "glodir",
    7: "actrad"
}

INTERNAL_GAIN = {
    0: "ful"
}

SOLAR_NODE = {
    0: "sinzon",
    1: "sinint",
    6: "sinext"
}

INFILTRATION = {
    0: "sininf",
    1: "noinf"
}

def main():
    # Set up argument parser
    parser = argparse.ArgumentParser(description='Generate Modelica files with optional model name and case name')
    parser.add_argument('-m', '--model', default='RC_BESTEST', 
                       help='Name of the Modelica model to process (default: RC_BESTEST)')
    parser.add_argument('-c', '--case', default=None, 
                       help='Optional case name to append to model name (default: None)')
    
    # Parse arguments
    args = parser.parse_args()
    
    model_name = args.model
    case_name = args.case
    
    print("Using model name: {}".format(model_name))
    if case_name:
        print("Using case name: {}".format(case_name))
    else:
        print("No case name specified")
    
    # Construct file paths, adding case_name if provided
    if case_name:
        original_file_path = '../../Model/{}_{}.mo'.format(model_name, case_name)
        new_file_path = '../../Model/{}_{}_int.mo'.format(model_name, case_name)
    else:
        original_file_path = '../../Model/{}.mo'.format(model_name)
        new_file_path = '../../Model/{}_int.mo'.format(model_name)

    # Open the source file in read mode
    with open(original_file_path, 'r') as source_file:
        # Read the content of the source file
        content = source_file.read()

    # Open the destination file in write mode
    with open(new_file_path, 'w') as dest_file:
        # Write the content to the destination file
        dest_file.write(content)

    print("File copy completed successfully.")

    # Call the function to generate files
    generate_modelica_files(new_file_path, model_name)

def generate_modelica_files(base_file_path, model_name):
    if not os.path.exists('modelica_files'):
        os.makedirs('modelica_files')


    # Stage 1: Open models based on MODEL_COMPLEXITY
    for model_com in MODEL_COMPLEXITY:
        model_complexity = MODEL_COMPLEXITY[model_com]

        # Stage 2: Create models based on MODEL_COMPLEXITY and RADIATIVE_INPUT
        for rad_inp in RADIATIVE_INPUT:
            radiative_input = RADIATIVE_INPUT[rad_inp]
            #select current parameters
            model_path = '{}.{}'.format(model_name, radiative_input)
            model_content, base_full_content = open_modelica(base_file_path, model_path)
            new_model_name = "{}_{}".format(model_complexity, radiative_input)
            new_full_content = generate_new_model(base_full_content, model_content, new_model_name)
            new_full_content = extend_old_model(new_full_content, model_complexity, new_model_name)

            save_changes(base_file_path, new_full_content)

            # Continue adding SOLAR_NODE and INFILTRATION in nested loops if needed
            for sol_nod in SOLAR_NODE:
                solar_node = SOLAR_NODE[sol_nod]
                # Add E and select the special case
                if (model_complexity[-1] in ['G']) and (solar_node[-3:] in ['flo']):
                    continue
                if (model_complexity[:2] in ['C2']) and (solar_node[:3] in ['dua']):
                    continue
                if (model_complexity in ['C1_E', 'C2_G', 'C21_G']) and (solar_node[-3:] in ['ext']):
                    continue
                if (model_complexity[-1] in ['E']) and (solar_node[-3:] in ['int']):
                    continue

                if radiative_input in ['adj']:
                    if solar_node[:3] == 'sin':
                        continue
                else:
                    if solar_node[:3]== 'dua':
                        continue
                
                model_path = '{}.{}'.format(model_name, solar_node)
                model_content, base_full_content = open_modelica(base_file_path, model_path)
                old_model_name = "{}_{}".format(model_complexity, radiative_input)
                new_model_name = "{}_{}_{}".format(model_complexity, radiative_input,solar_node)
                new_full_content = generate_new_model(base_full_content, model_content, new_model_name)
                new_full_content = extend_old_model(new_full_content, old_model_name, new_model_name)

                save_changes(base_file_path, new_full_content)

                for intgain in INTERNAL_GAIN:
                    internal_gain = INTERNAL_GAIN[intgain]
                    model_path = '{}.{}'.format(model_name, internal_gain)
                    model_content, base_full_content = open_modelica(base_file_path, model_path)
                    old_model_name = "{}_{}_{}".format(model_complexity, radiative_input,solar_node)
                    new_model_name = "{}_{}_{}_{}".format(model_complexity, radiative_input,solar_node,internal_gain)
                    new_full_content = generate_new_model(base_full_content, model_content, new_model_name)
                    new_full_content = extend_old_model(new_full_content, old_model_name, new_model_name)
                    save_changes(base_file_path, new_full_content)

                    for infil in INFILTRATION:
                        infiltration = INFILTRATION[infil]
                        model_path = '{}.{}'.format(model_name, infiltration)
                        model_content, base_full_content = open_modelica(base_file_path, model_path)
                        old_model_name = "{}_{}_{}_{}".format(model_complexity, radiative_input,solar_node,internal_gain)
                        new_model_name = "{}_{}_{}_{}_{}".format(model_complexity, radiative_input,solar_node,internal_gain,infiltration)
                        new_full_content = generate_new_model(base_full_content, model_content, new_model_name)
                        new_full_content = extend_old_model(new_full_content, old_model_name, new_model_name)
                        save_changes(base_file_path, new_full_content)

if __name__ == '__main__':
    main()