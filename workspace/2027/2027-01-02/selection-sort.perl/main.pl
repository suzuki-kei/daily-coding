use strict;
use warnings;

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    selection_sort($values_aref);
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

sub selection_sort
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    for (my $begin = 0; $begin + 1 < $n; $begin++) {
        my $minimum_index = $begin;

        for (my $i = $begin + 1; $i < $n; $i++) {
            if ($values_aref->[$i] < $values_aref->[$minimum_index]) {
                $minimum_index = $i;
            }
        }
        swap($values_aref->[$begin], $values_aref->[$minimum_index]);
    }
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

