use strict;
use warnings;
use List::Util qw(all);

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    comb_sort($values_aref);
    print_array($values_aref);
}

sub generate_random_values
{
    my ($n, $value_range_href) = @_;
    my ($begin, $end) = @{$value_range_href}{qw(begin end)};

    [map { random_range($begin, $end) } (0 .. $n - 1)];
}

sub random_range
{
    my ($begin, $end) = @_;

    int(rand($end - $begin)) + $begin;
}

sub print_array
{
    my ($aref) = @_;

    if (is_sorted($aref)) {
        print join(' ', @$aref), " (sorted)\n";
    }
    else {
        print join(' ', @$aref), " (not sorted)\n";
    }
}

sub is_sorted
{
    my ($aref) = @_;
    my $n = scalar @$aref;

    all { $aref->[$_] <= $aref->[$_ + 1] } (0 .. $n - 2);
}

sub comb_sort
{
    my ($aref) = @_;
    my $n = scalar @$aref;

    my $gap = $n;
    my $swapped = 0;

    do {
        $gap = to_next_gap($gap);
        $swapped = 0;

        for (my $i = 0; $i + $gap < $n; $i++) {
            if ($aref->[$i] > $aref->[$i + $gap]) {
                swap($aref->[$i], $aref->[$i + $gap]);
                $swapped = 1;
            }
        }
    }
    while (1 < $gap || $swapped);
}

sub to_next_gap
{
    my ($gap) = @_;

    return 1 if $gap <= 2;
    return 11 if 13 <= $gap && $gap <= 15;
    return int($gap / 1.3);
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

