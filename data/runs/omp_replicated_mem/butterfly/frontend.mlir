module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_replicated_mem(%arg0: i32, %arg1: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %alloca = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 0 : i32} : memref<32xi32>
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.cmpi slt, %arg0, %c4_i32 : i32
    %1 = arith.extui %0 : i1 to i32
    %c0_i32 = arith.constant 0 : i32
    %2 = arith.cmpi ne, %1, %c0_i32 : i32
    cf.cond_br %2, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %c4_i32_0 = arith.constant 4 : i32
    cf.br ^bb3(%arg0, %arg1, %c4_i32_0 : i32, i32, i32)
  ^bb2:  // pred: ^bb0
    cf.br ^bb3(%arg0, %arg1, %arg0 : i32, i32, i32)
  ^bb3(%3: i32, %4: i32, %5: i32):  // 2 preds: ^bb1, ^bb2
    %c32_i32 = arith.constant 32 : i32
    %6 = arith.cmpi sgt, %5, %c32_i32 : i32
    %7 = arith.extui %6 : i1 to i32
    %c0_i32_1 = arith.constant 0 : i32
    %8 = arith.cmpi ne, %7, %c0_i32_1 : i32
    cf.cond_br %8, ^bb4, ^bb5
  ^bb4:  // pred: ^bb3
    %c32_i32_2 = arith.constant 32 : i32
    cf.br ^bb6(%3, %4, %c32_i32_2 : i32, i32, i32)
  ^bb5:  // pred: ^bb3
    cf.br ^bb6(%3, %4, %5 : i32, i32, i32)
  ^bb6(%9: i32, %10: i32, %11: i32):  // 2 preds: ^bb4, ^bb5
    %c0_i32_3 = arith.constant 0 : i32
    call @__hls_omp_worker_0(%c0_i32_3, %11, %10, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 4>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "none", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, memref<32xi32>) -> ()
    %c0_i32_4 = arith.constant 0 : i32
    %c0_i32_5 = arith.constant 0 : i32
    %12 = call @__hls_omp_worker_1(%c0_i32_5, %11, %11, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 7>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, memref<32xi32>) -> i32
    %13 = arith.addi %c0_i32_4, %12 : i32
    %c0_i32_6 = arith.constant 0 : i32
    %14 = arith.index_cast %c0_i32_6 : i32 to index
    %c99_i32 = arith.constant 99 : i32
    %15 = arith.addi %10, %c99_i32 : i32
    memref.store %15, %alloca[%14] : memref<32xi32>
    %c0_i32_7 = arith.constant 0 : i32
    %c0_i32_8 = arith.constant 0 : i32
    %c4_i32_9 = arith.constant 4 : i32
    %16 = call @__hls_omp_worker_2(%c0_i32_8, %c4_i32_9, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 4>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, memref<32xi32>) -> i32
    %17 = arith.addi %c0_i32_7, %16 : i32
    %18 = arith.addi %13, %17 : i32
    return %18 : i32
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: memref<32xi32>) attributes {hls.omp_reduction = "none", hls.omp_worker = 1 : i32} {
    cf.br ^bb1(%arg2, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %5 = arith.index_cast %4 : i32 to index
    %c5_i32 = arith.constant 5 : i32
    %6 = arith.muli %4, %c5_i32 : i32
    %7 = arith.addi %6, %3 : i32
    memref.store %7, %arg3[%5] : memref<32xi32>
    cf.br ^bb3(%3, %4 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %10 = arith.addi %9, %c1_i32 : i32
    cf.br ^bb1(%8, %10 : i32, i32)
  ^bb4(%11: i32, %12: i32):  // pred: ^bb1
    return
  }
  func.func private @__hls_omp_worker_1(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: memref<32xi32>) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg2, %c0_i32, %arg0 : i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32):  // 2 preds: ^bb0, ^bb3
    %3 = arith.cmpi slt, %2, %arg1 : i32
    cf.cond_br %3, ^bb2(%0, %1, %2 : i32, i32, i32), ^bb4(%0, %1, %2 : i32, i32, i32)
  ^bb2(%4: i32, %5: i32, %6: i32):  // pred: ^bb1
    %c1_i32 = arith.constant 1 : i32
    %7 = arith.addi %6, %c1_i32 : i32
    %8 = arith.cmpi slt, %7, %4 : i32
    %9 = arith.extui %8 : i1 to i32
    %c0_i32_0 = arith.constant 0 : i32
    %10 = arith.cmpi ne, %9, %c0_i32_0 : i32
    cf.cond_br %10, ^bb5, ^bb6
  ^bb3(%11: i32, %12: i32, %13: i32):  // pred: ^bb7
    %c1_i32_1 = arith.constant 1 : i32
    %14 = arith.addi %13, %c1_i32_1 : i32
    cf.br ^bb1(%11, %12, %14 : i32, i32, i32)
  ^bb4(%15: i32, %16: i32, %17: i32):  // pred: ^bb1
    return %16 : i32
  ^bb5:  // pred: ^bb2
    %c1_i32_2 = arith.constant 1 : i32
    %18 = arith.addi %6, %c1_i32_2 : i32
    cf.br ^bb7(%4, %5, %6, %18 : i32, i32, i32, i32)
  ^bb6:  // pred: ^bb2
    %c0_i32_3 = arith.constant 0 : i32
    cf.br ^bb7(%4, %5, %6, %c0_i32_3 : i32, i32, i32, i32)
  ^bb7(%19: i32, %20: i32, %21: i32, %22: i32):  // 2 preds: ^bb5, ^bb6
    %23 = arith.index_cast %21 : i32 to index
    %24 = memref.load %arg3[%23] : memref<32xi32>
    %25 = arith.index_cast %22 : i32 to index
    %26 = memref.load %arg3[%25] : memref<32xi32>
    %27 = arith.addi %24, %26 : i32
    %28 = arith.addi %20, %27 : i32
    cf.br ^bb3(%19, %28, %21 : i32, i32, i32)
  }
  func.func private @__hls_omp_worker_2(%arg0: i32, %arg1: i32, %arg2: memref<32xi32>) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%c0_i32, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %c0_i32_0 = arith.constant 0 : i32
    %5 = arith.index_cast %c0_i32_0 : i32 to index
    %6 = memref.load %arg2[%5] : memref<32xi32>
    %7 = arith.index_cast %4 : i32 to index
    %8 = memref.load %arg2[%7] : memref<32xi32>
    %9 = arith.addi %6, %8 : i32
    %10 = arith.addi %3, %9 : i32
    cf.br ^bb3(%10, %4 : i32, i32)
  ^bb3(%11: i32, %12: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %13 = arith.addi %12, %c1_i32 : i32
    cf.br ^bb1(%11, %13 : i32, i32)
  ^bb4(%14: i32, %15: i32):  // pred: ^bb1
    return %14 : i32
  }
}

