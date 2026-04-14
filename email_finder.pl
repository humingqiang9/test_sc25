#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Пример текста для поиска
my $text = q{
Контакты для связи:
support@example.com
admin@test.org
john.doe+newsletter@company.co.uk
invalid-email@
another.invalid@domain
valid_email123@sub.domain.com
};

# Поиск всех email в тексте
my @emails = ($text =~ /($email_regex)/g);

# Генерация случайного имени файла
my $random_name = int(rand(100000));
my $filename = "emails_$random_name.txt";

# Сохранение результатов в файл
open(my $fh, '>', $filename) or die "Не удалось открыть файл $filename: $!";
print $fh "Найденные email адреса:\n";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "Результаты сохранены в файл: $filename\n";
print "Найдено email: " . scalar(@emails) . "\n";
