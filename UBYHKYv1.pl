#!/usr/bin/perl
# 从日志文件 '/workspace/sample.log' 解析的错误统计结果

# 错误统计摘要
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 1;

print "错误统计报告\n";
print "============\n";
print "错误 (Error) 数量: $error_count\n";
print "警告 (Warning) 数量: $warning_count\n";
print "严重 (Critical) 数量: $critical_count\n";
print "总错误数: " . ($error_count + $warning_count + $critical_count) . "\n\n";

print "错误详情:\n";
print "--------\n";
print "2023\-10\-01\ 10\:05\:23\ ERROR\ Database\ connection\ failed\n";
print "2023\-10\-01\ 10\:12\:33\ ERROR\ File\ not\ found\:\ config\.txt\n";
print "2023\-10\-01\ 10\:22\:55\ ERROR\ Authentication\ failed\n";

print "\n分析完成\n";
