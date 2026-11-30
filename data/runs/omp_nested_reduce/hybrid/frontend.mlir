module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_nested_reduce(%arg0: i32, %arg1: i32, %arg2: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_0 = arith.constant 0 : i32
    %0 = call @__hls_omp_worker_0(%c0_i32_0, %arg0, %arg1, %arg2) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 9>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 2 : i32} : (i32, i32, i32, i32) -> i32
    %1 = arith.addi %c0_i32, %0 : i32
    return %1 : i32
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: i32) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg2, %arg3, %c0_i32, %arg0 : i32, i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb3
    %4 = arith.cmpi slt, %3, %arg1 : i32
    cf.cond_br %4, ^bb2(%0, %1, %2, %3 : i32, i32, i32, i32), ^bb4(%0, %1, %2, %3 : i32, i32, i32, i32)
  ^bb2(%5: i32, %6: i32, %7: i32, %8: i32):  // pred: ^bb1
    %c0_i32_0 = arith.constant 0 : i32
    %c0_i32_1 = arith.constant 0 : i32
    %9 = call @__hls_omp_worker_1(%c0_i32_1, %5, %6, %8) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 5>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 2 : i32} : (i32, i32, i32, i32) -> i32
    %10 = arith.addi %c0_i32_0, %9 : i32
    %11 = arith.addi %7, %10 : i32
    cf.br ^bb3(%5, %6, %11, %8 : i32, i32, i32, i32)
  ^bb3(%12: i32, %13: i32, %14: i32, %15: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %16 = arith.addi %15, %c1_i32 : i32
    cf.br ^bb1(%12, %13, %14, %16 : i32, i32, i32, i32)
  ^bb4(%17: i32, %18: i32, %19: i32, %20: i32):  // pred: ^bb1
    return %19 : i32
  }
  func.func private @__hls_omp_worker_1(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: i32) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg2, %arg3, %c0_i32, %arg0 : i32, i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb3
    %4 = arith.cmpi slt, %3, %arg1 : i32
    cf.cond_br %4, ^bb2(%0, %1, %2, %3 : i32, i32, i32, i32), ^bb4(%0, %1, %2, %3 : i32, i32, i32, i32)
  ^bb2(%5: i32, %6: i32, %7: i32, %8: i32):  // pred: ^bb1
    %c1_i32 = arith.constant 1 : i32
    %9 = arith.addi %6, %c1_i32 : i32
    %c1_i32_0 = arith.constant 1 : i32
    %10 = arith.addi %8, %c1_i32_0 : i32
    %11 = arith.muli %9, %10 : i32
    %12 = arith.muli %11, %5 : i32
    %13 = arith.addi %7, %12 : i32
    cf.br ^bb3(%5, %6, %13, %8 : i32, i32, i32, i32)
  ^bb3(%14: i32, %15: i32, %16: i32, %17: i32):  // pred: ^bb2
    %c1_i32_1 = arith.constant 1 : i32
    %18 = arith.addi %17, %c1_i32_1 : i32
    cf.br ^bb1(%14, %15, %16, %18 : i32, i32, i32, i32)
  ^bb4(%19: i32, %20: i32, %21: i32, %22: i32):  // pred: ^bb1
    return %21 : i32
  }
}

