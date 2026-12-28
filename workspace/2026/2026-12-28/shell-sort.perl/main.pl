use strict;
use warnings;
use List::Util qw(all);

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    shell_sort($values_aref);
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

sub shell_sort
{
    my ($aref) = @_;
    my $n = scalar @$aref;

    for (my $gap = to_initial_gap($n); 1 <= $gap; $gap = int($gap / 3)) {
        for (my $end = $gap; $end < $n; $end++) {
            my $i = $end;
            my $value = $aref->[$end];

            while ($gap <= $i && $value < $aref->[$i - $gap]) {
                $aref->[$i] = $aref->[$i - $gap];
                $i -= $gap;
            }
            $aref->[$i] = $value;
        }
    }
}

sub to_initial_gap
{
    my ($n) = @_;
    my $gap = 1;

    while ($gap * 3 + 1 < $n) {
        $gap = $gap * 3 + 1;
    }

    $gap;
}

unless (caller) {
    main();
}

