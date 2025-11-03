#!/usr/bin/perl
use strict;
use warnings;

# 日志解析结果
# 源日志文件: /workspace/test.log

# 错误统计
my $error_count = 2;
my $warning_count = 1;
my $critical_count = 1;

# 详细错误信息
my @error_lines = (
    "2023-06-15 09:05:10 ERROR Connection timeout to server",
    "2023-06-15 09:25:50 ERROR Failed to write to database",
);

# 输出统计结果
print "日志解析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";
print "总错误行数: " . scalar(@error_lines) . "\n";
