#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数

sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误：日志文件 '$log_file' 不存在。\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my %error_counts = ();
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误关键词的行
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
            # 提取错误类型
            my ($error_type) = $line =~ /(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i;
            $error_counts{uc($error_type)}++;
        }
    }
    
    close($fh);
    
    # 输出统计结果
    print "日志文件 '$log_file' 分析结果：\n";
    print "总行数: $total_lines\n";
    print "错误统计:\n";
    
    if (keys %error_counts == 0) {
        print "未发现错误\n";
    } else {
        foreach my $error_type (sort keys %error_counts) {
            print "$error_type: $error_counts{$error_type}\n";
        }
    }
    
    # 生成随机命名的.pl文件来保存结果
    my $random_filename = generate_random_name();
    
    # 写入结果到随机命名的.pl文件
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 从日志文件 '$log_file' 解析的错误统计结果\n\n";
    print $out_fh "my \%error_stats = (\n";
    
    if (keys %error_counts > 0) {
        foreach my $error_type (sort keys %error_counts) {
            print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
        }
    } else {
        print $out_fh "    'NO_ERRORS' => 0,\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "print \"错误统计结果:\\n\";\n";
    print $out_fh "foreach my \$error_type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"\$error_type: \$error_stats{\$error_type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "\n结果已保存到随机命名的文件: $random_filename\n";
}

# 主程序
if (@ARGV != 1) {
    print "用法: $0 <log_file>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);