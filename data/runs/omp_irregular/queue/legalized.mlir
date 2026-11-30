module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_irregular(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %555 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %556 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %557 : i1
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
      sv.passign %sreg0, %558 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %559 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %560 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %561 : i32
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
    %c2_i32 = hw.constant 2 : i32
    %23 = comb.shru %22, %c2_i32 : i32
    %c3_i32 = hw.constant 3 : i32
    %24 = comb.and %22, %c3_i32 : i32
    %c0_i32_10 = hw.constant 0 : i32
    %f0_q_head = sv.reg : !hw.inout<i32> 
    %25 = sv.read_inout %f0_q_head : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_q_head, %562 : i32
    }
    %c0_i32_11 = hw.constant 0 : i32
    %f0_q_end = sv.reg : !hw.inout<i32> 
    %26 = sv.read_inout %f0_q_end : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_q_end, %563 : i32
    }
    %27 = comb.icmp sge %25, %26 : i32
    %c1_i32 = hw.constant 1 : i32
    %28 = comb.add %25, %c1_i32 : i32
    %29 = comb.mux %16, %7, %26 : i32
    %c0_i4 = hw.constant 0 : i4
    %f0_w0_state = sv.reg : !hw.inout<i4> 
    %30 = sv.read_inout %f0_w0_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %564 : i4
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %31 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %565 : i1
    }
    %c0_i32_12 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %32 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %566 : i32
    }
    %33 = comb.mux %16, %c0_i32_12, %32 : i32
    %c0_i4_13 = hw.constant 0 : i4
    %34 = comb.icmp eq %30, %c0_i4_13 : i4
    %35 = comb.icmp eq %27, %false : i1
    %36 = comb.icmp eq %31, %false : i1
    %37 = comb.and %36, %35 : i1
    %38 = comb.and %34, %37 : i1
    %39 = comb.and %19, %38 : i1
    %40 = comb.and %39, %true : i1
    %41 = comb.icmp eq %39, %false : i1
    %42 = comb.and %true, %41 : i1
    %43 = comb.or %false, %40 : i1
    %c1_i4 = hw.constant 1 : i4
    %44 = comb.mux %40, %c1_i4, %30 : i4
    %c0_i4_14 = hw.constant 0 : i4
    %45 = comb.mux %16, %c0_i4_14, %44 : i4
    %46 = comb.and %34, %27 : i1
    %47 = comb.and %19, %46 : i1
    %48 = comb.mux %47, %true, %31 : i1
    %49 = comb.mux %16, %false, %48 : i1
    %c0_i32_15 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %50 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %567 : i32
    }
    %c0_i32_16 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %51 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %568 : i32
    }
    %c0_i32_17 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %52 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %569 : i32
    }
    %c0_i32_18 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %53 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %570 : i32
    }
    %c0_i32_19 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %54 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %571 : i32
    }
    %c0_i32_20 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %55 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %572 : i32
    }
    %c0_i32_21 = hw.constant 0 : i32
    %f0_w0_sreg6 = sv.reg : !hw.inout<i32> 
    %56 = sv.read_inout %f0_w0_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg6, %573 : i32
    }
    %57 = comb.mux %40, %25, %51 : i32
    %58 = comb.mux %40, %28, %50 : i32
    %59 = comb.mux %40, %8, %52 : i32
    %60 = comb.mux %40, %9, %53 : i32
    %c0_i32_22 = hw.constant 0 : i32
    %c0_i32_23 = hw.constant 0 : i32
    %c1_i32_24 = hw.constant 1 : i32
    %c0_i32_25 = hw.constant 0 : i32
    %c1_i32_26 = hw.constant 1 : i32
    %61 = comb.icmp slt %54, %50 : i32
    %62 = comb.add %54, %c1_i32_24 : i32
    %63 = comb.icmp slt %56, %54 : i32
    %c0_i31 = hw.constant 0 : i31
    %64 = comb.concat %c0_i31, %63 : i31, i1
    %65 = comb.icmp ne %64, %c0_i32_25 : i32
    %66 = comb.add %56, %51 : i32
    %67 = comb.add %55, %66 : i32
    %68 = comb.add %56, %c1_i32_26 : i32
    %69 = comb.add %53, %55 : i32
    %c1_i4_27 = hw.constant 1 : i4
    %70 = comb.icmp eq %30, %c1_i4_27 : i4
    %71 = comb.and %0, %70 : i1
    %c2_i4 = hw.constant 2 : i4
    %72 = comb.mux %71, %c2_i4, %45 : i4
    %73 = comb.mux %71, %52, %57 : i32
    %74 = comb.mux %71, %53, %59 : i32
    %75 = comb.mux %71, %c0_i32_22, %60 : i32
    %76 = comb.mux %71, %51, %54 : i32
    %c2_i4_28 = hw.constant 2 : i4
    %77 = comb.icmp eq %30, %c2_i4_28 : i4
    %78 = comb.and %0, %77 : i1
    %79 = comb.and %78, %61 : i1
    %c3_i4 = hw.constant 3 : i4
    %80 = comb.mux %79, %c3_i4, %72 : i4
    %81 = comb.mux %79, %51, %73 : i32
    %82 = comb.mux %79, %52, %74 : i32
    %83 = comb.mux %79, %53, %75 : i32
    %84 = comb.mux %79, %54, %76 : i32
    %85 = comb.icmp eq %61, %false : i1
    %86 = comb.and %78, %85 : i1
    %c5_i4 = hw.constant 5 : i4
    %87 = comb.mux %86, %c5_i4, %80 : i4
    %88 = comb.mux %86, %51, %81 : i32
    %89 = comb.mux %86, %52, %82 : i32
    %90 = comb.mux %86, %53, %83 : i32
    %91 = comb.mux %86, %54, %84 : i32
    %c3_i4_29 = hw.constant 3 : i4
    %92 = comb.icmp eq %30, %c3_i4_29 : i4
    %93 = comb.and %0, %92 : i1
    %c6_i4 = hw.constant 6 : i4
    %94 = comb.mux %93, %c6_i4, %87 : i4
    %95 = comb.mux %93, %51, %88 : i32
    %96 = comb.mux %93, %52, %89 : i32
    %97 = comb.mux %93, %53, %90 : i32
    %98 = comb.mux %93, %54, %91 : i32
    %99 = comb.mux %93, %52, %55 : i32
    %100 = comb.mux %93, %c0_i32_23, %56 : i32
    %c4_i4 = hw.constant 4 : i4
    %101 = comb.icmp eq %30, %c4_i4 : i4
    %102 = comb.and %0, %101 : i1
    %c2_i4_30 = hw.constant 2 : i4
    %103 = comb.mux %102, %c2_i4_30, %94 : i4
    %104 = comb.mux %102, %51, %95 : i32
    %105 = comb.mux %102, %52, %96 : i32
    %106 = comb.mux %102, %53, %97 : i32
    %107 = comb.mux %102, %62, %98 : i32
    %c5_i4_31 = hw.constant 5 : i4
    %108 = comb.icmp eq %30, %c5_i4_31 : i4
    %109 = comb.and %0, %108 : i1
    %c0_i4_32 = hw.constant 0 : i4
    %110 = comb.mux %109, %c0_i4_32, %103 : i4
    %111 = comb.add %32, %53 : i32
    %112 = comb.mux %109, %111, %33 : i32
    %c6_i4_33 = hw.constant 6 : i4
    %113 = comb.icmp eq %30, %c6_i4_33 : i4
    %114 = comb.and %0, %113 : i1
    %115 = comb.and %114, %65 : i1
    %c7_i4 = hw.constant 7 : i4
    %116 = comb.mux %115, %c7_i4, %110 : i4
    %117 = comb.mux %115, %51, %104 : i32
    %118 = comb.mux %115, %52, %105 : i32
    %119 = comb.mux %115, %53, %106 : i32
    %120 = comb.mux %115, %54, %107 : i32
    %121 = comb.mux %115, %55, %99 : i32
    %122 = comb.mux %115, %56, %100 : i32
    %123 = comb.icmp eq %65, %false : i1
    %124 = comb.and %114, %123 : i1
    %c-7_i4 = hw.constant -7 : i4
    %125 = comb.mux %124, %c-7_i4, %116 : i4
    %126 = comb.mux %124, %51, %117 : i32
    %127 = comb.mux %124, %52, %118 : i32
    %128 = comb.mux %124, %53, %119 : i32
    %129 = comb.mux %124, %54, %120 : i32
    %130 = comb.mux %124, %55, %121 : i32
    %131 = comb.mux %124, %56, %122 : i32
    %c7_i4_34 = hw.constant 7 : i4
    %132 = comb.icmp eq %30, %c7_i4_34 : i4
    %133 = comb.and %0, %132 : i1
    %c-8_i4 = hw.constant -8 : i4
    %134 = comb.mux %133, %c-8_i4, %125 : i4
    %135 = comb.mux %133, %51, %126 : i32
    %136 = comb.mux %133, %52, %127 : i32
    %137 = comb.mux %133, %53, %128 : i32
    %138 = comb.mux %133, %54, %129 : i32
    %139 = comb.mux %133, %67, %130 : i32
    %140 = comb.mux %133, %56, %131 : i32
    %c-8_i4_35 = hw.constant -8 : i4
    %141 = comb.icmp eq %30, %c-8_i4_35 : i4
    %142 = comb.and %0, %141 : i1
    %c6_i4_36 = hw.constant 6 : i4
    %143 = comb.mux %142, %c6_i4_36, %134 : i4
    %144 = comb.mux %142, %51, %135 : i32
    %145 = comb.mux %142, %52, %136 : i32
    %146 = comb.mux %142, %53, %137 : i32
    %147 = comb.mux %142, %54, %138 : i32
    %148 = comb.mux %142, %55, %139 : i32
    %149 = comb.mux %142, %68, %140 : i32
    %c-7_i4_37 = hw.constant -7 : i4
    %150 = comb.icmp eq %30, %c-7_i4_37 : i4
    %151 = comb.and %0, %150 : i1
    %c4_i4_38 = hw.constant 4 : i4
    %152 = comb.mux %151, %c4_i4_38, %143 : i4
    %153 = comb.mux %151, %51, %144 : i32
    %154 = comb.mux %151, %52, %145 : i32
    %155 = comb.mux %151, %69, %146 : i32
    %156 = comb.mux %151, %54, %147 : i32
    %c0_i4_39 = hw.constant 0 : i4
    %f0_w1_state = sv.reg : !hw.inout<i4> 
    %157 = sv.read_inout %f0_w1_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %574 : i4
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %158 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %575 : i1
    }
    %c0_i32_40 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %159 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %576 : i32
    }
    %160 = comb.mux %16, %c0_i32_40, %159 : i32
    %c0_i4_41 = hw.constant 0 : i4
    %161 = comb.icmp eq %157, %c0_i4_41 : i4
    %162 = comb.icmp eq %27, %false : i1
    %163 = comb.icmp eq %158, %false : i1
    %164 = comb.and %163, %162 : i1
    %165 = comb.and %161, %164 : i1
    %166 = comb.and %19, %165 : i1
    %167 = comb.and %166, %42 : i1
    %168 = comb.icmp eq %166, %false : i1
    %169 = comb.and %42, %168 : i1
    %170 = comb.or %43, %167 : i1
    %c1_i4_42 = hw.constant 1 : i4
    %171 = comb.mux %167, %c1_i4_42, %157 : i4
    %c0_i4_43 = hw.constant 0 : i4
    %172 = comb.mux %16, %c0_i4_43, %171 : i4
    %173 = comb.and %161, %27 : i1
    %174 = comb.and %19, %173 : i1
    %175 = comb.mux %174, %true, %158 : i1
    %176 = comb.mux %16, %false, %175 : i1
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %177 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %577 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %178 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %578 : i32
    }
    %c0_i32_46 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %179 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %579 : i32
    }
    %c0_i32_47 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %180 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %580 : i32
    }
    %c0_i32_48 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %181 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %581 : i32
    }
    %c0_i32_49 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %182 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %582 : i32
    }
    %c0_i32_50 = hw.constant 0 : i32
    %f0_w1_sreg6 = sv.reg : !hw.inout<i32> 
    %183 = sv.read_inout %f0_w1_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg6, %583 : i32
    }
    %184 = comb.mux %167, %25, %178 : i32
    %185 = comb.mux %167, %28, %177 : i32
    %186 = comb.mux %167, %8, %179 : i32
    %187 = comb.mux %167, %9, %180 : i32
    %c0_i32_51 = hw.constant 0 : i32
    %c0_i32_52 = hw.constant 0 : i32
    %c1_i32_53 = hw.constant 1 : i32
    %c0_i32_54 = hw.constant 0 : i32
    %c1_i32_55 = hw.constant 1 : i32
    %188 = comb.icmp slt %181, %177 : i32
    %189 = comb.add %181, %c1_i32_53 : i32
    %190 = comb.icmp slt %183, %181 : i32
    %c0_i31_56 = hw.constant 0 : i31
    %191 = comb.concat %c0_i31_56, %190 : i31, i1
    %192 = comb.icmp ne %191, %c0_i32_54 : i32
    %193 = comb.add %183, %178 : i32
    %194 = comb.add %182, %193 : i32
    %195 = comb.add %183, %c1_i32_55 : i32
    %196 = comb.add %180, %182 : i32
    %c1_i4_57 = hw.constant 1 : i4
    %197 = comb.icmp eq %157, %c1_i4_57 : i4
    %198 = comb.and %0, %197 : i1
    %c2_i4_58 = hw.constant 2 : i4
    %199 = comb.mux %198, %c2_i4_58, %172 : i4
    %200 = comb.mux %198, %179, %184 : i32
    %201 = comb.mux %198, %180, %186 : i32
    %202 = comb.mux %198, %c0_i32_51, %187 : i32
    %203 = comb.mux %198, %178, %181 : i32
    %c2_i4_59 = hw.constant 2 : i4
    %204 = comb.icmp eq %157, %c2_i4_59 : i4
    %205 = comb.and %0, %204 : i1
    %206 = comb.and %205, %188 : i1
    %c3_i4_60 = hw.constant 3 : i4
    %207 = comb.mux %206, %c3_i4_60, %199 : i4
    %208 = comb.mux %206, %178, %200 : i32
    %209 = comb.mux %206, %179, %201 : i32
    %210 = comb.mux %206, %180, %202 : i32
    %211 = comb.mux %206, %181, %203 : i32
    %212 = comb.icmp eq %188, %false : i1
    %213 = comb.and %205, %212 : i1
    %c5_i4_61 = hw.constant 5 : i4
    %214 = comb.mux %213, %c5_i4_61, %207 : i4
    %215 = comb.mux %213, %178, %208 : i32
    %216 = comb.mux %213, %179, %209 : i32
    %217 = comb.mux %213, %180, %210 : i32
    %218 = comb.mux %213, %181, %211 : i32
    %c3_i4_62 = hw.constant 3 : i4
    %219 = comb.icmp eq %157, %c3_i4_62 : i4
    %220 = comb.and %0, %219 : i1
    %c6_i4_63 = hw.constant 6 : i4
    %221 = comb.mux %220, %c6_i4_63, %214 : i4
    %222 = comb.mux %220, %178, %215 : i32
    %223 = comb.mux %220, %179, %216 : i32
    %224 = comb.mux %220, %180, %217 : i32
    %225 = comb.mux %220, %181, %218 : i32
    %226 = comb.mux %220, %179, %182 : i32
    %227 = comb.mux %220, %c0_i32_52, %183 : i32
    %c4_i4_64 = hw.constant 4 : i4
    %228 = comb.icmp eq %157, %c4_i4_64 : i4
    %229 = comb.and %0, %228 : i1
    %c2_i4_65 = hw.constant 2 : i4
    %230 = comb.mux %229, %c2_i4_65, %221 : i4
    %231 = comb.mux %229, %178, %222 : i32
    %232 = comb.mux %229, %179, %223 : i32
    %233 = comb.mux %229, %180, %224 : i32
    %234 = comb.mux %229, %189, %225 : i32
    %c5_i4_66 = hw.constant 5 : i4
    %235 = comb.icmp eq %157, %c5_i4_66 : i4
    %236 = comb.and %0, %235 : i1
    %c0_i4_67 = hw.constant 0 : i4
    %237 = comb.mux %236, %c0_i4_67, %230 : i4
    %238 = comb.add %159, %180 : i32
    %239 = comb.mux %236, %238, %160 : i32
    %c6_i4_68 = hw.constant 6 : i4
    %240 = comb.icmp eq %157, %c6_i4_68 : i4
    %241 = comb.and %0, %240 : i1
    %242 = comb.and %241, %192 : i1
    %c7_i4_69 = hw.constant 7 : i4
    %243 = comb.mux %242, %c7_i4_69, %237 : i4
    %244 = comb.mux %242, %178, %231 : i32
    %245 = comb.mux %242, %179, %232 : i32
    %246 = comb.mux %242, %180, %233 : i32
    %247 = comb.mux %242, %181, %234 : i32
    %248 = comb.mux %242, %182, %226 : i32
    %249 = comb.mux %242, %183, %227 : i32
    %250 = comb.icmp eq %192, %false : i1
    %251 = comb.and %241, %250 : i1
    %c-7_i4_70 = hw.constant -7 : i4
    %252 = comb.mux %251, %c-7_i4_70, %243 : i4
    %253 = comb.mux %251, %178, %244 : i32
    %254 = comb.mux %251, %179, %245 : i32
    %255 = comb.mux %251, %180, %246 : i32
    %256 = comb.mux %251, %181, %247 : i32
    %257 = comb.mux %251, %182, %248 : i32
    %258 = comb.mux %251, %183, %249 : i32
    %c7_i4_71 = hw.constant 7 : i4
    %259 = comb.icmp eq %157, %c7_i4_71 : i4
    %260 = comb.and %0, %259 : i1
    %c-8_i4_72 = hw.constant -8 : i4
    %261 = comb.mux %260, %c-8_i4_72, %252 : i4
    %262 = comb.mux %260, %178, %253 : i32
    %263 = comb.mux %260, %179, %254 : i32
    %264 = comb.mux %260, %180, %255 : i32
    %265 = comb.mux %260, %181, %256 : i32
    %266 = comb.mux %260, %194, %257 : i32
    %267 = comb.mux %260, %183, %258 : i32
    %c-8_i4_73 = hw.constant -8 : i4
    %268 = comb.icmp eq %157, %c-8_i4_73 : i4
    %269 = comb.and %0, %268 : i1
    %c6_i4_74 = hw.constant 6 : i4
    %270 = comb.mux %269, %c6_i4_74, %261 : i4
    %271 = comb.mux %269, %178, %262 : i32
    %272 = comb.mux %269, %179, %263 : i32
    %273 = comb.mux %269, %180, %264 : i32
    %274 = comb.mux %269, %181, %265 : i32
    %275 = comb.mux %269, %182, %266 : i32
    %276 = comb.mux %269, %195, %267 : i32
    %c-7_i4_75 = hw.constant -7 : i4
    %277 = comb.icmp eq %157, %c-7_i4_75 : i4
    %278 = comb.and %0, %277 : i1
    %c4_i4_76 = hw.constant 4 : i4
    %279 = comb.mux %278, %c4_i4_76, %270 : i4
    %280 = comb.mux %278, %178, %271 : i32
    %281 = comb.mux %278, %179, %272 : i32
    %282 = comb.mux %278, %196, %273 : i32
    %283 = comb.mux %278, %181, %274 : i32
    %c0_i4_77 = hw.constant 0 : i4
    %f0_w2_state = sv.reg : !hw.inout<i4> 
    %284 = sv.read_inout %f0_w2_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_state, %584 : i4
    }
    %f0_w2_done = sv.reg : !hw.inout<i1> 
    %285 = sv.read_inout %f0_w2_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_done, %585 : i1
    }
    %c0_i32_78 = hw.constant 0 : i32
    %f0_w2_res = sv.reg : !hw.inout<i32> 
    %286 = sv.read_inout %f0_w2_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_res, %586 : i32
    }
    %287 = comb.mux %16, %c0_i32_78, %286 : i32
    %c0_i4_79 = hw.constant 0 : i4
    %288 = comb.icmp eq %284, %c0_i4_79 : i4
    %289 = comb.icmp eq %27, %false : i1
    %290 = comb.icmp eq %285, %false : i1
    %291 = comb.and %290, %289 : i1
    %292 = comb.and %288, %291 : i1
    %293 = comb.and %19, %292 : i1
    %294 = comb.and %293, %169 : i1
    %295 = comb.icmp eq %293, %false : i1
    %296 = comb.and %169, %295 : i1
    %297 = comb.or %170, %294 : i1
    %c1_i4_80 = hw.constant 1 : i4
    %298 = comb.mux %294, %c1_i4_80, %284 : i4
    %c0_i4_81 = hw.constant 0 : i4
    %299 = comb.mux %16, %c0_i4_81, %298 : i4
    %300 = comb.and %288, %27 : i1
    %301 = comb.and %19, %300 : i1
    %302 = comb.mux %301, %true, %285 : i1
    %303 = comb.mux %16, %false, %302 : i1
    %c0_i32_82 = hw.constant 0 : i32
    %f0_w2_sreg0 = sv.reg : !hw.inout<i32> 
    %304 = sv.read_inout %f0_w2_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg0, %587 : i32
    }
    %c0_i32_83 = hw.constant 0 : i32
    %f0_w2_sreg1 = sv.reg : !hw.inout<i32> 
    %305 = sv.read_inout %f0_w2_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg1, %588 : i32
    }
    %c0_i32_84 = hw.constant 0 : i32
    %f0_w2_sreg2 = sv.reg : !hw.inout<i32> 
    %306 = sv.read_inout %f0_w2_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg2, %589 : i32
    }
    %c0_i32_85 = hw.constant 0 : i32
    %f0_w2_sreg3 = sv.reg : !hw.inout<i32> 
    %307 = sv.read_inout %f0_w2_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg3, %590 : i32
    }
    %c0_i32_86 = hw.constant 0 : i32
    %f0_w2_sreg4 = sv.reg : !hw.inout<i32> 
    %308 = sv.read_inout %f0_w2_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg4, %591 : i32
    }
    %c0_i32_87 = hw.constant 0 : i32
    %f0_w2_sreg5 = sv.reg : !hw.inout<i32> 
    %309 = sv.read_inout %f0_w2_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg5, %592 : i32
    }
    %c0_i32_88 = hw.constant 0 : i32
    %f0_w2_sreg6 = sv.reg : !hw.inout<i32> 
    %310 = sv.read_inout %f0_w2_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg6, %593 : i32
    }
    %311 = comb.mux %294, %25, %305 : i32
    %312 = comb.mux %294, %28, %304 : i32
    %313 = comb.mux %294, %8, %306 : i32
    %314 = comb.mux %294, %9, %307 : i32
    %c0_i32_89 = hw.constant 0 : i32
    %c0_i32_90 = hw.constant 0 : i32
    %c1_i32_91 = hw.constant 1 : i32
    %c0_i32_92 = hw.constant 0 : i32
    %c1_i32_93 = hw.constant 1 : i32
    %315 = comb.icmp slt %308, %304 : i32
    %316 = comb.add %308, %c1_i32_91 : i32
    %317 = comb.icmp slt %310, %308 : i32
    %c0_i31_94 = hw.constant 0 : i31
    %318 = comb.concat %c0_i31_94, %317 : i31, i1
    %319 = comb.icmp ne %318, %c0_i32_92 : i32
    %320 = comb.add %310, %305 : i32
    %321 = comb.add %309, %320 : i32
    %322 = comb.add %310, %c1_i32_93 : i32
    %323 = comb.add %307, %309 : i32
    %c1_i4_95 = hw.constant 1 : i4
    %324 = comb.icmp eq %284, %c1_i4_95 : i4
    %325 = comb.and %0, %324 : i1
    %c2_i4_96 = hw.constant 2 : i4
    %326 = comb.mux %325, %c2_i4_96, %299 : i4
    %327 = comb.mux %325, %306, %311 : i32
    %328 = comb.mux %325, %307, %313 : i32
    %329 = comb.mux %325, %c0_i32_89, %314 : i32
    %330 = comb.mux %325, %305, %308 : i32
    %c2_i4_97 = hw.constant 2 : i4
    %331 = comb.icmp eq %284, %c2_i4_97 : i4
    %332 = comb.and %0, %331 : i1
    %333 = comb.and %332, %315 : i1
    %c3_i4_98 = hw.constant 3 : i4
    %334 = comb.mux %333, %c3_i4_98, %326 : i4
    %335 = comb.mux %333, %305, %327 : i32
    %336 = comb.mux %333, %306, %328 : i32
    %337 = comb.mux %333, %307, %329 : i32
    %338 = comb.mux %333, %308, %330 : i32
    %339 = comb.icmp eq %315, %false : i1
    %340 = comb.and %332, %339 : i1
    %c5_i4_99 = hw.constant 5 : i4
    %341 = comb.mux %340, %c5_i4_99, %334 : i4
    %342 = comb.mux %340, %305, %335 : i32
    %343 = comb.mux %340, %306, %336 : i32
    %344 = comb.mux %340, %307, %337 : i32
    %345 = comb.mux %340, %308, %338 : i32
    %c3_i4_100 = hw.constant 3 : i4
    %346 = comb.icmp eq %284, %c3_i4_100 : i4
    %347 = comb.and %0, %346 : i1
    %c6_i4_101 = hw.constant 6 : i4
    %348 = comb.mux %347, %c6_i4_101, %341 : i4
    %349 = comb.mux %347, %305, %342 : i32
    %350 = comb.mux %347, %306, %343 : i32
    %351 = comb.mux %347, %307, %344 : i32
    %352 = comb.mux %347, %308, %345 : i32
    %353 = comb.mux %347, %306, %309 : i32
    %354 = comb.mux %347, %c0_i32_90, %310 : i32
    %c4_i4_102 = hw.constant 4 : i4
    %355 = comb.icmp eq %284, %c4_i4_102 : i4
    %356 = comb.and %0, %355 : i1
    %c2_i4_103 = hw.constant 2 : i4
    %357 = comb.mux %356, %c2_i4_103, %348 : i4
    %358 = comb.mux %356, %305, %349 : i32
    %359 = comb.mux %356, %306, %350 : i32
    %360 = comb.mux %356, %307, %351 : i32
    %361 = comb.mux %356, %316, %352 : i32
    %c5_i4_104 = hw.constant 5 : i4
    %362 = comb.icmp eq %284, %c5_i4_104 : i4
    %363 = comb.and %0, %362 : i1
    %c0_i4_105 = hw.constant 0 : i4
    %364 = comb.mux %363, %c0_i4_105, %357 : i4
    %365 = comb.add %286, %307 : i32
    %366 = comb.mux %363, %365, %287 : i32
    %c6_i4_106 = hw.constant 6 : i4
    %367 = comb.icmp eq %284, %c6_i4_106 : i4
    %368 = comb.and %0, %367 : i1
    %369 = comb.and %368, %319 : i1
    %c7_i4_107 = hw.constant 7 : i4
    %370 = comb.mux %369, %c7_i4_107, %364 : i4
    %371 = comb.mux %369, %305, %358 : i32
    %372 = comb.mux %369, %306, %359 : i32
    %373 = comb.mux %369, %307, %360 : i32
    %374 = comb.mux %369, %308, %361 : i32
    %375 = comb.mux %369, %309, %353 : i32
    %376 = comb.mux %369, %310, %354 : i32
    %377 = comb.icmp eq %319, %false : i1
    %378 = comb.and %368, %377 : i1
    %c-7_i4_108 = hw.constant -7 : i4
    %379 = comb.mux %378, %c-7_i4_108, %370 : i4
    %380 = comb.mux %378, %305, %371 : i32
    %381 = comb.mux %378, %306, %372 : i32
    %382 = comb.mux %378, %307, %373 : i32
    %383 = comb.mux %378, %308, %374 : i32
    %384 = comb.mux %378, %309, %375 : i32
    %385 = comb.mux %378, %310, %376 : i32
    %c7_i4_109 = hw.constant 7 : i4
    %386 = comb.icmp eq %284, %c7_i4_109 : i4
    %387 = comb.and %0, %386 : i1
    %c-8_i4_110 = hw.constant -8 : i4
    %388 = comb.mux %387, %c-8_i4_110, %379 : i4
    %389 = comb.mux %387, %305, %380 : i32
    %390 = comb.mux %387, %306, %381 : i32
    %391 = comb.mux %387, %307, %382 : i32
    %392 = comb.mux %387, %308, %383 : i32
    %393 = comb.mux %387, %321, %384 : i32
    %394 = comb.mux %387, %310, %385 : i32
    %c-8_i4_111 = hw.constant -8 : i4
    %395 = comb.icmp eq %284, %c-8_i4_111 : i4
    %396 = comb.and %0, %395 : i1
    %c6_i4_112 = hw.constant 6 : i4
    %397 = comb.mux %396, %c6_i4_112, %388 : i4
    %398 = comb.mux %396, %305, %389 : i32
    %399 = comb.mux %396, %306, %390 : i32
    %400 = comb.mux %396, %307, %391 : i32
    %401 = comb.mux %396, %308, %392 : i32
    %402 = comb.mux %396, %309, %393 : i32
    %403 = comb.mux %396, %322, %394 : i32
    %c-7_i4_113 = hw.constant -7 : i4
    %404 = comb.icmp eq %284, %c-7_i4_113 : i4
    %405 = comb.and %0, %404 : i1
    %c4_i4_114 = hw.constant 4 : i4
    %406 = comb.mux %405, %c4_i4_114, %397 : i4
    %407 = comb.mux %405, %305, %398 : i32
    %408 = comb.mux %405, %306, %399 : i32
    %409 = comb.mux %405, %323, %400 : i32
    %410 = comb.mux %405, %308, %401 : i32
    %c0_i4_115 = hw.constant 0 : i4
    %f0_w3_state = sv.reg : !hw.inout<i4> 
    %411 = sv.read_inout %f0_w3_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_state, %594 : i4
    }
    %f0_w3_done = sv.reg : !hw.inout<i1> 
    %412 = sv.read_inout %f0_w3_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_done, %595 : i1
    }
    %c0_i32_116 = hw.constant 0 : i32
    %f0_w3_res = sv.reg : !hw.inout<i32> 
    %413 = sv.read_inout %f0_w3_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_res, %596 : i32
    }
    %414 = comb.mux %16, %c0_i32_116, %413 : i32
    %c0_i4_117 = hw.constant 0 : i4
    %415 = comb.icmp eq %411, %c0_i4_117 : i4
    %416 = comb.icmp eq %27, %false : i1
    %417 = comb.icmp eq %412, %false : i1
    %418 = comb.and %417, %416 : i1
    %419 = comb.and %415, %418 : i1
    %420 = comb.and %19, %419 : i1
    %421 = comb.and %420, %296 : i1
    %422 = comb.icmp eq %420, %false : i1
    %423 = comb.and %296, %422 : i1
    %424 = comb.or %297, %421 : i1
    %c1_i4_118 = hw.constant 1 : i4
    %425 = comb.mux %421, %c1_i4_118, %411 : i4
    %c0_i4_119 = hw.constant 0 : i4
    %426 = comb.mux %16, %c0_i4_119, %425 : i4
    %427 = comb.and %415, %27 : i1
    %428 = comb.and %19, %427 : i1
    %429 = comb.mux %428, %true, %412 : i1
    %430 = comb.mux %16, %false, %429 : i1
    %c0_i32_120 = hw.constant 0 : i32
    %f0_w3_sreg0 = sv.reg : !hw.inout<i32> 
    %431 = sv.read_inout %f0_w3_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg0, %597 : i32
    }
    %c0_i32_121 = hw.constant 0 : i32
    %f0_w3_sreg1 = sv.reg : !hw.inout<i32> 
    %432 = sv.read_inout %f0_w3_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg1, %598 : i32
    }
    %c0_i32_122 = hw.constant 0 : i32
    %f0_w3_sreg2 = sv.reg : !hw.inout<i32> 
    %433 = sv.read_inout %f0_w3_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg2, %599 : i32
    }
    %c0_i32_123 = hw.constant 0 : i32
    %f0_w3_sreg3 = sv.reg : !hw.inout<i32> 
    %434 = sv.read_inout %f0_w3_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg3, %600 : i32
    }
    %c0_i32_124 = hw.constant 0 : i32
    %f0_w3_sreg4 = sv.reg : !hw.inout<i32> 
    %435 = sv.read_inout %f0_w3_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg4, %601 : i32
    }
    %c0_i32_125 = hw.constant 0 : i32
    %f0_w3_sreg5 = sv.reg : !hw.inout<i32> 
    %436 = sv.read_inout %f0_w3_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg5, %602 : i32
    }
    %c0_i32_126 = hw.constant 0 : i32
    %f0_w3_sreg6 = sv.reg : !hw.inout<i32> 
    %437 = sv.read_inout %f0_w3_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg6, %603 : i32
    }
    %438 = comb.mux %421, %25, %432 : i32
    %439 = comb.mux %421, %28, %431 : i32
    %440 = comb.mux %421, %8, %433 : i32
    %441 = comb.mux %421, %9, %434 : i32
    %c0_i32_127 = hw.constant 0 : i32
    %c0_i32_128 = hw.constant 0 : i32
    %c1_i32_129 = hw.constant 1 : i32
    %c0_i32_130 = hw.constant 0 : i32
    %c1_i32_131 = hw.constant 1 : i32
    %442 = comb.icmp slt %435, %431 : i32
    %443 = comb.add %435, %c1_i32_129 : i32
    %444 = comb.icmp slt %437, %435 : i32
    %c0_i31_132 = hw.constant 0 : i31
    %445 = comb.concat %c0_i31_132, %444 : i31, i1
    %446 = comb.icmp ne %445, %c0_i32_130 : i32
    %447 = comb.add %437, %432 : i32
    %448 = comb.add %436, %447 : i32
    %449 = comb.add %437, %c1_i32_131 : i32
    %450 = comb.add %434, %436 : i32
    %c1_i4_133 = hw.constant 1 : i4
    %451 = comb.icmp eq %411, %c1_i4_133 : i4
    %452 = comb.and %0, %451 : i1
    %c2_i4_134 = hw.constant 2 : i4
    %453 = comb.mux %452, %c2_i4_134, %426 : i4
    %454 = comb.mux %452, %433, %438 : i32
    %455 = comb.mux %452, %434, %440 : i32
    %456 = comb.mux %452, %c0_i32_127, %441 : i32
    %457 = comb.mux %452, %432, %435 : i32
    %c2_i4_135 = hw.constant 2 : i4
    %458 = comb.icmp eq %411, %c2_i4_135 : i4
    %459 = comb.and %0, %458 : i1
    %460 = comb.and %459, %442 : i1
    %c3_i4_136 = hw.constant 3 : i4
    %461 = comb.mux %460, %c3_i4_136, %453 : i4
    %462 = comb.mux %460, %432, %454 : i32
    %463 = comb.mux %460, %433, %455 : i32
    %464 = comb.mux %460, %434, %456 : i32
    %465 = comb.mux %460, %435, %457 : i32
    %466 = comb.icmp eq %442, %false : i1
    %467 = comb.and %459, %466 : i1
    %c5_i4_137 = hw.constant 5 : i4
    %468 = comb.mux %467, %c5_i4_137, %461 : i4
    %469 = comb.mux %467, %432, %462 : i32
    %470 = comb.mux %467, %433, %463 : i32
    %471 = comb.mux %467, %434, %464 : i32
    %472 = comb.mux %467, %435, %465 : i32
    %c3_i4_138 = hw.constant 3 : i4
    %473 = comb.icmp eq %411, %c3_i4_138 : i4
    %474 = comb.and %0, %473 : i1
    %c6_i4_139 = hw.constant 6 : i4
    %475 = comb.mux %474, %c6_i4_139, %468 : i4
    %476 = comb.mux %474, %432, %469 : i32
    %477 = comb.mux %474, %433, %470 : i32
    %478 = comb.mux %474, %434, %471 : i32
    %479 = comb.mux %474, %435, %472 : i32
    %480 = comb.mux %474, %433, %436 : i32
    %481 = comb.mux %474, %c0_i32_128, %437 : i32
    %c4_i4_140 = hw.constant 4 : i4
    %482 = comb.icmp eq %411, %c4_i4_140 : i4
    %483 = comb.and %0, %482 : i1
    %c2_i4_141 = hw.constant 2 : i4
    %484 = comb.mux %483, %c2_i4_141, %475 : i4
    %485 = comb.mux %483, %432, %476 : i32
    %486 = comb.mux %483, %433, %477 : i32
    %487 = comb.mux %483, %434, %478 : i32
    %488 = comb.mux %483, %443, %479 : i32
    %c5_i4_142 = hw.constant 5 : i4
    %489 = comb.icmp eq %411, %c5_i4_142 : i4
    %490 = comb.and %0, %489 : i1
    %c0_i4_143 = hw.constant 0 : i4
    %491 = comb.mux %490, %c0_i4_143, %484 : i4
    %492 = comb.add %413, %434 : i32
    %493 = comb.mux %490, %492, %414 : i32
    %c6_i4_144 = hw.constant 6 : i4
    %494 = comb.icmp eq %411, %c6_i4_144 : i4
    %495 = comb.and %0, %494 : i1
    %496 = comb.and %495, %446 : i1
    %c7_i4_145 = hw.constant 7 : i4
    %497 = comb.mux %496, %c7_i4_145, %491 : i4
    %498 = comb.mux %496, %432, %485 : i32
    %499 = comb.mux %496, %433, %486 : i32
    %500 = comb.mux %496, %434, %487 : i32
    %501 = comb.mux %496, %435, %488 : i32
    %502 = comb.mux %496, %436, %480 : i32
    %503 = comb.mux %496, %437, %481 : i32
    %504 = comb.icmp eq %446, %false : i1
    %505 = comb.and %495, %504 : i1
    %c-7_i4_146 = hw.constant -7 : i4
    %506 = comb.mux %505, %c-7_i4_146, %497 : i4
    %507 = comb.mux %505, %432, %498 : i32
    %508 = comb.mux %505, %433, %499 : i32
    %509 = comb.mux %505, %434, %500 : i32
    %510 = comb.mux %505, %435, %501 : i32
    %511 = comb.mux %505, %436, %502 : i32
    %512 = comb.mux %505, %437, %503 : i32
    %c7_i4_147 = hw.constant 7 : i4
    %513 = comb.icmp eq %411, %c7_i4_147 : i4
    %514 = comb.and %0, %513 : i1
    %c-8_i4_148 = hw.constant -8 : i4
    %515 = comb.mux %514, %c-8_i4_148, %506 : i4
    %516 = comb.mux %514, %432, %507 : i32
    %517 = comb.mux %514, %433, %508 : i32
    %518 = comb.mux %514, %434, %509 : i32
    %519 = comb.mux %514, %435, %510 : i32
    %520 = comb.mux %514, %448, %511 : i32
    %521 = comb.mux %514, %437, %512 : i32
    %c-8_i4_149 = hw.constant -8 : i4
    %522 = comb.icmp eq %411, %c-8_i4_149 : i4
    %523 = comb.and %0, %522 : i1
    %c6_i4_150 = hw.constant 6 : i4
    %524 = comb.mux %523, %c6_i4_150, %515 : i4
    %525 = comb.mux %523, %432, %516 : i32
    %526 = comb.mux %523, %433, %517 : i32
    %527 = comb.mux %523, %434, %518 : i32
    %528 = comb.mux %523, %435, %519 : i32
    %529 = comb.mux %523, %436, %520 : i32
    %530 = comb.mux %523, %449, %521 : i32
    %c-7_i4_151 = hw.constant -7 : i4
    %531 = comb.icmp eq %411, %c-7_i4_151 : i4
    %532 = comb.and %0, %531 : i1
    %c4_i4_152 = hw.constant 4 : i4
    %533 = comb.mux %532, %c4_i4_152, %524 : i4
    %534 = comb.mux %532, %432, %525 : i32
    %535 = comb.mux %532, %433, %526 : i32
    %536 = comb.mux %532, %450, %527 : i32
    %537 = comb.mux %532, %435, %528 : i32
    %538 = comb.mux %424, %28, %25 : i32
    %539 = comb.mux %16, %c0_i32_6, %538 : i32
    %540 = comb.and %31, %158 : i1
    %541 = comb.and %540, %285 : i1
    %542 = comb.and %541, %412 : i1
    %543 = comb.and %542, %27 : i1
    %544 = comb.and %19, %543 : i1
    %545 = comb.add %32, %159 : i32
    %546 = comb.add %545, %286 : i32
    %547 = comb.add %546, %413 : i32
    %548 = comb.mux %544, %547, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %549 = comb.mux %544, %c-1_i2, %17 : i2
    %c-1_i2_153 = hw.constant -1 : i2
    %550 = comb.icmp eq %1, %c-1_i2_153 : i2
    %551 = comb.and %0, %550 : i1
    %c0_i2_154 = hw.constant 0 : i2
    %552 = comb.mux %551, %c0_i2_154, %549 : i2
    %553 = comb.mux %551, %14, %2 : i32
    %554 = comb.mux %551, %true, %false : i1
    %555 = comb.mux %rst, %c0_i2, %552 : i2
    %556 = comb.mux %rst, %c0_i32, %553 : i32
    %557 = comb.mux %rst, %false, %554 : i1
    %558 = comb.mux %rst, %c0_i32_1, %11 : i32
    %559 = comb.mux %rst, %c0_i32_2, %12 : i32
    %560 = comb.mux %rst, %c0_i32_3, %13 : i32
    %561 = comb.mux %rst, %c0_i32_4, %548 : i32
    %562 = comb.mux %rst, %c0_i32_10, %539 : i32
    %563 = comb.mux %rst, %c0_i32_11, %29 : i32
    %564 = comb.mux %rst, %c0_i4, %152 : i4
    %565 = comb.mux %rst, %false, %49 : i1
    %566 = comb.mux %rst, %c0_i32_12, %112 : i32
    %567 = comb.mux %rst, %c0_i32_15, %58 : i32
    %568 = comb.mux %rst, %c0_i32_16, %153 : i32
    %569 = comb.mux %rst, %c0_i32_17, %154 : i32
    %570 = comb.mux %rst, %c0_i32_18, %155 : i32
    %571 = comb.mux %rst, %c0_i32_19, %156 : i32
    %572 = comb.mux %rst, %c0_i32_20, %148 : i32
    %573 = comb.mux %rst, %c0_i32_21, %149 : i32
    %574 = comb.mux %rst, %c0_i4_39, %279 : i4
    %575 = comb.mux %rst, %false, %176 : i1
    %576 = comb.mux %rst, %c0_i32_40, %239 : i32
    %577 = comb.mux %rst, %c0_i32_44, %185 : i32
    %578 = comb.mux %rst, %c0_i32_45, %280 : i32
    %579 = comb.mux %rst, %c0_i32_46, %281 : i32
    %580 = comb.mux %rst, %c0_i32_47, %282 : i32
    %581 = comb.mux %rst, %c0_i32_48, %283 : i32
    %582 = comb.mux %rst, %c0_i32_49, %275 : i32
    %583 = comb.mux %rst, %c0_i32_50, %276 : i32
    %584 = comb.mux %rst, %c0_i4_77, %406 : i4
    %585 = comb.mux %rst, %false, %303 : i1
    %586 = comb.mux %rst, %c0_i32_78, %366 : i32
    %587 = comb.mux %rst, %c0_i32_82, %312 : i32
    %588 = comb.mux %rst, %c0_i32_83, %407 : i32
    %589 = comb.mux %rst, %c0_i32_84, %408 : i32
    %590 = comb.mux %rst, %c0_i32_85, %409 : i32
    %591 = comb.mux %rst, %c0_i32_86, %410 : i32
    %592 = comb.mux %rst, %c0_i32_87, %402 : i32
    %593 = comb.mux %rst, %c0_i32_88, %403 : i32
    %594 = comb.mux %rst, %c0_i4_115, %533 : i4
    %595 = comb.mux %rst, %false, %430 : i1
    %596 = comb.mux %rst, %c0_i32_116, %493 : i32
    %597 = comb.mux %rst, %c0_i32_120, %439 : i32
    %598 = comb.mux %rst, %c0_i32_121, %534 : i32
    %599 = comb.mux %rst, %c0_i32_122, %535 : i32
    %600 = comb.mux %rst, %c0_i32_123, %536 : i32
    %601 = comb.mux %rst, %c0_i32_124, %537 : i32
    %602 = comb.mux %rst, %c0_i32_125, %529 : i32
    %603 = comb.mux %rst, %c0_i32_126, %530 : i32
    %604 = comb.icmp eq %4, %false : i1
    hw.output %2, %604, %3 : i32, i1, i1
  }
}

