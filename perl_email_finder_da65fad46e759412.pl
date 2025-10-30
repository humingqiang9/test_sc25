#!/usr/bin/perl
use strict;
use warnings;

# Тестовая строка с email-адресами
my $text = 'Please contact us at support@example.com or sales@company.org for more information.';

# Регулярное выражение для поиска email-адресов
my @emails = $text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Сохраняем найденные email-адреса в файл
if (@emails) {
    open(my $fh, '>', 'found_emails.txt') or die "Could not open file 'found_emails.txt' $!";
    foreach my $email (@emails) {
        print $fh "$email\n";
    }
    close($fh);
    print "\nEmails saved to found_emails.txt\n";
} else {
    print "No emails found.\n";
}