module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_irregular(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %518 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %519 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %520 : i1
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
      sv.passign %sreg0, %521 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %522 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %523 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %524 : i32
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
    %25 = comb.icmp ult %c0_i32_10, %24 : i32
    %26 = comb.mux %25, %c0_i32_10, %24 : i32
    %c0_i32_11 = hw.constant 0 : i32
    %c1_i32 = hw.constant 1 : i32
    %27 = comb.mux %25, %c1_i32, %c0_i32_11 : i32
    %c0_i32_12 = hw.constant 0 : i32
    %28 = comb.add %c0_i32_12, %26 : i32
    %29 = comb.add %c0_i32_6, %28 : i32
    %30 = comb.add %23, %27 : i32
    %31 = comb.add %29, %30 : i32
    %c0_i4 = hw.constant 0 : i4
    %f0_w0_state = sv.reg : !hw.inout<i4> 
    %32 = sv.read_inout %f0_w0_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %525 : i4
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %33 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %526 : i1
    }
    %c0_i32_13 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %34 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %527 : i32
    }
    %c1_i4 = hw.constant 1 : i4
    %35 = comb.mux %16, %c1_i4, %32 : i4
    %36 = comb.mux %16, %false, %33 : i1
    %c0_i32_14 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %37 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %528 : i32
    }
    %c0_i32_15 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %38 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %529 : i32
    }
    %c0_i32_16 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %39 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %530 : i32
    }
    %c0_i32_17 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %40 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %531 : i32
    }
    %c0_i32_18 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %41 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %532 : i32
    }
    %c0_i32_19 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %42 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %533 : i32
    }
    %c0_i32_20 = hw.constant 0 : i32
    %f0_w0_sreg6 = sv.reg : !hw.inout<i32> 
    %43 = sv.read_inout %f0_w0_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg6, %534 : i32
    }
    %44 = comb.mux %16, %29, %38 : i32
    %45 = comb.mux %16, %31, %37 : i32
    %46 = comb.mux %16, %8, %39 : i32
    %47 = comb.mux %16, %9, %40 : i32
    %c0_i32_21 = hw.constant 0 : i32
    %c0_i32_22 = hw.constant 0 : i32
    %c1_i32_23 = hw.constant 1 : i32
    %c0_i32_24 = hw.constant 0 : i32
    %c1_i32_25 = hw.constant 1 : i32
    %48 = comb.icmp slt %41, %37 : i32
    %49 = comb.add %41, %c1_i32_23 : i32
    %50 = comb.icmp slt %43, %41 : i32
    %c0_i31 = hw.constant 0 : i31
    %51 = comb.concat %c0_i31, %50 : i31, i1
    %52 = comb.icmp ne %51, %c0_i32_24 : i32
    %53 = comb.add %43, %38 : i32
    %54 = comb.add %42, %53 : i32
    %55 = comb.add %43, %c1_i32_25 : i32
    %56 = comb.add %40, %42 : i32
    %c1_i4_26 = hw.constant 1 : i4
    %57 = comb.icmp eq %32, %c1_i4_26 : i4
    %58 = comb.and %0, %57 : i1
    %c2_i4 = hw.constant 2 : i4
    %59 = comb.mux %58, %c2_i4, %35 : i4
    %60 = comb.mux %58, %39, %44 : i32
    %61 = comb.mux %58, %40, %46 : i32
    %62 = comb.mux %58, %c0_i32_21, %47 : i32
    %63 = comb.mux %58, %38, %41 : i32
    %c2_i4_27 = hw.constant 2 : i4
    %64 = comb.icmp eq %32, %c2_i4_27 : i4
    %65 = comb.and %0, %64 : i1
    %66 = comb.and %65, %48 : i1
    %c3_i4 = hw.constant 3 : i4
    %67 = comb.mux %66, %c3_i4, %59 : i4
    %68 = comb.mux %66, %38, %60 : i32
    %69 = comb.mux %66, %39, %61 : i32
    %70 = comb.mux %66, %40, %62 : i32
    %71 = comb.mux %66, %41, %63 : i32
    %72 = comb.icmp eq %48, %false : i1
    %73 = comb.and %65, %72 : i1
    %c5_i4 = hw.constant 5 : i4
    %74 = comb.mux %73, %c5_i4, %67 : i4
    %75 = comb.mux %73, %38, %68 : i32
    %76 = comb.mux %73, %39, %69 : i32
    %77 = comb.mux %73, %40, %70 : i32
    %78 = comb.mux %73, %41, %71 : i32
    %c3_i4_28 = hw.constant 3 : i4
    %79 = comb.icmp eq %32, %c3_i4_28 : i4
    %80 = comb.and %0, %79 : i1
    %c6_i4 = hw.constant 6 : i4
    %81 = comb.mux %80, %c6_i4, %74 : i4
    %82 = comb.mux %80, %38, %75 : i32
    %83 = comb.mux %80, %39, %76 : i32
    %84 = comb.mux %80, %40, %77 : i32
    %85 = comb.mux %80, %41, %78 : i32
    %86 = comb.mux %80, %39, %42 : i32
    %87 = comb.mux %80, %c0_i32_22, %43 : i32
    %c4_i4 = hw.constant 4 : i4
    %88 = comb.icmp eq %32, %c4_i4 : i4
    %89 = comb.and %0, %88 : i1
    %c2_i4_29 = hw.constant 2 : i4
    %90 = comb.mux %89, %c2_i4_29, %81 : i4
    %91 = comb.mux %89, %38, %82 : i32
    %92 = comb.mux %89, %39, %83 : i32
    %93 = comb.mux %89, %40, %84 : i32
    %94 = comb.mux %89, %49, %85 : i32
    %c5_i4_30 = hw.constant 5 : i4
    %95 = comb.icmp eq %32, %c5_i4_30 : i4
    %96 = comb.and %0, %95 : i1
    %c0_i4_31 = hw.constant 0 : i4
    %97 = comb.mux %96, %c0_i4_31, %90 : i4
    %98 = comb.mux %96, %true, %36 : i1
    %99 = comb.mux %96, %40, %34 : i32
    %c6_i4_32 = hw.constant 6 : i4
    %100 = comb.icmp eq %32, %c6_i4_32 : i4
    %101 = comb.and %0, %100 : i1
    %102 = comb.and %101, %52 : i1
    %c7_i4 = hw.constant 7 : i4
    %103 = comb.mux %102, %c7_i4, %97 : i4
    %104 = comb.mux %102, %38, %91 : i32
    %105 = comb.mux %102, %39, %92 : i32
    %106 = comb.mux %102, %40, %93 : i32
    %107 = comb.mux %102, %41, %94 : i32
    %108 = comb.mux %102, %42, %86 : i32
    %109 = comb.mux %102, %43, %87 : i32
    %110 = comb.icmp eq %52, %false : i1
    %111 = comb.and %101, %110 : i1
    %c-7_i4 = hw.constant -7 : i4
    %112 = comb.mux %111, %c-7_i4, %103 : i4
    %113 = comb.mux %111, %38, %104 : i32
    %114 = comb.mux %111, %39, %105 : i32
    %115 = comb.mux %111, %40, %106 : i32
    %116 = comb.mux %111, %41, %107 : i32
    %117 = comb.mux %111, %42, %108 : i32
    %118 = comb.mux %111, %43, %109 : i32
    %c7_i4_33 = hw.constant 7 : i4
    %119 = comb.icmp eq %32, %c7_i4_33 : i4
    %120 = comb.and %0, %119 : i1
    %c-8_i4 = hw.constant -8 : i4
    %121 = comb.mux %120, %c-8_i4, %112 : i4
    %122 = comb.mux %120, %38, %113 : i32
    %123 = comb.mux %120, %39, %114 : i32
    %124 = comb.mux %120, %40, %115 : i32
    %125 = comb.mux %120, %41, %116 : i32
    %126 = comb.mux %120, %54, %117 : i32
    %127 = comb.mux %120, %43, %118 : i32
    %c-8_i4_34 = hw.constant -8 : i4
    %128 = comb.icmp eq %32, %c-8_i4_34 : i4
    %129 = comb.and %0, %128 : i1
    %c6_i4_35 = hw.constant 6 : i4
    %130 = comb.mux %129, %c6_i4_35, %121 : i4
    %131 = comb.mux %129, %38, %122 : i32
    %132 = comb.mux %129, %39, %123 : i32
    %133 = comb.mux %129, %40, %124 : i32
    %134 = comb.mux %129, %41, %125 : i32
    %135 = comb.mux %129, %42, %126 : i32
    %136 = comb.mux %129, %55, %127 : i32
    %c-7_i4_36 = hw.constant -7 : i4
    %137 = comb.icmp eq %32, %c-7_i4_36 : i4
    %138 = comb.and %0, %137 : i1
    %c4_i4_37 = hw.constant 4 : i4
    %139 = comb.mux %138, %c4_i4_37, %130 : i4
    %140 = comb.mux %138, %38, %131 : i32
    %141 = comb.mux %138, %39, %132 : i32
    %142 = comb.mux %138, %56, %133 : i32
    %143 = comb.mux %138, %41, %134 : i32
    %c1_i32_38 = hw.constant 1 : i32
    %144 = comb.icmp ult %c1_i32_38, %24 : i32
    %145 = comb.mux %144, %c1_i32_38, %24 : i32
    %c0_i32_39 = hw.constant 0 : i32
    %c1_i32_40 = hw.constant 1 : i32
    %146 = comb.mux %144, %c1_i32_40, %c0_i32_39 : i32
    %147 = comb.add %23, %145 : i32
    %148 = comb.add %c0_i32_6, %147 : i32
    %149 = comb.add %23, %146 : i32
    %150 = comb.add %148, %149 : i32
    %c0_i4_41 = hw.constant 0 : i4
    %f0_w1_state = sv.reg : !hw.inout<i4> 
    %151 = sv.read_inout %f0_w1_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %535 : i4
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %152 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %536 : i1
    }
    %c0_i32_42 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %153 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %537 : i32
    }
    %c1_i4_43 = hw.constant 1 : i4
    %154 = comb.mux %16, %c1_i4_43, %151 : i4
    %155 = comb.mux %16, %false, %152 : i1
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %156 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %538 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %157 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %539 : i32
    }
    %c0_i32_46 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %158 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %540 : i32
    }
    %c0_i32_47 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %159 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %541 : i32
    }
    %c0_i32_48 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %160 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %542 : i32
    }
    %c0_i32_49 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %161 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %543 : i32
    }
    %c0_i32_50 = hw.constant 0 : i32
    %f0_w1_sreg6 = sv.reg : !hw.inout<i32> 
    %162 = sv.read_inout %f0_w1_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg6, %544 : i32
    }
    %163 = comb.mux %16, %148, %157 : i32
    %164 = comb.mux %16, %150, %156 : i32
    %165 = comb.mux %16, %8, %158 : i32
    %166 = comb.mux %16, %9, %159 : i32
    %c0_i32_51 = hw.constant 0 : i32
    %c0_i32_52 = hw.constant 0 : i32
    %c1_i32_53 = hw.constant 1 : i32
    %c0_i32_54 = hw.constant 0 : i32
    %c1_i32_55 = hw.constant 1 : i32
    %167 = comb.icmp slt %160, %156 : i32
    %168 = comb.add %160, %c1_i32_53 : i32
    %169 = comb.icmp slt %162, %160 : i32
    %c0_i31_56 = hw.constant 0 : i31
    %170 = comb.concat %c0_i31_56, %169 : i31, i1
    %171 = comb.icmp ne %170, %c0_i32_54 : i32
    %172 = comb.add %162, %157 : i32
    %173 = comb.add %161, %172 : i32
    %174 = comb.add %162, %c1_i32_55 : i32
    %175 = comb.add %159, %161 : i32
    %c1_i4_57 = hw.constant 1 : i4
    %176 = comb.icmp eq %151, %c1_i4_57 : i4
    %177 = comb.and %0, %176 : i1
    %c2_i4_58 = hw.constant 2 : i4
    %178 = comb.mux %177, %c2_i4_58, %154 : i4
    %179 = comb.mux %177, %158, %163 : i32
    %180 = comb.mux %177, %159, %165 : i32
    %181 = comb.mux %177, %c0_i32_51, %166 : i32
    %182 = comb.mux %177, %157, %160 : i32
    %c2_i4_59 = hw.constant 2 : i4
    %183 = comb.icmp eq %151, %c2_i4_59 : i4
    %184 = comb.and %0, %183 : i1
    %185 = comb.and %184, %167 : i1
    %c3_i4_60 = hw.constant 3 : i4
    %186 = comb.mux %185, %c3_i4_60, %178 : i4
    %187 = comb.mux %185, %157, %179 : i32
    %188 = comb.mux %185, %158, %180 : i32
    %189 = comb.mux %185, %159, %181 : i32
    %190 = comb.mux %185, %160, %182 : i32
    %191 = comb.icmp eq %167, %false : i1
    %192 = comb.and %184, %191 : i1
    %c5_i4_61 = hw.constant 5 : i4
    %193 = comb.mux %192, %c5_i4_61, %186 : i4
    %194 = comb.mux %192, %157, %187 : i32
    %195 = comb.mux %192, %158, %188 : i32
    %196 = comb.mux %192, %159, %189 : i32
    %197 = comb.mux %192, %160, %190 : i32
    %c3_i4_62 = hw.constant 3 : i4
    %198 = comb.icmp eq %151, %c3_i4_62 : i4
    %199 = comb.and %0, %198 : i1
    %c6_i4_63 = hw.constant 6 : i4
    %200 = comb.mux %199, %c6_i4_63, %193 : i4
    %201 = comb.mux %199, %157, %194 : i32
    %202 = comb.mux %199, %158, %195 : i32
    %203 = comb.mux %199, %159, %196 : i32
    %204 = comb.mux %199, %160, %197 : i32
    %205 = comb.mux %199, %158, %161 : i32
    %206 = comb.mux %199, %c0_i32_52, %162 : i32
    %c4_i4_64 = hw.constant 4 : i4
    %207 = comb.icmp eq %151, %c4_i4_64 : i4
    %208 = comb.and %0, %207 : i1
    %c2_i4_65 = hw.constant 2 : i4
    %209 = comb.mux %208, %c2_i4_65, %200 : i4
    %210 = comb.mux %208, %157, %201 : i32
    %211 = comb.mux %208, %158, %202 : i32
    %212 = comb.mux %208, %159, %203 : i32
    %213 = comb.mux %208, %168, %204 : i32
    %c5_i4_66 = hw.constant 5 : i4
    %214 = comb.icmp eq %151, %c5_i4_66 : i4
    %215 = comb.and %0, %214 : i1
    %c0_i4_67 = hw.constant 0 : i4
    %216 = comb.mux %215, %c0_i4_67, %209 : i4
    %217 = comb.mux %215, %true, %155 : i1
    %218 = comb.mux %215, %159, %153 : i32
    %c6_i4_68 = hw.constant 6 : i4
    %219 = comb.icmp eq %151, %c6_i4_68 : i4
    %220 = comb.and %0, %219 : i1
    %221 = comb.and %220, %171 : i1
    %c7_i4_69 = hw.constant 7 : i4
    %222 = comb.mux %221, %c7_i4_69, %216 : i4
    %223 = comb.mux %221, %157, %210 : i32
    %224 = comb.mux %221, %158, %211 : i32
    %225 = comb.mux %221, %159, %212 : i32
    %226 = comb.mux %221, %160, %213 : i32
    %227 = comb.mux %221, %161, %205 : i32
    %228 = comb.mux %221, %162, %206 : i32
    %229 = comb.icmp eq %171, %false : i1
    %230 = comb.and %220, %229 : i1
    %c-7_i4_70 = hw.constant -7 : i4
    %231 = comb.mux %230, %c-7_i4_70, %222 : i4
    %232 = comb.mux %230, %157, %223 : i32
    %233 = comb.mux %230, %158, %224 : i32
    %234 = comb.mux %230, %159, %225 : i32
    %235 = comb.mux %230, %160, %226 : i32
    %236 = comb.mux %230, %161, %227 : i32
    %237 = comb.mux %230, %162, %228 : i32
    %c7_i4_71 = hw.constant 7 : i4
    %238 = comb.icmp eq %151, %c7_i4_71 : i4
    %239 = comb.and %0, %238 : i1
    %c-8_i4_72 = hw.constant -8 : i4
    %240 = comb.mux %239, %c-8_i4_72, %231 : i4
    %241 = comb.mux %239, %157, %232 : i32
    %242 = comb.mux %239, %158, %233 : i32
    %243 = comb.mux %239, %159, %234 : i32
    %244 = comb.mux %239, %160, %235 : i32
    %245 = comb.mux %239, %173, %236 : i32
    %246 = comb.mux %239, %162, %237 : i32
    %c-8_i4_73 = hw.constant -8 : i4
    %247 = comb.icmp eq %151, %c-8_i4_73 : i4
    %248 = comb.and %0, %247 : i1
    %c6_i4_74 = hw.constant 6 : i4
    %249 = comb.mux %248, %c6_i4_74, %240 : i4
    %250 = comb.mux %248, %157, %241 : i32
    %251 = comb.mux %248, %158, %242 : i32
    %252 = comb.mux %248, %159, %243 : i32
    %253 = comb.mux %248, %160, %244 : i32
    %254 = comb.mux %248, %161, %245 : i32
    %255 = comb.mux %248, %174, %246 : i32
    %c-7_i4_75 = hw.constant -7 : i4
    %256 = comb.icmp eq %151, %c-7_i4_75 : i4
    %257 = comb.and %0, %256 : i1
    %c4_i4_76 = hw.constant 4 : i4
    %258 = comb.mux %257, %c4_i4_76, %249 : i4
    %259 = comb.mux %257, %157, %250 : i32
    %260 = comb.mux %257, %158, %251 : i32
    %261 = comb.mux %257, %175, %252 : i32
    %262 = comb.mux %257, %160, %253 : i32
    %c2_i32_77 = hw.constant 2 : i32
    %263 = comb.icmp ult %c2_i32_77, %24 : i32
    %264 = comb.mux %263, %c2_i32_77, %24 : i32
    %c0_i32_78 = hw.constant 0 : i32
    %c1_i32_79 = hw.constant 1 : i32
    %265 = comb.mux %263, %c1_i32_79, %c0_i32_78 : i32
    %c1_i32_80 = hw.constant 1 : i32
    %266 = comb.shl %23, %c1_i32_80 : i32
    %267 = comb.add %266, %264 : i32
    %268 = comb.add %c0_i32_6, %267 : i32
    %269 = comb.add %23, %265 : i32
    %270 = comb.add %268, %269 : i32
    %c0_i4_81 = hw.constant 0 : i4
    %f0_w2_state = sv.reg : !hw.inout<i4> 
    %271 = sv.read_inout %f0_w2_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_state, %545 : i4
    }
    %f0_w2_done = sv.reg : !hw.inout<i1> 
    %272 = sv.read_inout %f0_w2_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_done, %546 : i1
    }
    %c0_i32_82 = hw.constant 0 : i32
    %f0_w2_res = sv.reg : !hw.inout<i32> 
    %273 = sv.read_inout %f0_w2_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_res, %547 : i32
    }
    %c1_i4_83 = hw.constant 1 : i4
    %274 = comb.mux %16, %c1_i4_83, %271 : i4
    %275 = comb.mux %16, %false, %272 : i1
    %c0_i32_84 = hw.constant 0 : i32
    %f0_w2_sreg0 = sv.reg : !hw.inout<i32> 
    %276 = sv.read_inout %f0_w2_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg0, %548 : i32
    }
    %c0_i32_85 = hw.constant 0 : i32
    %f0_w2_sreg1 = sv.reg : !hw.inout<i32> 
    %277 = sv.read_inout %f0_w2_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg1, %549 : i32
    }
    %c0_i32_86 = hw.constant 0 : i32
    %f0_w2_sreg2 = sv.reg : !hw.inout<i32> 
    %278 = sv.read_inout %f0_w2_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg2, %550 : i32
    }
    %c0_i32_87 = hw.constant 0 : i32
    %f0_w2_sreg3 = sv.reg : !hw.inout<i32> 
    %279 = sv.read_inout %f0_w2_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg3, %551 : i32
    }
    %c0_i32_88 = hw.constant 0 : i32
    %f0_w2_sreg4 = sv.reg : !hw.inout<i32> 
    %280 = sv.read_inout %f0_w2_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg4, %552 : i32
    }
    %c0_i32_89 = hw.constant 0 : i32
    %f0_w2_sreg5 = sv.reg : !hw.inout<i32> 
    %281 = sv.read_inout %f0_w2_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg5, %553 : i32
    }
    %c0_i32_90 = hw.constant 0 : i32
    %f0_w2_sreg6 = sv.reg : !hw.inout<i32> 
    %282 = sv.read_inout %f0_w2_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg6, %554 : i32
    }
    %283 = comb.mux %16, %268, %277 : i32
    %284 = comb.mux %16, %270, %276 : i32
    %285 = comb.mux %16, %8, %278 : i32
    %286 = comb.mux %16, %9, %279 : i32
    %c0_i32_91 = hw.constant 0 : i32
    %c0_i32_92 = hw.constant 0 : i32
    %c1_i32_93 = hw.constant 1 : i32
    %c0_i32_94 = hw.constant 0 : i32
    %c1_i32_95 = hw.constant 1 : i32
    %287 = comb.icmp slt %280, %276 : i32
    %288 = comb.add %280, %c1_i32_93 : i32
    %289 = comb.icmp slt %282, %280 : i32
    %c0_i31_96 = hw.constant 0 : i31
    %290 = comb.concat %c0_i31_96, %289 : i31, i1
    %291 = comb.icmp ne %290, %c0_i32_94 : i32
    %292 = comb.add %282, %277 : i32
    %293 = comb.add %281, %292 : i32
    %294 = comb.add %282, %c1_i32_95 : i32
    %295 = comb.add %279, %281 : i32
    %c1_i4_97 = hw.constant 1 : i4
    %296 = comb.icmp eq %271, %c1_i4_97 : i4
    %297 = comb.and %0, %296 : i1
    %c2_i4_98 = hw.constant 2 : i4
    %298 = comb.mux %297, %c2_i4_98, %274 : i4
    %299 = comb.mux %297, %278, %283 : i32
    %300 = comb.mux %297, %279, %285 : i32
    %301 = comb.mux %297, %c0_i32_91, %286 : i32
    %302 = comb.mux %297, %277, %280 : i32
    %c2_i4_99 = hw.constant 2 : i4
    %303 = comb.icmp eq %271, %c2_i4_99 : i4
    %304 = comb.and %0, %303 : i1
    %305 = comb.and %304, %287 : i1
    %c3_i4_100 = hw.constant 3 : i4
    %306 = comb.mux %305, %c3_i4_100, %298 : i4
    %307 = comb.mux %305, %277, %299 : i32
    %308 = comb.mux %305, %278, %300 : i32
    %309 = comb.mux %305, %279, %301 : i32
    %310 = comb.mux %305, %280, %302 : i32
    %311 = comb.icmp eq %287, %false : i1
    %312 = comb.and %304, %311 : i1
    %c5_i4_101 = hw.constant 5 : i4
    %313 = comb.mux %312, %c5_i4_101, %306 : i4
    %314 = comb.mux %312, %277, %307 : i32
    %315 = comb.mux %312, %278, %308 : i32
    %316 = comb.mux %312, %279, %309 : i32
    %317 = comb.mux %312, %280, %310 : i32
    %c3_i4_102 = hw.constant 3 : i4
    %318 = comb.icmp eq %271, %c3_i4_102 : i4
    %319 = comb.and %0, %318 : i1
    %c6_i4_103 = hw.constant 6 : i4
    %320 = comb.mux %319, %c6_i4_103, %313 : i4
    %321 = comb.mux %319, %277, %314 : i32
    %322 = comb.mux %319, %278, %315 : i32
    %323 = comb.mux %319, %279, %316 : i32
    %324 = comb.mux %319, %280, %317 : i32
    %325 = comb.mux %319, %278, %281 : i32
    %326 = comb.mux %319, %c0_i32_92, %282 : i32
    %c4_i4_104 = hw.constant 4 : i4
    %327 = comb.icmp eq %271, %c4_i4_104 : i4
    %328 = comb.and %0, %327 : i1
    %c2_i4_105 = hw.constant 2 : i4
    %329 = comb.mux %328, %c2_i4_105, %320 : i4
    %330 = comb.mux %328, %277, %321 : i32
    %331 = comb.mux %328, %278, %322 : i32
    %332 = comb.mux %328, %279, %323 : i32
    %333 = comb.mux %328, %288, %324 : i32
    %c5_i4_106 = hw.constant 5 : i4
    %334 = comb.icmp eq %271, %c5_i4_106 : i4
    %335 = comb.and %0, %334 : i1
    %c0_i4_107 = hw.constant 0 : i4
    %336 = comb.mux %335, %c0_i4_107, %329 : i4
    %337 = comb.mux %335, %true, %275 : i1
    %338 = comb.mux %335, %279, %273 : i32
    %c6_i4_108 = hw.constant 6 : i4
    %339 = comb.icmp eq %271, %c6_i4_108 : i4
    %340 = comb.and %0, %339 : i1
    %341 = comb.and %340, %291 : i1
    %c7_i4_109 = hw.constant 7 : i4
    %342 = comb.mux %341, %c7_i4_109, %336 : i4
    %343 = comb.mux %341, %277, %330 : i32
    %344 = comb.mux %341, %278, %331 : i32
    %345 = comb.mux %341, %279, %332 : i32
    %346 = comb.mux %341, %280, %333 : i32
    %347 = comb.mux %341, %281, %325 : i32
    %348 = comb.mux %341, %282, %326 : i32
    %349 = comb.icmp eq %291, %false : i1
    %350 = comb.and %340, %349 : i1
    %c-7_i4_110 = hw.constant -7 : i4
    %351 = comb.mux %350, %c-7_i4_110, %342 : i4
    %352 = comb.mux %350, %277, %343 : i32
    %353 = comb.mux %350, %278, %344 : i32
    %354 = comb.mux %350, %279, %345 : i32
    %355 = comb.mux %350, %280, %346 : i32
    %356 = comb.mux %350, %281, %347 : i32
    %357 = comb.mux %350, %282, %348 : i32
    %c7_i4_111 = hw.constant 7 : i4
    %358 = comb.icmp eq %271, %c7_i4_111 : i4
    %359 = comb.and %0, %358 : i1
    %c-8_i4_112 = hw.constant -8 : i4
    %360 = comb.mux %359, %c-8_i4_112, %351 : i4
    %361 = comb.mux %359, %277, %352 : i32
    %362 = comb.mux %359, %278, %353 : i32
    %363 = comb.mux %359, %279, %354 : i32
    %364 = comb.mux %359, %280, %355 : i32
    %365 = comb.mux %359, %293, %356 : i32
    %366 = comb.mux %359, %282, %357 : i32
    %c-8_i4_113 = hw.constant -8 : i4
    %367 = comb.icmp eq %271, %c-8_i4_113 : i4
    %368 = comb.and %0, %367 : i1
    %c6_i4_114 = hw.constant 6 : i4
    %369 = comb.mux %368, %c6_i4_114, %360 : i4
    %370 = comb.mux %368, %277, %361 : i32
    %371 = comb.mux %368, %278, %362 : i32
    %372 = comb.mux %368, %279, %363 : i32
    %373 = comb.mux %368, %280, %364 : i32
    %374 = comb.mux %368, %281, %365 : i32
    %375 = comb.mux %368, %294, %366 : i32
    %c-7_i4_115 = hw.constant -7 : i4
    %376 = comb.icmp eq %271, %c-7_i4_115 : i4
    %377 = comb.and %0, %376 : i1
    %c4_i4_116 = hw.constant 4 : i4
    %378 = comb.mux %377, %c4_i4_116, %369 : i4
    %379 = comb.mux %377, %277, %370 : i32
    %380 = comb.mux %377, %278, %371 : i32
    %381 = comb.mux %377, %295, %372 : i32
    %382 = comb.mux %377, %280, %373 : i32
    %c3_i32_117 = hw.constant 3 : i32
    %383 = comb.icmp ult %c3_i32_117, %24 : i32
    %384 = comb.mux %383, %c3_i32_117, %24 : i32
    %c0_i32_118 = hw.constant 0 : i32
    %c1_i32_119 = hw.constant 1 : i32
    %385 = comb.mux %383, %c1_i32_119, %c0_i32_118 : i32
    %c1_i32_120 = hw.constant 1 : i32
    %386 = comb.shl %23, %c1_i32_120 : i32
    %387 = comb.add %23, %386 : i32
    %388 = comb.add %387, %384 : i32
    %389 = comb.add %c0_i32_6, %388 : i32
    %390 = comb.add %23, %385 : i32
    %391 = comb.add %389, %390 : i32
    %c0_i4_121 = hw.constant 0 : i4
    %f0_w3_state = sv.reg : !hw.inout<i4> 
    %392 = sv.read_inout %f0_w3_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_state, %555 : i4
    }
    %f0_w3_done = sv.reg : !hw.inout<i1> 
    %393 = sv.read_inout %f0_w3_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_done, %556 : i1
    }
    %c0_i32_122 = hw.constant 0 : i32
    %f0_w3_res = sv.reg : !hw.inout<i32> 
    %394 = sv.read_inout %f0_w3_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_res, %557 : i32
    }
    %c1_i4_123 = hw.constant 1 : i4
    %395 = comb.mux %16, %c1_i4_123, %392 : i4
    %396 = comb.mux %16, %false, %393 : i1
    %c0_i32_124 = hw.constant 0 : i32
    %f0_w3_sreg0 = sv.reg : !hw.inout<i32> 
    %397 = sv.read_inout %f0_w3_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg0, %558 : i32
    }
    %c0_i32_125 = hw.constant 0 : i32
    %f0_w3_sreg1 = sv.reg : !hw.inout<i32> 
    %398 = sv.read_inout %f0_w3_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg1, %559 : i32
    }
    %c0_i32_126 = hw.constant 0 : i32
    %f0_w3_sreg2 = sv.reg : !hw.inout<i32> 
    %399 = sv.read_inout %f0_w3_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg2, %560 : i32
    }
    %c0_i32_127 = hw.constant 0 : i32
    %f0_w3_sreg3 = sv.reg : !hw.inout<i32> 
    %400 = sv.read_inout %f0_w3_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg3, %561 : i32
    }
    %c0_i32_128 = hw.constant 0 : i32
    %f0_w3_sreg4 = sv.reg : !hw.inout<i32> 
    %401 = sv.read_inout %f0_w3_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg4, %562 : i32
    }
    %c0_i32_129 = hw.constant 0 : i32
    %f0_w3_sreg5 = sv.reg : !hw.inout<i32> 
    %402 = sv.read_inout %f0_w3_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg5, %563 : i32
    }
    %c0_i32_130 = hw.constant 0 : i32
    %f0_w3_sreg6 = sv.reg : !hw.inout<i32> 
    %403 = sv.read_inout %f0_w3_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg6, %564 : i32
    }
    %404 = comb.mux %16, %389, %398 : i32
    %405 = comb.mux %16, %391, %397 : i32
    %406 = comb.mux %16, %8, %399 : i32
    %407 = comb.mux %16, %9, %400 : i32
    %c0_i32_131 = hw.constant 0 : i32
    %c0_i32_132 = hw.constant 0 : i32
    %c1_i32_133 = hw.constant 1 : i32
    %c0_i32_134 = hw.constant 0 : i32
    %c1_i32_135 = hw.constant 1 : i32
    %408 = comb.icmp slt %401, %397 : i32
    %409 = comb.add %401, %c1_i32_133 : i32
    %410 = comb.icmp slt %403, %401 : i32
    %c0_i31_136 = hw.constant 0 : i31
    %411 = comb.concat %c0_i31_136, %410 : i31, i1
    %412 = comb.icmp ne %411, %c0_i32_134 : i32
    %413 = comb.add %403, %398 : i32
    %414 = comb.add %402, %413 : i32
    %415 = comb.add %403, %c1_i32_135 : i32
    %416 = comb.add %400, %402 : i32
    %c1_i4_137 = hw.constant 1 : i4
    %417 = comb.icmp eq %392, %c1_i4_137 : i4
    %418 = comb.and %0, %417 : i1
    %c2_i4_138 = hw.constant 2 : i4
    %419 = comb.mux %418, %c2_i4_138, %395 : i4
    %420 = comb.mux %418, %399, %404 : i32
    %421 = comb.mux %418, %400, %406 : i32
    %422 = comb.mux %418, %c0_i32_131, %407 : i32
    %423 = comb.mux %418, %398, %401 : i32
    %c2_i4_139 = hw.constant 2 : i4
    %424 = comb.icmp eq %392, %c2_i4_139 : i4
    %425 = comb.and %0, %424 : i1
    %426 = comb.and %425, %408 : i1
    %c3_i4_140 = hw.constant 3 : i4
    %427 = comb.mux %426, %c3_i4_140, %419 : i4
    %428 = comb.mux %426, %398, %420 : i32
    %429 = comb.mux %426, %399, %421 : i32
    %430 = comb.mux %426, %400, %422 : i32
    %431 = comb.mux %426, %401, %423 : i32
    %432 = comb.icmp eq %408, %false : i1
    %433 = comb.and %425, %432 : i1
    %c5_i4_141 = hw.constant 5 : i4
    %434 = comb.mux %433, %c5_i4_141, %427 : i4
    %435 = comb.mux %433, %398, %428 : i32
    %436 = comb.mux %433, %399, %429 : i32
    %437 = comb.mux %433, %400, %430 : i32
    %438 = comb.mux %433, %401, %431 : i32
    %c3_i4_142 = hw.constant 3 : i4
    %439 = comb.icmp eq %392, %c3_i4_142 : i4
    %440 = comb.and %0, %439 : i1
    %c6_i4_143 = hw.constant 6 : i4
    %441 = comb.mux %440, %c6_i4_143, %434 : i4
    %442 = comb.mux %440, %398, %435 : i32
    %443 = comb.mux %440, %399, %436 : i32
    %444 = comb.mux %440, %400, %437 : i32
    %445 = comb.mux %440, %401, %438 : i32
    %446 = comb.mux %440, %399, %402 : i32
    %447 = comb.mux %440, %c0_i32_132, %403 : i32
    %c4_i4_144 = hw.constant 4 : i4
    %448 = comb.icmp eq %392, %c4_i4_144 : i4
    %449 = comb.and %0, %448 : i1
    %c2_i4_145 = hw.constant 2 : i4
    %450 = comb.mux %449, %c2_i4_145, %441 : i4
    %451 = comb.mux %449, %398, %442 : i32
    %452 = comb.mux %449, %399, %443 : i32
    %453 = comb.mux %449, %400, %444 : i32
    %454 = comb.mux %449, %409, %445 : i32
    %c5_i4_146 = hw.constant 5 : i4
    %455 = comb.icmp eq %392, %c5_i4_146 : i4
    %456 = comb.and %0, %455 : i1
    %c0_i4_147 = hw.constant 0 : i4
    %457 = comb.mux %456, %c0_i4_147, %450 : i4
    %458 = comb.mux %456, %true, %396 : i1
    %459 = comb.mux %456, %400, %394 : i32
    %c6_i4_148 = hw.constant 6 : i4
    %460 = comb.icmp eq %392, %c6_i4_148 : i4
    %461 = comb.and %0, %460 : i1
    %462 = comb.and %461, %412 : i1
    %c7_i4_149 = hw.constant 7 : i4
    %463 = comb.mux %462, %c7_i4_149, %457 : i4
    %464 = comb.mux %462, %398, %451 : i32
    %465 = comb.mux %462, %399, %452 : i32
    %466 = comb.mux %462, %400, %453 : i32
    %467 = comb.mux %462, %401, %454 : i32
    %468 = comb.mux %462, %402, %446 : i32
    %469 = comb.mux %462, %403, %447 : i32
    %470 = comb.icmp eq %412, %false : i1
    %471 = comb.and %461, %470 : i1
    %c-7_i4_150 = hw.constant -7 : i4
    %472 = comb.mux %471, %c-7_i4_150, %463 : i4
    %473 = comb.mux %471, %398, %464 : i32
    %474 = comb.mux %471, %399, %465 : i32
    %475 = comb.mux %471, %400, %466 : i32
    %476 = comb.mux %471, %401, %467 : i32
    %477 = comb.mux %471, %402, %468 : i32
    %478 = comb.mux %471, %403, %469 : i32
    %c7_i4_151 = hw.constant 7 : i4
    %479 = comb.icmp eq %392, %c7_i4_151 : i4
    %480 = comb.and %0, %479 : i1
    %c-8_i4_152 = hw.constant -8 : i4
    %481 = comb.mux %480, %c-8_i4_152, %472 : i4
    %482 = comb.mux %480, %398, %473 : i32
    %483 = comb.mux %480, %399, %474 : i32
    %484 = comb.mux %480, %400, %475 : i32
    %485 = comb.mux %480, %401, %476 : i32
    %486 = comb.mux %480, %414, %477 : i32
    %487 = comb.mux %480, %403, %478 : i32
    %c-8_i4_153 = hw.constant -8 : i4
    %488 = comb.icmp eq %392, %c-8_i4_153 : i4
    %489 = comb.and %0, %488 : i1
    %c6_i4_154 = hw.constant 6 : i4
    %490 = comb.mux %489, %c6_i4_154, %481 : i4
    %491 = comb.mux %489, %398, %482 : i32
    %492 = comb.mux %489, %399, %483 : i32
    %493 = comb.mux %489, %400, %484 : i32
    %494 = comb.mux %489, %401, %485 : i32
    %495 = comb.mux %489, %402, %486 : i32
    %496 = comb.mux %489, %415, %487 : i32
    %c-7_i4_155 = hw.constant -7 : i4
    %497 = comb.icmp eq %392, %c-7_i4_155 : i4
    %498 = comb.and %0, %497 : i1
    %c4_i4_156 = hw.constant 4 : i4
    %499 = comb.mux %498, %c4_i4_156, %490 : i4
    %500 = comb.mux %498, %398, %491 : i32
    %501 = comb.mux %498, %399, %492 : i32
    %502 = comb.mux %498, %416, %493 : i32
    %503 = comb.mux %498, %401, %494 : i32
    %504 = comb.and %33, %152 : i1
    %505 = comb.and %504, %272 : i1
    %506 = comb.and %505, %393 : i1
    %507 = comb.and %19, %506 : i1
    %508 = comb.add %34, %153 : i32
    %509 = comb.add %508, %273 : i32
    %510 = comb.add %509, %394 : i32
    %511 = comb.mux %507, %510, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %512 = comb.mux %507, %c-1_i2, %17 : i2
    %c-1_i2_157 = hw.constant -1 : i2
    %513 = comb.icmp eq %1, %c-1_i2_157 : i2
    %514 = comb.and %0, %513 : i1
    %c0_i2_158 = hw.constant 0 : i2
    %515 = comb.mux %514, %c0_i2_158, %512 : i2
    %516 = comb.mux %514, %14, %2 : i32
    %517 = comb.mux %514, %true, %false : i1
    %518 = comb.mux %rst, %c0_i2, %515 : i2
    %519 = comb.mux %rst, %c0_i32, %516 : i32
    %520 = comb.mux %rst, %false, %517 : i1
    %521 = comb.mux %rst, %c0_i32_1, %11 : i32
    %522 = comb.mux %rst, %c0_i32_2, %12 : i32
    %523 = comb.mux %rst, %c0_i32_3, %13 : i32
    %524 = comb.mux %rst, %c0_i32_4, %511 : i32
    %525 = comb.mux %rst, %c0_i4, %139 : i4
    %526 = comb.mux %rst, %false, %98 : i1
    %527 = comb.mux %rst, %c0_i32_13, %99 : i32
    %528 = comb.mux %rst, %c0_i32_14, %45 : i32
    %529 = comb.mux %rst, %c0_i32_15, %140 : i32
    %530 = comb.mux %rst, %c0_i32_16, %141 : i32
    %531 = comb.mux %rst, %c0_i32_17, %142 : i32
    %532 = comb.mux %rst, %c0_i32_18, %143 : i32
    %533 = comb.mux %rst, %c0_i32_19, %135 : i32
    %534 = comb.mux %rst, %c0_i32_20, %136 : i32
    %535 = comb.mux %rst, %c0_i4_41, %258 : i4
    %536 = comb.mux %rst, %false, %217 : i1
    %537 = comb.mux %rst, %c0_i32_42, %218 : i32
    %538 = comb.mux %rst, %c0_i32_44, %164 : i32
    %539 = comb.mux %rst, %c0_i32_45, %259 : i32
    %540 = comb.mux %rst, %c0_i32_46, %260 : i32
    %541 = comb.mux %rst, %c0_i32_47, %261 : i32
    %542 = comb.mux %rst, %c0_i32_48, %262 : i32
    %543 = comb.mux %rst, %c0_i32_49, %254 : i32
    %544 = comb.mux %rst, %c0_i32_50, %255 : i32
    %545 = comb.mux %rst, %c0_i4_81, %378 : i4
    %546 = comb.mux %rst, %false, %337 : i1
    %547 = comb.mux %rst, %c0_i32_82, %338 : i32
    %548 = comb.mux %rst, %c0_i32_84, %284 : i32
    %549 = comb.mux %rst, %c0_i32_85, %379 : i32
    %550 = comb.mux %rst, %c0_i32_86, %380 : i32
    %551 = comb.mux %rst, %c0_i32_87, %381 : i32
    %552 = comb.mux %rst, %c0_i32_88, %382 : i32
    %553 = comb.mux %rst, %c0_i32_89, %374 : i32
    %554 = comb.mux %rst, %c0_i32_90, %375 : i32
    %555 = comb.mux %rst, %c0_i4_121, %499 : i4
    %556 = comb.mux %rst, %false, %458 : i1
    %557 = comb.mux %rst, %c0_i32_122, %459 : i32
    %558 = comb.mux %rst, %c0_i32_124, %405 : i32
    %559 = comb.mux %rst, %c0_i32_125, %500 : i32
    %560 = comb.mux %rst, %c0_i32_126, %501 : i32
    %561 = comb.mux %rst, %c0_i32_127, %502 : i32
    %562 = comb.mux %rst, %c0_i32_128, %503 : i32
    %563 = comb.mux %rst, %c0_i32_129, %495 : i32
    %564 = comb.mux %rst, %c0_i32_130, %496 : i32
    %565 = comb.icmp eq %4, %false : i1
    hw.output %2, %565, %3 : i32, i1, i1
  }
}

