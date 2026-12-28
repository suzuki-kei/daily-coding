use strict;
use warnings;
use List::Util qw(all);

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    shaker_sort($values_aref);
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

sub shaker_sort
{
    my ($aref) = @_;
    my $first = 0;
    my $last = scalar(@$aref) - 1;

    while ($first < $last) {
        for (my $i = $first; $i + 1 <= $last; $i++) {
            if ($aref->[$i] > $aref->[$i + 1]) {
                swap($aref->[$i], $aref->[$i + 1]);
            }
        }
        $last--;

        for (my $i = $last; $first <= $i - 1; $i--) {
            if ($aref->[$i] < $aref->[$i - 1]) {
                swap($aref->[$i], $aref->[$i - 1]);
            }
        }
        $first++;
    }
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

