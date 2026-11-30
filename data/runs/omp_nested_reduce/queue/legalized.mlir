module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_nested_reduce(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %614 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %615 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %616 : i1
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
      sv.passign %sreg0, %617 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %618 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %619 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %620 : i32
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
    %f0_q_head = sv.reg : !hw.inout<i32> 
    %25 = sv.read_inout %f0_q_head : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_q_head, %621 : i32
    }
    %c0_i32_12 = hw.constant 0 : i32
    %f0_q_end = sv.reg : !hw.inout<i32> 
    %26 = sv.read_inout %f0_q_end : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_q_end, %622 : i32
    }
    %27 = comb.icmp sge %25, %26 : i32
    %c1_i32_13 = hw.constant 1 : i32
    %28 = comb.add %25, %c1_i32_13 : i32
    %29 = comb.mux %16, %7, %26 : i32
    %c0_i3 = hw.constant 0 : i3
    %f0_w0_state = sv.reg : !hw.inout<i3> 
    %30 = sv.read_inout %f0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %623 : i3
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %31 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %624 : i1
    }
    %c0_i32_14 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %32 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %625 : i32
    }
    %33 = comb.mux %16, %c0_i32_14, %32 : i32
    %c0_i3_15 = hw.constant 0 : i3
    %34 = comb.icmp eq %30, %c0_i3_15 : i3
    %35 = comb.icmp eq %27, %false : i1
    %36 = comb.icmp eq %31, %false : i1
    %37 = comb.and %36, %35 : i1
    %38 = comb.and %34, %37 : i1
    %39 = comb.and %19, %38 : i1
    %40 = comb.and %39, %true : i1
    %41 = comb.icmp eq %39, %false : i1
    %42 = comb.and %true, %41 : i1
    %43 = comb.or %false, %40 : i1
    %c1_i3 = hw.constant 1 : i3
    %44 = comb.mux %40, %c1_i3, %30 : i3
    %c0_i3_16 = hw.constant 0 : i3
    %45 = comb.mux %16, %c0_i3_16, %44 : i3
    %46 = comb.and %34, %27 : i1
    %47 = comb.and %19, %46 : i1
    %48 = comb.mux %47, %true, %31 : i1
    %49 = comb.mux %16, %false, %48 : i1
    %c0_i32_17 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %50 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %626 : i32
    }
    %c0_i32_18 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %51 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %627 : i32
    }
    %c0_i32_19 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %52 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %628 : i32
    }
    %c0_i32_20 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %53 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %629 : i32
    }
    %c0_i32_21 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %54 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %630 : i32
    }
    %c0_i32_22 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %55 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %631 : i32
    }
    %56 = comb.mux %40, %25, %51 : i32
    %57 = comb.mux %40, %28, %50 : i32
    %58 = comb.mux %40, %8, %52 : i32
    %59 = comb.mux %40, %9, %53 : i32
    %c0_i32_23 = hw.constant 0 : i32
    %c0_i32_24 = hw.constant 0 : i32
    %c0_i32_25 = hw.constant 0 : i32
    %c1_i32_26 = hw.constant 1 : i32
    %60 = comb.icmp slt %54, %50 : i32
    %61 = comb.add %c0_i32_24, %55 : i32
    %62 = comb.add %53, %61 : i32
    %63 = comb.add %54, %c1_i32_26 : i32
    %c1_i3_27 = hw.constant 1 : i3
    %64 = comb.icmp eq %30, %c1_i3_27 : i3
    %65 = comb.and %0, %64 : i1
    %c2_i3 = hw.constant 2 : i3
    %66 = comb.mux %65, %c2_i3, %45 : i3
    %67 = comb.mux %65, %52, %56 : i32
    %68 = comb.mux %65, %53, %58 : i32
    %69 = comb.mux %65, %c0_i32_23, %59 : i32
    %70 = comb.mux %65, %51, %54 : i32
    %c2_i3_28 = hw.constant 2 : i3
    %71 = comb.icmp eq %30, %c2_i3_28 : i3
    %72 = comb.and %0, %71 : i1
    %73 = comb.and %72, %60 : i1
    %c3_i3 = hw.constant 3 : i3
    %74 = comb.mux %73, %c3_i3, %66 : i3
    %75 = comb.mux %73, %51, %67 : i32
    %76 = comb.mux %73, %52, %68 : i32
    %77 = comb.mux %73, %53, %69 : i32
    %78 = comb.mux %73, %54, %70 : i32
    %79 = comb.icmp eq %60, %false : i1
    %80 = comb.and %72, %79 : i1
    %c-1_i3 = hw.constant -1 : i3
    %81 = comb.mux %80, %c-1_i3, %74 : i3
    %82 = comb.mux %80, %51, %75 : i32
    %83 = comb.mux %80, %52, %76 : i32
    %84 = comb.mux %80, %53, %77 : i32
    %85 = comb.mux %80, %54, %78 : i32
    %c3_i3_29 = hw.constant 3 : i3
    %86 = comb.icmp eq %30, %c3_i3_29 : i3
    %87 = comb.and %0, %86 : i1
    %c-4_i3 = hw.constant -4 : i3
    %88 = comb.mux %87, %c-4_i3, %81 : i3
    %c-4_i3_30 = hw.constant -4 : i3
    %89 = comb.icmp eq %30, %c-4_i3_30 : i3
    %90 = comb.and %0, %89 : i1
    %91 = comb.icmp sgt %51, %c0_i32_25 : i32
    %92 = comb.sub %51, %c0_i32_25 : i32
    %c0_i32_31 = hw.constant 0 : i32
    %93 = comb.mux %91, %92, %c0_i32_31 : i32
    %c1_i32_32 = hw.constant 1 : i32
    %94 = comb.shru %93, %c1_i32_32 : i32
    %c1_i32_33 = hw.constant 1 : i32
    %95 = comb.and %93, %c1_i32_33 : i32
    %c0_i32_34 = hw.constant 0 : i32
    %f0_w0_c0_q_head = sv.reg : !hw.inout<i32> 
    %96 = sv.read_inout %f0_w0_c0_q_head : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_q_head, %632 : i32
    }
    %c0_i32_35 = hw.constant 0 : i32
    %f0_w0_c0_q_end = sv.reg : !hw.inout<i32> 
    %97 = sv.read_inout %f0_w0_c0_q_end : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_q_end, %633 : i32
    }
    %98 = comb.icmp sge %96, %97 : i32
    %c1_i32_36 = hw.constant 1 : i32
    %99 = comb.add %96, %c1_i32_36 : i32
    %100 = comb.mux %87, %51, %97 : i32
    %c0_i3_37 = hw.constant 0 : i3
    %f0_w0_c0_w0_state = sv.reg : !hw.inout<i3> 
    %101 = sv.read_inout %f0_w0_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_state, %634 : i3
    }
    %f0_w0_c0_w0_done = sv.reg : !hw.inout<i1> 
    %102 = sv.read_inout %f0_w0_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_done, %635 : i1
    }
    %c0_i32_38 = hw.constant 0 : i32
    %f0_w0_c0_w0_res = sv.reg : !hw.inout<i32> 
    %103 = sv.read_inout %f0_w0_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_res, %636 : i32
    }
    %104 = comb.mux %87, %c0_i32_38, %103 : i32
    %c0_i3_39 = hw.constant 0 : i3
    %105 = comb.icmp eq %101, %c0_i3_39 : i3
    %106 = comb.icmp eq %98, %false : i1
    %107 = comb.icmp eq %102, %false : i1
    %108 = comb.and %107, %106 : i1
    %109 = comb.and %105, %108 : i1
    %110 = comb.and %90, %109 : i1
    %111 = comb.and %110, %true : i1
    %112 = comb.icmp eq %110, %false : i1
    %113 = comb.and %true, %112 : i1
    %114 = comb.or %false, %111 : i1
    %c1_i3_40 = hw.constant 1 : i3
    %115 = comb.mux %111, %c1_i3_40, %101 : i3
    %c0_i3_41 = hw.constant 0 : i3
    %116 = comb.mux %87, %c0_i3_41, %115 : i3
    %117 = comb.and %105, %98 : i1
    %118 = comb.and %90, %117 : i1
    %119 = comb.mux %118, %true, %102 : i1
    %120 = comb.mux %87, %false, %119 : i1
    %c0_i32_42 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %121 = sv.read_inout %f0_w0_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg0, %637 : i32
    }
    %c0_i32_43 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %122 = sv.read_inout %f0_w0_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg1, %638 : i32
    }
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %123 = sv.read_inout %f0_w0_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg2, %639 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %124 = sv.read_inout %f0_w0_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg3, %640 : i32
    }
    %c0_i32_46 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %125 = sv.read_inout %f0_w0_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg4, %641 : i32
    }
    %c0_i32_47 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %126 = sv.read_inout %f0_w0_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg5, %642 : i32
    }
    %127 = comb.mux %111, %96, %122 : i32
    %128 = comb.mux %111, %99, %121 : i32
    %129 = comb.mux %111, %52, %123 : i32
    %130 = comb.mux %111, %54, %124 : i32
    %c0_i32_48 = hw.constant 0 : i32
    %c1_i32_49 = hw.constant 1 : i32
    %c1_i32_50 = hw.constant 1 : i32
    %c1_i32_51 = hw.constant 1 : i32
    %131 = comb.icmp slt %125, %121 : i32
    %132 = comb.add %123, %c1_i32_49 : i32
    %133 = comb.add %125, %c1_i32_50 : i32
    %134 = comb.add %124, %126 : i32
    %135 = comb.add %125, %c1_i32_51 : i32
    %c1_i3_52 = hw.constant 1 : i3
    %136 = comb.icmp eq %101, %c1_i3_52 : i3
    %137 = comb.and %0, %136 : i1
    %c2_i3_53 = hw.constant 2 : i3
    %138 = comb.mux %137, %c2_i3_53, %116 : i3
    %139 = comb.mux %137, %123, %127 : i32
    %140 = comb.mux %137, %124, %129 : i32
    %141 = comb.mux %137, %c0_i32_48, %130 : i32
    %142 = comb.mux %137, %122, %125 : i32
    %c2_i3_54 = hw.constant 2 : i3
    %143 = comb.icmp eq %101, %c2_i3_54 : i3
    %144 = comb.and %0, %143 : i1
    %145 = comb.and %144, %131 : i1
    %c3_i3_55 = hw.constant 3 : i3
    %146 = comb.mux %145, %c3_i3_55, %138 : i3
    %147 = comb.mux %145, %122, %139 : i32
    %148 = comb.mux %145, %123, %140 : i32
    %149 = comb.mux %145, %124, %141 : i32
    %150 = comb.mux %145, %125, %142 : i32
    %151 = comb.icmp eq %131, %false : i1
    %152 = comb.and %144, %151 : i1
    %c-1_i3_56 = hw.constant -1 : i3
    %153 = comb.mux %152, %c-1_i3_56, %146 : i3
    %154 = comb.mux %152, %122, %147 : i32
    %155 = comb.mux %152, %123, %148 : i32
    %156 = comb.mux %152, %124, %149 : i32
    %157 = comb.mux %152, %125, %150 : i32
    %c3_i3_57 = hw.constant 3 : i3
    %158 = comb.icmp eq %101, %c3_i3_57 : i3
    %159 = comb.and %0, %158 : i1
    %160 = comb.and %159, %true : i1
    %161 = comb.icmp eq %159, %false : i1
    %162 = comb.and %true, %161 : i1
    %c-4_i3_58 = hw.constant -4 : i3
    %163 = comb.mux %160, %c-4_i3_58, %153 : i3
    %c-4_i3_59 = hw.constant -4 : i3
    %164 = comb.icmp eq %101, %c-4_i3_59 : i3
    %165 = comb.and %0, %164 : i1
    %166 = comb.and %165, %162 : i1
    %167 = comb.icmp eq %165, %false : i1
    %168 = comb.and %162, %167 : i1
    %169 = comb.mux %166, %126, %132 : i32
    %170 = comb.mux %166, %122, %133 : i32
    %c-3_i3 = hw.constant -3 : i3
    %171 = comb.mux %166, %c-3_i3, %163 : i3
    %c-3_i3_60 = hw.constant -3 : i3
    %172 = comb.icmp eq %101, %c-3_i3_60 : i3
    %173 = comb.and %0, %172 : i1
    %c-2_i3 = hw.constant -2 : i3
    %174 = comb.mux %173, %c-2_i3, %171 : i3
    %175 = comb.mux %173, %122, %154 : i32
    %176 = comb.mux %173, %123, %155 : i32
    %177 = comb.mux %173, %134, %156 : i32
    %178 = comb.mux %173, %125, %157 : i32
    %c-2_i3_61 = hw.constant -2 : i3
    %179 = comb.icmp eq %101, %c-2_i3_61 : i3
    %180 = comb.and %0, %179 : i1
    %c2_i3_62 = hw.constant 2 : i3
    %181 = comb.mux %180, %c2_i3_62, %174 : i3
    %182 = comb.mux %180, %122, %175 : i32
    %183 = comb.mux %180, %123, %176 : i32
    %184 = comb.mux %180, %124, %177 : i32
    %185 = comb.mux %180, %135, %178 : i32
    %c-1_i3_63 = hw.constant -1 : i3
    %186 = comb.icmp eq %101, %c-1_i3_63 : i3
    %187 = comb.and %0, %186 : i1
    %c0_i3_64 = hw.constant 0 : i3
    %188 = comb.mux %187, %c0_i3_64, %181 : i3
    %189 = comb.add %103, %124 : i32
    %190 = comb.mux %187, %189, %104 : i32
    %c0_i3_65 = hw.constant 0 : i3
    %f0_w0_c0_w1_state = sv.reg : !hw.inout<i3> 
    %191 = sv.read_inout %f0_w0_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_state, %643 : i3
    }
    %f0_w0_c0_w1_done = sv.reg : !hw.inout<i1> 
    %192 = sv.read_inout %f0_w0_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_done, %644 : i1
    }
    %c0_i32_66 = hw.constant 0 : i32
    %f0_w0_c0_w1_res = sv.reg : !hw.inout<i32> 
    %193 = sv.read_inout %f0_w0_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_res, %645 : i32
    }
    %194 = comb.mux %87, %c0_i32_66, %193 : i32
    %c0_i3_67 = hw.constant 0 : i3
    %195 = comb.icmp eq %191, %c0_i3_67 : i3
    %196 = comb.icmp eq %98, %false : i1
    %197 = comb.icmp eq %192, %false : i1
    %198 = comb.and %197, %196 : i1
    %199 = comb.and %195, %198 : i1
    %200 = comb.and %90, %199 : i1
    %201 = comb.and %200, %113 : i1
    %202 = comb.icmp eq %200, %false : i1
    %203 = comb.and %113, %202 : i1
    %204 = comb.or %114, %201 : i1
    %c1_i3_68 = hw.constant 1 : i3
    %205 = comb.mux %201, %c1_i3_68, %191 : i3
    %c0_i3_69 = hw.constant 0 : i3
    %206 = comb.mux %87, %c0_i3_69, %205 : i3
    %207 = comb.and %195, %98 : i1
    %208 = comb.and %90, %207 : i1
    %209 = comb.mux %208, %true, %192 : i1
    %210 = comb.mux %87, %false, %209 : i1
    %c0_i32_70 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %211 = sv.read_inout %f0_w0_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg0, %646 : i32
    }
    %c0_i32_71 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %212 = sv.read_inout %f0_w0_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg1, %647 : i32
    }
    %c0_i32_72 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %213 = sv.read_inout %f0_w0_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg2, %648 : i32
    }
    %c0_i32_73 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %214 = sv.read_inout %f0_w0_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg3, %649 : i32
    }
    %c0_i32_74 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %215 = sv.read_inout %f0_w0_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg4, %650 : i32
    }
    %c0_i32_75 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %216 = sv.read_inout %f0_w0_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg5, %651 : i32
    }
    %217 = comb.mux %201, %96, %212 : i32
    %218 = comb.mux %201, %99, %211 : i32
    %219 = comb.mux %201, %52, %213 : i32
    %220 = comb.mux %201, %54, %214 : i32
    %c0_i32_76 = hw.constant 0 : i32
    %c1_i32_77 = hw.constant 1 : i32
    %c1_i32_78 = hw.constant 1 : i32
    %c1_i32_79 = hw.constant 1 : i32
    %221 = comb.icmp slt %215, %211 : i32
    %222 = comb.add %213, %c1_i32_77 : i32
    %223 = comb.add %215, %c1_i32_78 : i32
    %224 = comb.add %214, %216 : i32
    %225 = comb.add %215, %c1_i32_79 : i32
    %c1_i3_80 = hw.constant 1 : i3
    %226 = comb.icmp eq %191, %c1_i3_80 : i3
    %227 = comb.and %0, %226 : i1
    %c2_i3_81 = hw.constant 2 : i3
    %228 = comb.mux %227, %c2_i3_81, %206 : i3
    %229 = comb.mux %227, %213, %217 : i32
    %230 = comb.mux %227, %214, %219 : i32
    %231 = comb.mux %227, %c0_i32_76, %220 : i32
    %232 = comb.mux %227, %212, %215 : i32
    %c2_i3_82 = hw.constant 2 : i3
    %233 = comb.icmp eq %191, %c2_i3_82 : i3
    %234 = comb.and %0, %233 : i1
    %235 = comb.and %234, %221 : i1
    %c3_i3_83 = hw.constant 3 : i3
    %236 = comb.mux %235, %c3_i3_83, %228 : i3
    %237 = comb.mux %235, %212, %229 : i32
    %238 = comb.mux %235, %213, %230 : i32
    %239 = comb.mux %235, %214, %231 : i32
    %240 = comb.mux %235, %215, %232 : i32
    %241 = comb.icmp eq %221, %false : i1
    %242 = comb.and %234, %241 : i1
    %c-1_i3_84 = hw.constant -1 : i3
    %243 = comb.mux %242, %c-1_i3_84, %236 : i3
    %244 = comb.mux %242, %212, %237 : i32
    %245 = comb.mux %242, %213, %238 : i32
    %246 = comb.mux %242, %214, %239 : i32
    %247 = comb.mux %242, %215, %240 : i32
    %c3_i3_85 = hw.constant 3 : i3
    %248 = comb.icmp eq %191, %c3_i3_85 : i3
    %249 = comb.and %0, %248 : i1
    %250 = comb.and %249, %168 : i1
    %251 = comb.icmp eq %249, %false : i1
    %252 = comb.and %168, %251 : i1
    %253 = comb.mux %250, %222, %169 : i32
    %254 = comb.mux %250, %223, %170 : i32
    %c-4_i3_86 = hw.constant -4 : i3
    %255 = comb.mux %250, %c-4_i3_86, %243 : i3
    %c-4_i3_87 = hw.constant -4 : i3
    %256 = comb.icmp eq %191, %c-4_i3_87 : i3
    %257 = comb.and %0, %256 : i1
    %258 = comb.and %257, %252 : i1
    %259 = comb.icmp eq %257, %false : i1
    %260 = comb.and %252, %259 : i1
    %261 = comb.mux %258, %216, %253 : i32
    %262 = comb.mux %258, %212, %254 : i32
    %c-3_i3_88 = hw.constant -3 : i3
    %263 = comb.mux %258, %c-3_i3_88, %255 : i3
    %c-3_i3_89 = hw.constant -3 : i3
    %264 = comb.icmp eq %191, %c-3_i3_89 : i3
    %265 = comb.and %0, %264 : i1
    %c-2_i3_90 = hw.constant -2 : i3
    %266 = comb.mux %265, %c-2_i3_90, %263 : i3
    %267 = comb.mux %265, %212, %244 : i32
    %268 = comb.mux %265, %213, %245 : i32
    %269 = comb.mux %265, %224, %246 : i32
    %270 = comb.mux %265, %215, %247 : i32
    %c-2_i3_91 = hw.constant -2 : i3
    %271 = comb.icmp eq %191, %c-2_i3_91 : i3
    %272 = comb.and %0, %271 : i1
    %c2_i3_92 = hw.constant 2 : i3
    %273 = comb.mux %272, %c2_i3_92, %266 : i3
    %274 = comb.mux %272, %212, %267 : i32
    %275 = comb.mux %272, %213, %268 : i32
    %276 = comb.mux %272, %214, %269 : i32
    %277 = comb.mux %272, %225, %270 : i32
    %c-1_i3_93 = hw.constant -1 : i3
    %278 = comb.icmp eq %191, %c-1_i3_93 : i3
    %279 = comb.and %0, %278 : i1
    %c0_i3_94 = hw.constant 0 : i3
    %280 = comb.mux %279, %c0_i3_94, %273 : i3
    %281 = comb.add %193, %214 : i32
    %282 = comb.mux %279, %281, %194 : i32
    %283 = comb.mux %204, %99, %96 : i32
    %284 = comb.mux %87, %c0_i32_25, %283 : i32
    %285 = comb.and %102, %192 : i1
    %286 = comb.and %285, %98 : i1
    %287 = comb.and %90, %286 : i1
    %288 = comb.add %103, %193 : i32
    %289 = comb.mux %287, %288, %55 : i32
    %c-3_i3_95 = hw.constant -3 : i3
    %290 = comb.mux %287, %c-3_i3_95, %88 : i3
    %c-3_i3_96 = hw.constant -3 : i3
    %291 = comb.icmp eq %30, %c-3_i3_96 : i3
    %292 = comb.and %0, %291 : i1
    %c-2_i3_97 = hw.constant -2 : i3
    %293 = comb.mux %292, %c-2_i3_97, %290 : i3
    %294 = comb.mux %292, %51, %82 : i32
    %295 = comb.mux %292, %52, %83 : i32
    %296 = comb.mux %292, %62, %84 : i32
    %297 = comb.mux %292, %54, %85 : i32
    %c-2_i3_98 = hw.constant -2 : i3
    %298 = comb.icmp eq %30, %c-2_i3_98 : i3
    %299 = comb.and %0, %298 : i1
    %c2_i3_99 = hw.constant 2 : i3
    %300 = comb.mux %299, %c2_i3_99, %293 : i3
    %301 = comb.mux %299, %51, %294 : i32
    %302 = comb.mux %299, %52, %295 : i32
    %303 = comb.mux %299, %53, %296 : i32
    %304 = comb.mux %299, %63, %297 : i32
    %c-1_i3_100 = hw.constant -1 : i3
    %305 = comb.icmp eq %30, %c-1_i3_100 : i3
    %306 = comb.and %0, %305 : i1
    %c0_i3_101 = hw.constant 0 : i3
    %307 = comb.mux %306, %c0_i3_101, %300 : i3
    %308 = comb.add %32, %53 : i32
    %309 = comb.mux %306, %308, %33 : i32
    %c0_i3_102 = hw.constant 0 : i3
    %f0_w1_state = sv.reg : !hw.inout<i3> 
    %310 = sv.read_inout %f0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %652 : i3
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %311 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %653 : i1
    }
    %c0_i32_103 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %312 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %654 : i32
    }
    %313 = comb.mux %16, %c0_i32_103, %312 : i32
    %c0_i3_104 = hw.constant 0 : i3
    %314 = comb.icmp eq %310, %c0_i3_104 : i3
    %315 = comb.icmp eq %27, %false : i1
    %316 = comb.icmp eq %311, %false : i1
    %317 = comb.and %316, %315 : i1
    %318 = comb.and %314, %317 : i1
    %319 = comb.and %19, %318 : i1
    %320 = comb.and %319, %42 : i1
    %321 = comb.icmp eq %319, %false : i1
    %322 = comb.and %42, %321 : i1
    %323 = comb.or %43, %320 : i1
    %c1_i3_105 = hw.constant 1 : i3
    %324 = comb.mux %320, %c1_i3_105, %310 : i3
    %c0_i3_106 = hw.constant 0 : i3
    %325 = comb.mux %16, %c0_i3_106, %324 : i3
    %326 = comb.and %314, %27 : i1
    %327 = comb.and %19, %326 : i1
    %328 = comb.mux %327, %true, %311 : i1
    %329 = comb.mux %16, %false, %328 : i1
    %c0_i32_107 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %330 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %655 : i32
    }
    %c0_i32_108 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %331 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %656 : i32
    }
    %c0_i32_109 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %332 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %657 : i32
    }
    %c0_i32_110 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %333 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %658 : i32
    }
    %c0_i32_111 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %334 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %659 : i32
    }
    %c0_i32_112 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %335 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %660 : i32
    }
    %336 = comb.mux %320, %25, %331 : i32
    %337 = comb.mux %320, %28, %330 : i32
    %338 = comb.mux %320, %8, %332 : i32
    %339 = comb.mux %320, %9, %333 : i32
    %c0_i32_113 = hw.constant 0 : i32
    %c0_i32_114 = hw.constant 0 : i32
    %c0_i32_115 = hw.constant 0 : i32
    %c1_i32_116 = hw.constant 1 : i32
    %340 = comb.icmp slt %334, %330 : i32
    %341 = comb.add %c0_i32_114, %335 : i32
    %342 = comb.add %333, %341 : i32
    %343 = comb.add %334, %c1_i32_116 : i32
    %c1_i3_117 = hw.constant 1 : i3
    %344 = comb.icmp eq %310, %c1_i3_117 : i3
    %345 = comb.and %0, %344 : i1
    %c2_i3_118 = hw.constant 2 : i3
    %346 = comb.mux %345, %c2_i3_118, %325 : i3
    %347 = comb.mux %345, %332, %336 : i32
    %348 = comb.mux %345, %333, %338 : i32
    %349 = comb.mux %345, %c0_i32_113, %339 : i32
    %350 = comb.mux %345, %331, %334 : i32
    %c2_i3_119 = hw.constant 2 : i3
    %351 = comb.icmp eq %310, %c2_i3_119 : i3
    %352 = comb.and %0, %351 : i1
    %353 = comb.and %352, %340 : i1
    %c3_i3_120 = hw.constant 3 : i3
    %354 = comb.mux %353, %c3_i3_120, %346 : i3
    %355 = comb.mux %353, %331, %347 : i32
    %356 = comb.mux %353, %332, %348 : i32
    %357 = comb.mux %353, %333, %349 : i32
    %358 = comb.mux %353, %334, %350 : i32
    %359 = comb.icmp eq %340, %false : i1
    %360 = comb.and %352, %359 : i1
    %c-1_i3_121 = hw.constant -1 : i3
    %361 = comb.mux %360, %c-1_i3_121, %354 : i3
    %362 = comb.mux %360, %331, %355 : i32
    %363 = comb.mux %360, %332, %356 : i32
    %364 = comb.mux %360, %333, %357 : i32
    %365 = comb.mux %360, %334, %358 : i32
    %c3_i3_122 = hw.constant 3 : i3
    %366 = comb.icmp eq %310, %c3_i3_122 : i3
    %367 = comb.and %0, %366 : i1
    %c-4_i3_123 = hw.constant -4 : i3
    %368 = comb.mux %367, %c-4_i3_123, %361 : i3
    %c-4_i3_124 = hw.constant -4 : i3
    %369 = comb.icmp eq %310, %c-4_i3_124 : i3
    %370 = comb.and %0, %369 : i1
    %371 = comb.icmp sgt %331, %c0_i32_115 : i32
    %372 = comb.sub %331, %c0_i32_115 : i32
    %c0_i32_125 = hw.constant 0 : i32
    %373 = comb.mux %371, %372, %c0_i32_125 : i32
    %c1_i32_126 = hw.constant 1 : i32
    %374 = comb.shru %373, %c1_i32_126 : i32
    %c1_i32_127 = hw.constant 1 : i32
    %375 = comb.and %373, %c1_i32_127 : i32
    %c0_i32_128 = hw.constant 0 : i32
    %f0_w1_c0_q_head = sv.reg : !hw.inout<i32> 
    %376 = sv.read_inout %f0_w1_c0_q_head : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_q_head, %661 : i32
    }
    %c0_i32_129 = hw.constant 0 : i32
    %f0_w1_c0_q_end = sv.reg : !hw.inout<i32> 
    %377 = sv.read_inout %f0_w1_c0_q_end : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_q_end, %662 : i32
    }
    %378 = comb.icmp sge %376, %377 : i32
    %c1_i32_130 = hw.constant 1 : i32
    %379 = comb.add %376, %c1_i32_130 : i32
    %380 = comb.mux %367, %331, %377 : i32
    %c0_i3_131 = hw.constant 0 : i3
    %f0_w1_c0_w0_state = sv.reg : !hw.inout<i3> 
    %381 = sv.read_inout %f0_w1_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_state, %663 : i3
    }
    %f0_w1_c0_w0_done = sv.reg : !hw.inout<i1> 
    %382 = sv.read_inout %f0_w1_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_done, %664 : i1
    }
    %c0_i32_132 = hw.constant 0 : i32
    %f0_w1_c0_w0_res = sv.reg : !hw.inout<i32> 
    %383 = sv.read_inout %f0_w1_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_res, %665 : i32
    }
    %384 = comb.mux %367, %c0_i32_132, %383 : i32
    %c0_i3_133 = hw.constant 0 : i3
    %385 = comb.icmp eq %381, %c0_i3_133 : i3
    %386 = comb.icmp eq %378, %false : i1
    %387 = comb.icmp eq %382, %false : i1
    %388 = comb.and %387, %386 : i1
    %389 = comb.and %385, %388 : i1
    %390 = comb.and %370, %389 : i1
    %391 = comb.and %390, %true : i1
    %392 = comb.icmp eq %390, %false : i1
    %393 = comb.and %true, %392 : i1
    %394 = comb.or %false, %391 : i1
    %c1_i3_134 = hw.constant 1 : i3
    %395 = comb.mux %391, %c1_i3_134, %381 : i3
    %c0_i3_135 = hw.constant 0 : i3
    %396 = comb.mux %367, %c0_i3_135, %395 : i3
    %397 = comb.and %385, %378 : i1
    %398 = comb.and %370, %397 : i1
    %399 = comb.mux %398, %true, %382 : i1
    %400 = comb.mux %367, %false, %399 : i1
    %c0_i32_136 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %401 = sv.read_inout %f0_w1_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg0, %666 : i32
    }
    %c0_i32_137 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %402 = sv.read_inout %f0_w1_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg1, %667 : i32
    }
    %c0_i32_138 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %403 = sv.read_inout %f0_w1_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg2, %668 : i32
    }
    %c0_i32_139 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %404 = sv.read_inout %f0_w1_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg3, %669 : i32
    }
    %c0_i32_140 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %405 = sv.read_inout %f0_w1_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg4, %670 : i32
    }
    %c0_i32_141 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %406 = sv.read_inout %f0_w1_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg5, %671 : i32
    }
    %407 = comb.mux %391, %376, %402 : i32
    %408 = comb.mux %391, %379, %401 : i32
    %409 = comb.mux %391, %332, %403 : i32
    %410 = comb.mux %391, %334, %404 : i32
    %c0_i32_142 = hw.constant 0 : i32
    %c1_i32_143 = hw.constant 1 : i32
    %c1_i32_144 = hw.constant 1 : i32
    %c1_i32_145 = hw.constant 1 : i32
    %411 = comb.icmp slt %405, %401 : i32
    %412 = comb.add %403, %c1_i32_143 : i32
    %413 = comb.add %405, %c1_i32_144 : i32
    %414 = comb.add %404, %406 : i32
    %415 = comb.add %405, %c1_i32_145 : i32
    %c1_i3_146 = hw.constant 1 : i3
    %416 = comb.icmp eq %381, %c1_i3_146 : i3
    %417 = comb.and %0, %416 : i1
    %c2_i3_147 = hw.constant 2 : i3
    %418 = comb.mux %417, %c2_i3_147, %396 : i3
    %419 = comb.mux %417, %403, %407 : i32
    %420 = comb.mux %417, %404, %409 : i32
    %421 = comb.mux %417, %c0_i32_142, %410 : i32
    %422 = comb.mux %417, %402, %405 : i32
    %c2_i3_148 = hw.constant 2 : i3
    %423 = comb.icmp eq %381, %c2_i3_148 : i3
    %424 = comb.and %0, %423 : i1
    %425 = comb.and %424, %411 : i1
    %c3_i3_149 = hw.constant 3 : i3
    %426 = comb.mux %425, %c3_i3_149, %418 : i3
    %427 = comb.mux %425, %402, %419 : i32
    %428 = comb.mux %425, %403, %420 : i32
    %429 = comb.mux %425, %404, %421 : i32
    %430 = comb.mux %425, %405, %422 : i32
    %431 = comb.icmp eq %411, %false : i1
    %432 = comb.and %424, %431 : i1
    %c-1_i3_150 = hw.constant -1 : i3
    %433 = comb.mux %432, %c-1_i3_150, %426 : i3
    %434 = comb.mux %432, %402, %427 : i32
    %435 = comb.mux %432, %403, %428 : i32
    %436 = comb.mux %432, %404, %429 : i32
    %437 = comb.mux %432, %405, %430 : i32
    %c3_i3_151 = hw.constant 3 : i3
    %438 = comb.icmp eq %381, %c3_i3_151 : i3
    %439 = comb.and %0, %438 : i1
    %440 = comb.and %439, %260 : i1
    %441 = comb.icmp eq %439, %false : i1
    %442 = comb.and %260, %441 : i1
    %443 = comb.mux %440, %412, %261 : i32
    %444 = comb.mux %440, %413, %262 : i32
    %c-4_i3_152 = hw.constant -4 : i3
    %445 = comb.mux %440, %c-4_i3_152, %433 : i3
    %c-4_i3_153 = hw.constant -4 : i3
    %446 = comb.icmp eq %381, %c-4_i3_153 : i3
    %447 = comb.and %0, %446 : i1
    %448 = comb.and %447, %442 : i1
    %449 = comb.icmp eq %447, %false : i1
    %450 = comb.and %442, %449 : i1
    %451 = comb.mux %448, %406, %443 : i32
    %452 = comb.mux %448, %402, %444 : i32
    %c-3_i3_154 = hw.constant -3 : i3
    %453 = comb.mux %448, %c-3_i3_154, %445 : i3
    %c-3_i3_155 = hw.constant -3 : i3
    %454 = comb.icmp eq %381, %c-3_i3_155 : i3
    %455 = comb.and %0, %454 : i1
    %c-2_i3_156 = hw.constant -2 : i3
    %456 = comb.mux %455, %c-2_i3_156, %453 : i3
    %457 = comb.mux %455, %402, %434 : i32
    %458 = comb.mux %455, %403, %435 : i32
    %459 = comb.mux %455, %414, %436 : i32
    %460 = comb.mux %455, %405, %437 : i32
    %c-2_i3_157 = hw.constant -2 : i3
    %461 = comb.icmp eq %381, %c-2_i3_157 : i3
    %462 = comb.and %0, %461 : i1
    %c2_i3_158 = hw.constant 2 : i3
    %463 = comb.mux %462, %c2_i3_158, %456 : i3
    %464 = comb.mux %462, %402, %457 : i32
    %465 = comb.mux %462, %403, %458 : i32
    %466 = comb.mux %462, %404, %459 : i32
    %467 = comb.mux %462, %415, %460 : i32
    %c-1_i3_159 = hw.constant -1 : i3
    %468 = comb.icmp eq %381, %c-1_i3_159 : i3
    %469 = comb.and %0, %468 : i1
    %c0_i3_160 = hw.constant 0 : i3
    %470 = comb.mux %469, %c0_i3_160, %463 : i3
    %471 = comb.add %383, %404 : i32
    %472 = comb.mux %469, %471, %384 : i32
    %c0_i3_161 = hw.constant 0 : i3
    %f0_w1_c0_w1_state = sv.reg : !hw.inout<i3> 
    %473 = sv.read_inout %f0_w1_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_state, %672 : i3
    }
    %f0_w1_c0_w1_done = sv.reg : !hw.inout<i1> 
    %474 = sv.read_inout %f0_w1_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_done, %673 : i1
    }
    %c0_i32_162 = hw.constant 0 : i32
    %f0_w1_c0_w1_res = sv.reg : !hw.inout<i32> 
    %475 = sv.read_inout %f0_w1_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_res, %674 : i32
    }
    %476 = comb.mux %367, %c0_i32_162, %475 : i32
    %c0_i3_163 = hw.constant 0 : i3
    %477 = comb.icmp eq %473, %c0_i3_163 : i3
    %478 = comb.icmp eq %378, %false : i1
    %479 = comb.icmp eq %474, %false : i1
    %480 = comb.and %479, %478 : i1
    %481 = comb.and %477, %480 : i1
    %482 = comb.and %370, %481 : i1
    %483 = comb.and %482, %393 : i1
    %484 = comb.icmp eq %482, %false : i1
    %485 = comb.and %393, %484 : i1
    %486 = comb.or %394, %483 : i1
    %c1_i3_164 = hw.constant 1 : i3
    %487 = comb.mux %483, %c1_i3_164, %473 : i3
    %c0_i3_165 = hw.constant 0 : i3
    %488 = comb.mux %367, %c0_i3_165, %487 : i3
    %489 = comb.and %477, %378 : i1
    %490 = comb.and %370, %489 : i1
    %491 = comb.mux %490, %true, %474 : i1
    %492 = comb.mux %367, %false, %491 : i1
    %c0_i32_166 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %493 = sv.read_inout %f0_w1_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg0, %675 : i32
    }
    %c0_i32_167 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %494 = sv.read_inout %f0_w1_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg1, %676 : i32
    }
    %c0_i32_168 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %495 = sv.read_inout %f0_w1_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg2, %677 : i32
    }
    %c0_i32_169 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %496 = sv.read_inout %f0_w1_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg3, %678 : i32
    }
    %c0_i32_170 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %497 = sv.read_inout %f0_w1_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg4, %679 : i32
    }
    %c0_i32_171 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %498 = sv.read_inout %f0_w1_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg5, %680 : i32
    }
    %499 = comb.mux %483, %376, %494 : i32
    %500 = comb.mux %483, %379, %493 : i32
    %501 = comb.mux %483, %332, %495 : i32
    %502 = comb.mux %483, %334, %496 : i32
    %c0_i32_172 = hw.constant 0 : i32
    %c1_i32_173 = hw.constant 1 : i32
    %c1_i32_174 = hw.constant 1 : i32
    %c1_i32_175 = hw.constant 1 : i32
    %503 = comb.icmp slt %497, %493 : i32
    %504 = comb.add %495, %c1_i32_173 : i32
    %505 = comb.add %497, %c1_i32_174 : i32
    %506 = comb.add %496, %498 : i32
    %507 = comb.add %497, %c1_i32_175 : i32
    %c1_i3_176 = hw.constant 1 : i3
    %508 = comb.icmp eq %473, %c1_i3_176 : i3
    %509 = comb.and %0, %508 : i1
    %c2_i3_177 = hw.constant 2 : i3
    %510 = comb.mux %509, %c2_i3_177, %488 : i3
    %511 = comb.mux %509, %495, %499 : i32
    %512 = comb.mux %509, %496, %501 : i32
    %513 = comb.mux %509, %c0_i32_172, %502 : i32
    %514 = comb.mux %509, %494, %497 : i32
    %c2_i3_178 = hw.constant 2 : i3
    %515 = comb.icmp eq %473, %c2_i3_178 : i3
    %516 = comb.and %0, %515 : i1
    %517 = comb.and %516, %503 : i1
    %c3_i3_179 = hw.constant 3 : i3
    %518 = comb.mux %517, %c3_i3_179, %510 : i3
    %519 = comb.mux %517, %494, %511 : i32
    %520 = comb.mux %517, %495, %512 : i32
    %521 = comb.mux %517, %496, %513 : i32
    %522 = comb.mux %517, %497, %514 : i32
    %523 = comb.icmp eq %503, %false : i1
    %524 = comb.and %516, %523 : i1
    %c-1_i3_180 = hw.constant -1 : i3
    %525 = comb.mux %524, %c-1_i3_180, %518 : i3
    %526 = comb.mux %524, %494, %519 : i32
    %527 = comb.mux %524, %495, %520 : i32
    %528 = comb.mux %524, %496, %521 : i32
    %529 = comb.mux %524, %497, %522 : i32
    %c3_i3_181 = hw.constant 3 : i3
    %530 = comb.icmp eq %473, %c3_i3_181 : i3
    %531 = comb.and %0, %530 : i1
    %532 = comb.and %531, %450 : i1
    %533 = comb.icmp eq %531, %false : i1
    %534 = comb.and %450, %533 : i1
    %535 = comb.mux %532, %504, %451 : i32
    %536 = comb.mux %532, %505, %452 : i32
    %c-4_i3_182 = hw.constant -4 : i3
    %537 = comb.mux %532, %c-4_i3_182, %525 : i3
    %c-4_i3_183 = hw.constant -4 : i3
    %538 = comb.icmp eq %473, %c-4_i3_183 : i3
    %539 = comb.and %0, %538 : i1
    %540 = comb.and %539, %534 : i1
    %541 = comb.icmp eq %539, %false : i1
    %542 = comb.and %534, %541 : i1
    %543 = comb.mux %540, %498, %535 : i32
    %544 = comb.mux %540, %494, %536 : i32
    %c-3_i3_184 = hw.constant -3 : i3
    %545 = comb.mux %540, %c-3_i3_184, %537 : i3
    %c-3_i3_185 = hw.constant -3 : i3
    %546 = comb.icmp eq %473, %c-3_i3_185 : i3
    %547 = comb.and %0, %546 : i1
    %c-2_i3_186 = hw.constant -2 : i3
    %548 = comb.mux %547, %c-2_i3_186, %545 : i3
    %549 = comb.mux %547, %494, %526 : i32
    %550 = comb.mux %547, %495, %527 : i32
    %551 = comb.mux %547, %506, %528 : i32
    %552 = comb.mux %547, %497, %529 : i32
    %c-2_i3_187 = hw.constant -2 : i3
    %553 = comb.icmp eq %473, %c-2_i3_187 : i3
    %554 = comb.and %0, %553 : i1
    %c2_i3_188 = hw.constant 2 : i3
    %555 = comb.mux %554, %c2_i3_188, %548 : i3
    %556 = comb.mux %554, %494, %549 : i32
    %557 = comb.mux %554, %495, %550 : i32
    %558 = comb.mux %554, %496, %551 : i32
    %559 = comb.mux %554, %507, %552 : i32
    %c-1_i3_189 = hw.constant -1 : i3
    %560 = comb.icmp eq %473, %c-1_i3_189 : i3
    %561 = comb.and %0, %560 : i1
    %c0_i3_190 = hw.constant 0 : i3
    %562 = comb.mux %561, %c0_i3_190, %555 : i3
    %563 = comb.add %475, %496 : i32
    %564 = comb.mux %561, %563, %476 : i32
    %565 = comb.mux %486, %379, %376 : i32
    %566 = comb.mux %367, %c0_i32_115, %565 : i32
    %567 = comb.and %382, %474 : i1
    %568 = comb.and %567, %378 : i1
    %569 = comb.and %370, %568 : i1
    %570 = comb.add %383, %475 : i32
    %571 = comb.mux %569, %570, %335 : i32
    %c-3_i3_191 = hw.constant -3 : i3
    %572 = comb.mux %569, %c-3_i3_191, %368 : i3
    %c-3_i3_192 = hw.constant -3 : i3
    %573 = comb.icmp eq %310, %c-3_i3_192 : i3
    %574 = comb.and %0, %573 : i1
    %c-2_i3_193 = hw.constant -2 : i3
    %575 = comb.mux %574, %c-2_i3_193, %572 : i3
    %576 = comb.mux %574, %331, %362 : i32
    %577 = comb.mux %574, %332, %363 : i32
    %578 = comb.mux %574, %342, %364 : i32
    %579 = comb.mux %574, %334, %365 : i32
    %c-2_i3_194 = hw.constant -2 : i3
    %580 = comb.icmp eq %310, %c-2_i3_194 : i3
    %581 = comb.and %0, %580 : i1
    %c2_i3_195 = hw.constant 2 : i3
    %582 = comb.mux %581, %c2_i3_195, %575 : i3
    %583 = comb.mux %581, %331, %576 : i32
    %584 = comb.mux %581, %332, %577 : i32
    %585 = comb.mux %581, %333, %578 : i32
    %586 = comb.mux %581, %343, %579 : i32
    %c-1_i3_196 = hw.constant -1 : i3
    %587 = comb.icmp eq %310, %c-1_i3_196 : i3
    %588 = comb.and %0, %587 : i1
    %c0_i3_197 = hw.constant 0 : i3
    %589 = comb.mux %588, %c0_i3_197, %582 : i3
    %590 = comb.add %312, %333 : i32
    %591 = comb.mux %588, %590, %313 : i32
    %592 = comb.mux %323, %28, %25 : i32
    %593 = comb.mux %16, %c0_i32_6, %592 : i32
    %594 = comb.and %31, %311 : i1
    %595 = comb.and %594, %27 : i1
    %596 = comb.and %19, %595 : i1
    %597 = comb.add %32, %312 : i32
    %598 = comb.mux %596, %597, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %599 = comb.mux %596, %c-1_i2, %17 : i2
    %c-1_i2_198 = hw.constant -1 : i2
    %600 = comb.icmp eq %1, %c-1_i2_198 : i2
    %601 = comb.and %0, %600 : i1
    %c0_i2_199 = hw.constant 0 : i2
    %602 = comb.mux %601, %c0_i2_199, %599 : i2
    %603 = comb.mux %601, %14, %2 : i32
    %604 = comb.mux %601, %true, %false : i1
    %605 = comb.mul %543, %544 : i32
    %606 = comb.mux %160, %605, %126 : i32
    %607 = comb.mux %166, %605, %606 : i32
    %608 = comb.mux %250, %605, %216 : i32
    %609 = comb.mux %258, %605, %608 : i32
    %610 = comb.mux %440, %605, %406 : i32
    %611 = comb.mux %448, %605, %610 : i32
    %612 = comb.mux %532, %605, %498 : i32
    %613 = comb.mux %540, %605, %612 : i32
    %614 = comb.mux %rst, %c0_i2, %602 : i2
    %615 = comb.mux %rst, %c0_i32, %603 : i32
    %616 = comb.mux %rst, %false, %604 : i1
    %617 = comb.mux %rst, %c0_i32_1, %11 : i32
    %618 = comb.mux %rst, %c0_i32_2, %12 : i32
    %619 = comb.mux %rst, %c0_i32_3, %13 : i32
    %620 = comb.mux %rst, %c0_i32_4, %598 : i32
    %621 = comb.mux %rst, %c0_i32_11, %593 : i32
    %622 = comb.mux %rst, %c0_i32_12, %29 : i32
    %623 = comb.mux %rst, %c0_i3, %307 : i3
    %624 = comb.mux %rst, %false, %49 : i1
    %625 = comb.mux %rst, %c0_i32_14, %309 : i32
    %626 = comb.mux %rst, %c0_i32_17, %57 : i32
    %627 = comb.mux %rst, %c0_i32_18, %301 : i32
    %628 = comb.mux %rst, %c0_i32_19, %302 : i32
    %629 = comb.mux %rst, %c0_i32_20, %303 : i32
    %630 = comb.mux %rst, %c0_i32_21, %304 : i32
    %631 = comb.mux %rst, %c0_i32_22, %289 : i32
    %632 = comb.mux %rst, %c0_i32_34, %284 : i32
    %633 = comb.mux %rst, %c0_i32_35, %100 : i32
    %634 = comb.mux %rst, %c0_i3_37, %188 : i3
    %635 = comb.mux %rst, %false, %120 : i1
    %636 = comb.mux %rst, %c0_i32_38, %190 : i32
    %637 = comb.mux %rst, %c0_i32_42, %128 : i32
    %638 = comb.mux %rst, %c0_i32_43, %182 : i32
    %639 = comb.mux %rst, %c0_i32_44, %183 : i32
    %640 = comb.mux %rst, %c0_i32_45, %184 : i32
    %641 = comb.mux %rst, %c0_i32_46, %185 : i32
    %642 = comb.mux %rst, %c0_i32_47, %607 : i32
    %643 = comb.mux %rst, %c0_i3_65, %280 : i3
    %644 = comb.mux %rst, %false, %210 : i1
    %645 = comb.mux %rst, %c0_i32_66, %282 : i32
    %646 = comb.mux %rst, %c0_i32_70, %218 : i32
    %647 = comb.mux %rst, %c0_i32_71, %274 : i32
    %648 = comb.mux %rst, %c0_i32_72, %275 : i32
    %649 = comb.mux %rst, %c0_i32_73, %276 : i32
    %650 = comb.mux %rst, %c0_i32_74, %277 : i32
    %651 = comb.mux %rst, %c0_i32_75, %609 : i32
    %652 = comb.mux %rst, %c0_i3_102, %589 : i3
    %653 = comb.mux %rst, %false, %329 : i1
    %654 = comb.mux %rst, %c0_i32_103, %591 : i32
    %655 = comb.mux %rst, %c0_i32_107, %337 : i32
    %656 = comb.mux %rst, %c0_i32_108, %583 : i32
    %657 = comb.mux %rst, %c0_i32_109, %584 : i32
    %658 = comb.mux %rst, %c0_i32_110, %585 : i32
    %659 = comb.mux %rst, %c0_i32_111, %586 : i32
    %660 = comb.mux %rst, %c0_i32_112, %571 : i32
    %661 = comb.mux %rst, %c0_i32_128, %566 : i32
    %662 = comb.mux %rst, %c0_i32_129, %380 : i32
    %663 = comb.mux %rst, %c0_i3_131, %470 : i3
    %664 = comb.mux %rst, %false, %400 : i1
    %665 = comb.mux %rst, %c0_i32_132, %472 : i32
    %666 = comb.mux %rst, %c0_i32_136, %408 : i32
    %667 = comb.mux %rst, %c0_i32_137, %464 : i32
    %668 = comb.mux %rst, %c0_i32_138, %465 : i32
    %669 = comb.mux %rst, %c0_i32_139, %466 : i32
    %670 = comb.mux %rst, %c0_i32_140, %467 : i32
    %671 = comb.mux %rst, %c0_i32_141, %611 : i32
    %672 = comb.mux %rst, %c0_i3_161, %562 : i3
    %673 = comb.mux %rst, %false, %492 : i1
    %674 = comb.mux %rst, %c0_i32_162, %564 : i32
    %675 = comb.mux %rst, %c0_i32_166, %500 : i32
    %676 = comb.mux %rst, %c0_i32_167, %556 : i32
    %677 = comb.mux %rst, %c0_i32_168, %557 : i32
    %678 = comb.mux %rst, %c0_i32_169, %558 : i32
    %679 = comb.mux %rst, %c0_i32_170, %559 : i32
    %680 = comb.mux %rst, %c0_i32_171, %613 : i32
    %681 = comb.icmp eq %4, %false : i1
    hw.output %2, %681, %3 : i32, i1, i1
  }
}

