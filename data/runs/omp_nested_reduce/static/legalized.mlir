module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_nested_reduce(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %542 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %543 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %544 : i1
    }
    %c0_i2_0 = hw.constant 0 : i2
    %4 = comb.icmp eq %1, %c0_i2_0 : i2
    %5 = comb.and %4, %start : i1
    %c1_i2 = hw.constant 1 : i2
    %6 = comb.mux %5, %c1_i2, %1 : i2
    %c0_i32_1 = hw.constant 0 : i32
    %sreg0 = sv.reg : !hw.inout<i32> 
    %7 = sv.read_inout %sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg0, %545 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %546 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %547 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %548 : i32
    }
    %11 = comb.mux %5, %arg0, %7 : i32
    %12 = comb.mux %5, %arg1, %8 : i32
    %13 = comb.mux %5, %arg2, %9 : i32
    %c0_i32_5 = hw.constant 0 : i32
    %c0_i32_6 = hw.constant 0 : i32
    %14 = comb.add %c0_i32_5, %10 : i32
    %c1_i2_7 = hw.constant 1 : i2
    %15 = comb.icmp eq %1, %c1_i2_7 : i2
    %16 = comb.and %0, %15 : i1
    %c-2_i2 = hw.constant -2 : i2
    %17 = comb.mux %16, %c-2_i2, %6 : i2
    %c-2_i2_8 = hw.constant -2 : i2
    %18 = comb.icmp eq %1, %c-2_i2_8 : i2
    %19 = comb.and %0, %18 : i1
    %20 = comb.icmp sgt %7, %c0_i32_6 : i32
    %21 = comb.sub %7, %c0_i32_6 : i32
    %c0_i32_9 = hw.constant 0 : i32
    %22 = comb.mux %20, %21, %c0_i32_9 : i32
    %c1_i32 = hw.constant 1 : i32
    %23 = comb.shru %22, %c1_i32 : i32
    %c1_i32_10 = hw.constant 1 : i32
    %24 = comb.and %22, %c1_i32_10 : i32
    %c0_i32_11 = hw.constant 0 : i32
    %25 = comb.icmp ult %c0_i32_11, %24 : i32
    %26 = comb.mux %25, %c0_i32_11, %24 : i32
    %c0_i32_12 = hw.constant 0 : i32
    %c1_i32_13 = hw.constant 1 : i32
    %27 = comb.mux %25, %c1_i32_13, %c0_i32_12 : i32
    %c0_i32_14 = hw.constant 0 : i32
    %28 = comb.add %c0_i32_14, %26 : i32
    %29 = comb.add %c0_i32_6, %28 : i32
    %30 = comb.add %23, %27 : i32
    %31 = comb.add %29, %30 : i32
    %c0_i3 = hw.constant 0 : i3
    %f0_w0_state = sv.reg : !hw.inout<i3> 
    %32 = sv.read_inout %f0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %549 : i3
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %33 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %550 : i1
    }
    %c0_i32_15 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %34 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %551 : i32
    }
    %c1_i3 = hw.constant 1 : i3
    %35 = comb.mux %16, %c1_i3, %32 : i3
    %36 = comb.mux %16, %false, %33 : i1
    %c0_i32_16 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %37 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %552 : i32
    }
    %c0_i32_17 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %38 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %553 : i32
    }
    %c0_i32_18 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %39 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %554 : i32
    }
    %c0_i32_19 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %40 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %555 : i32
    }
    %c0_i32_20 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %41 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %556 : i32
    }
    %c0_i32_21 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %42 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %557 : i32
    }
    %43 = comb.mux %16, %29, %38 : i32
    %44 = comb.mux %16, %31, %37 : i32
    %45 = comb.mux %16, %8, %39 : i32
    %46 = comb.mux %16, %9, %40 : i32
    %c0_i32_22 = hw.constant 0 : i32
    %c0_i32_23 = hw.constant 0 : i32
    %c0_i32_24 = hw.constant 0 : i32
    %c1_i32_25 = hw.constant 1 : i32
    %47 = comb.icmp slt %41, %37 : i32
    %48 = comb.add %c0_i32_23, %42 : i32
    %49 = comb.add %40, %48 : i32
    %50 = comb.add %41, %c1_i32_25 : i32
    %c1_i3_26 = hw.constant 1 : i3
    %51 = comb.icmp eq %32, %c1_i3_26 : i3
    %52 = comb.and %0, %51 : i1
    %c2_i3 = hw.constant 2 : i3
    %53 = comb.mux %52, %c2_i3, %35 : i3
    %54 = comb.mux %52, %39, %43 : i32
    %55 = comb.mux %52, %40, %45 : i32
    %56 = comb.mux %52, %c0_i32_22, %46 : i32
    %57 = comb.mux %52, %38, %41 : i32
    %c2_i3_27 = hw.constant 2 : i3
    %58 = comb.icmp eq %32, %c2_i3_27 : i3
    %59 = comb.and %0, %58 : i1
    %60 = comb.and %59, %47 : i1
    %c3_i3 = hw.constant 3 : i3
    %61 = comb.mux %60, %c3_i3, %53 : i3
    %62 = comb.mux %60, %38, %54 : i32
    %63 = comb.mux %60, %39, %55 : i32
    %64 = comb.mux %60, %40, %56 : i32
    %65 = comb.mux %60, %41, %57 : i32
    %66 = comb.icmp eq %47, %false : i1
    %67 = comb.and %59, %66 : i1
    %c-1_i3 = hw.constant -1 : i3
    %68 = comb.mux %67, %c-1_i3, %61 : i3
    %69 = comb.mux %67, %38, %62 : i32
    %70 = comb.mux %67, %39, %63 : i32
    %71 = comb.mux %67, %40, %64 : i32
    %72 = comb.mux %67, %41, %65 : i32
    %c3_i3_28 = hw.constant 3 : i3
    %73 = comb.icmp eq %32, %c3_i3_28 : i3
    %74 = comb.and %0, %73 : i1
    %c-4_i3 = hw.constant -4 : i3
    %75 = comb.mux %74, %c-4_i3, %68 : i3
    %c-4_i3_29 = hw.constant -4 : i3
    %76 = comb.icmp eq %32, %c-4_i3_29 : i3
    %77 = comb.and %0, %76 : i1
    %78 = comb.icmp sgt %38, %c0_i32_24 : i32
    %79 = comb.sub %38, %c0_i32_24 : i32
    %c0_i32_30 = hw.constant 0 : i32
    %80 = comb.mux %78, %79, %c0_i32_30 : i32
    %c1_i32_31 = hw.constant 1 : i32
    %81 = comb.shru %80, %c1_i32_31 : i32
    %c1_i32_32 = hw.constant 1 : i32
    %82 = comb.and %80, %c1_i32_32 : i32
    %c0_i32_33 = hw.constant 0 : i32
    %83 = comb.icmp ult %c0_i32_33, %82 : i32
    %84 = comb.mux %83, %c0_i32_33, %82 : i32
    %c0_i32_34 = hw.constant 0 : i32
    %c1_i32_35 = hw.constant 1 : i32
    %85 = comb.mux %83, %c1_i32_35, %c0_i32_34 : i32
    %c0_i32_36 = hw.constant 0 : i32
    %86 = comb.add %c0_i32_36, %84 : i32
    %87 = comb.add %c0_i32_24, %86 : i32
    %88 = comb.add %81, %85 : i32
    %89 = comb.add %87, %88 : i32
    %c0_i3_37 = hw.constant 0 : i3
    %f0_w0_c0_w0_state = sv.reg : !hw.inout<i3> 
    %90 = sv.read_inout %f0_w0_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_state, %558 : i3
    }
    %f0_w0_c0_w0_done = sv.reg : !hw.inout<i1> 
    %91 = sv.read_inout %f0_w0_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_done, %559 : i1
    }
    %c0_i32_38 = hw.constant 0 : i32
    %f0_w0_c0_w0_res = sv.reg : !hw.inout<i32> 
    %92 = sv.read_inout %f0_w0_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_res, %560 : i32
    }
    %c1_i3_39 = hw.constant 1 : i3
    %93 = comb.mux %74, %c1_i3_39, %90 : i3
    %94 = comb.mux %74, %false, %91 : i1
    %c0_i32_40 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %95 = sv.read_inout %f0_w0_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg0, %561 : i32
    }
    %c0_i32_41 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %96 = sv.read_inout %f0_w0_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg1, %562 : i32
    }
    %c0_i32_42 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %97 = sv.read_inout %f0_w0_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg2, %563 : i32
    }
    %c0_i32_43 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %98 = sv.read_inout %f0_w0_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg3, %564 : i32
    }
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %99 = sv.read_inout %f0_w0_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg4, %565 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %100 = sv.read_inout %f0_w0_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg5, %566 : i32
    }
    %101 = comb.mux %74, %87, %96 : i32
    %102 = comb.mux %74, %89, %95 : i32
    %103 = comb.mux %74, %39, %97 : i32
    %104 = comb.mux %74, %41, %98 : i32
    %c0_i32_46 = hw.constant 0 : i32
    %c1_i32_47 = hw.constant 1 : i32
    %c1_i32_48 = hw.constant 1 : i32
    %c1_i32_49 = hw.constant 1 : i32
    %105 = comb.icmp slt %99, %95 : i32
    %106 = comb.add %97, %c1_i32_47 : i32
    %107 = comb.add %99, %c1_i32_48 : i32
    %108 = comb.add %98, %100 : i32
    %109 = comb.add %99, %c1_i32_49 : i32
    %c1_i3_50 = hw.constant 1 : i3
    %110 = comb.icmp eq %90, %c1_i3_50 : i3
    %111 = comb.and %0, %110 : i1
    %c2_i3_51 = hw.constant 2 : i3
    %112 = comb.mux %111, %c2_i3_51, %93 : i3
    %113 = comb.mux %111, %97, %101 : i32
    %114 = comb.mux %111, %98, %103 : i32
    %115 = comb.mux %111, %c0_i32_46, %104 : i32
    %116 = comb.mux %111, %96, %99 : i32
    %c2_i3_52 = hw.constant 2 : i3
    %117 = comb.icmp eq %90, %c2_i3_52 : i3
    %118 = comb.and %0, %117 : i1
    %119 = comb.and %118, %105 : i1
    %c3_i3_53 = hw.constant 3 : i3
    %120 = comb.mux %119, %c3_i3_53, %112 : i3
    %121 = comb.mux %119, %96, %113 : i32
    %122 = comb.mux %119, %97, %114 : i32
    %123 = comb.mux %119, %98, %115 : i32
    %124 = comb.mux %119, %99, %116 : i32
    %125 = comb.icmp eq %105, %false : i1
    %126 = comb.and %118, %125 : i1
    %c-1_i3_54 = hw.constant -1 : i3
    %127 = comb.mux %126, %c-1_i3_54, %120 : i3
    %128 = comb.mux %126, %96, %121 : i32
    %129 = comb.mux %126, %97, %122 : i32
    %130 = comb.mux %126, %98, %123 : i32
    %131 = comb.mux %126, %99, %124 : i32
    %c3_i3_55 = hw.constant 3 : i3
    %132 = comb.icmp eq %90, %c3_i3_55 : i3
    %133 = comb.and %0, %132 : i1
    %134 = comb.and %133, %true : i1
    %135 = comb.icmp eq %133, %false : i1
    %136 = comb.and %true, %135 : i1
    %c-4_i3_56 = hw.constant -4 : i3
    %137 = comb.mux %134, %c-4_i3_56, %127 : i3
    %c-4_i3_57 = hw.constant -4 : i3
    %138 = comb.icmp eq %90, %c-4_i3_57 : i3
    %139 = comb.and %0, %138 : i1
    %140 = comb.and %139, %136 : i1
    %141 = comb.icmp eq %139, %false : i1
    %142 = comb.and %136, %141 : i1
    %143 = comb.mux %140, %100, %106 : i32
    %144 = comb.mux %140, %96, %107 : i32
    %c-3_i3 = hw.constant -3 : i3
    %145 = comb.mux %140, %c-3_i3, %137 : i3
    %c-3_i3_58 = hw.constant -3 : i3
    %146 = comb.icmp eq %90, %c-3_i3_58 : i3
    %147 = comb.and %0, %146 : i1
    %c-2_i3 = hw.constant -2 : i3
    %148 = comb.mux %147, %c-2_i3, %145 : i3
    %149 = comb.mux %147, %96, %128 : i32
    %150 = comb.mux %147, %97, %129 : i32
    %151 = comb.mux %147, %108, %130 : i32
    %152 = comb.mux %147, %99, %131 : i32
    %c-2_i3_59 = hw.constant -2 : i3
    %153 = comb.icmp eq %90, %c-2_i3_59 : i3
    %154 = comb.and %0, %153 : i1
    %c2_i3_60 = hw.constant 2 : i3
    %155 = comb.mux %154, %c2_i3_60, %148 : i3
    %156 = comb.mux %154, %96, %149 : i32
    %157 = comb.mux %154, %97, %150 : i32
    %158 = comb.mux %154, %98, %151 : i32
    %159 = comb.mux %154, %109, %152 : i32
    %c-1_i3_61 = hw.constant -1 : i3
    %160 = comb.icmp eq %90, %c-1_i3_61 : i3
    %161 = comb.and %0, %160 : i1
    %c0_i3_62 = hw.constant 0 : i3
    %162 = comb.mux %161, %c0_i3_62, %155 : i3
    %163 = comb.mux %161, %true, %94 : i1
    %164 = comb.mux %161, %98, %92 : i32
    %c1_i32_63 = hw.constant 1 : i32
    %165 = comb.icmp ult %c1_i32_63, %82 : i32
    %166 = comb.mux %165, %c1_i32_63, %82 : i32
    %c0_i32_64 = hw.constant 0 : i32
    %c1_i32_65 = hw.constant 1 : i32
    %167 = comb.mux %165, %c1_i32_65, %c0_i32_64 : i32
    %168 = comb.add %81, %166 : i32
    %169 = comb.add %c0_i32_24, %168 : i32
    %170 = comb.add %81, %167 : i32
    %171 = comb.add %169, %170 : i32
    %c0_i3_66 = hw.constant 0 : i3
    %f0_w0_c0_w1_state = sv.reg : !hw.inout<i3> 
    %172 = sv.read_inout %f0_w0_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_state, %567 : i3
    }
    %f0_w0_c0_w1_done = sv.reg : !hw.inout<i1> 
    %173 = sv.read_inout %f0_w0_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_done, %568 : i1
    }
    %c0_i32_67 = hw.constant 0 : i32
    %f0_w0_c0_w1_res = sv.reg : !hw.inout<i32> 
    %174 = sv.read_inout %f0_w0_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_res, %569 : i32
    }
    %c1_i3_68 = hw.constant 1 : i3
    %175 = comb.mux %74, %c1_i3_68, %172 : i3
    %176 = comb.mux %74, %false, %173 : i1
    %c0_i32_69 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %177 = sv.read_inout %f0_w0_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg0, %570 : i32
    }
    %c0_i32_70 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %178 = sv.read_inout %f0_w0_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg1, %571 : i32
    }
    %c0_i32_71 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %179 = sv.read_inout %f0_w0_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg2, %572 : i32
    }
    %c0_i32_72 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %180 = sv.read_inout %f0_w0_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg3, %573 : i32
    }
    %c0_i32_73 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %181 = sv.read_inout %f0_w0_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg4, %574 : i32
    }
    %c0_i32_74 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %182 = sv.read_inout %f0_w0_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg5, %575 : i32
    }
    %183 = comb.mux %74, %169, %178 : i32
    %184 = comb.mux %74, %171, %177 : i32
    %185 = comb.mux %74, %39, %179 : i32
    %186 = comb.mux %74, %41, %180 : i32
    %c0_i32_75 = hw.constant 0 : i32
    %c1_i32_76 = hw.constant 1 : i32
    %c1_i32_77 = hw.constant 1 : i32
    %c1_i32_78 = hw.constant 1 : i32
    %187 = comb.icmp slt %181, %177 : i32
    %188 = comb.add %179, %c1_i32_76 : i32
    %189 = comb.add %181, %c1_i32_77 : i32
    %190 = comb.add %180, %182 : i32
    %191 = comb.add %181, %c1_i32_78 : i32
    %c1_i3_79 = hw.constant 1 : i3
    %192 = comb.icmp eq %172, %c1_i3_79 : i3
    %193 = comb.and %0, %192 : i1
    %c2_i3_80 = hw.constant 2 : i3
    %194 = comb.mux %193, %c2_i3_80, %175 : i3
    %195 = comb.mux %193, %179, %183 : i32
    %196 = comb.mux %193, %180, %185 : i32
    %197 = comb.mux %193, %c0_i32_75, %186 : i32
    %198 = comb.mux %193, %178, %181 : i32
    %c2_i3_81 = hw.constant 2 : i3
    %199 = comb.icmp eq %172, %c2_i3_81 : i3
    %200 = comb.and %0, %199 : i1
    %201 = comb.and %200, %187 : i1
    %c3_i3_82 = hw.constant 3 : i3
    %202 = comb.mux %201, %c3_i3_82, %194 : i3
    %203 = comb.mux %201, %178, %195 : i32
    %204 = comb.mux %201, %179, %196 : i32
    %205 = comb.mux %201, %180, %197 : i32
    %206 = comb.mux %201, %181, %198 : i32
    %207 = comb.icmp eq %187, %false : i1
    %208 = comb.and %200, %207 : i1
    %c-1_i3_83 = hw.constant -1 : i3
    %209 = comb.mux %208, %c-1_i3_83, %202 : i3
    %210 = comb.mux %208, %178, %203 : i32
    %211 = comb.mux %208, %179, %204 : i32
    %212 = comb.mux %208, %180, %205 : i32
    %213 = comb.mux %208, %181, %206 : i32
    %c3_i3_84 = hw.constant 3 : i3
    %214 = comb.icmp eq %172, %c3_i3_84 : i3
    %215 = comb.and %0, %214 : i1
    %216 = comb.and %215, %142 : i1
    %217 = comb.icmp eq %215, %false : i1
    %218 = comb.and %142, %217 : i1
    %219 = comb.mux %216, %188, %143 : i32
    %220 = comb.mux %216, %189, %144 : i32
    %c-4_i3_85 = hw.constant -4 : i3
    %221 = comb.mux %216, %c-4_i3_85, %209 : i3
    %c-4_i3_86 = hw.constant -4 : i3
    %222 = comb.icmp eq %172, %c-4_i3_86 : i3
    %223 = comb.and %0, %222 : i1
    %224 = comb.and %223, %218 : i1
    %225 = comb.icmp eq %223, %false : i1
    %226 = comb.and %218, %225 : i1
    %227 = comb.mux %224, %182, %219 : i32
    %228 = comb.mux %224, %178, %220 : i32
    %c-3_i3_87 = hw.constant -3 : i3
    %229 = comb.mux %224, %c-3_i3_87, %221 : i3
    %c-3_i3_88 = hw.constant -3 : i3
    %230 = comb.icmp eq %172, %c-3_i3_88 : i3
    %231 = comb.and %0, %230 : i1
    %c-2_i3_89 = hw.constant -2 : i3
    %232 = comb.mux %231, %c-2_i3_89, %229 : i3
    %233 = comb.mux %231, %178, %210 : i32
    %234 = comb.mux %231, %179, %211 : i32
    %235 = comb.mux %231, %190, %212 : i32
    %236 = comb.mux %231, %181, %213 : i32
    %c-2_i3_90 = hw.constant -2 : i3
    %237 = comb.icmp eq %172, %c-2_i3_90 : i3
    %238 = comb.and %0, %237 : i1
    %c2_i3_91 = hw.constant 2 : i3
    %239 = comb.mux %238, %c2_i3_91, %232 : i3
    %240 = comb.mux %238, %178, %233 : i32
    %241 = comb.mux %238, %179, %234 : i32
    %242 = comb.mux %238, %180, %235 : i32
    %243 = comb.mux %238, %191, %236 : i32
    %c-1_i3_92 = hw.constant -1 : i3
    %244 = comb.icmp eq %172, %c-1_i3_92 : i3
    %245 = comb.and %0, %244 : i1
    %c0_i3_93 = hw.constant 0 : i3
    %246 = comb.mux %245, %c0_i3_93, %239 : i3
    %247 = comb.mux %245, %true, %176 : i1
    %248 = comb.mux %245, %180, %174 : i32
    %249 = comb.and %91, %173 : i1
    %250 = comb.and %77, %249 : i1
    %251 = comb.add %92, %174 : i32
    %252 = comb.mux %250, %251, %42 : i32
    %c-3_i3_94 = hw.constant -3 : i3
    %253 = comb.mux %250, %c-3_i3_94, %75 : i3
    %c-3_i3_95 = hw.constant -3 : i3
    %254 = comb.icmp eq %32, %c-3_i3_95 : i3
    %255 = comb.and %0, %254 : i1
    %c-2_i3_96 = hw.constant -2 : i3
    %256 = comb.mux %255, %c-2_i3_96, %253 : i3
    %257 = comb.mux %255, %38, %69 : i32
    %258 = comb.mux %255, %39, %70 : i32
    %259 = comb.mux %255, %49, %71 : i32
    %260 = comb.mux %255, %41, %72 : i32
    %c-2_i3_97 = hw.constant -2 : i3
    %261 = comb.icmp eq %32, %c-2_i3_97 : i3
    %262 = comb.and %0, %261 : i1
    %c2_i3_98 = hw.constant 2 : i3
    %263 = comb.mux %262, %c2_i3_98, %256 : i3
    %264 = comb.mux %262, %38, %257 : i32
    %265 = comb.mux %262, %39, %258 : i32
    %266 = comb.mux %262, %40, %259 : i32
    %267 = comb.mux %262, %50, %260 : i32
    %c-1_i3_99 = hw.constant -1 : i3
    %268 = comb.icmp eq %32, %c-1_i3_99 : i3
    %269 = comb.and %0, %268 : i1
    %c0_i3_100 = hw.constant 0 : i3
    %270 = comb.mux %269, %c0_i3_100, %263 : i3
    %271 = comb.mux %269, %true, %36 : i1
    %272 = comb.mux %269, %40, %34 : i32
    %c1_i32_101 = hw.constant 1 : i32
    %273 = comb.icmp ult %c1_i32_101, %24 : i32
    %274 = comb.mux %273, %c1_i32_101, %24 : i32
    %c0_i32_102 = hw.constant 0 : i32
    %c1_i32_103 = hw.constant 1 : i32
    %275 = comb.mux %273, %c1_i32_103, %c0_i32_102 : i32
    %276 = comb.add %23, %274 : i32
    %277 = comb.add %c0_i32_6, %276 : i32
    %278 = comb.add %23, %275 : i32
    %279 = comb.add %277, %278 : i32
    %c0_i3_104 = hw.constant 0 : i3
    %f0_w1_state = sv.reg : !hw.inout<i3> 
    %280 = sv.read_inout %f0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %576 : i3
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %281 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %577 : i1
    }
    %c0_i32_105 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %282 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %578 : i32
    }
    %c1_i3_106 = hw.constant 1 : i3
    %283 = comb.mux %16, %c1_i3_106, %280 : i3
    %284 = comb.mux %16, %false, %281 : i1
    %c0_i32_107 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %285 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %579 : i32
    }
    %c0_i32_108 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %286 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %580 : i32
    }
    %c0_i32_109 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %287 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %581 : i32
    }
    %c0_i32_110 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %288 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %582 : i32
    }
    %c0_i32_111 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %289 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %583 : i32
    }
    %c0_i32_112 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %290 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %584 : i32
    }
    %291 = comb.mux %16, %277, %286 : i32
    %292 = comb.mux %16, %279, %285 : i32
    %293 = comb.mux %16, %8, %287 : i32
    %294 = comb.mux %16, %9, %288 : i32
    %c0_i32_113 = hw.constant 0 : i32
    %c0_i32_114 = hw.constant 0 : i32
    %c0_i32_115 = hw.constant 0 : i32
    %c1_i32_116 = hw.constant 1 : i32
    %295 = comb.icmp slt %289, %285 : i32
    %296 = comb.add %c0_i32_114, %290 : i32
    %297 = comb.add %288, %296 : i32
    %298 = comb.add %289, %c1_i32_116 : i32
    %c1_i3_117 = hw.constant 1 : i3
    %299 = comb.icmp eq %280, %c1_i3_117 : i3
    %300 = comb.and %0, %299 : i1
    %c2_i3_118 = hw.constant 2 : i3
    %301 = comb.mux %300, %c2_i3_118, %283 : i3
    %302 = comb.mux %300, %287, %291 : i32
    %303 = comb.mux %300, %288, %293 : i32
    %304 = comb.mux %300, %c0_i32_113, %294 : i32
    %305 = comb.mux %300, %286, %289 : i32
    %c2_i3_119 = hw.constant 2 : i3
    %306 = comb.icmp eq %280, %c2_i3_119 : i3
    %307 = comb.and %0, %306 : i1
    %308 = comb.and %307, %295 : i1
    %c3_i3_120 = hw.constant 3 : i3
    %309 = comb.mux %308, %c3_i3_120, %301 : i3
    %310 = comb.mux %308, %286, %302 : i32
    %311 = comb.mux %308, %287, %303 : i32
    %312 = comb.mux %308, %288, %304 : i32
    %313 = comb.mux %308, %289, %305 : i32
    %314 = comb.icmp eq %295, %false : i1
    %315 = comb.and %307, %314 : i1
    %c-1_i3_121 = hw.constant -1 : i3
    %316 = comb.mux %315, %c-1_i3_121, %309 : i3
    %317 = comb.mux %315, %286, %310 : i32
    %318 = comb.mux %315, %287, %311 : i32
    %319 = comb.mux %315, %288, %312 : i32
    %320 = comb.mux %315, %289, %313 : i32
    %c3_i3_122 = hw.constant 3 : i3
    %321 = comb.icmp eq %280, %c3_i3_122 : i3
    %322 = comb.and %0, %321 : i1
    %c-4_i3_123 = hw.constant -4 : i3
    %323 = comb.mux %322, %c-4_i3_123, %316 : i3
    %c-4_i3_124 = hw.constant -4 : i3
    %324 = comb.icmp eq %280, %c-4_i3_124 : i3
    %325 = comb.and %0, %324 : i1
    %326 = comb.icmp sgt %286, %c0_i32_115 : i32
    %327 = comb.sub %286, %c0_i32_115 : i32
    %c0_i32_125 = hw.constant 0 : i32
    %328 = comb.mux %326, %327, %c0_i32_125 : i32
    %c1_i32_126 = hw.constant 1 : i32
    %329 = comb.shru %328, %c1_i32_126 : i32
    %c1_i32_127 = hw.constant 1 : i32
    %330 = comb.and %328, %c1_i32_127 : i32
    %c0_i32_128 = hw.constant 0 : i32
    %331 = comb.icmp ult %c0_i32_128, %330 : i32
    %332 = comb.mux %331, %c0_i32_128, %330 : i32
    %c0_i32_129 = hw.constant 0 : i32
    %c1_i32_130 = hw.constant 1 : i32
    %333 = comb.mux %331, %c1_i32_130, %c0_i32_129 : i32
    %c0_i32_131 = hw.constant 0 : i32
    %334 = comb.add %c0_i32_131, %332 : i32
    %335 = comb.add %c0_i32_115, %334 : i32
    %336 = comb.add %329, %333 : i32
    %337 = comb.add %335, %336 : i32
    %c0_i3_132 = hw.constant 0 : i3
    %f0_w1_c0_w0_state = sv.reg : !hw.inout<i3> 
    %338 = sv.read_inout %f0_w1_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_state, %585 : i3
    }
    %f0_w1_c0_w0_done = sv.reg : !hw.inout<i1> 
    %339 = sv.read_inout %f0_w1_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_done, %586 : i1
    }
    %c0_i32_133 = hw.constant 0 : i32
    %f0_w1_c0_w0_res = sv.reg : !hw.inout<i32> 
    %340 = sv.read_inout %f0_w1_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_res, %587 : i32
    }
    %c1_i3_134 = hw.constant 1 : i3
    %341 = comb.mux %322, %c1_i3_134, %338 : i3
    %342 = comb.mux %322, %false, %339 : i1
    %c0_i32_135 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %343 = sv.read_inout %f0_w1_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg0, %588 : i32
    }
    %c0_i32_136 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %344 = sv.read_inout %f0_w1_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg1, %589 : i32
    }
    %c0_i32_137 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %345 = sv.read_inout %f0_w1_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg2, %590 : i32
    }
    %c0_i32_138 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %346 = sv.read_inout %f0_w1_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg3, %591 : i32
    }
    %c0_i32_139 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %347 = sv.read_inout %f0_w1_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg4, %592 : i32
    }
    %c0_i32_140 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %348 = sv.read_inout %f0_w1_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg5, %593 : i32
    }
    %349 = comb.mux %322, %335, %344 : i32
    %350 = comb.mux %322, %337, %343 : i32
    %351 = comb.mux %322, %287, %345 : i32
    %352 = comb.mux %322, %289, %346 : i32
    %c0_i32_141 = hw.constant 0 : i32
    %c1_i32_142 = hw.constant 1 : i32
    %c1_i32_143 = hw.constant 1 : i32
    %c1_i32_144 = hw.constant 1 : i32
    %353 = comb.icmp slt %347, %343 : i32
    %354 = comb.add %345, %c1_i32_142 : i32
    %355 = comb.add %347, %c1_i32_143 : i32
    %356 = comb.add %346, %348 : i32
    %357 = comb.add %347, %c1_i32_144 : i32
    %c1_i3_145 = hw.constant 1 : i3
    %358 = comb.icmp eq %338, %c1_i3_145 : i3
    %359 = comb.and %0, %358 : i1
    %c2_i3_146 = hw.constant 2 : i3
    %360 = comb.mux %359, %c2_i3_146, %341 : i3
    %361 = comb.mux %359, %345, %349 : i32
    %362 = comb.mux %359, %346, %351 : i32
    %363 = comb.mux %359, %c0_i32_141, %352 : i32
    %364 = comb.mux %359, %344, %347 : i32
    %c2_i3_147 = hw.constant 2 : i3
    %365 = comb.icmp eq %338, %c2_i3_147 : i3
    %366 = comb.and %0, %365 : i1
    %367 = comb.and %366, %353 : i1
    %c3_i3_148 = hw.constant 3 : i3
    %368 = comb.mux %367, %c3_i3_148, %360 : i3
    %369 = comb.mux %367, %344, %361 : i32
    %370 = comb.mux %367, %345, %362 : i32
    %371 = comb.mux %367, %346, %363 : i32
    %372 = comb.mux %367, %347, %364 : i32
    %373 = comb.icmp eq %353, %false : i1
    %374 = comb.and %366, %373 : i1
    %c-1_i3_149 = hw.constant -1 : i3
    %375 = comb.mux %374, %c-1_i3_149, %368 : i3
    %376 = comb.mux %374, %344, %369 : i32
    %377 = comb.mux %374, %345, %370 : i32
    %378 = comb.mux %374, %346, %371 : i32
    %379 = comb.mux %374, %347, %372 : i32
    %c3_i3_150 = hw.constant 3 : i3
    %380 = comb.icmp eq %338, %c3_i3_150 : i3
    %381 = comb.and %0, %380 : i1
    %382 = comb.and %381, %226 : i1
    %383 = comb.icmp eq %381, %false : i1
    %384 = comb.and %226, %383 : i1
    %385 = comb.mux %382, %354, %227 : i32
    %386 = comb.mux %382, %355, %228 : i32
    %c-4_i3_151 = hw.constant -4 : i3
    %387 = comb.mux %382, %c-4_i3_151, %375 : i3
    %c-4_i3_152 = hw.constant -4 : i3
    %388 = comb.icmp eq %338, %c-4_i3_152 : i3
    %389 = comb.and %0, %388 : i1
    %390 = comb.and %389, %384 : i1
    %391 = comb.icmp eq %389, %false : i1
    %392 = comb.and %384, %391 : i1
    %393 = comb.mux %390, %348, %385 : i32
    %394 = comb.mux %390, %344, %386 : i32
    %c-3_i3_153 = hw.constant -3 : i3
    %395 = comb.mux %390, %c-3_i3_153, %387 : i3
    %c-3_i3_154 = hw.constant -3 : i3
    %396 = comb.icmp eq %338, %c-3_i3_154 : i3
    %397 = comb.and %0, %396 : i1
    %c-2_i3_155 = hw.constant -2 : i3
    %398 = comb.mux %397, %c-2_i3_155, %395 : i3
    %399 = comb.mux %397, %344, %376 : i32
    %400 = comb.mux %397, %345, %377 : i32
    %401 = comb.mux %397, %356, %378 : i32
    %402 = comb.mux %397, %347, %379 : i32
    %c-2_i3_156 = hw.constant -2 : i3
    %403 = comb.icmp eq %338, %c-2_i3_156 : i3
    %404 = comb.and %0, %403 : i1
    %c2_i3_157 = hw.constant 2 : i3
    %405 = comb.mux %404, %c2_i3_157, %398 : i3
    %406 = comb.mux %404, %344, %399 : i32
    %407 = comb.mux %404, %345, %400 : i32
    %408 = comb.mux %404, %346, %401 : i32
    %409 = comb.mux %404, %357, %402 : i32
    %c-1_i3_158 = hw.constant -1 : i3
    %410 = comb.icmp eq %338, %c-1_i3_158 : i3
    %411 = comb.and %0, %410 : i1
    %c0_i3_159 = hw.constant 0 : i3
    %412 = comb.mux %411, %c0_i3_159, %405 : i3
    %413 = comb.mux %411, %true, %342 : i1
    %414 = comb.mux %411, %346, %340 : i32
    %c1_i32_160 = hw.constant 1 : i32
    %415 = comb.icmp ult %c1_i32_160, %330 : i32
    %416 = comb.mux %415, %c1_i32_160, %330 : i32
    %c0_i32_161 = hw.constant 0 : i32
    %c1_i32_162 = hw.constant 1 : i32
    %417 = comb.mux %415, %c1_i32_162, %c0_i32_161 : i32
    %418 = comb.add %329, %416 : i32
    %419 = comb.add %c0_i32_115, %418 : i32
    %420 = comb.add %329, %417 : i32
    %421 = comb.add %419, %420 : i32
    %c0_i3_163 = hw.constant 0 : i3
    %f0_w1_c0_w1_state = sv.reg : !hw.inout<i3> 
    %422 = sv.read_inout %f0_w1_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_state, %594 : i3
    }
    %f0_w1_c0_w1_done = sv.reg : !hw.inout<i1> 
    %423 = sv.read_inout %f0_w1_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_done, %595 : i1
    }
    %c0_i32_164 = hw.constant 0 : i32
    %f0_w1_c0_w1_res = sv.reg : !hw.inout<i32> 
    %424 = sv.read_inout %f0_w1_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_res, %596 : i32
    }
    %c1_i3_165 = hw.constant 1 : i3
    %425 = comb.mux %322, %c1_i3_165, %422 : i3
    %426 = comb.mux %322, %false, %423 : i1
    %c0_i32_166 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %427 = sv.read_inout %f0_w1_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg0, %597 : i32
    }
    %c0_i32_167 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %428 = sv.read_inout %f0_w1_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg1, %598 : i32
    }
    %c0_i32_168 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %429 = sv.read_inout %f0_w1_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg2, %599 : i32
    }
    %c0_i32_169 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %430 = sv.read_inout %f0_w1_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg3, %600 : i32
    }
    %c0_i32_170 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %431 = sv.read_inout %f0_w1_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg4, %601 : i32
    }
    %c0_i32_171 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %432 = sv.read_inout %f0_w1_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg5, %602 : i32
    }
    %433 = comb.mux %322, %419, %428 : i32
    %434 = comb.mux %322, %421, %427 : i32
    %435 = comb.mux %322, %287, %429 : i32
    %436 = comb.mux %322, %289, %430 : i32
    %c0_i32_172 = hw.constant 0 : i32
    %c1_i32_173 = hw.constant 1 : i32
    %c1_i32_174 = hw.constant 1 : i32
    %c1_i32_175 = hw.constant 1 : i32
    %437 = comb.icmp slt %431, %427 : i32
    %438 = comb.add %429, %c1_i32_173 : i32
    %439 = comb.add %431, %c1_i32_174 : i32
    %440 = comb.add %430, %432 : i32
    %441 = comb.add %431, %c1_i32_175 : i32
    %c1_i3_176 = hw.constant 1 : i3
    %442 = comb.icmp eq %422, %c1_i3_176 : i3
    %443 = comb.and %0, %442 : i1
    %c2_i3_177 = hw.constant 2 : i3
    %444 = comb.mux %443, %c2_i3_177, %425 : i3
    %445 = comb.mux %443, %429, %433 : i32
    %446 = comb.mux %443, %430, %435 : i32
    %447 = comb.mux %443, %c0_i32_172, %436 : i32
    %448 = comb.mux %443, %428, %431 : i32
    %c2_i3_178 = hw.constant 2 : i3
    %449 = comb.icmp eq %422, %c2_i3_178 : i3
    %450 = comb.and %0, %449 : i1
    %451 = comb.and %450, %437 : i1
    %c3_i3_179 = hw.constant 3 : i3
    %452 = comb.mux %451, %c3_i3_179, %444 : i3
    %453 = comb.mux %451, %428, %445 : i32
    %454 = comb.mux %451, %429, %446 : i32
    %455 = comb.mux %451, %430, %447 : i32
    %456 = comb.mux %451, %431, %448 : i32
    %457 = comb.icmp eq %437, %false : i1
    %458 = comb.and %450, %457 : i1
    %c-1_i3_180 = hw.constant -1 : i3
    %459 = comb.mux %458, %c-1_i3_180, %452 : i3
    %460 = comb.mux %458, %428, %453 : i32
    %461 = comb.mux %458, %429, %454 : i32
    %462 = comb.mux %458, %430, %455 : i32
    %463 = comb.mux %458, %431, %456 : i32
    %c3_i3_181 = hw.constant 3 : i3
    %464 = comb.icmp eq %422, %c3_i3_181 : i3
    %465 = comb.and %0, %464 : i1
    %466 = comb.and %465, %392 : i1
    %467 = comb.icmp eq %465, %false : i1
    %468 = comb.and %392, %467 : i1
    %469 = comb.mux %466, %438, %393 : i32
    %470 = comb.mux %466, %439, %394 : i32
    %c-4_i3_182 = hw.constant -4 : i3
    %471 = comb.mux %466, %c-4_i3_182, %459 : i3
    %c-4_i3_183 = hw.constant -4 : i3
    %472 = comb.icmp eq %422, %c-4_i3_183 : i3
    %473 = comb.and %0, %472 : i1
    %474 = comb.and %473, %468 : i1
    %475 = comb.icmp eq %473, %false : i1
    %476 = comb.and %468, %475 : i1
    %477 = comb.mux %474, %432, %469 : i32
    %478 = comb.mux %474, %428, %470 : i32
    %c-3_i3_184 = hw.constant -3 : i3
    %479 = comb.mux %474, %c-3_i3_184, %471 : i3
    %c-3_i3_185 = hw.constant -3 : i3
    %480 = comb.icmp eq %422, %c-3_i3_185 : i3
    %481 = comb.and %0, %480 : i1
    %c-2_i3_186 = hw.constant -2 : i3
    %482 = comb.mux %481, %c-2_i3_186, %479 : i3
    %483 = comb.mux %481, %428, %460 : i32
    %484 = comb.mux %481, %429, %461 : i32
    %485 = comb.mux %481, %440, %462 : i32
    %486 = comb.mux %481, %431, %463 : i32
    %c-2_i3_187 = hw.constant -2 : i3
    %487 = comb.icmp eq %422, %c-2_i3_187 : i3
    %488 = comb.and %0, %487 : i1
    %c2_i3_188 = hw.constant 2 : i3
    %489 = comb.mux %488, %c2_i3_188, %482 : i3
    %490 = comb.mux %488, %428, %483 : i32
    %491 = comb.mux %488, %429, %484 : i32
    %492 = comb.mux %488, %430, %485 : i32
    %493 = comb.mux %488, %441, %486 : i32
    %c-1_i3_189 = hw.constant -1 : i3
    %494 = comb.icmp eq %422, %c-1_i3_189 : i3
    %495 = comb.and %0, %494 : i1
    %c0_i3_190 = hw.constant 0 : i3
    %496 = comb.mux %495, %c0_i3_190, %489 : i3
    %497 = comb.mux %495, %true, %426 : i1
    %498 = comb.mux %495, %430, %424 : i32
    %499 = comb.and %339, %423 : i1
    %500 = comb.and %325, %499 : i1
    %501 = comb.add %340, %424 : i32
    %502 = comb.mux %500, %501, %290 : i32
    %c-3_i3_191 = hw.constant -3 : i3
    %503 = comb.mux %500, %c-3_i3_191, %323 : i3
    %c-3_i3_192 = hw.constant -3 : i3
    %504 = comb.icmp eq %280, %c-3_i3_192 : i3
    %505 = comb.and %0, %504 : i1
    %c-2_i3_193 = hw.constant -2 : i3
    %506 = comb.mux %505, %c-2_i3_193, %503 : i3
    %507 = comb.mux %505, %286, %317 : i32
    %508 = comb.mux %505, %287, %318 : i32
    %509 = comb.mux %505, %297, %319 : i32
    %510 = comb.mux %505, %289, %320 : i32
    %c-2_i3_194 = hw.constant -2 : i3
    %511 = comb.icmp eq %280, %c-2_i3_194 : i3
    %512 = comb.and %0, %511 : i1
    %c2_i3_195 = hw.constant 2 : i3
    %513 = comb.mux %512, %c2_i3_195, %506 : i3
    %514 = comb.mux %512, %286, %507 : i32
    %515 = comb.mux %512, %287, %508 : i32
    %516 = comb.mux %512, %288, %509 : i32
    %517 = comb.mux %512, %298, %510 : i32
    %c-1_i3_196 = hw.constant -1 : i3
    %518 = comb.icmp eq %280, %c-1_i3_196 : i3
    %519 = comb.and %0, %518 : i1
    %c0_i3_197 = hw.constant 0 : i3
    %520 = comb.mux %519, %c0_i3_197, %513 : i3
    %521 = comb.mux %519, %true, %284 : i1
    %522 = comb.mux %519, %288, %282 : i32
    %523 = comb.and %33, %281 : i1
    %524 = comb.and %19, %523 : i1
    %525 = comb.add %34, %282 : i32
    %526 = comb.mux %524, %525, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %527 = comb.mux %524, %c-1_i2, %17 : i2
    %c-1_i2_198 = hw.constant -1 : i2
    %528 = comb.icmp eq %1, %c-1_i2_198 : i2
    %529 = comb.and %0, %528 : i1
    %c0_i2_199 = hw.constant 0 : i2
    %530 = comb.mux %529, %c0_i2_199, %527 : i2
    %531 = comb.mux %529, %14, %2 : i32
    %532 = comb.mux %529, %true, %false : i1
    %533 = comb.mul %477, %478 : i32
    %534 = comb.mux %134, %533, %100 : i32
    %535 = comb.mux %140, %533, %534 : i32
    %536 = comb.mux %216, %533, %182 : i32
    %537 = comb.mux %224, %533, %536 : i32
    %538 = comb.mux %382, %533, %348 : i32
    %539 = comb.mux %390, %533, %538 : i32
    %540 = comb.mux %466, %533, %432 : i32
    %541 = comb.mux %474, %533, %540 : i32
    %542 = comb.mux %rst, %c0_i2, %530 : i2
    %543 = comb.mux %rst, %c0_i32, %531 : i32
    %544 = comb.mux %rst, %false, %532 : i1
    %545 = comb.mux %rst, %c0_i32_1, %11 : i32
    %546 = comb.mux %rst, %c0_i32_2, %12 : i32
    %547 = comb.mux %rst, %c0_i32_3, %13 : i32
    %548 = comb.mux %rst, %c0_i32_4, %526 : i32
    %549 = comb.mux %rst, %c0_i3, %270 : i3
    %550 = comb.mux %rst, %false, %271 : i1
    %551 = comb.mux %rst, %c0_i32_15, %272 : i32
    %552 = comb.mux %rst, %c0_i32_16, %44 : i32
    %553 = comb.mux %rst, %c0_i32_17, %264 : i32
    %554 = comb.mux %rst, %c0_i32_18, %265 : i32
    %555 = comb.mux %rst, %c0_i32_19, %266 : i32
    %556 = comb.mux %rst, %c0_i32_20, %267 : i32
    %557 = comb.mux %rst, %c0_i32_21, %252 : i32
    %558 = comb.mux %rst, %c0_i3_37, %162 : i3
    %559 = comb.mux %rst, %false, %163 : i1
    %560 = comb.mux %rst, %c0_i32_38, %164 : i32
    %561 = comb.mux %rst, %c0_i32_40, %102 : i32
    %562 = comb.mux %rst, %c0_i32_41, %156 : i32
    %563 = comb.mux %rst, %c0_i32_42, %157 : i32
    %564 = comb.mux %rst, %c0_i32_43, %158 : i32
    %565 = comb.mux %rst, %c0_i32_44, %159 : i32
    %566 = comb.mux %rst, %c0_i32_45, %535 : i32
    %567 = comb.mux %rst, %c0_i3_66, %246 : i3
    %568 = comb.mux %rst, %false, %247 : i1
    %569 = comb.mux %rst, %c0_i32_67, %248 : i32
    %570 = comb.mux %rst, %c0_i32_69, %184 : i32
    %571 = comb.mux %rst, %c0_i32_70, %240 : i32
    %572 = comb.mux %rst, %c0_i32_71, %241 : i32
    %573 = comb.mux %rst, %c0_i32_72, %242 : i32
    %574 = comb.mux %rst, %c0_i32_73, %243 : i32
    %575 = comb.mux %rst, %c0_i32_74, %537 : i32
    %576 = comb.mux %rst, %c0_i3_104, %520 : i3
    %577 = comb.mux %rst, %false, %521 : i1
    %578 = comb.mux %rst, %c0_i32_105, %522 : i32
    %579 = comb.mux %rst, %c0_i32_107, %292 : i32
    %580 = comb.mux %rst, %c0_i32_108, %514 : i32
    %581 = comb.mux %rst, %c0_i32_109, %515 : i32
    %582 = comb.mux %rst, %c0_i32_110, %516 : i32
    %583 = comb.mux %rst, %c0_i32_111, %517 : i32
    %584 = comb.mux %rst, %c0_i32_112, %502 : i32
    %585 = comb.mux %rst, %c0_i3_132, %412 : i3
    %586 = comb.mux %rst, %false, %413 : i1
    %587 = comb.mux %rst, %c0_i32_133, %414 : i32
    %588 = comb.mux %rst, %c0_i32_135, %350 : i32
    %589 = comb.mux %rst, %c0_i32_136, %406 : i32
    %590 = comb.mux %rst, %c0_i32_137, %407 : i32
    %591 = comb.mux %rst, %c0_i32_138, %408 : i32
    %592 = comb.mux %rst, %c0_i32_139, %409 : i32
    %593 = comb.mux %rst, %c0_i32_140, %539 : i32
    %594 = comb.mux %rst, %c0_i3_163, %496 : i3
    %595 = comb.mux %rst, %false, %497 : i1
    %596 = comb.mux %rst, %c0_i32_164, %498 : i32
    %597 = comb.mux %rst, %c0_i32_166, %434 : i32
    %598 = comb.mux %rst, %c0_i32_167, %490 : i32
    %599 = comb.mux %rst, %c0_i32_168, %491 : i32
    %600 = comb.mux %rst, %c0_i32_169, %492 : i32
    %601 = comb.mux %rst, %c0_i32_170, %493 : i32
    %602 = comb.mux %rst, %c0_i32_171, %541 : i32
    %603 = comb.icmp eq %4, %false : i1
    hw.output %2, %603, %3 : i32, i1, i1
  }
}

