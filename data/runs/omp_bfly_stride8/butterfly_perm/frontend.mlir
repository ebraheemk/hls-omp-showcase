module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_bfly_stride8(%arg0: i32, %arg1: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %alloca = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 0 : i32} : memref<32xi32>
    %alloca_0 = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 1 : i32} : memref<32xi32>
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg0, %arg1, %c0_i32 : i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32):  // 2 preds: ^bb0, ^bb3
    %c32_i32 = arith.constant 32 : i32
    %3 = arith.cmpi slt, %2, %c32_i32 : i32
    %4 = arith.extui %3 : i1 to i32
    %c0_i32_1 = arith.constant 0 : i32
    %5 = arith.cmpi ne, %4, %c0_i32_1 : i32
    cf.cond_br %5, ^bb2(%0, %1, %2 : i32, i32, i32), ^bb4(%0, %1, %2 : i32, i32, i32)
  ^bb2(%6: i32, %7: i32, %8: i32):  // pred: ^bb1
    %9 = arith.index_cast %8 : i32 to index
    %10 = arith.addi %8, %7 : i32
    memref.store %10, %alloca[%9] : memref<32xi32>
    cf.br ^bb3(%6, %7, %8 : i32, i32, i32)
  ^bb3(%11: i32, %12: i32, %13: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %14 = arith.addi %13, %c1_i32 : i32
    cf.br ^bb1(%11, %12, %14 : i32, i32, i32)
  ^bb4(%15: i32, %16: i32, %17: i32):  // pred: ^bb1
    %c0_i32_2 = arith.constant 0 : i32
    cf.br ^bb5(%15, %16, %c0_i32_2 : i32, i32, i32)
  ^bb5(%18: i32, %19: i32, %20: i32):  // 2 preds: ^bb4, ^bb7
    %c4_i32 = arith.constant 4 : i32
    %21 = arith.cmpi slt, %20, %c4_i32 : i32
    %22 = arith.extui %21 : i1 to i32
    %c0_i32_3 = arith.constant 0 : i32
    %23 = arith.cmpi ne, %22, %c0_i32_3 : i32
    cf.cond_br %23, ^bb6(%18, %19, %20 : i32, i32, i32), ^bb8(%18, %19, %20 : i32, i32, i32)
  ^bb6(%24: i32, %25: i32, %26: i32):  // pred: ^bb5
    %c0_i32_4 = arith.constant 0 : i32
    cf.br ^bb9(%24, %25, %26, %c0_i32_4 : i32, i32, i32, i32)
  ^bb7(%27: i32, %28: i32, %29: i32):  // pred: ^bb12
    %c1_i32_5 = arith.constant 1 : i32
    %30 = arith.addi %29, %c1_i32_5 : i32
    cf.br ^bb5(%27, %28, %30 : i32, i32, i32)
  ^bb8(%31: i32, %32: i32, %33: i32):  // pred: ^bb5
    %c0_i32_6 = arith.constant 0 : i32
    %c4_i32_7 = arith.constant 4 : i32
    call @__hls_omp_worker_0(%c0_i32_6, %c4_i32_7, %31, %alloca, %alloca_0) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 81>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "none", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, memref<32xi32>, memref<32xi32>) -> ()
    %c0_i32_8 = arith.constant 0 : i32
    %c0_i32_9 = arith.constant 0 : i32
    %c32_i32_10 = arith.constant 32 : i32
    %34 = call @__hls_omp_worker_1(%c0_i32_9, %c32_i32_10, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 2>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, memref<32xi32>) -> i32
    %35 = arith.addi %c0_i32_8, %34 : i32
    return %35 : i32
  ^bb9(%36: i32, %37: i32, %38: i32, %39: i32):  // 2 preds: ^bb6, ^bb11
    %c8_i32 = arith.constant 8 : i32
    %40 = arith.cmpi slt, %39, %c8_i32 : i32
    %41 = arith.extui %40 : i1 to i32
    %c0_i32_11 = arith.constant 0 : i32
    %42 = arith.cmpi ne, %41, %c0_i32_11 : i32
    cf.cond_br %42, ^bb10(%36, %37, %38, %39 : i32, i32, i32, i32), ^bb12(%36, %37, %38, %39 : i32, i32, i32, i32)
  ^bb10(%43: i32, %44: i32, %45: i32, %46: i32):  // pred: ^bb9
    %c8_i32_12 = arith.constant 8 : i32
    %47 = arith.muli %45, %c8_i32_12 : i32
    %48 = arith.addi %47, %46 : i32
    %49 = arith.index_cast %48 : i32 to index
    %c8_i32_13 = arith.constant 8 : i32
    %50 = arith.muli %45, %c8_i32_13 : i32
    %51 = arith.addi %46, %50 : i32
    memref.store %51, %alloca_0[%49] : memref<32xi32>
    cf.br ^bb11(%43, %44, %45, %46 : i32, i32, i32, i32)
  ^bb11(%52: i32, %53: i32, %54: i32, %55: i32):  // pred: ^bb10
    %c1_i32_14 = arith.constant 1 : i32
    %56 = arith.addi %55, %c1_i32_14 : i32
    cf.br ^bb9(%52, %53, %54, %56 : i32, i32, i32, i32)
  ^bb12(%57: i32, %58: i32, %59: i32, %60: i32):  // pred: ^bb9
    cf.br ^bb7(%57, %58, %59 : i32, i32, i32)
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: memref<32xi32>, %arg4: memref<32xi32>) attributes {hls.omp_reduction = "none", hls.omp_worker = 1 : i32} {
    cf.br ^bb1(%arg2, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb5(%3, %4, %c0_i32 : i32, i32, i32)
  ^bb3(%5: i32, %6: i32):  // pred: ^bb8
    %c1_i32 = arith.constant 1 : i32
    %7 = arith.addi %6, %c1_i32 : i32
    cf.br ^bb1(%5, %7 : i32, i32)
  ^bb4(%8: i32, %9: i32):  // pred: ^bb1
    return
  ^bb5(%10: i32, %11: i32, %12: i32):  // 2 preds: ^bb2, ^bb7
    %c8_i32 = arith.constant 8 : i32
    %13 = arith.cmpi slt, %12, %c8_i32 : i32
    %14 = arith.extui %13 : i1 to i32
    %c0_i32_0 = arith.constant 0 : i32
    %15 = arith.cmpi ne, %14, %c0_i32_0 : i32
    cf.cond_br %15, ^bb6(%10, %11, %12 : i32, i32, i32), ^bb8(%10, %11, %12 : i32, i32, i32)
  ^bb6(%16: i32, %17: i32, %18: i32):  // pred: ^bb5
    %c8_i32_1 = arith.constant 8 : i32
    %19 = arith.muli %17, %c8_i32_1 : i32
    %20 = arith.addi %19, %18 : i32
    %21 = arith.index_cast %20 : i32 to index
    %22 = memref.load %arg4[%21] : memref<32xi32>
    %23 = arith.index_cast %22 : i32 to index
    %24 = arith.index_cast %22 : i32 to index
    %25 = memref.load %arg3[%24] : memref<32xi32>
    %c1_i32_2 = arith.constant 1 : i32
    %26 = arith.addi %17, %c1_i32_2 : i32
    %27 = arith.muli %26, %16 : i32
    %28 = arith.addi %25, %27 : i32
    memref.store %28, %arg3[%23] : memref<32xi32>
    cf.br ^bb7(%16, %17, %18 : i32, i32, i32)
  ^bb7(%29: i32, %30: i32, %31: i32):  // pred: ^bb6
    %c1_i32_3 = arith.constant 1 : i32
    %32 = arith.addi %31, %c1_i32_3 : i32
    cf.br ^bb5(%29, %30, %32 : i32, i32, i32)
  ^bb8(%33: i32, %34: i32, %35: i32):  // pred: ^bb5
    cf.br ^bb3(%33, %34 : i32, i32)
  }
  func.func private @__hls_omp_worker_1(%arg0: i32, %arg1: i32, %arg2: memref<32xi32>) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%c0_i32, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %5 = arith.index_cast %4 : i32 to index
    %6 = memref.load %arg2[%5] : memref<32xi32>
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

