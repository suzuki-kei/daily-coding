#include <iostream>
#include <random>
#include <ranges>
#include <vector>

class Random
{
    private:
        std::default_random_engine m_engine;

    public:
        Random()
            : m_engine(std::random_device()())
        {
        }

        double uniform()
        {
            std::uniform_real_distribution<double> distribution(0.0, 1.0);
            return uniform(distribution);
        }

        double uniform(std::uniform_real_distribution<double> distribution)
        {
            return distribution(m_engine);
        }
};

std::vector<int> selection_without_replacement(int n, std::ranges::iota_view<int, int> range, Random &random);
std::ostream &operator<<(std::ostream &ostream, const std::vector<int> &values);

int main()
{
    Random random;
    std::cout << selection_without_replacement(20, std::ranges::views::iota(0, 10), random) << std::endl;
    std::cout << selection_without_replacement(20, std::ranges::views::iota(10, 100), random) << std::endl;

    return 0;
}

std::vector<int> selection_without_replacement(int n, std::ranges::iota_view<int, int> range, Random &random)
{
    std::vector<int> values;

    for (int value : range)
    {
        const int n_remaining = n - values.size();
        const int n_candidates_remaining = range.back() - value + 1;
        const double selection_probability = n_remaining / static_cast<double>(n_candidates_remaining);

        if (random.uniform() < selection_probability)
            values.push_back(value);
    }

    return values;
}

std::ostream &operator<<(std::ostream &ostream, const std::vector<int> &values)
{
    const char *separator = "";

    for (int value : values)
    {
        ostream << separator << value;
        separator = " ";
    }

    return ostream;
}

