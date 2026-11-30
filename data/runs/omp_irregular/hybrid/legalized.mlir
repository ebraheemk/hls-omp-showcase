module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_irregular(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) attributes {hls.partition_plans = [{fork = "f0_", lanes = [array<i32: 1, 4, 9, 14>, array<i32: 0, 5, 8, 15>, array<i32: 3, 6, 11, 12>, array<i32: 2, 7, 10, 13>], policy = "xor", steal_limit = 0 : i32, version = 1 : i32}]} {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %703 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %704 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %705 : i1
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
      sv.passign %sreg0, %706 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %707 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %708 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %709 : i32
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
    %f0_task_base = sv.reg : !hw.inout<i32> 
    %25 = sv.read_inout %f0_task_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_base, %710 : i32
    }
    %26 = comb.mux %16, %c0_i32_6, %25 : i32
    %c4_i32 = hw.constant 4 : i32
    %27 = comb.shru %22, %c4_i32 : i32
    %c0_i32_11 = hw.constant 0 : i32
    %f0_task_width = sv.reg : !hw.inout<i32> 
    %28 = sv.read_inout %f0_task_width : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_width, %711 : i32
    }
    %29 = comb.mux %16, %27, %28 : i32
    %30 = comb.extract %22 from 0 : (i32) -> i4
    %c0_i4 = hw.constant 0 : i4
    %f0_task_rem = sv.reg : !hw.inout<i4> 
    %31 = sv.read_inout %f0_task_rem : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_rem, %712 : i4
    }
    %32 = comb.mux %16, %30, %31 : i4
    %c0_i32_12 = hw.constant 0 : i32
    %33 = comb.icmp eq %28, %c0_i32_12 : i32
    %c2_i32_13 = hw.constant 2 : i32
    %34 = comb.shl %28, %c2_i32_13 : i32
    %c0_i32_14 = hw.constant 0 : i32
    %c1_i32 = hw.constant 1 : i32
    %35 = comb.shl %28, %c1_i32 : i32
    %36 = comb.add %35, %28 : i32
    %c0_i3 = hw.constant 0 : i3
    %f0_lane0_head = sv.reg : !hw.inout<i3> 
    %37 = sv.read_inout %f0_lane0_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_head, %713 : i3
    }
    %c0_i3_15 = hw.constant 0 : i3
    %38 = comb.mux %16, %c0_i3_15, %37 : i3
    %c-4_i3 = hw.constant -4 : i3
    %c0_i32_16 = hw.constant 0 : i32
    %f0_lane0_row_base = sv.reg : !hw.inout<i32> 
    %39 = sv.read_inout %f0_lane0_row_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_row_base, %714 : i32
    }
    %40 = comb.mux %16, %c0_i32_6, %39 : i32
    %c0_i3_17 = hw.constant 0 : i3
    %f0_lane1_head = sv.reg : !hw.inout<i3> 
    %41 = sv.read_inout %f0_lane1_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_head, %715 : i3
    }
    %c0_i3_18 = hw.constant 0 : i3
    %42 = comb.mux %16, %c0_i3_18, %41 : i3
    %c-4_i3_19 = hw.constant -4 : i3
    %c0_i32_20 = hw.constant 0 : i32
    %f0_lane1_row_base = sv.reg : !hw.inout<i32> 
    %43 = sv.read_inout %f0_lane1_row_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_row_base, %716 : i32
    }
    %44 = comb.mux %16, %c0_i32_6, %43 : i32
    %c0_i3_21 = hw.constant 0 : i3
    %f0_lane2_head = sv.reg : !hw.inout<i3> 
    %45 = sv.read_inout %f0_lane2_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_head, %717 : i3
    }
    %c0_i3_22 = hw.constant 0 : i3
    %46 = comb.mux %16, %c0_i3_22, %45 : i3
    %c-4_i3_23 = hw.constant -4 : i3
    %c0_i32_24 = hw.constant 0 : i32
    %f0_lane2_row_base = sv.reg : !hw.inout<i32> 
    %47 = sv.read_inout %f0_lane2_row_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_row_base, %718 : i32
    }
    %48 = comb.mux %16, %c0_i32_6, %47 : i32
    %c0_i3_25 = hw.constant 0 : i3
    %f0_lane3_head = sv.reg : !hw.inout<i3> 
    %49 = sv.read_inout %f0_lane3_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_head, %719 : i3
    }
    %c0_i3_26 = hw.constant 0 : i3
    %50 = comb.mux %16, %c0_i3_26, %49 : i3
    %c-4_i3_27 = hw.constant -4 : i3
    %c0_i32_28 = hw.constant 0 : i32
    %f0_lane3_row_base = sv.reg : !hw.inout<i32> 
    %51 = sv.read_inout %f0_lane3_row_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_row_base, %720 : i32
    }
    %52 = comb.mux %16, %c0_i32_6, %51 : i32
    %c0_i4_29 = hw.constant 0 : i4
    %f0_w0_state = sv.reg : !hw.inout<i4> 
    %53 = sv.read_inout %f0_w0_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %721 : i4
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %54 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %722 : i1
    }
    %c0_i32_30 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %55 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %723 : i32
    }
    %56 = comb.mux %16, %c0_i32_30, %55 : i32
    %c0_i4_31 = hw.constant 0 : i4
    %57 = comb.icmp eq %53, %c0_i4_31 : i4
    %58 = comb.and %19, %57 : i1
    %59 = comb.icmp eq %37, %c-4_i3 : i3
    %c0_i2_32 = hw.constant 0 : i2
    %60 = comb.concat %c0_i2_32, %37 : i2, i3
    %c2_i5 = hw.constant 2 : i5
    %61 = comb.shl %60, %c2_i5 : i5
    %false_33 = hw.constant false
    %62 = comb.concat %false_33, %31 : i1, i4
    %63 = comb.icmp uge %61, %62 : i5
    %64 = comb.and %33, %63 : i1
    %65 = comb.or %59, %64 : i1
    %c1_i3 = hw.constant 1 : i3
    %66 = comb.icmp eq %65, %false : i1
    %67 = comb.and %58, %66 : i1
    %68 = comb.and %false, %true : i1
    %69 = comb.and %58, %65 : i1
    %70 = comb.and %69, %68 : i1
    %71 = comb.icmp eq %false, %false : i1
    %72 = comb.and %58, %65 : i1
    %73 = comb.and %72, %71 : i1
    %74 = comb.add %37, %c1_i3 : i3
    %75 = comb.mux %67, %74, %37 : i3
    %c0_i3_34 = hw.constant 0 : i3
    %76 = comb.mux %16, %c0_i3_34, %75 : i3
    %77 = comb.add %39, %34 : i32
    %78 = comb.mux %67, %77, %40 : i32
    %c1_i2_35 = hw.constant 1 : i2
    %c0_i2_36 = hw.constant 0 : i2
    %c1_i2_37 = hw.constant 1 : i2
    %c-2_i2_38 = hw.constant -2 : i2
    %79 = comb.extract %37 from 0 : (i3) -> i1
    %80 = comb.mux %79, %c0_i2_36, %c1_i2_35 : i2
    %81 = comb.mux %79, %c-2_i2_38, %c1_i2_37 : i2
    %82 = comb.extract %37 from 1 : (i3) -> i1
    %83 = comb.mux %82, %81, %80 : i2
    %c0_i2_39 = hw.constant 0 : i2
    %84 = comb.xor %c0_i2_39, %83 : i2
    %85 = comb.extract %37 from 0 : (i3) -> i2
    %86 = comb.concat %85, %84 : i2, i2
    %87 = comb.icmp ult %86, %31 : i4
    %88 = comb.mux %87, %86, %31 : i4
    %c0_i28 = hw.constant 0 : i28
    %89 = comb.concat %c0_i28, %88 : i28, i4
    %90 = comb.extract %84 from 0 : (i2) -> i1
    %91 = comb.mux %90, %28, %c0_i32_14 : i32
    %92 = comb.mux %90, %36, %35 : i32
    %93 = comb.extract %84 from 1 : (i2) -> i1
    %94 = comb.mux %93, %92, %91 : i32
    %95 = comb.add %39, %94 : i32
    %96 = comb.add %95, %89 : i32
    %c0_i32_40 = hw.constant 0 : i32
    %c1_i32_41 = hw.constant 1 : i32
    %97 = comb.mux %87, %c1_i32_41, %c0_i32_40 : i32
    %98 = comb.add %28, %97 : i32
    %99 = comb.add %96, %98 : i32
    %c0_i32_42 = hw.constant 0 : i32
    %100 = comb.icmp ne %98, %c0_i32_42 : i32
    %101 = comb.and %67, %100 : i1
    %c1_i4 = hw.constant 1 : i4
    %102 = comb.mux %101, %c1_i4, %53 : i4
    %103 = comb.mux %73, %true, %54 : i1
    %104 = comb.mux %16, %false, %103 : i1
    %c0_i32_43 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %105 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %724 : i32
    }
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %106 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %725 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %107 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %726 : i32
    }
    %c0_i32_46 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %108 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %727 : i32
    }
    %c0_i32_47 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %109 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %728 : i32
    }
    %c0_i32_48 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %110 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %729 : i32
    }
    %c0_i32_49 = hw.constant 0 : i32
    %f0_w0_sreg6 = sv.reg : !hw.inout<i32> 
    %111 = sv.read_inout %f0_w0_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg6, %730 : i32
    }
    %112 = comb.mux %101, %96, %106 : i32
    %113 = comb.mux %101, %99, %105 : i32
    %114 = comb.mux %101, %8, %107 : i32
    %115 = comb.mux %101, %9, %108 : i32
    %c0_i32_50 = hw.constant 0 : i32
    %c0_i32_51 = hw.constant 0 : i32
    %c1_i32_52 = hw.constant 1 : i32
    %c0_i32_53 = hw.constant 0 : i32
    %c1_i32_54 = hw.constant 1 : i32
    %116 = comb.icmp slt %109, %105 : i32
    %117 = comb.add %109, %c1_i32_52 : i32
    %118 = comb.icmp slt %111, %109 : i32
    %c0_i31 = hw.constant 0 : i31
    %119 = comb.concat %c0_i31, %118 : i31, i1
    %120 = comb.icmp ne %119, %c0_i32_53 : i32
    %121 = comb.add %111, %106 : i32
    %122 = comb.add %110, %121 : i32
    %123 = comb.add %111, %c1_i32_54 : i32
    %124 = comb.add %108, %110 : i32
    %c1_i4_55 = hw.constant 1 : i4
    %125 = comb.icmp eq %53, %c1_i4_55 : i4
    %126 = comb.and %0, %125 : i1
    %c2_i4 = hw.constant 2 : i4
    %127 = comb.mux %126, %c2_i4, %102 : i4
    %128 = comb.mux %126, %107, %112 : i32
    %129 = comb.mux %126, %108, %114 : i32
    %130 = comb.mux %126, %c0_i32_50, %115 : i32
    %131 = comb.mux %126, %106, %109 : i32
    %c2_i4_56 = hw.constant 2 : i4
    %132 = comb.icmp eq %53, %c2_i4_56 : i4
    %133 = comb.and %0, %132 : i1
    %134 = comb.and %133, %116 : i1
    %c3_i4 = hw.constant 3 : i4
    %135 = comb.mux %134, %c3_i4, %127 : i4
    %136 = comb.mux %134, %106, %128 : i32
    %137 = comb.mux %134, %107, %129 : i32
    %138 = comb.mux %134, %108, %130 : i32
    %139 = comb.mux %134, %109, %131 : i32
    %140 = comb.icmp eq %116, %false : i1
    %141 = comb.and %133, %140 : i1
    %c5_i4 = hw.constant 5 : i4
    %142 = comb.mux %141, %c5_i4, %135 : i4
    %143 = comb.mux %141, %106, %136 : i32
    %144 = comb.mux %141, %107, %137 : i32
    %145 = comb.mux %141, %108, %138 : i32
    %146 = comb.mux %141, %109, %139 : i32
    %c3_i4_57 = hw.constant 3 : i4
    %147 = comb.icmp eq %53, %c3_i4_57 : i4
    %148 = comb.and %0, %147 : i1
    %c6_i4 = hw.constant 6 : i4
    %149 = comb.mux %148, %c6_i4, %142 : i4
    %150 = comb.mux %148, %106, %143 : i32
    %151 = comb.mux %148, %107, %144 : i32
    %152 = comb.mux %148, %108, %145 : i32
    %153 = comb.mux %148, %109, %146 : i32
    %154 = comb.mux %148, %107, %110 : i32
    %155 = comb.mux %148, %c0_i32_51, %111 : i32
    %c4_i4 = hw.constant 4 : i4
    %156 = comb.icmp eq %53, %c4_i4 : i4
    %157 = comb.and %0, %156 : i1
    %c2_i4_58 = hw.constant 2 : i4
    %158 = comb.mux %157, %c2_i4_58, %149 : i4
    %159 = comb.mux %157, %106, %150 : i32
    %160 = comb.mux %157, %107, %151 : i32
    %161 = comb.mux %157, %108, %152 : i32
    %162 = comb.mux %157, %117, %153 : i32
    %c5_i4_59 = hw.constant 5 : i4
    %163 = comb.icmp eq %53, %c5_i4_59 : i4
    %164 = comb.and %0, %163 : i1
    %c0_i4_60 = hw.constant 0 : i4
    %165 = comb.mux %164, %c0_i4_60, %158 : i4
    %166 = comb.add %55, %108 : i32
    %167 = comb.mux %164, %166, %56 : i32
    %c6_i4_61 = hw.constant 6 : i4
    %168 = comb.icmp eq %53, %c6_i4_61 : i4
    %169 = comb.and %0, %168 : i1
    %170 = comb.and %169, %120 : i1
    %c7_i4 = hw.constant 7 : i4
    %171 = comb.mux %170, %c7_i4, %165 : i4
    %172 = comb.mux %170, %106, %159 : i32
    %173 = comb.mux %170, %107, %160 : i32
    %174 = comb.mux %170, %108, %161 : i32
    %175 = comb.mux %170, %109, %162 : i32
    %176 = comb.mux %170, %110, %154 : i32
    %177 = comb.mux %170, %111, %155 : i32
    %178 = comb.icmp eq %120, %false : i1
    %179 = comb.and %169, %178 : i1
    %c-7_i4 = hw.constant -7 : i4
    %180 = comb.mux %179, %c-7_i4, %171 : i4
    %181 = comb.mux %179, %106, %172 : i32
    %182 = comb.mux %179, %107, %173 : i32
    %183 = comb.mux %179, %108, %174 : i32
    %184 = comb.mux %179, %109, %175 : i32
    %185 = comb.mux %179, %110, %176 : i32
    %186 = comb.mux %179, %111, %177 : i32
    %c7_i4_62 = hw.constant 7 : i4
    %187 = comb.icmp eq %53, %c7_i4_62 : i4
    %188 = comb.and %0, %187 : i1
    %c-8_i4 = hw.constant -8 : i4
    %189 = comb.mux %188, %c-8_i4, %180 : i4
    %190 = comb.mux %188, %106, %181 : i32
    %191 = comb.mux %188, %107, %182 : i32
    %192 = comb.mux %188, %108, %183 : i32
    %193 = comb.mux %188, %109, %184 : i32
    %194 = comb.mux %188, %122, %185 : i32
    %195 = comb.mux %188, %111, %186 : i32
    %c-8_i4_63 = hw.constant -8 : i4
    %196 = comb.icmp eq %53, %c-8_i4_63 : i4
    %197 = comb.and %0, %196 : i1
    %c6_i4_64 = hw.constant 6 : i4
    %198 = comb.mux %197, %c6_i4_64, %189 : i4
    %199 = comb.mux %197, %106, %190 : i32
    %200 = comb.mux %197, %107, %191 : i32
    %201 = comb.mux %197, %108, %192 : i32
    %202 = comb.mux %197, %109, %193 : i32
    %203 = comb.mux %197, %110, %194 : i32
    %204 = comb.mux %197, %123, %195 : i32
    %c-7_i4_65 = hw.constant -7 : i4
    %205 = comb.icmp eq %53, %c-7_i4_65 : i4
    %206 = comb.and %0, %205 : i1
    %c4_i4_66 = hw.constant 4 : i4
    %207 = comb.mux %206, %c4_i4_66, %198 : i4
    %208 = comb.mux %206, %106, %199 : i32
    %209 = comb.mux %206, %107, %200 : i32
    %210 = comb.mux %206, %124, %201 : i32
    %211 = comb.mux %206, %109, %202 : i32
    %c0_i4_67 = hw.constant 0 : i4
    %f0_w1_state = sv.reg : !hw.inout<i4> 
    %212 = sv.read_inout %f0_w1_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %731 : i4
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %213 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %732 : i1
    }
    %c0_i32_68 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %214 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %733 : i32
    }
    %215 = comb.mux %16, %c0_i32_68, %214 : i32
    %c0_i4_69 = hw.constant 0 : i4
    %216 = comb.icmp eq %212, %c0_i4_69 : i4
    %217 = comb.and %19, %216 : i1
    %218 = comb.icmp eq %41, %c-4_i3_19 : i3
    %c0_i2_70 = hw.constant 0 : i2
    %219 = comb.concat %c0_i2_70, %41 : i2, i3
    %c2_i5_71 = hw.constant 2 : i5
    %220 = comb.shl %219, %c2_i5_71 : i5
    %false_72 = hw.constant false
    %221 = comb.concat %false_72, %31 : i1, i4
    %222 = comb.icmp uge %220, %221 : i5
    %223 = comb.and %33, %222 : i1
    %224 = comb.or %218, %223 : i1
    %c1_i3_73 = hw.constant 1 : i3
    %225 = comb.icmp eq %224, %false : i1
    %226 = comb.and %217, %225 : i1
    %227 = comb.and %false, %true : i1
    %228 = comb.and %217, %224 : i1
    %229 = comb.and %228, %227 : i1
    %230 = comb.icmp eq %false, %false : i1
    %231 = comb.and %217, %224 : i1
    %232 = comb.and %231, %230 : i1
    %233 = comb.add %41, %c1_i3_73 : i3
    %234 = comb.mux %226, %233, %41 : i3
    %c0_i3_74 = hw.constant 0 : i3
    %235 = comb.mux %16, %c0_i3_74, %234 : i3
    %236 = comb.add %43, %34 : i32
    %237 = comb.mux %226, %236, %44 : i32
    %c1_i2_75 = hw.constant 1 : i2
    %c0_i2_76 = hw.constant 0 : i2
    %c1_i2_77 = hw.constant 1 : i2
    %c-2_i2_78 = hw.constant -2 : i2
    %238 = comb.extract %41 from 0 : (i3) -> i1
    %239 = comb.mux %238, %c0_i2_76, %c1_i2_75 : i2
    %240 = comb.mux %238, %c-2_i2_78, %c1_i2_77 : i2
    %241 = comb.extract %41 from 1 : (i3) -> i1
    %242 = comb.mux %241, %240, %239 : i2
    %c1_i2_79 = hw.constant 1 : i2
    %243 = comb.xor %c1_i2_79, %242 : i2
    %244 = comb.extract %41 from 0 : (i3) -> i2
    %245 = comb.concat %244, %243 : i2, i2
    %246 = comb.icmp ult %245, %31 : i4
    %247 = comb.mux %246, %245, %31 : i4
    %c0_i28_80 = hw.constant 0 : i28
    %248 = comb.concat %c0_i28_80, %247 : i28, i4
    %249 = comb.extract %243 from 0 : (i2) -> i1
    %250 = comb.mux %249, %28, %c0_i32_14 : i32
    %251 = comb.mux %249, %36, %35 : i32
    %252 = comb.extract %243 from 1 : (i2) -> i1
    %253 = comb.mux %252, %251, %250 : i32
    %254 = comb.add %43, %253 : i32
    %255 = comb.add %254, %248 : i32
    %c0_i32_81 = hw.constant 0 : i32
    %c1_i32_82 = hw.constant 1 : i32
    %256 = comb.mux %246, %c1_i32_82, %c0_i32_81 : i32
    %257 = comb.add %28, %256 : i32
    %258 = comb.add %255, %257 : i32
    %c0_i32_83 = hw.constant 0 : i32
    %259 = comb.icmp ne %257, %c0_i32_83 : i32
    %260 = comb.and %226, %259 : i1
    %c1_i4_84 = hw.constant 1 : i4
    %261 = comb.mux %260, %c1_i4_84, %212 : i4
    %262 = comb.mux %232, %true, %213 : i1
    %263 = comb.mux %16, %false, %262 : i1
    %c0_i32_85 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %264 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %734 : i32
    }
    %c0_i32_86 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %265 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %735 : i32
    }
    %c0_i32_87 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %266 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %736 : i32
    }
    %c0_i32_88 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %267 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %737 : i32
    }
    %c0_i32_89 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %268 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %738 : i32
    }
    %c0_i32_90 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %269 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %739 : i32
    }
    %c0_i32_91 = hw.constant 0 : i32
    %f0_w1_sreg6 = sv.reg : !hw.inout<i32> 
    %270 = sv.read_inout %f0_w1_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg6, %740 : i32
    }
    %271 = comb.mux %260, %255, %265 : i32
    %272 = comb.mux %260, %258, %264 : i32
    %273 = comb.mux %260, %8, %266 : i32
    %274 = comb.mux %260, %9, %267 : i32
    %c0_i32_92 = hw.constant 0 : i32
    %c0_i32_93 = hw.constant 0 : i32
    %c1_i32_94 = hw.constant 1 : i32
    %c0_i32_95 = hw.constant 0 : i32
    %c1_i32_96 = hw.constant 1 : i32
    %275 = comb.icmp slt %268, %264 : i32
    %276 = comb.add %268, %c1_i32_94 : i32
    %277 = comb.icmp slt %270, %268 : i32
    %c0_i31_97 = hw.constant 0 : i31
    %278 = comb.concat %c0_i31_97, %277 : i31, i1
    %279 = comb.icmp ne %278, %c0_i32_95 : i32
    %280 = comb.add %270, %265 : i32
    %281 = comb.add %269, %280 : i32
    %282 = comb.add %270, %c1_i32_96 : i32
    %283 = comb.add %267, %269 : i32
    %c1_i4_98 = hw.constant 1 : i4
    %284 = comb.icmp eq %212, %c1_i4_98 : i4
    %285 = comb.and %0, %284 : i1
    %c2_i4_99 = hw.constant 2 : i4
    %286 = comb.mux %285, %c2_i4_99, %261 : i4
    %287 = comb.mux %285, %266, %271 : i32
    %288 = comb.mux %285, %267, %273 : i32
    %289 = comb.mux %285, %c0_i32_92, %274 : i32
    %290 = comb.mux %285, %265, %268 : i32
    %c2_i4_100 = hw.constant 2 : i4
    %291 = comb.icmp eq %212, %c2_i4_100 : i4
    %292 = comb.and %0, %291 : i1
    %293 = comb.and %292, %275 : i1
    %c3_i4_101 = hw.constant 3 : i4
    %294 = comb.mux %293, %c3_i4_101, %286 : i4
    %295 = comb.mux %293, %265, %287 : i32
    %296 = comb.mux %293, %266, %288 : i32
    %297 = comb.mux %293, %267, %289 : i32
    %298 = comb.mux %293, %268, %290 : i32
    %299 = comb.icmp eq %275, %false : i1
    %300 = comb.and %292, %299 : i1
    %c5_i4_102 = hw.constant 5 : i4
    %301 = comb.mux %300, %c5_i4_102, %294 : i4
    %302 = comb.mux %300, %265, %295 : i32
    %303 = comb.mux %300, %266, %296 : i32
    %304 = comb.mux %300, %267, %297 : i32
    %305 = comb.mux %300, %268, %298 : i32
    %c3_i4_103 = hw.constant 3 : i4
    %306 = comb.icmp eq %212, %c3_i4_103 : i4
    %307 = comb.and %0, %306 : i1
    %c6_i4_104 = hw.constant 6 : i4
    %308 = comb.mux %307, %c6_i4_104, %301 : i4
    %309 = comb.mux %307, %265, %302 : i32
    %310 = comb.mux %307, %266, %303 : i32
    %311 = comb.mux %307, %267, %304 : i32
    %312 = comb.mux %307, %268, %305 : i32
    %313 = comb.mux %307, %266, %269 : i32
    %314 = comb.mux %307, %c0_i32_93, %270 : i32
    %c4_i4_105 = hw.constant 4 : i4
    %315 = comb.icmp eq %212, %c4_i4_105 : i4
    %316 = comb.and %0, %315 : i1
    %c2_i4_106 = hw.constant 2 : i4
    %317 = comb.mux %316, %c2_i4_106, %308 : i4
    %318 = comb.mux %316, %265, %309 : i32
    %319 = comb.mux %316, %266, %310 : i32
    %320 = comb.mux %316, %267, %311 : i32
    %321 = comb.mux %316, %276, %312 : i32
    %c5_i4_107 = hw.constant 5 : i4
    %322 = comb.icmp eq %212, %c5_i4_107 : i4
    %323 = comb.and %0, %322 : i1
    %c0_i4_108 = hw.constant 0 : i4
    %324 = comb.mux %323, %c0_i4_108, %317 : i4
    %325 = comb.add %214, %267 : i32
    %326 = comb.mux %323, %325, %215 : i32
    %c6_i4_109 = hw.constant 6 : i4
    %327 = comb.icmp eq %212, %c6_i4_109 : i4
    %328 = comb.and %0, %327 : i1
    %329 = comb.and %328, %279 : i1
    %c7_i4_110 = hw.constant 7 : i4
    %330 = comb.mux %329, %c7_i4_110, %324 : i4
    %331 = comb.mux %329, %265, %318 : i32
    %332 = comb.mux %329, %266, %319 : i32
    %333 = comb.mux %329, %267, %320 : i32
    %334 = comb.mux %329, %268, %321 : i32
    %335 = comb.mux %329, %269, %313 : i32
    %336 = comb.mux %329, %270, %314 : i32
    %337 = comb.icmp eq %279, %false : i1
    %338 = comb.and %328, %337 : i1
    %c-7_i4_111 = hw.constant -7 : i4
    %339 = comb.mux %338, %c-7_i4_111, %330 : i4
    %340 = comb.mux %338, %265, %331 : i32
    %341 = comb.mux %338, %266, %332 : i32
    %342 = comb.mux %338, %267, %333 : i32
    %343 = comb.mux %338, %268, %334 : i32
    %344 = comb.mux %338, %269, %335 : i32
    %345 = comb.mux %338, %270, %336 : i32
    %c7_i4_112 = hw.constant 7 : i4
    %346 = comb.icmp eq %212, %c7_i4_112 : i4
    %347 = comb.and %0, %346 : i1
    %c-8_i4_113 = hw.constant -8 : i4
    %348 = comb.mux %347, %c-8_i4_113, %339 : i4
    %349 = comb.mux %347, %265, %340 : i32
    %350 = comb.mux %347, %266, %341 : i32
    %351 = comb.mux %347, %267, %342 : i32
    %352 = comb.mux %347, %268, %343 : i32
    %353 = comb.mux %347, %281, %344 : i32
    %354 = comb.mux %347, %270, %345 : i32
    %c-8_i4_114 = hw.constant -8 : i4
    %355 = comb.icmp eq %212, %c-8_i4_114 : i4
    %356 = comb.and %0, %355 : i1
    %c6_i4_115 = hw.constant 6 : i4
    %357 = comb.mux %356, %c6_i4_115, %348 : i4
    %358 = comb.mux %356, %265, %349 : i32
    %359 = comb.mux %356, %266, %350 : i32
    %360 = comb.mux %356, %267, %351 : i32
    %361 = comb.mux %356, %268, %352 : i32
    %362 = comb.mux %356, %269, %353 : i32
    %363 = comb.mux %356, %282, %354 : i32
    %c-7_i4_116 = hw.constant -7 : i4
    %364 = comb.icmp eq %212, %c-7_i4_116 : i4
    %365 = comb.and %0, %364 : i1
    %c4_i4_117 = hw.constant 4 : i4
    %366 = comb.mux %365, %c4_i4_117, %357 : i4
    %367 = comb.mux %365, %265, %358 : i32
    %368 = comb.mux %365, %266, %359 : i32
    %369 = comb.mux %365, %283, %360 : i32
    %370 = comb.mux %365, %268, %361 : i32
    %c0_i4_118 = hw.constant 0 : i4
    %f0_w2_state = sv.reg : !hw.inout<i4> 
    %371 = sv.read_inout %f0_w2_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_state, %741 : i4
    }
    %f0_w2_done = sv.reg : !hw.inout<i1> 
    %372 = sv.read_inout %f0_w2_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_done, %742 : i1
    }
    %c0_i32_119 = hw.constant 0 : i32
    %f0_w2_res = sv.reg : !hw.inout<i32> 
    %373 = sv.read_inout %f0_w2_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_res, %743 : i32
    }
    %374 = comb.mux %16, %c0_i32_119, %373 : i32
    %c0_i4_120 = hw.constant 0 : i4
    %375 = comb.icmp eq %371, %c0_i4_120 : i4
    %376 = comb.and %19, %375 : i1
    %377 = comb.icmp eq %45, %c-4_i3_23 : i3
    %c0_i2_121 = hw.constant 0 : i2
    %378 = comb.concat %c0_i2_121, %45 : i2, i3
    %c2_i5_122 = hw.constant 2 : i5
    %379 = comb.shl %378, %c2_i5_122 : i5
    %false_123 = hw.constant false
    %380 = comb.concat %false_123, %31 : i1, i4
    %381 = comb.icmp uge %379, %380 : i5
    %382 = comb.and %33, %381 : i1
    %383 = comb.or %377, %382 : i1
    %c1_i3_124 = hw.constant 1 : i3
    %384 = comb.icmp eq %383, %false : i1
    %385 = comb.and %376, %384 : i1
    %386 = comb.and %false, %true : i1
    %387 = comb.and %376, %383 : i1
    %388 = comb.and %387, %386 : i1
    %389 = comb.icmp eq %false, %false : i1
    %390 = comb.and %376, %383 : i1
    %391 = comb.and %390, %389 : i1
    %392 = comb.add %45, %c1_i3_124 : i3
    %393 = comb.mux %385, %392, %45 : i3
    %c0_i3_125 = hw.constant 0 : i3
    %394 = comb.mux %16, %c0_i3_125, %393 : i3
    %395 = comb.add %47, %34 : i32
    %396 = comb.mux %385, %395, %48 : i32
    %c1_i2_126 = hw.constant 1 : i2
    %c0_i2_127 = hw.constant 0 : i2
    %c1_i2_128 = hw.constant 1 : i2
    %c-2_i2_129 = hw.constant -2 : i2
    %397 = comb.extract %45 from 0 : (i3) -> i1
    %398 = comb.mux %397, %c0_i2_127, %c1_i2_126 : i2
    %399 = comb.mux %397, %c-2_i2_129, %c1_i2_128 : i2
    %400 = comb.extract %45 from 1 : (i3) -> i1
    %401 = comb.mux %400, %399, %398 : i2
    %c-2_i2_130 = hw.constant -2 : i2
    %402 = comb.xor %c-2_i2_130, %401 : i2
    %403 = comb.extract %45 from 0 : (i3) -> i2
    %404 = comb.concat %403, %402 : i2, i2
    %405 = comb.icmp ult %404, %31 : i4
    %406 = comb.mux %405, %404, %31 : i4
    %c0_i28_131 = hw.constant 0 : i28
    %407 = comb.concat %c0_i28_131, %406 : i28, i4
    %408 = comb.extract %402 from 0 : (i2) -> i1
    %409 = comb.mux %408, %28, %c0_i32_14 : i32
    %410 = comb.mux %408, %36, %35 : i32
    %411 = comb.extract %402 from 1 : (i2) -> i1
    %412 = comb.mux %411, %410, %409 : i32
    %413 = comb.add %47, %412 : i32
    %414 = comb.add %413, %407 : i32
    %c0_i32_132 = hw.constant 0 : i32
    %c1_i32_133 = hw.constant 1 : i32
    %415 = comb.mux %405, %c1_i32_133, %c0_i32_132 : i32
    %416 = comb.add %28, %415 : i32
    %417 = comb.add %414, %416 : i32
    %c0_i32_134 = hw.constant 0 : i32
    %418 = comb.icmp ne %416, %c0_i32_134 : i32
    %419 = comb.and %385, %418 : i1
    %c1_i4_135 = hw.constant 1 : i4
    %420 = comb.mux %419, %c1_i4_135, %371 : i4
    %421 = comb.mux %391, %true, %372 : i1
    %422 = comb.mux %16, %false, %421 : i1
    %c0_i32_136 = hw.constant 0 : i32
    %f0_w2_sreg0 = sv.reg : !hw.inout<i32> 
    %423 = sv.read_inout %f0_w2_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg0, %744 : i32
    }
    %c0_i32_137 = hw.constant 0 : i32
    %f0_w2_sreg1 = sv.reg : !hw.inout<i32> 
    %424 = sv.read_inout %f0_w2_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg1, %745 : i32
    }
    %c0_i32_138 = hw.constant 0 : i32
    %f0_w2_sreg2 = sv.reg : !hw.inout<i32> 
    %425 = sv.read_inout %f0_w2_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg2, %746 : i32
    }
    %c0_i32_139 = hw.constant 0 : i32
    %f0_w2_sreg3 = sv.reg : !hw.inout<i32> 
    %426 = sv.read_inout %f0_w2_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg3, %747 : i32
    }
    %c0_i32_140 = hw.constant 0 : i32
    %f0_w2_sreg4 = sv.reg : !hw.inout<i32> 
    %427 = sv.read_inout %f0_w2_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg4, %748 : i32
    }
    %c0_i32_141 = hw.constant 0 : i32
    %f0_w2_sreg5 = sv.reg : !hw.inout<i32> 
    %428 = sv.read_inout %f0_w2_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg5, %749 : i32
    }
    %c0_i32_142 = hw.constant 0 : i32
    %f0_w2_sreg6 = sv.reg : !hw.inout<i32> 
    %429 = sv.read_inout %f0_w2_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg6, %750 : i32
    }
    %430 = comb.mux %419, %414, %424 : i32
    %431 = comb.mux %419, %417, %423 : i32
    %432 = comb.mux %419, %8, %425 : i32
    %433 = comb.mux %419, %9, %426 : i32
    %c0_i32_143 = hw.constant 0 : i32
    %c0_i32_144 = hw.constant 0 : i32
    %c1_i32_145 = hw.constant 1 : i32
    %c0_i32_146 = hw.constant 0 : i32
    %c1_i32_147 = hw.constant 1 : i32
    %434 = comb.icmp slt %427, %423 : i32
    %435 = comb.add %427, %c1_i32_145 : i32
    %436 = comb.icmp slt %429, %427 : i32
    %c0_i31_148 = hw.constant 0 : i31
    %437 = comb.concat %c0_i31_148, %436 : i31, i1
    %438 = comb.icmp ne %437, %c0_i32_146 : i32
    %439 = comb.add %429, %424 : i32
    %440 = comb.add %428, %439 : i32
    %441 = comb.add %429, %c1_i32_147 : i32
    %442 = comb.add %426, %428 : i32
    %c1_i4_149 = hw.constant 1 : i4
    %443 = comb.icmp eq %371, %c1_i4_149 : i4
    %444 = comb.and %0, %443 : i1
    %c2_i4_150 = hw.constant 2 : i4
    %445 = comb.mux %444, %c2_i4_150, %420 : i4
    %446 = comb.mux %444, %425, %430 : i32
    %447 = comb.mux %444, %426, %432 : i32
    %448 = comb.mux %444, %c0_i32_143, %433 : i32
    %449 = comb.mux %444, %424, %427 : i32
    %c2_i4_151 = hw.constant 2 : i4
    %450 = comb.icmp eq %371, %c2_i4_151 : i4
    %451 = comb.and %0, %450 : i1
    %452 = comb.and %451, %434 : i1
    %c3_i4_152 = hw.constant 3 : i4
    %453 = comb.mux %452, %c3_i4_152, %445 : i4
    %454 = comb.mux %452, %424, %446 : i32
    %455 = comb.mux %452, %425, %447 : i32
    %456 = comb.mux %452, %426, %448 : i32
    %457 = comb.mux %452, %427, %449 : i32
    %458 = comb.icmp eq %434, %false : i1
    %459 = comb.and %451, %458 : i1
    %c5_i4_153 = hw.constant 5 : i4
    %460 = comb.mux %459, %c5_i4_153, %453 : i4
    %461 = comb.mux %459, %424, %454 : i32
    %462 = comb.mux %459, %425, %455 : i32
    %463 = comb.mux %459, %426, %456 : i32
    %464 = comb.mux %459, %427, %457 : i32
    %c3_i4_154 = hw.constant 3 : i4
    %465 = comb.icmp eq %371, %c3_i4_154 : i4
    %466 = comb.and %0, %465 : i1
    %c6_i4_155 = hw.constant 6 : i4
    %467 = comb.mux %466, %c6_i4_155, %460 : i4
    %468 = comb.mux %466, %424, %461 : i32
    %469 = comb.mux %466, %425, %462 : i32
    %470 = comb.mux %466, %426, %463 : i32
    %471 = comb.mux %466, %427, %464 : i32
    %472 = comb.mux %466, %425, %428 : i32
    %473 = comb.mux %466, %c0_i32_144, %429 : i32
    %c4_i4_156 = hw.constant 4 : i4
    %474 = comb.icmp eq %371, %c4_i4_156 : i4
    %475 = comb.and %0, %474 : i1
    %c2_i4_157 = hw.constant 2 : i4
    %476 = comb.mux %475, %c2_i4_157, %467 : i4
    %477 = comb.mux %475, %424, %468 : i32
    %478 = comb.mux %475, %425, %469 : i32
    %479 = comb.mux %475, %426, %470 : i32
    %480 = comb.mux %475, %435, %471 : i32
    %c5_i4_158 = hw.constant 5 : i4
    %481 = comb.icmp eq %371, %c5_i4_158 : i4
    %482 = comb.and %0, %481 : i1
    %c0_i4_159 = hw.constant 0 : i4
    %483 = comb.mux %482, %c0_i4_159, %476 : i4
    %484 = comb.add %373, %426 : i32
    %485 = comb.mux %482, %484, %374 : i32
    %c6_i4_160 = hw.constant 6 : i4
    %486 = comb.icmp eq %371, %c6_i4_160 : i4
    %487 = comb.and %0, %486 : i1
    %488 = comb.and %487, %438 : i1
    %c7_i4_161 = hw.constant 7 : i4
    %489 = comb.mux %488, %c7_i4_161, %483 : i4
    %490 = comb.mux %488, %424, %477 : i32
    %491 = comb.mux %488, %425, %478 : i32
    %492 = comb.mux %488, %426, %479 : i32
    %493 = comb.mux %488, %427, %480 : i32
    %494 = comb.mux %488, %428, %472 : i32
    %495 = comb.mux %488, %429, %473 : i32
    %496 = comb.icmp eq %438, %false : i1
    %497 = comb.and %487, %496 : i1
    %c-7_i4_162 = hw.constant -7 : i4
    %498 = comb.mux %497, %c-7_i4_162, %489 : i4
    %499 = comb.mux %497, %424, %490 : i32
    %500 = comb.mux %497, %425, %491 : i32
    %501 = comb.mux %497, %426, %492 : i32
    %502 = comb.mux %497, %427, %493 : i32
    %503 = comb.mux %497, %428, %494 : i32
    %504 = comb.mux %497, %429, %495 : i32
    %c7_i4_163 = hw.constant 7 : i4
    %505 = comb.icmp eq %371, %c7_i4_163 : i4
    %506 = comb.and %0, %505 : i1
    %c-8_i4_164 = hw.constant -8 : i4
    %507 = comb.mux %506, %c-8_i4_164, %498 : i4
    %508 = comb.mux %506, %424, %499 : i32
    %509 = comb.mux %506, %425, %500 : i32
    %510 = comb.mux %506, %426, %501 : i32
    %511 = comb.mux %506, %427, %502 : i32
    %512 = comb.mux %506, %440, %503 : i32
    %513 = comb.mux %506, %429, %504 : i32
    %c-8_i4_165 = hw.constant -8 : i4
    %514 = comb.icmp eq %371, %c-8_i4_165 : i4
    %515 = comb.and %0, %514 : i1
    %c6_i4_166 = hw.constant 6 : i4
    %516 = comb.mux %515, %c6_i4_166, %507 : i4
    %517 = comb.mux %515, %424, %508 : i32
    %518 = comb.mux %515, %425, %509 : i32
    %519 = comb.mux %515, %426, %510 : i32
    %520 = comb.mux %515, %427, %511 : i32
    %521 = comb.mux %515, %428, %512 : i32
    %522 = comb.mux %515, %441, %513 : i32
    %c-7_i4_167 = hw.constant -7 : i4
    %523 = comb.icmp eq %371, %c-7_i4_167 : i4
    %524 = comb.and %0, %523 : i1
    %c4_i4_168 = hw.constant 4 : i4
    %525 = comb.mux %524, %c4_i4_168, %516 : i4
    %526 = comb.mux %524, %424, %517 : i32
    %527 = comb.mux %524, %425, %518 : i32
    %528 = comb.mux %524, %442, %519 : i32
    %529 = comb.mux %524, %427, %520 : i32
    %c0_i4_169 = hw.constant 0 : i4
    %f0_w3_state = sv.reg : !hw.inout<i4> 
    %530 = sv.read_inout %f0_w3_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_state, %751 : i4
    }
    %f0_w3_done = sv.reg : !hw.inout<i1> 
    %531 = sv.read_inout %f0_w3_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_done, %752 : i1
    }
    %c0_i32_170 = hw.constant 0 : i32
    %f0_w3_res = sv.reg : !hw.inout<i32> 
    %532 = sv.read_inout %f0_w3_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_res, %753 : i32
    }
    %533 = comb.mux %16, %c0_i32_170, %532 : i32
    %c0_i4_171 = hw.constant 0 : i4
    %534 = comb.icmp eq %530, %c0_i4_171 : i4
    %535 = comb.and %19, %534 : i1
    %536 = comb.icmp eq %49, %c-4_i3_27 : i3
    %c0_i2_172 = hw.constant 0 : i2
    %537 = comb.concat %c0_i2_172, %49 : i2, i3
    %c2_i5_173 = hw.constant 2 : i5
    %538 = comb.shl %537, %c2_i5_173 : i5
    %false_174 = hw.constant false
    %539 = comb.concat %false_174, %31 : i1, i4
    %540 = comb.icmp uge %538, %539 : i5
    %541 = comb.and %33, %540 : i1
    %542 = comb.or %536, %541 : i1
    %c1_i3_175 = hw.constant 1 : i3
    %543 = comb.icmp eq %542, %false : i1
    %544 = comb.and %535, %543 : i1
    %545 = comb.and %false, %true : i1
    %546 = comb.and %535, %542 : i1
    %547 = comb.and %546, %545 : i1
    %548 = comb.icmp eq %false, %false : i1
    %549 = comb.and %535, %542 : i1
    %550 = comb.and %549, %548 : i1
    %551 = comb.add %49, %c1_i3_175 : i3
    %552 = comb.mux %544, %551, %49 : i3
    %c0_i3_176 = hw.constant 0 : i3
    %553 = comb.mux %16, %c0_i3_176, %552 : i3
    %554 = comb.add %51, %34 : i32
    %555 = comb.mux %544, %554, %52 : i32
    %c1_i2_177 = hw.constant 1 : i2
    %c0_i2_178 = hw.constant 0 : i2
    %c1_i2_179 = hw.constant 1 : i2
    %c-2_i2_180 = hw.constant -2 : i2
    %556 = comb.extract %49 from 0 : (i3) -> i1
    %557 = comb.mux %556, %c0_i2_178, %c1_i2_177 : i2
    %558 = comb.mux %556, %c-2_i2_180, %c1_i2_179 : i2
    %559 = comb.extract %49 from 1 : (i3) -> i1
    %560 = comb.mux %559, %558, %557 : i2
    %c-1_i2 = hw.constant -1 : i2
    %561 = comb.xor %c-1_i2, %560 : i2
    %562 = comb.extract %49 from 0 : (i3) -> i2
    %563 = comb.concat %562, %561 : i2, i2
    %564 = comb.icmp ult %563, %31 : i4
    %565 = comb.mux %564, %563, %31 : i4
    %c0_i28_181 = hw.constant 0 : i28
    %566 = comb.concat %c0_i28_181, %565 : i28, i4
    %567 = comb.extract %561 from 0 : (i2) -> i1
    %568 = comb.mux %567, %28, %c0_i32_14 : i32
    %569 = comb.mux %567, %36, %35 : i32
    %570 = comb.extract %561 from 1 : (i2) -> i1
    %571 = comb.mux %570, %569, %568 : i32
    %572 = comb.add %51, %571 : i32
    %573 = comb.add %572, %566 : i32
    %c0_i32_182 = hw.constant 0 : i32
    %c1_i32_183 = hw.constant 1 : i32
    %574 = comb.mux %564, %c1_i32_183, %c0_i32_182 : i32
    %575 = comb.add %28, %574 : i32
    %576 = comb.add %573, %575 : i32
    %c0_i32_184 = hw.constant 0 : i32
    %577 = comb.icmp ne %575, %c0_i32_184 : i32
    %578 = comb.and %544, %577 : i1
    %c1_i4_185 = hw.constant 1 : i4
    %579 = comb.mux %578, %c1_i4_185, %530 : i4
    %580 = comb.mux %550, %true, %531 : i1
    %581 = comb.mux %16, %false, %580 : i1
    %c0_i32_186 = hw.constant 0 : i32
    %f0_w3_sreg0 = sv.reg : !hw.inout<i32> 
    %582 = sv.read_inout %f0_w3_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg0, %754 : i32
    }
    %c0_i32_187 = hw.constant 0 : i32
    %f0_w3_sreg1 = sv.reg : !hw.inout<i32> 
    %583 = sv.read_inout %f0_w3_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg1, %755 : i32
    }
    %c0_i32_188 = hw.constant 0 : i32
    %f0_w3_sreg2 = sv.reg : !hw.inout<i32> 
    %584 = sv.read_inout %f0_w3_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg2, %756 : i32
    }
    %c0_i32_189 = hw.constant 0 : i32
    %f0_w3_sreg3 = sv.reg : !hw.inout<i32> 
    %585 = sv.read_inout %f0_w3_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg3, %757 : i32
    }
    %c0_i32_190 = hw.constant 0 : i32
    %f0_w3_sreg4 = sv.reg : !hw.inout<i32> 
    %586 = sv.read_inout %f0_w3_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg4, %758 : i32
    }
    %c0_i32_191 = hw.constant 0 : i32
    %f0_w3_sreg5 = sv.reg : !hw.inout<i32> 
    %587 = sv.read_inout %f0_w3_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg5, %759 : i32
    }
    %c0_i32_192 = hw.constant 0 : i32
    %f0_w3_sreg6 = sv.reg : !hw.inout<i32> 
    %588 = sv.read_inout %f0_w3_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg6, %760 : i32
    }
    %589 = comb.mux %578, %573, %583 : i32
    %590 = comb.mux %578, %576, %582 : i32
    %591 = comb.mux %578, %8, %584 : i32
    %592 = comb.mux %578, %9, %585 : i32
    %c0_i32_193 = hw.constant 0 : i32
    %c0_i32_194 = hw.constant 0 : i32
    %c1_i32_195 = hw.constant 1 : i32
    %c0_i32_196 = hw.constant 0 : i32
    %c1_i32_197 = hw.constant 1 : i32
    %593 = comb.icmp slt %586, %582 : i32
    %594 = comb.add %586, %c1_i32_195 : i32
    %595 = comb.icmp slt %588, %586 : i32
    %c0_i31_198 = hw.constant 0 : i31
    %596 = comb.concat %c0_i31_198, %595 : i31, i1
    %597 = comb.icmp ne %596, %c0_i32_196 : i32
    %598 = comb.add %588, %583 : i32
    %599 = comb.add %587, %598 : i32
    %600 = comb.add %588, %c1_i32_197 : i32
    %601 = comb.add %585, %587 : i32
    %c1_i4_199 = hw.constant 1 : i4
    %602 = comb.icmp eq %530, %c1_i4_199 : i4
    %603 = comb.and %0, %602 : i1
    %c2_i4_200 = hw.constant 2 : i4
    %604 = comb.mux %603, %c2_i4_200, %579 : i4
    %605 = comb.mux %603, %584, %589 : i32
    %606 = comb.mux %603, %585, %591 : i32
    %607 = comb.mux %603, %c0_i32_193, %592 : i32
    %608 = comb.mux %603, %583, %586 : i32
    %c2_i4_201 = hw.constant 2 : i4
    %609 = comb.icmp eq %530, %c2_i4_201 : i4
    %610 = comb.and %0, %609 : i1
    %611 = comb.and %610, %593 : i1
    %c3_i4_202 = hw.constant 3 : i4
    %612 = comb.mux %611, %c3_i4_202, %604 : i4
    %613 = comb.mux %611, %583, %605 : i32
    %614 = comb.mux %611, %584, %606 : i32
    %615 = comb.mux %611, %585, %607 : i32
    %616 = comb.mux %611, %586, %608 : i32
    %617 = comb.icmp eq %593, %false : i1
    %618 = comb.and %610, %617 : i1
    %c5_i4_203 = hw.constant 5 : i4
    %619 = comb.mux %618, %c5_i4_203, %612 : i4
    %620 = comb.mux %618, %583, %613 : i32
    %621 = comb.mux %618, %584, %614 : i32
    %622 = comb.mux %618, %585, %615 : i32
    %623 = comb.mux %618, %586, %616 : i32
    %c3_i4_204 = hw.constant 3 : i4
    %624 = comb.icmp eq %530, %c3_i4_204 : i4
    %625 = comb.and %0, %624 : i1
    %c6_i4_205 = hw.constant 6 : i4
    %626 = comb.mux %625, %c6_i4_205, %619 : i4
    %627 = comb.mux %625, %583, %620 : i32
    %628 = comb.mux %625, %584, %621 : i32
    %629 = comb.mux %625, %585, %622 : i32
    %630 = comb.mux %625, %586, %623 : i32
    %631 = comb.mux %625, %584, %587 : i32
    %632 = comb.mux %625, %c0_i32_194, %588 : i32
    %c4_i4_206 = hw.constant 4 : i4
    %633 = comb.icmp eq %530, %c4_i4_206 : i4
    %634 = comb.and %0, %633 : i1
    %c2_i4_207 = hw.constant 2 : i4
    %635 = comb.mux %634, %c2_i4_207, %626 : i4
    %636 = comb.mux %634, %583, %627 : i32
    %637 = comb.mux %634, %584, %628 : i32
    %638 = comb.mux %634, %585, %629 : i32
    %639 = comb.mux %634, %594, %630 : i32
    %c5_i4_208 = hw.constant 5 : i4
    %640 = comb.icmp eq %530, %c5_i4_208 : i4
    %641 = comb.and %0, %640 : i1
    %c0_i4_209 = hw.constant 0 : i4
    %642 = comb.mux %641, %c0_i4_209, %635 : i4
    %643 = comb.add %532, %585 : i32
    %644 = comb.mux %641, %643, %533 : i32
    %c6_i4_210 = hw.constant 6 : i4
    %645 = comb.icmp eq %530, %c6_i4_210 : i4
    %646 = comb.and %0, %645 : i1
    %647 = comb.and %646, %597 : i1
    %c7_i4_211 = hw.constant 7 : i4
    %648 = comb.mux %647, %c7_i4_211, %642 : i4
    %649 = comb.mux %647, %583, %636 : i32
    %650 = comb.mux %647, %584, %637 : i32
    %651 = comb.mux %647, %585, %638 : i32
    %652 = comb.mux %647, %586, %639 : i32
    %653 = comb.mux %647, %587, %631 : i32
    %654 = comb.mux %647, %588, %632 : i32
    %655 = comb.icmp eq %597, %false : i1
    %656 = comb.and %646, %655 : i1
    %c-7_i4_212 = hw.constant -7 : i4
    %657 = comb.mux %656, %c-7_i4_212, %648 : i4
    %658 = comb.mux %656, %583, %649 : i32
    %659 = comb.mux %656, %584, %650 : i32
    %660 = comb.mux %656, %585, %651 : i32
    %661 = comb.mux %656, %586, %652 : i32
    %662 = comb.mux %656, %587, %653 : i32
    %663 = comb.mux %656, %588, %654 : i32
    %c7_i4_213 = hw.constant 7 : i4
    %664 = comb.icmp eq %530, %c7_i4_213 : i4
    %665 = comb.and %0, %664 : i1
    %c-8_i4_214 = hw.constant -8 : i4
    %666 = comb.mux %665, %c-8_i4_214, %657 : i4
    %667 = comb.mux %665, %583, %658 : i32
    %668 = comb.mux %665, %584, %659 : i32
    %669 = comb.mux %665, %585, %660 : i32
    %670 = comb.mux %665, %586, %661 : i32
    %671 = comb.mux %665, %599, %662 : i32
    %672 = comb.mux %665, %588, %663 : i32
    %c-8_i4_215 = hw.constant -8 : i4
    %673 = comb.icmp eq %530, %c-8_i4_215 : i4
    %674 = comb.and %0, %673 : i1
    %c6_i4_216 = hw.constant 6 : i4
    %675 = comb.mux %674, %c6_i4_216, %666 : i4
    %676 = comb.mux %674, %583, %667 : i32
    %677 = comb.mux %674, %584, %668 : i32
    %678 = comb.mux %674, %585, %669 : i32
    %679 = comb.mux %674, %586, %670 : i32
    %680 = comb.mux %674, %587, %671 : i32
    %681 = comb.mux %674, %600, %672 : i32
    %c-7_i4_217 = hw.constant -7 : i4
    %682 = comb.icmp eq %530, %c-7_i4_217 : i4
    %683 = comb.and %0, %682 : i1
    %c4_i4_218 = hw.constant 4 : i4
    %684 = comb.mux %683, %c4_i4_218, %675 : i4
    %685 = comb.mux %683, %583, %676 : i32
    %686 = comb.mux %683, %584, %677 : i32
    %687 = comb.mux %683, %601, %678 : i32
    %688 = comb.mux %683, %586, %679 : i32
    %689 = comb.and %54, %213 : i1
    %690 = comb.and %689, %372 : i1
    %691 = comb.and %690, %531 : i1
    %692 = comb.and %19, %691 : i1
    %693 = comb.add %55, %214 : i32
    %694 = comb.add %693, %373 : i32
    %695 = comb.add %694, %532 : i32
    %696 = comb.mux %692, %695, %10 : i32
    %c-1_i2_219 = hw.constant -1 : i2
    %697 = comb.mux %692, %c-1_i2_219, %17 : i2
    %c-1_i2_220 = hw.constant -1 : i2
    %698 = comb.icmp eq %1, %c-1_i2_220 : i2
    %699 = comb.and %0, %698 : i1
    %c0_i2_221 = hw.constant 0 : i2
    %700 = comb.mux %699, %c0_i2_221, %697 : i2
    %701 = comb.mux %699, %14, %2 : i32
    %702 = comb.mux %699, %true, %false : i1
    %703 = comb.mux %rst, %c0_i2, %700 : i2
    %704 = comb.mux %rst, %c0_i32, %701 : i32
    %705 = comb.mux %rst, %false, %702 : i1
    %706 = comb.mux %rst, %c0_i32_1, %11 : i32
    %707 = comb.mux %rst, %c0_i32_2, %12 : i32
    %708 = comb.mux %rst, %c0_i32_3, %13 : i32
    %709 = comb.mux %rst, %c0_i32_4, %696 : i32
    %710 = comb.mux %rst, %c0_i32_10, %26 : i32
    %711 = comb.mux %rst, %c0_i32_11, %29 : i32
    %712 = comb.mux %rst, %c0_i4, %32 : i4
    %713 = comb.mux %rst, %c0_i3, %76 : i3
    %714 = comb.mux %rst, %c0_i32_16, %78 : i32
    %715 = comb.mux %rst, %c0_i3_17, %235 : i3
    %716 = comb.mux %rst, %c0_i32_20, %237 : i32
    %717 = comb.mux %rst, %c0_i3_21, %394 : i3
    %718 = comb.mux %rst, %c0_i32_24, %396 : i32
    %719 = comb.mux %rst, %c0_i3_25, %553 : i3
    %720 = comb.mux %rst, %c0_i32_28, %555 : i32
    %721 = comb.mux %rst, %c0_i4_29, %207 : i4
    %722 = comb.mux %rst, %false, %104 : i1
    %723 = comb.mux %rst, %c0_i32_30, %167 : i32
    %724 = comb.mux %rst, %c0_i32_43, %113 : i32
    %725 = comb.mux %rst, %c0_i32_44, %208 : i32
    %726 = comb.mux %rst, %c0_i32_45, %209 : i32
    %727 = comb.mux %rst, %c0_i32_46, %210 : i32
    %728 = comb.mux %rst, %c0_i32_47, %211 : i32
    %729 = comb.mux %rst, %c0_i32_48, %203 : i32
    %730 = comb.mux %rst, %c0_i32_49, %204 : i32
    %731 = comb.mux %rst, %c0_i4_67, %366 : i4
    %732 = comb.mux %rst, %false, %263 : i1
    %733 = comb.mux %rst, %c0_i32_68, %326 : i32
    %734 = comb.mux %rst, %c0_i32_85, %272 : i32
    %735 = comb.mux %rst, %c0_i32_86, %367 : i32
    %736 = comb.mux %rst, %c0_i32_87, %368 : i32
    %737 = comb.mux %rst, %c0_i32_88, %369 : i32
    %738 = comb.mux %rst, %c0_i32_89, %370 : i32
    %739 = comb.mux %rst, %c0_i32_90, %362 : i32
    %740 = comb.mux %rst, %c0_i32_91, %363 : i32
    %741 = comb.mux %rst, %c0_i4_118, %525 : i4
    %742 = comb.mux %rst, %false, %422 : i1
    %743 = comb.mux %rst, %c0_i32_119, %485 : i32
    %744 = comb.mux %rst, %c0_i32_136, %431 : i32
    %745 = comb.mux %rst, %c0_i32_137, %526 : i32
    %746 = comb.mux %rst, %c0_i32_138, %527 : i32
    %747 = comb.mux %rst, %c0_i32_139, %528 : i32
    %748 = comb.mux %rst, %c0_i32_140, %529 : i32
    %749 = comb.mux %rst, %c0_i32_141, %521 : i32
    %750 = comb.mux %rst, %c0_i32_142, %522 : i32
    %751 = comb.mux %rst, %c0_i4_169, %684 : i4
    %752 = comb.mux %rst, %false, %581 : i1
    %753 = comb.mux %rst, %c0_i32_170, %644 : i32
    %754 = comb.mux %rst, %c0_i32_186, %590 : i32
    %755 = comb.mux %rst, %c0_i32_187, %685 : i32
    %756 = comb.mux %rst, %c0_i32_188, %686 : i32
    %757 = comb.mux %rst, %c0_i32_189, %687 : i32
    %758 = comb.mux %rst, %c0_i32_190, %688 : i32
    %759 = comb.mux %rst, %c0_i32_191, %680 : i32
    %760 = comb.mux %rst, %c0_i32_192, %681 : i32
    %761 = comb.icmp eq %4, %false : i1
    hw.output %2, %761, %3 : i32, i1, i1
  }
}

