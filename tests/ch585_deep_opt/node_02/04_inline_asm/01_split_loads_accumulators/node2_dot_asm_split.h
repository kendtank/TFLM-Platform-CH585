#ifndef CH585_DEEP_OPT_NODE2_DOT_ASM_SPLIT_H_
#define CH585_DEEP_OPT_NODE2_DOT_ASM_SPLIT_H_

#include <cstdint>

namespace ch585_node2_asm_split {

inline __attribute__((always_inline)) void DotPair12Split(
    const int8_t* input, const int8_t* weights0, const int8_t* weights1,
    int32_t correction0, int32_t correction1, int32_t& result0,
    int32_t& result1) {
  int32_t even0;
  int32_t odd0;
  int32_t even1;
  int32_t odd1;
  asm volatile(
      "mv %[even0], %[correction0]\n\t"
      "li %[odd0], 0\n\t"
      "mv %[even1], %[correction1]\n\t"
      "li %[odd1], 0\n\t"
      "lb t0, 0(%[input])\n\t"
      "lb t1, 1(%[input])\n\t"
      "lb t2, 0(%[weights0])\n\t"
      "lb t3, 0(%[weights1])\n\t"
      "lb t4, 1(%[weights0])\n\t"
      "lb t5, 1(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      "lb t0, 2(%[input])\n\t"
      "lb t1, 3(%[input])\n\t"
      "lb t2, 2(%[weights0])\n\t"
      "lb t3, 2(%[weights1])\n\t"
      "lb t4, 3(%[weights0])\n\t"
      "lb t5, 3(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      "lb t0, 4(%[input])\n\t"
      "lb t1, 5(%[input])\n\t"
      "lb t2, 4(%[weights0])\n\t"
      "lb t3, 4(%[weights1])\n\t"
      "lb t4, 5(%[weights0])\n\t"
      "lb t5, 5(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      "lb t0, 6(%[input])\n\t"
      "lb t1, 7(%[input])\n\t"
      "lb t2, 6(%[weights0])\n\t"
      "lb t3, 6(%[weights1])\n\t"
      "lb t4, 7(%[weights0])\n\t"
      "lb t5, 7(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      "lb t0, 8(%[input])\n\t"
      "lb t1, 9(%[input])\n\t"
      "lb t2, 8(%[weights0])\n\t"
      "lb t3, 8(%[weights1])\n\t"
      "lb t4, 9(%[weights0])\n\t"
      "lb t5, 9(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      "lb t0, 10(%[input])\n\t"
      "lb t1, 11(%[input])\n\t"
      "lb t2, 10(%[weights0])\n\t"
      "lb t3, 10(%[weights1])\n\t"
      "lb t4, 11(%[weights0])\n\t"
      "lb t5, 11(%[weights1])\n\t"
      "mul t2, t2, t0\n\t"
      "mul t3, t3, t0\n\t"
      "mul t4, t4, t1\n\t"
      "mul t5, t5, t1\n\t"
      "add %[even0], %[even0], t2\n\t"
      "add %[even1], %[even1], t3\n\t"
      "add %[odd0], %[odd0], t4\n\t"
      "add %[odd1], %[odd1], t5\n\t"
      : [even0] "=&r"(even0), [odd0] "=&r"(odd0),
        [even1] "=&r"(even1), [odd1] "=&r"(odd1)
      : [input] "r"(input), [weights0] "r"(weights0),
        [weights1] "r"(weights1), [correction0] "r"(correction0),
        [correction1] "r"(correction1)
      : "t0", "t1", "t2", "t3", "t4", "t5", "memory");
  result0 = even0 + odd0;
  result1 = even1 + odd1;
}

}  // namespace ch585_node2_asm_split

#endif  // CH585_DEEP_OPT_NODE2_DOT_ASM_SPLIT_H_
