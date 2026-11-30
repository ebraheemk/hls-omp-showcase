module attributes {hls.contract_version = 7 : i32} {
  func.func @omp_multiclass_nested(%arg0: i32) -> i32 attributes {hls.integer_semantics = "c-integer-v7", hls.num_globals = 0 : i32} {
    %alloca = memref.alloca() {hls.array_global = 0 : i32, hls.array_id = 0 : i32} : memref<32xi32>
    %c15_i32 = arith.constant 15 : i32
    %0 = arith.andi %arg0, %c15_i32 : i32
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg0, %0, %c0_i32 : i32, i32, i32)
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb3
    %c32_i32 = arith.constant 32 : i32
    %4 = arith.cmpi slt, %3, %c32_i32 : i32
    %5 = arith.extui %4 : i1 to i32
    %c0_i32_0 = arith.constant 0 : i32
    %6 = arith.cmpi ne, %5, %c0_i32_0 : i32
    cf.cond_br %6, ^bb2(%1, %2, %3 : i32, i32, i32), ^bb4(%1, %2, %3 : i32, i32, i32)
  ^bb2(%7: i32, %8: i32, %9: i32):  // pred: ^bb1
    %10 = arith.index_cast %9 : i32 to index
    %11 = arith.xori %7, %9 : i32
    %c7_i32 = arith.constant 7 : i32
    %12 = arith.andi %11, %c7_i32 : i32
    memref.store %12, %alloca[%10] : memref<32xi32>
    cf.br ^bb3(%7, %8, %9 : i32, i32, i32)
  ^bb3(%13: i32, %14: i32, %15: i32):  // pred: ^bb2
    %c1_i32 = arith.constant 1 : i32
    %16 = arith.addi %15, %c1_i32 : i32
    cf.br ^bb1(%13, %14, %16 : i32, i32, i32)
  ^bb4(%17: i32, %18: i32, %19: i32):  // pred: ^bb1
    %c0_i32_1 = arith.constant 0 : i32
    %c0_i32_2 = arith.constant 0 : i32
    %c32_i32_3 = arith.constant 32 : i32
    %20 = call @__hls_omp_worker_0(%c0_i32_2, %c32_i32_3, %18, %alloca) {hls.has_dynamic_inner = true, hls.latency_classes = array<i32: 5, 7, 102>, hls.latency_cv_milli = 1402 : i32, hls.latency_probs_permille = array<i32: 500, 250, 250>, hls.omp_class_cut = 8 : i32, hls.omp_reduction = "add", hls.omp_schedule = "auto", hls.omp_workers = 4 : i32} : (i32, i32, i32, memref<32xi32>) -> i32
    %21 = arith.addi %c0_i32_1, %20 : i32
    return %21 : i32
  }
  func.func private @__hls_omp_worker_0(%arg0: i32, %arg1: i32, %arg2: i32, %arg3: memref<32xi32>) -> i32 attributes {hls.omp_reduction = "add", hls.omp_worker = 1 : i32} {
    %c0_i32 = arith.constant 0 : i32
    cf.br ^bb1(%arg2, %c0_i32, %arg0 : i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32):  // 2 preds: ^bb0, ^bb3
    %3 = arith.cmpi slt, %2, %arg1 : i32
    cf.cond_br %3, ^bb2(%0, %1, %2 : i32, i32, i32), ^bb4(%0, %1, %2 : i32, i32, i32)
  ^bb2(%4: i32, %5: i32, %6: i32):  // pred: ^bb1
    %c8_i32 = arith.constant 8 : i32
    %7 = arith.cmpi slt, %6, %c8_i32 : i32
    %8 = arith.extui %7 : i1 to i32
    %c0_i32_0 = arith.constant 0 : i32
    %9 = arith.cmpi ne, %8, %c0_i32_0 : i32
    cf.cond_br %9, ^bb5, ^bb6
  ^bb3(%10: i32, %11: i32, %12: i32):  // pred: ^bb22
    %c1_i32 = arith.constant 1 : i32
    %13 = arith.addi %12, %c1_i32 : i32
    cf.br ^bb1(%10, %11, %13 : i32, i32, i32)
  ^bb4(%14: i32, %15: i32, %16: i32):  // pred: ^bb1
    return %15 : i32
  ^bb5:  // pred: ^bb2
    %c0_i32_1 = arith.constant 0 : i32
    cf.br ^bb7(%4, %5, %6, %c0_i32_1 : i32, i32, i32, i32)
  ^bb6:  // pred: ^bb2
    %c24_i32 = arith.constant 24 : i32
    %17 = arith.cmpi slt, %6, %c24_i32 : i32
    %18 = arith.extui %17 : i1 to i32
    %c0_i32_2 = arith.constant 0 : i32
    %19 = arith.cmpi ne, %18, %c0_i32_2 : i32
    cf.cond_br %19, ^bb11, ^bb12
  ^bb7(%20: i32, %21: i32, %22: i32, %23: i32):  // 2 preds: ^bb5, ^bb9
    %c50_i32 = arith.constant 50 : i32
    %24 = arith.cmpi slt, %23, %c50_i32 : i32
    %25 = arith.extui %24 : i1 to i32
    %c0_i32_3 = arith.constant 0 : i32
    %26 = arith.cmpi ne, %25, %c0_i32_3 : i32
    cf.cond_br %26, ^bb8(%20, %21, %22, %23 : i32, i32, i32, i32), ^bb10(%20, %21, %22, %23 : i32, i32, i32, i32)
  ^bb8(%27: i32, %28: i32, %29: i32, %30: i32):  // pred: ^bb7
    %31 = arith.addi %28, %30 : i32
    cf.br ^bb9(%27, %31, %29, %30 : i32, i32, i32, i32)
  ^bb9(%32: i32, %33: i32, %34: i32, %35: i32):  // pred: ^bb8
    %c1_i32_4 = arith.constant 1 : i32
    %36 = arith.addi %35, %c1_i32_4 : i32
    cf.br ^bb7(%32, %33, %34, %36 : i32, i32, i32, i32)
  ^bb10(%37: i32, %38: i32, %39: i32, %40: i32):  // pred: ^bb7
    cf.br ^bb22(%37, %38, %39 : i32, i32, i32)
  ^bb11:  // pred: ^bb6
    %c0_i32_5 = arith.constant 0 : i32
    cf.br ^bb13(%4, %5, %6, %c0_i32_5 : i32, i32, i32, i32)
  ^bb12:  // pred: ^bb6
    %c0_i32_6 = arith.constant 0 : i32
    cf.br ^bb17(%4, %5, %6, %c0_i32_6 : i32, i32, i32, i32)
  ^bb13(%41: i32, %42: i32, %43: i32, %44: i32):  // 2 preds: ^bb11, ^bb15
    %45 = arith.cmpi slt, %44, %41 : i32
    %46 = arith.extui %45 : i1 to i32
    %c0_i32_7 = arith.constant 0 : i32
    %47 = arith.cmpi ne, %46, %c0_i32_7 : i32
    cf.cond_br %47, ^bb14(%41, %42, %43, %44 : i32, i32, i32, i32), ^bb16(%41, %42, %43, %44 : i32, i32, i32, i32)
  ^bb14(%48: i32, %49: i32, %50: i32, %51: i32):  // pred: ^bb13
    %52 = arith.addi %49, %51 : i32
    cf.br ^bb15(%48, %52, %50, %51 : i32, i32, i32, i32)
  ^bb15(%53: i32, %54: i32, %55: i32, %56: i32):  // pred: ^bb14
    %c1_i32_8 = arith.constant 1 : i32
    %57 = arith.addi %56, %c1_i32_8 : i32
    cf.br ^bb13(%53, %54, %55, %57 : i32, i32, i32, i32)
  ^bb16(%58: i32, %59: i32, %60: i32, %61: i32):  // pred: ^bb13
    cf.br ^bb21(%58, %59, %60 : i32, i32, i32)
  ^bb17(%62: i32, %63: i32, %64: i32, %65: i32):  // 2 preds: ^bb12, ^bb19
    %66 = arith.index_cast %64 : i32 to index
    %67 = memref.load %arg3[%66] : memref<32xi32>
    %68 = arith.cmpi slt, %65, %67 : i32
    %69 = arith.extui %68 : i1 to i32
    %c0_i32_9 = arith.constant 0 : i32
    %70 = arith.cmpi ne, %69, %c0_i32_9 : i32
    cf.cond_br %70, ^bb18(%62, %63, %64, %65 : i32, i32, i32, i32), ^bb20(%62, %63, %64, %65 : i32, i32, i32, i32)
  ^bb18(%71: i32, %72: i32, %73: i32, %74: i32):  // pred: ^bb17
    %75 = arith.addi %72, %74 : i32
    %76 = arith.addi %75, %73 : i32
    %c1_i32_10 = arith.constant 1 : i32
    %77 = arith.addi %76, %c1_i32_10 : i32
    cf.br ^bb19(%71, %77, %73, %74 : i32, i32, i32, i32)
  ^bb19(%78: i32, %79: i32, %80: i32, %81: i32):  // pred: ^bb18
    %c1_i32_11 = arith.constant 1 : i32
    %82 = arith.addi %81, %c1_i32_11 : i32
    cf.br ^bb17(%78, %79, %80, %82 : i32, i32, i32, i32)
  ^bb20(%83: i32, %84: i32, %85: i32, %86: i32):  // pred: ^bb17
    cf.br ^bb21(%83, %84, %85 : i32, i32, i32)
  ^bb21(%87: i32, %88: i32, %89: i32):  // 2 preds: ^bb16, ^bb20
    cf.br ^bb22(%87, %88, %89 : i32, i32, i32)
  ^bb22(%90: i32, %91: i32, %92: i32):  // 2 preds: ^bb10, ^bb21
    cf.br ^bb3(%90, %91, %92 : i32, i32, i32)
  }
}

