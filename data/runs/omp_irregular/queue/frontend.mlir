module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_irregular(%arg0: i32, %arg1: i32, %arg2: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %c0_i32 = arith.constant 0 : i32
    %c0_i32_0 = arith.constant 0 : i32
    %0 = call @__hls_omp_worker_0(%c0_i32_0, %arg0, %arg1, %arg2) {hls.has_dynamic_inner = true, hls.latency_classes = array<i32: 6>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, i32) -> i32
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
    cf.br ^bb5(%5, %6, %7, %8, %6, %c0_i32_0 : i32, i32, i32, i32, i32, i32)
  ^bb3(%9: i32, %10: i32, %11: i32, %12: i32):  // pred: ^bb8
    %c1_i32 = arith.constant 1 : i32
    %13 = arith.addi %12, %c1_i32 : i32
    cf.br ^bb1(%9, %10, %11, %13 : i32, i32, i32, i32)
  ^bb4(%14: i32, %15: i32, %16: i32, %17: i32):  // pred: ^bb1
    return %16 : i32
  ^bb5(%18: i32, %19: i32, %20: i32, %21: i32, %22: i32, %23: i32):  // 2 preds: ^bb2, ^bb7
    %24 = arith.cmpi slt, %23, %21 : i32
    %25 = arith.extui %24 : i1 to i32
    %c0_i32_1 = arith.constant 0 : i32
    %26 = arith.cmpi ne, %25, %c0_i32_1 : i32
    cf.cond_br %26, ^bb6(%18, %19, %20, %21, %22, %23 : i32, i32, i32, i32, i32, i32), ^bb8(%18, %19, %20, %21, %22, %23 : i32, i32, i32, i32, i32, i32)
  ^bb6(%27: i32, %28: i32, %29: i32, %30: i32, %31: i32, %32: i32):  // pred: ^bb5
    %33 = arith.addi %32, %27 : i32
    %34 = arith.addi %31, %33 : i32
    cf.br ^bb7(%27, %28, %29, %30, %34, %32 : i32, i32, i32, i32, i32, i32)
  ^bb7(%35: i32, %36: i32, %37: i32, %38: i32, %39: i32, %40: i32):  // pred: ^bb6
    %c1_i32_2 = arith.constant 1 : i32
    %41 = arith.addi %40, %c1_i32_2 : i32
    cf.br ^bb5(%35, %36, %37, %38, %39, %41 : i32, i32, i32, i32, i32, i32)
  ^bb8(%42: i32, %43: i32, %44: i32, %45: i32, %46: i32, %47: i32):  // pred: ^bb5
    %48 = arith.addi %44, %46 : i32
    cf.br ^bb3(%42, %43, %48, %45 : i32, i32, i32, i32)
  }
}

