use strict;
use warnings;

sub main
{
    demonstrate('partition 2-way', \&partition_2way);
    demonstrate('partition 3-way', \&partition_3way);
}

sub demonstrate
{
    my ($label, $partition) = @_;
    print "# ${label}\n";

    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    quick_sort($values_aref, $partition);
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

sub quick_sort
{
    my ($values_aref, $partition, $range_href) = @_;
    $range_href //= { begin => 0, end => scalar(@$values_aref) };

    while ($range_href->{begin} < $range_href->{end} - 1) {
        my $middle_href = $partition->($values_aref, $range_href);
        my $n_left = $middle_href->{begin} - $range_href->{begin};
        my $n_right = $range_href->{end} - $middle_href->{end};

        if ($n_left < $n_right) {
            my $left_href = {
                begin => $range_href->{begin},
                end => $middle_href->{begin},
            };
            quick_sort($values_aref, $partition, $left_href);
            $range_href = {
                begin => $middle_href->{end},
                end => $range_href->{end},
            };
        } else {
            my $right_href = {
                begin => $middle_href->{end},
                end => $range_href->{end},
            };
            quick_sort($values_aref, $partition, $right_href);
            $range_href = {
                begin => $range_href->{begin},
                end => $middle_href->{begin},
            };
        }
    }
}

sub partition_2way
{
    my ($values_aref, $range_href) = @_;
    my $increasing_index = $range_href->{begin};
    my $decreasing_index = $range_href->{end} - 1;
    my $pivot = $values_aref->[random_range($range_href)];

    while ($increasing_index <= $decreasing_index) {
        while ($values_aref->[$increasing_index] < $pivot) {
            $increasing_index++;
        }
        while ($values_aref->[$decreasing_index] > $pivot) {
            $decreasing_index--;
        }
        if ($increasing_index <= $decreasing_index) {
            swap($values_aref->[$increasing_index++], $values_aref->[$decreasing_index--]);
        }
    }

    return {
        begin => $decreasing_index + 1,
        end => $increasing_index,
    };
}

sub partition_3way
{
    my ($values_aref, $range_href) = @_;
    my $i = $range_href->{begin};
    my $middle_href = { %$range_href };
    my $pivot = $values_aref->[random_range($range_href)];

    while ($i < $middle_href->{end}) {
        if ($values_aref->[$i] < $pivot) {
            swap($values_aref->[$i++], $values_aref->[$middle_href->{begin}++]);
        }
        elsif ($values_aref->[$i] > $pivot) {
            swap($values_aref->[$i], $values_aref->[--$middle_href->{end}]);
        } else {
            $i++;
        }
    }

    return $middle_href;
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

