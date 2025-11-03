#!/usr/bin/perl
# Generated log error statistics
# Processed on Mon Nov  3 14:53:45 2025

my %error_counts = (
    'Authentication' => 1,
    'Database' => 3,
    'Server' => 1,
    'System' => 1,
);

# Print the results
print "Error Statistics:\n";
for my $error_type (sort keys %error_counts) {
    print "$error_type: $error_counts{$error_type}\n";
}
