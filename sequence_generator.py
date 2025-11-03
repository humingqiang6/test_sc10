import random
import string

def generate_sequence_with_list_comprehension():
    # Simulate Erlang list comprehension: [X * 2 || X <- lists:seq(1, 10)]
    # This generates a sequence of numbers from 1 to 10, multiplied by 2
    sequence = [x * 2 for x in range(1, 11)]
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"sequence_output_{random_suffix}.txt"
    
    # Write the sequence to the file
    with open(filename, 'w') as f:
        f.write(f"Generated sequence: {sequence}\n")
        f.write(f"Length: {len(sequence)}\n")
        f.write(f"Original range: 1 to 10\n")
        f.write(f"Operation: multiplied by 2\n")
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename

if __name__ == "__main__":
    generate_sequence_with_list_comprehension()