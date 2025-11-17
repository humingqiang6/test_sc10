#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: /workspace/test.log
# Total errors found: 4

sub get_error_count {
    return 4;
}

# Error lines:
# 2023-01-01 10:00:03 ERROR Failed to connect to database
# 2023-01-01 10:00:05 ERROR Connection timeout
# 2023-01-01 10:00:07 CRITICAL System overload
# 2023-01-01 10:00:09 FATAL System shutdown initiated

# End of analysis

# Example usage:
print "Total errors found: " . get_error_count() . "\n";
