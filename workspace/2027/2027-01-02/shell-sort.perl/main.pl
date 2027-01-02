use strict;
use warnings;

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
    my @values = map { random_range($value_range_href) } (0 .. $n - 1);
    my $values_aref = [@values];
    return $values_aref;
}

sub random_range
{
    my ($value_range_href) = @_;
    my $begin = $value_range_href->{begin};
    my $end = $value_range_href->{end};
    int(rand($end - $begin)) + $begin;
}

sub print_array
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    if (is_sorted($values_aref)) {
        print join(' ', @$values_aref), " (sorted)\n";
    }
    else {
        print join(' ', @$values_aref), " (not sorted)\n";
    }
}

sub is_sorted
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    for (my $i = 0; $i + 1 < $n; $i++) {
        if ($values_aref->[$i] > $values_aref->[$i + 1]) {
            return 0;
        }
    }

    return 1;
}

sub shell_sort
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    for (my $gap = to_initial_gap($n); $gap >= 1; $gap = int($gap / 3)) {
        for (my $end = $gap; $end < $n; $end++) {
            my $i = $end;
            my $value = $values_aref->[$end];

            while ($i >= $gap && $value < $values_aref->[$i - $gap]) {
                $values_aref->[$i] = $values_aref->[$i - $gap];
                $i -= $gap;
            }
            $values_aref->[$i] = $value;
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

    return $gap;
}

unless (caller) {
    main();
}

