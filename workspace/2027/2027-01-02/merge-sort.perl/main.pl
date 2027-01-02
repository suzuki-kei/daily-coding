use strict;
use warnings;
use List::Util qw(min);

sub main
{
    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    merge_sort($values_aref);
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

sub merge_sort
{
    my ($values_aref) = @_;
    my $n = scalar(@$values_aref);
    my @buffer = (undef) x $n;
    my $input_aref = $values_aref;
    my $output_aref = \@buffer;

    for (my $chunk_size = 1; $chunk_size < $n; $chunk_size *= 2) {
        for (my $i = 0; $i < $n; $i += $chunk_size * 2) {
            merge(
                $output_aref,
                $i,
                $input_aref,
                $i,
                min($n, $i + $chunk_size),
                min($n, $i + $chunk_size),
                min($n, $i + $chunk_size * 2));
        }

        swap($input_aref, $output_aref);
    }

    if ($values_aref == $output_aref) {
        @$values_aref = @buffer;
    }
}

sub merge
{
    my ($output_aref, $output_index, $input_aref, $begin1, $end1, $begin2, $end2) = @_;

    while ($begin1 < $end1 && $begin2 < $end2) {
        if ($input_aref->[$begin1] <= $input_aref->[$begin2]) {
            $output_aref->[$output_index++] = $input_aref->[$begin1++];
        }
        else {
            $output_aref->[$output_index++] = $input_aref->[$begin2++];
        }
    }

    while ($begin1 < $end1) {
        $output_aref->[$output_index++] = $input_aref->[$begin1++];
    }

    while ($begin2 < $end2) {
        $output_aref->[$output_index++] = $input_aref->[$begin2++];
    }
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

