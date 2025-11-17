#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log and count errors
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    # Open log file
    open my $fh, '<', $log_file or die "Cannot open '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # Read file line by line
    while (my $line = <$fh>) {
        chomp $line;
        # Look for error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|failed/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close $fh;
    
    return ($error_count, \@error_lines);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Get log file path from command line argument or use default
my $log_file = shift @ARGV;
if (!$log_file) {
    print "Usage: $0 <log_file_path>\n";
    print "Or create a sample log file to test:\n";
    print "  echo -e 'INFO: System started\\nERROR: Database connection failed\\nINFO: Retrying connection\\nFATAL: Connection failed' > sample.log\n";
    print "  perl $0 sample.log\n";
    exit 1;
}

# Parse the log file
my ($error_count, $error_lines) = parse_log_and_count_errors($log_file);

# Print results
print "Log file: $log_file\n";
print "Total errors found: $error_count\n";
print "\nError lines:\n";
for my $line (@$error_lines) {
    print "  $line\n";
}

# Generate random filename for the output script
my $output_file = generate_random_filename();

# Create a new Perl script with the analysis results
open my $out_fh, '>', $output_file or die "Cannot create '$output_file': $!";
print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";
print $out_fh "sub get_error_count {\n";
print $out_fh "    return $error_count;\n";
print $out_fh "}\n\n";
print $out_fh "# Error lines:\n";
for my $line (@$error_lines) {
    print $out_fh "# $line\n";
}
print $out_fh "\n# End of analysis\n";
print $out_fh "\n";
print $out_fh "# Example usage:\n";
print $out_fh "print \"Total errors found: \" . get_error_count() . \"\\n\";\n";

close $out_fh;

print "\nResults saved to: $output_file\n";
print "The file contains a Perl script with the error count and details.\n";