use strict;
use warnings;
use List::Util qw(all min);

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

sub merge_sort
{
    my ($aref) = @_;
    my $n = scalar @$aref;

    my $buffer_aref = [(undef) x $n];
    my $input_aref = $aref;
    my $output_aref = $buffer_aref;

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

    if ($aref == $output_aref) {
        @$aref = @$buffer_aref;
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

