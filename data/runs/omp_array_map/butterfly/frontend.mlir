module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_array_map(%arg0: i32, %arg1: i32, %arg2: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %alloca = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 0 : i32} : memref<16xi32>
    %c16_i32 = arith.constant 16 : i32
    %0 = arith.cmpi sgt, %arg0, %c16_i32 : i32
    %1 = arith.extui %0 : i1 to i32
    %c0_i32 = arith.constant 0 : i32
    %2 = arith.cmpi ne, %1, %c0_i32 : i32
    cf.cond_br %2, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %c16_i32_0 = arith.constant 16 : i32
    cf.br ^bb3(%c16_i32_0, %arg1, %arg2 : i32, i32, i32)
  ^bb2:  // pred: ^bb0
    cf.br ^bb3(%arg0, %arg1, %arg2 : i32, i32, i32)
  ^bb3(%3: i32, %4: i32, %5: i32):  // 2 preds: ^bb1, ^bb2
    %c0_i32_1 = arith.constant 0 : i32
    call @__hls_omp_worker_0(%c0_i32_1, %3, %4, %5, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 4>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "none", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, i32, memref<16xi32>) -> ()
    %c0_i32_2 = arith.constant 0 : i32
    %c0_i32_3 = arith.constant 0 : i32
    %6 = call @__hls_omp_worker_1(%c0_i32_3, %3, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 2>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 2 : i32} : (i32, i32, memref<16xi32>) -> i32
    %7 = arith.addi %c0_i32_2, %6 : i32
    return %7 : i32
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: i32, %arg4: memref<16xi32>) attributes {hls.omp_reduction = "none", hls.omp_worker = 1 : i32} {
    cf.br ^bb1(%arg2, %arg3, %arg0 : i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32):  // 2 preds: ^bb0, ^bb3
    %3 = arith.cmpi slt, %2, %arg1 : i32
    cf.cond_br %3, ^bb2(%0, %1, %2 : i32, i32, i32), ^bb4(%0, %1, %2 : i32, i32, i32)
  ^bb2(%4: i32, %5: i32, %6: i32):  // pred: ^bb1
    %7 = arith.index_cast %6 : i32 to index
    %8 = arith.muli %6, %4 : i32
    %9 = arith.addi %8, %5 : i32
    memref.store %9, %arg4[%7] : memref<16xi32>
    cf.br ^bb3(%4, %5, %6 : i32, i32, i32)
  ^bb3(%10: i32, %11: i32, %12: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %13 = arith.addi %12, %c1_i32 : i32
    cf.br ^bb1(%10, %11, %13 : i32, i32, i32)
  ^bb4(%14: i32, %15: i32, %16: i32):  // pred: ^bb1
    return
  }
  func.func private @__hls_omp_worker_1(%arg0: i32, %arg1: i32, %arg2: memref<16xi32>) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%c0_i32, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %5 = arith.index_cast %4 : i32 to index
    %6 = memref.load %arg2[%5] : memref<16xi32>
    %7 = arith.addi %3, %6 : i32
    cf.br ^bb3(%7, %4 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %10 = arith.addi %9, %c1_i32 : i32
    cf.br ^bb1(%8, %10 : i32, i32)
  ^bb4(%11: i32, %12: i32):  // pred: ^bb1
    return %11 : i32
  }
}

