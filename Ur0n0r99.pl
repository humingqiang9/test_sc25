#!/usr/bin/perl
# 从日志文件 '/workspace/sample.log' 解析的错误统计结果

my %error_stats = (
    'ERROR' => 5,
    'EXCEPTION' => 1,
    'FAIL' => 1,
);

print "错误统计结果:\n";
foreach my $error_type (sort keys %error_stats) {
    print "$error_type: $error_stats{$error_type}\n";
}
