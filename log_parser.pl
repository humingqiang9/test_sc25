#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径(可选)]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件进行读取
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误关键字
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    } 
    elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    }
    elsif ($line =~ /critical|CRITICAL|Critical/i) {
        $critical_count++;
    }
}

close($fh);

# 准备输出内容
my $output_content = <<EOF;
#!/usr/bin/perl
# 从日志文件 '$log_file' 解析的错误统计结果

# 错误统计摘要
my \$error_count = $error_count;
my \$warning_count = $warning_count;
my \$critical_count = $critical_count;

print "错误统计报告\\n";
print "============\\n";
print "错误 (Error) 数量: \$error_count\\n";
print "警告 (Warning) 数量: \$warning_count\\n";
print "严重 (Critical) 数量: \$critical_count\\n";
print "总错误数: " . (\$error_count + \$warning_count + \$critical_count) . "\\n\\n";

print "错误详情:\\n";
print "--------\\n";
EOF

# 添加错误详情
foreach my $error_line (@error_lines) {
    $output_content .= "print \"" . quotemeta($error_line) . "\\n\";\n";
}

$output_content .= "\nprint \"\\n分析完成\\n\";\n";

# 写入输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh $output_content;
close($out_fh);

print "日志分析完成！统计结果已保存到: $output_file\n";
print "发现 $error_count 个错误, $warning_count 个警告, $critical_count 个严重错误\n";