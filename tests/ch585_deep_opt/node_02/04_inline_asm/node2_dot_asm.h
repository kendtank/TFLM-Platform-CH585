#ifndef CH585_DEEP_OPT_NODE2_DOT_ASM_H_
#define CH585_DEEP_OPT_NODE2_DOT_ASM_H_

#include <cstdint>

namespace ch585_node2_asm {

// Two adjacent output channels, each with a 12-element signed INT8 dot.
// The precomputed zero-point correction is included in the initial sums.
inline __attribute__((always_inline)) void DotPair12(
    const int8_t* input, const int8_t* weights0, const int8_t* weights1,
    int32_t correction0, int32_t correction1, int32_t& result0,
    int32_t& result1) {
  int32_t sum0;
  int32_t sum1;
  asm volatile(
      "mv %[sum0], %[correction0]\n\t"
      "mv %[sum1], %[correction1]\n\t"
      "lb t0, 0(%[input])\n\t"
      "lb t1, 0(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 0(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 1(%[input])\n\t"
      "lb t1, 1(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 1(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 2(%[input])\n\t"
      "lb t1, 2(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 2(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 3(%[input])\n\t"
      "lb t1, 3(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 3(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 4(%[input])\n\t"
      "lb t1, 4(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 4(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 5(%[input])\n\t"
      "lb t1, 5(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 5(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 6(%[input])\n\t"
      "lb t1, 6(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 6(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 7(%[input])\n\t"
      "lb t1, 7(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 7(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 8(%[input])\n\t"
      "lb t1, 8(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 8(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 9(%[input])\n\t"
      "lb t1, 9(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 9(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 10(%[input])\n\t"
      "lb t1, 10(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 10(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      "lb t0, 11(%[input])\n\t"
      "lb t1, 11(%[weights0])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum0], %[sum0], t1\n\t"
      "lb t1, 11(%[weights1])\n\t"
      "mul t1, t1, t0\n\t"
      "add %[sum1], %[sum1], t1\n\t"
      : [sum0] "=&r"(sum0), [sum1] "=&r"(sum1)
      : [input] "r"(input), [weights0] "r"(weights0),
        [weights1] "r"(weights1), [correction0] "r"(correction0),
        [correction1] "r"(correction1)
      : "t0", "t1", "memory");
  result0 = sum0;
  result1 = sum1;
}

}  // namespace ch585_node2_asm

#endif  // CH585_DEEP_OPT_NODE2_DOT_ASM_H_
