use strict;
use warnings;
use List::Util qw(all);

sub main
{
    my $value_range_href = { begin => 0, end => 10 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    distribution_counting_sort($values_aref, $value_range_href);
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

sub distribution_counting_sort
{
    my ($aref, $value_range_href) = @_;
    my $n = scalar @$aref;
    my @buffer = (undef) x $n;
    my $n_counts = $value_range_href->{end} - $value_range_href->{begin};
    my @counts = (0) x $n_counts;

    for (my $i = 0; $i < $n; $i++) {
        $counts[$aref->[$i] - $value_range_href->{begin}]++;
    }

    for (my $i = 1; $i < $n_counts; $i++) {
        $counts[$i] += $counts[$i - 1];
    }

    for (my $i = $n - 1; 0 <= $i; $i--) {
        $buffer[--$counts[$aref->[$i] - $value_range_href->{begin}]] = $aref->[$i];
    }

    @$aref = @buffer;
}

unless (caller) {
    main();
}

