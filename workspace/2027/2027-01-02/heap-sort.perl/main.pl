use strict;
use warnings;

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

sub heap_sort
{
    my ($values_aref) = @_;
    heap_build($values_aref);
    heap_pop_all($values_aref);
}

sub heap_build
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    for (my $i = int($n / 2) - 1; $i >= 0; $i--) {
        heap_shift_down($values_aref, $n, $i);
    }
}

sub heap_pop_all
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);

    for (my $end = $n; $end > 1; $end--) {
        heap_pop($values_aref, $end);
    }
}

sub heap_pop
{
    my ($values_aref, $n) = @_;

    swap($values_aref->[$n - 1], $values_aref->[0]);
    heap_shift_down($values_aref, $n - 1, 0);
}

sub heap_shift_down
{
    my ($values_aref, $n, $i) = @_;

    while ($i * 2 + 1 < $n) {
        my $maximum_index = $i;
        my $left_index = $i * 2 + 1;
        my $right_index = $i * 2 + 2;

        if ($left_index < $n && $values_aref->[$left_index] > $values_aref->[$maximum_index]) {
            $maximum_index = $left_index;
        }
        if ($right_index < $n && $values_aref->[$right_index] > $values_aref->[$maximum_index]) {
            $maximum_index = $right_index;
        }
        if ($i == $maximum_index) {
            last;
        }

        swap($values_aref->[$i], $values_aref->[$maximum_index]);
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

