#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Create an array with sample data
my @array = (1..10);

print "Original array: " . join(", ", @array) . "\n";

# Manipulate the array: reverse, add elements, shuffle
@array = reverse @array;
push @array, (11, 12, 13);
@array = shuffle(@array);

print "Manipulated array: " . join(", ", @array) . "\n";

# Generate a random filename
my $random_name = "array_output_" . int(rand(10000)) . ".txt";

# Write the manipulated array to the file
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
print $fh join(", ", @array);
close($fh);

print "Array saved to file: $random_name\n";