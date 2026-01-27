#!/usr/bin/perl
use strict;
use warnings;
use Getopt::Long;

# Default file to read from
my $file = 'input.txt';

# Parse command line arguments
GetOptions(
    "file=s" => \$file,
);

# Check if file exists
unless (-e $file) {
    die "Error: File '$file' not found!\n";
}

# Read the file and count word frequencies
my %word_counts;

open(my $fh, '<', $file) or die "Cannot open file '$file': $!\n";

while (my $line = <$fh>) {
    # Remove trailing newline
    chomp $line;
    
    # Split line into words (alphanumeric sequences)
    my @words = split(/\W+/, $line);
    
    foreach my $word (@words) {
        next unless length($word);  # Skip empty strings
        
        # Convert to lowercase for case-insensitive counting
        my $lower_word = lc($word);
        
        # Increment the count for this word
        $word_counts{$lower_word}++;
    }
}

close($fh);

# Sort words by frequency (descending) and then alphabetically
foreach my $word (sort { 
    $word_counts{$b} <=> $word_counts{$a} || $a cmp $b 
} keys %word_counts) {
    printf("%s: %d\n", $word, $word_counts{$word});
}