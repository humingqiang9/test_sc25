#!/usr/bin/perl
use strict;
use warnings;

# Check if a file is provided as an argument
if (@ARGV != 1) {
    print "Usage: $0 <text_file>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

# Hash to store word frequencies
my %word_freq = ();

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric characters and apostrophes within words)
    $line = lc($line);
    while ($line =~ /(\w+(?:'\w+)?)/g) {
        my $word = $1;
        $word_freq{$word}++;
    }
}

close($fh);

# Sort the words by frequency (in descending order)
my @sorted_words = sort { $word_freq{$b} <=> $word_freq{$a} } keys %word_freq;

# Print the word frequencies
print "Word frequencies in '$filename':\n";
print "-------------------------------\n";
foreach my $word (@sorted_words) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}