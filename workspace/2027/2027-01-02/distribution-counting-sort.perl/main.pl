use strict;
use warnings;

sub main
{
    demonstrate('value_range = [0, 10)', { begin => 0, end => 10 });
    demonstrate('value_range = [10, 100)', { begin => 10, end => 100 });
}

sub demonstrate
{
    my ($label, $value_range_href) = @_;
    print "# ${label}\n";

    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    distribution_counting_sort($values_aref, $value_range_href);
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

sub distribution_counting_sort
{
    my ($values_aref, $value_range_href) = @_;
    my $n = scalar(@$values_aref);
    my $n_counts = $value_range_href->{end} - $value_range_href->{begin};
    my @counts = (0) x $n_counts;
    my @buffer = (undef) x $n;

    for (my $i = 0; $i < $n; $i++) {
        $counts[$values_aref->[$i] - $value_range_href->{begin}]++;
    }

    for (my $i = 1; $i < $n_counts; $i++) {
        $counts[$i] += $counts[$i - 1];
    }

    for (my $i = $n - 1; $i >= 0; $i--) {
        my $counts_index = $values_aref->[$i] - $value_range_href->{begin};
        $buffer[--$counts[$counts_index]] = $values_aref->[$i];
    }

    @$values_aref = @buffer;
}

unless (caller) {
    main();
}

