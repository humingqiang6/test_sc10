#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: /workspace/sample.log
# Total errors found: 5

sub get_error_count {
    return 5;
}

# Error lines:
# ERROR: Database connection failed
# FATAL: Connection failed after 3 attempts
# CRITICAL: Unable to process requests
# ERROR: Failed to send notification email
# EXCEPTION: NullPointerException in module XYZ

# End of analysis

# Example usage:
print "Total errors found: " . get_error_count() . "\n";
