#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output script
my $random_name = "log_parser_" . int(rand(100000)) . ".pl";

print "Generating log parser script with random name: $random_name\n";

# Create the log parser script content
my $script_content = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Log Error Counter Script
# This script parses a log file and counts error occurrences

# Check if a log file is provided as an argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    print "Example: $0 /var/log/application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of errors
    if ($line =~ /error|Error|ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    if ($line =~ /warning|Warning|WARNING/i) {
        $warning_count++;
    }
    
    if ($line =~ /critical|Critical|CRITICAL|fatal|Fatal|FATAL/i) {
        $critical_count++;
    }
}

close($fh);

# Print the results
print "Log File Analysis Results:\n";
print "==========================\n";
print "File: $log_file\n";
print "Total Errors: $error_count\n";
print "Total Warnings: $warning_count\n";
print "Total Critical/Fatal: $critical_count\n";
print "\nFirst 5 error lines:\n";
for my $i (0..min(4, $#error_lines)) {
    print "  $error_lines[$i]\n";
}

# Helper function to find minimum of two values
sub min {
    my ($a, $b) = @_;
    return $a < $b ? $a : $b;
}
EOF

# Write the script to the randomly named file
open(my $out_fh, '>', $random_name) or die "Could not create file '$random_name': $!";
print $out_fh $script_content;
close($out_fh);

print "Log parser script successfully created: $random_name\n";
print "Make sure to make it executable with: chmod +x $random_name\n";
print "Then run it with: perl $random_name <path_to_log_file>\n";