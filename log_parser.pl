#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 函数：解析日志文件并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    my @error_lines = ();
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查错误、警告和严重错误
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        } elsif ($line =~ /critical|CRITICAL|Critical/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    # 创建结果哈希
    my %results = (
        'error_count' => $error_count,
        'warning_count' => $warning_count,
        'critical_count' => $critical_count,
        'error_lines' => \@error_lines
    );
    
    return %results;
}

# 函数：将结果写入随机命名的Perl脚本
sub write_results_to_file {
    my ($results_ref, $original_log_file) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志解析结果\n";
    print $out_fh "# 源日志文件: $original_log_file\n\n";
    
    print $out_fh "# 错误统计\n";
    print $out_fh "my \$error_count = " . $results_ref->{'error_count'} . ";\n";
    print $out_fh "my \$warning_count = " . $results_ref->{'warning_count'} . ";\n";
    print $out_fh "my \$critical_count = " . $results_ref->{'critical_count'} . ";\n\n";
    
    print $out_fh "# 详细错误信息\n";
    print $out_fh "my \@error_lines = (\n";
    foreach my $error_line (@{$results_ref->{'error_lines'}}) {
        # 转义引号和反斜杠
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 输出统计结果\n";
    print $out_fh "print \"日志解析结果:\\n\";\n";
    print $out_fh "print \"错误数量: \$error_count\\n\";\n";
    print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
    print $out_fh "print \"严重错误数量: \$critical_count\\n\";\n";
    print $out_fh "print \"总错误行数: \" . scalar(\@error_lines) . \"\\n\";\n";
    
    close($out_fh);
    
    print "结果已保存到: $random_filename\n";
    
    return $random_filename;
}

# 主程序
sub main {
    print "Perl日志解析脚本\n";
    print "==================\n\n";
    
    # 获取命令行参数或使用默认值
    my $log_file = $ARGV[0] || 'sample.log';
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志文件
    my %results = parse_log_file($log_file);
    
    # 将结果写入随机命名的文件
    my $output_file = write_results_to_file(\%results, $log_file);
    
    print "\n解析完成!\n";
    print "源文件: $log_file\n";
    print "输出文件: $output_file\n";
    print "错误数量: $results{error_count}\n";
    print "警告数量: $results{warning_count}\n";
    print "严重错误数量: $results{critical_count}\n";
}

# 如果直接运行此脚本，则执行主程序
if (!caller) {
    main();
}