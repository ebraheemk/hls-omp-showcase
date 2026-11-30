module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_atomic_hist(%arg0: i32, %arg1: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %alloca = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 0 : i32} : memref<8xi32>
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg0, %arg1, %c0_i32 : i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32):  // 2 preds: ^bb0, ^bb3
    %c8_i32 = arith.constant 8 : i32
    %3 = arith.cmpi slt, %2, %c8_i32 : i32
    %4 = arith.extui %3 : i1 to i32
    %c0_i32_0 = arith.constant 0 : i32
    %5 = arith.cmpi ne, %4, %c0_i32_0 : i32
    cf.cond_br %5, ^bb2(%0, %1, %2 : i32, i32, i32), ^bb4(%0, %1, %2 : i32, i32, i32)
  ^bb2(%6: i32, %7: i32, %8: i32):  // pred: ^bb1
    %9 = arith.index_cast %8 : i32 to index
    %c0_i32_1 = arith.constant 0 : i32
    memref.store %c0_i32_1, %alloca[%9] : memref<8xi32>
    cf.br ^bb3(%6, %7, %8 : i32, i32, i32)
  ^bb3(%10: i32, %11: i32, %12: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %13 = arith.addi %12, %c1_i32 : i32
    cf.br ^bb1(%10, %11, %13 : i32, i32, i32)
  ^bb4(%14: i32, %15: i32, %16: i32):  // pred: ^bb1
    %c0_i32_2 = arith.constant 0 : i32
    call @__hls_omp_worker_0(%c0_i32_2, %14, %15, %alloca) {hls.has_dynamic_inner = false, hls.latency_classes = array<i32: 6>, hls.latency_cv_milli = 0 : i32, hls.latency_probs_permille = array<i32: 1000>, hls.omp_reduction = "none", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, memref<8xi32>) -> ()
    %c0_i32_3 = arith.constant 0 : i32
    %c0_i32_4 = arith.constant 0 : i32
    cf.br ^bb5(%14, %15, %c0_i32_3, %c0_i32_4 : i32, i32, i32, i32)
  ^bb5(%17: i32, %18: i32, %19: i32, %20: i32):  // 2 preds: ^bb4, ^bb7
    %c8_i32_5 = arith.constant 8 : i32
    %21 = arith.cmpi slt, %20, %c8_i32_5 : i32
    %22 = arith.extui %21 : i1 to i32
    %c0_i32_6 = arith.constant 0 : i32
    %23 = arith.cmpi ne, %22, %c0_i32_6 : i32
    cf.cond_br %23, ^bb6(%17, %18, %19, %20 : i32, i32, i32, i32), ^bb8(%17, %18, %19, %20 : i32, i32, i32, i32)
  ^bb6(%24: i32, %25: i32, %26: i32, %27: i32):  // pred: ^bb5
    %28 = arith.index_cast %27 : i32 to index
    %29 = memref.load %alloca[%28] : memref<8xi32>
    %c1_i32_7 = arith.constant 1 : i32
    %30 = arith.addi %27, %c1_i32_7 : i32
    %31 = arith.muli %29, %30 : i32
    %32 = arith.addi %26, %31 : i32
    cf.br ^bb7(%24, %25, %32, %27 : i32, i32, i32, i32)
  ^bb7(%33: i32, %34: i32, %35: i32, %36: i32):  // pred: ^bb6
    %c1_i32_8 = arith.constant 1 : i32
    %37 = arith.addi %36, %c1_i32_8 : i32
    cf.br ^bb5(%33, %34, %35, %37 : i32, i32, i32, i32)
  ^bb8(%38: i32, %39: i32, %40: i32, %41: i32):  // pred: ^bb5
    return %40 : i32
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: memref<8xi32>) attributes {hls.omp_reduction = "none", hls.omp_worker = 1 : i32} {
    cf.br ^bb1(%arg2, %arg0 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb3
    %2 = arith.cmpi slt, %1, %arg1 : i32
    cf.cond_br %2, ^bb2(%0, %1 : i32, i32), ^bb4(%0, %1 : i32, i32)
  ^bb2(%3: i32, %4: i32):  // pred: ^bb1
    %5 = arith.xori %4, %3 : i32
    %c7_i32 = arith.constant 7 : i32
    %6 = arith.andi %5, %c7_i32 : i32
    call @__hls_omp_crit_enter() : () -> ()
    %7 = arith.index_cast %6 : i32 to index
    %8 = memref.load %arg3[%7] : memref<8xi32>
    %c3_i32 = arith.constant 3 : i32
    %9 = arith.andi %4, %c3_i32 : i32
    %c1_i32 = arith.constant 1 : i32
    %10 = arith.addi %9, %c1_i32 : i32
    %11 = arith.addi %8, %10 : i32
    memref.store %11, %arg3[%7] : memref<8xi32>
    call @__hls_omp_crit_exit() : () -> ()
    cf.br ^bb3(%3, %4 : i32, i32)
  ^bb3(%12: i32, %13: i32):  // pred: ^bb2
    %c1_i32_0 = arith.constant 1 : i32
    %14 = arith.addi %13, %c1_i32_0 : i32
    cf.br ^bb1(%12, %14 : i32, i32)
  ^bb4(%15: i32, %16: i32):  // pred: ^bb1
    return
  }
  func.func private @__hls_omp_crit_enter() attributes {hls.omp_crit = "enter"}
  func.func private @__hls_omp_crit_exit() attributes {hls.omp_crit = "exit"}
}

