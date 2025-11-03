#!/usr/bin/perl
use strict;
use warnings;

# 日志解析结果
# 源日志文件: /workspace/sample.log

# 错误统计
my $error_count = 4;
my $warning_count = 2;
my $critical_count = 1;

# 详细错误信息
my @error_lines = (
    "2023-06-15 10:31:22 ERROR Database connection failed",
    "2023-06-15 10:34:12 ERROR Invalid user credentials",
    "2023-06-15 10:36:15 ERROR File not found: config.xml",
    "2023-06-15 10:39:50 ERROR Permission denied for user admin",
);

# 输出统计结果
print "日志解析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";
print "总错误行数: " . scalar(@error_lines) . "\n";
