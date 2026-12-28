use strict;
use warnings;
use List::Util qw(all);

sub main
{
    demonstrate('partition 2-way', \&partition_2way);
    demonstrate('partition 3-way', \&partition_3way);
}

sub demonstrate
{
    my ($label, $partition) = @_;
    print "==== ${label}\n";

    my $value_range_href = { begin => 10, end => 100 };
    my $values_aref = generate_random_values(20, $value_range_href);
    print_array($values_aref);
    quick_sort($values_aref, $partition);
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

sub quick_sort
{
    my ($aref, $partition, $range_href) = @_;

    $range_href = {
        begin => 0,
        end => scalar @$aref,
        %{$range_href // {}},
    };

    while ($range_href->{begin} < $range_href->{end} - 1) {
        my $middle_href = $partition->($aref, $range_href);
        my $n_left = $middle_href->{begin} - $range_href->{begin};
        my $n_right = $range_href->{end} - $middle_href->{end};

        if ($n_left < $n_right) {
            my $left_href = {
                begin => $range_href->{begin},
                end => $middle_href->{begin},
            };
            quick_sort($aref, $partition, $left_href);
            $range_href->{begin} = $middle_href->{end};
        }
        else {
            my $right_href = {
                begin => $middle_href->{end},
                end => $range_href->{end},
            };
            quick_sort($aref, $partition, $right_href);
            $range_href->{end} = $middle_href->{begin};
        }
    }
}

sub partition_2way
{
    my ($aref, $href) = @_;
    my $increasing_index = $href->{begin};
    my $decreasing_index = $href->{end} - 1;
    my $pivot = $aref->[random_range($href->{begin}, $href->{end})];

    while ($increasing_index <= $decreasing_index) {
        while ($aref->[$increasing_index] < $pivot) {
            $increasing_index++;
        }
        while ($aref->[$decreasing_index] > $pivot) {
            $decreasing_index--;
        }
        if ($increasing_index <= $decreasing_index) {
            swap($aref->[$increasing_index++], $aref->[$decreasing_index--]);
        }
    }

    {
        begin => $decreasing_index + 1,
        end => $increasing_index,
    };
}

sub partition_3way
{
    my ($aref, $href) = @_;
    my $i = $href->{begin};
    my $middle_href = { %$href };
    my $pivot = $aref->[random_range($href->{begin}, $href->{end})];

    while ($i < $middle_href->{end}) {
        if ($aref->[$i] < $pivot) {
            swap($aref->[$i++], $aref->[$middle_href->{begin}++]);
        }
        elsif ($aref->[$i] > $pivot) {
            swap($aref->[$i], $aref->[--$middle_href->{end}]);
        }
        else {
            $i++;
        }
    }

    $middle_href;
}

sub swap
{
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

unless (caller) {
    main();
}

