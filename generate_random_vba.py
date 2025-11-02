import random
import string
import os

def generate_random_vba_file():
    # Read the content of the original VBA macro
    with open('format_excel_macro.vba', 'r') as file:
        vba_content = file.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.vba'
    
    # Write the content to the new randomly named file
    with open(random_name, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()