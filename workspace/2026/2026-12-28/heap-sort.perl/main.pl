use strict;
use warnings;
use List::Util qw(all);

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    heap_sort($values_aref);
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

sub heap_sort
{
    my ($aref) = @_;

    heap_build($aref);
    heap_pop_all($aref);
}

sub heap_build
{
    my ($aref) = @_;
    my $n = scalar @$aref;

    for (my $i = int($n / 2) - 1; 0 <= $i; $i--) {
        heap_shift_down($aref, $n, $i);
    }
}

sub heap_pop_all
{
    my ($aref) = @_;

    for (my $n = scalar @$aref; 1 <= $n; $n--) {
        heap_pop($aref, $n);
    }
}

sub heap_pop
{
    my ($aref, $n) = @_;

    swap($aref->[$n - 1], $aref->[0]);
    heap_shift_down($aref, $n - 1, 0);
}

sub heap_shift_down
{
    my ($aref, $n, $i) = @_;

    while ($i * 2 + 1 < $n) {
        my $maximum_index = $i;
        my $left_index = $i * 2 + 1;
        my $right_index = $i * 2 + 2;

        if ($left_index < $n && $aref->[$left_index] > $aref->[$maximum_index]) {
            $maximum_index = $left_index;
        }
        if ($right_index < $n && $aref->[$right_index] > $aref->[$maximum_index]) {
            $maximum_index = $right_index;
        }
        if ($i == $maximum_index) {
            last;
        }

        swap($aref->[$i], $aref->[$maximum_index]);
        $i = $maximum_index;
    }
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

