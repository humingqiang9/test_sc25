#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns
        if ($line =~ /(ERROR|Error|error|CRITICAL|Critical|critical|FATAL|Fatal|fatal)/i) {
            # Extract the specific error type
            if ($line =~ /(?:ERROR|Error|error|CRITICAL|Critical|critical|FATAL|Fatal|fatal)[:\s-]+([A-Za-z0-9_]+)/i) {
                my $error_type = $1;
                $error_counts{$error_type}++;
            } else {
                # If no specific error type found, count as general error
                $error_counts{"GENERAL_ERROR"}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to save results to a random named .pl file
sub save_results {
    my (%error_counts) = @_;
    
    my $random_filename = generate_random_filename();
    open(my $fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "# Generated log error statistics\n";
    print $fh "# Processed on " . localtime() . "\n\n";
    print $fh "my \%error_counts = (\n";
    
    for my $error_type (sort keys %error_counts) {
        print $fh "    '$error_type' => $error_counts{$error_type},\n";
    }
    
    print $fh ");\n\n";
    print $fh "# Print the results\n";
    print $fh "print \"Error Statistics:\\n\";\n";
    print $fh "for my \$error_type (sort keys \%error_counts) {\n";
    print $fh "    print \"\$error_type: \$error_counts{\$error_type}\\n\";\n";
    print $fh "}\n";
    
    close($fh);
    
    print "Results saved to: $random_filename\n";
}

# Main script
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

print "Parsing log file: $log_file\n";

my %error_counts = parse_log_file($log_file);

if (keys %error_counts == 0) {
    print "No errors found in the log file.\n";
} else {
    print "Errors found:\n";
    for my $error_type (sort keys %error_counts) {
        print "$error_type: $error_counts{$error_type}\n";
    }
    
    print "\nSaving results...\n";
    save_results(%error_counts);
}

print "Done.\n";