module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_irregular(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) attributes {hls.partition_plans = [{fork = "f0_", lanes = [array<i32: 1, 4, 9, 14>, array<i32: 0, 5, 8, 15>, array<i32: 3, 6, 11, 12>, array<i32: 2, 7, 10, 13>], policy = "ring", steal_limit = 2 : i32, version = 1 : i32}]} {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %798 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %799 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %800 : i1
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
      sv.passign %sreg0, %801 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %802 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %803 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %804 : i32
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
      sv.passign %f0_task_base, %805 : i32
    }
    %26 = comb.mux %16, %c0_i32_6, %25 : i32
    %c4_i32 = hw.constant 4 : i32
    %27 = comb.shru %22, %c4_i32 : i32
    %c0_i32_11 = hw.constant 0 : i32
    %f0_task_width = sv.reg : !hw.inout<i32> 
    %28 = sv.read_inout %f0_task_width : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_width, %806 : i32
    }
    %29 = comb.mux %16, %27, %28 : i32
    %30 = comb.extract %22 from 0 : (i32) -> i4
    %c0_i4 = hw.constant 0 : i4
    %f0_task_rem = sv.reg : !hw.inout<i4> 
    %31 = sv.read_inout %f0_task_rem : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_rem, %807 : i4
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
    %c0_i32_15 = hw.constant 0 : i32
    %c1_i32_16 = hw.constant 1 : i32
    %37 = comb.shl %34, %c1_i32_16 : i32
    %38 = comb.add %37, %34 : i32
    %c4_i32_17 = hw.constant 4 : i32
    %39 = comb.shru %22, %c4_i32_17 : i32
    %c0_i32_18 = hw.constant 0 : i32
    %40 = comb.icmp eq %39, %c0_i32_18 : i32
    %c15_i32 = hw.constant 15 : i32
    %41 = comb.and %22, %c15_i32 : i32
    %c3_i32_19 = hw.constant 3 : i32
    %42 = comb.add %41, %c3_i32_19 : i32
    %c2_i32_20 = hw.constant 2 : i32
    %43 = comb.shru %42, %c2_i32_20 : i32
    %44 = comb.extract %43 from 0 : (i32) -> i3
    %c-4_i3 = hw.constant -4 : i3
    %45 = comb.mux %40, %44, %c-4_i3 : i3
    %c0_i3 = hw.constant 0 : i3
    %f0_lane0_head = sv.reg : !hw.inout<i3> 
    %46 = sv.read_inout %f0_lane0_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_head, %808 : i3
    }
    %c0_i3_21 = hw.constant 0 : i3
    %47 = comb.mux %16, %c0_i3_21, %46 : i3
    %c-4_i3_22 = hw.constant -4 : i3
    %f0_lane0_tail = sv.reg : !hw.inout<i3> 
    %48 = sv.read_inout %f0_lane0_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_tail, %809 : i3
    }
    %49 = comb.mux %16, %45, %48 : i3
    %f0_lane0_can_donate = sv.reg : !hw.inout<i1> 
    %50 = sv.read_inout %f0_lane0_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_can_donate, %810 : i1
    }
    %c0_i4_23 = hw.constant 0 : i4
    %f0_lane0_donate_tid = sv.reg : !hw.inout<i4> 
    %51 = sv.read_inout %f0_lane0_donate_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_donate_tid, %811 : i4
    }
    %c0_i4_24 = hw.constant 0 : i4
    %f0_lane0_local_tid = sv.reg : !hw.inout<i4> 
    %52 = sv.read_inout %f0_lane0_local_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_local_tid, %812 : i4
    }
    %c0_i3_25 = hw.constant 0 : i3
    %f0_lane1_head = sv.reg : !hw.inout<i3> 
    %53 = sv.read_inout %f0_lane1_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_head, %813 : i3
    }
    %c0_i3_26 = hw.constant 0 : i3
    %54 = comb.mux %16, %c0_i3_26, %53 : i3
    %c-4_i3_27 = hw.constant -4 : i3
    %f0_lane1_tail = sv.reg : !hw.inout<i3> 
    %55 = sv.read_inout %f0_lane1_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_tail, %814 : i3
    }
    %56 = comb.mux %16, %45, %55 : i3
    %f0_lane1_can_donate = sv.reg : !hw.inout<i1> 
    %57 = sv.read_inout %f0_lane1_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_can_donate, %815 : i1
    }
    %c0_i4_28 = hw.constant 0 : i4
    %f0_lane1_donate_tid = sv.reg : !hw.inout<i4> 
    %58 = sv.read_inout %f0_lane1_donate_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_donate_tid, %816 : i4
    }
    %c0_i4_29 = hw.constant 0 : i4
    %f0_lane1_local_tid = sv.reg : !hw.inout<i4> 
    %59 = sv.read_inout %f0_lane1_local_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_local_tid, %817 : i4
    }
    %c0_i3_30 = hw.constant 0 : i3
    %f0_lane2_head = sv.reg : !hw.inout<i3> 
    %60 = sv.read_inout %f0_lane2_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_head, %818 : i3
    }
    %c0_i3_31 = hw.constant 0 : i3
    %61 = comb.mux %16, %c0_i3_31, %60 : i3
    %c-4_i3_32 = hw.constant -4 : i3
    %f0_lane2_tail = sv.reg : !hw.inout<i3> 
    %62 = sv.read_inout %f0_lane2_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_tail, %819 : i3
    }
    %63 = comb.mux %16, %45, %62 : i3
    %f0_lane2_can_donate = sv.reg : !hw.inout<i1> 
    %64 = sv.read_inout %f0_lane2_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_can_donate, %820 : i1
    }
    %c0_i4_33 = hw.constant 0 : i4
    %f0_lane2_donate_tid = sv.reg : !hw.inout<i4> 
    %65 = sv.read_inout %f0_lane2_donate_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_donate_tid, %821 : i4
    }
    %c0_i4_34 = hw.constant 0 : i4
    %f0_lane2_local_tid = sv.reg : !hw.inout<i4> 
    %66 = sv.read_inout %f0_lane2_local_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane2_local_tid, %822 : i4
    }
    %c0_i3_35 = hw.constant 0 : i3
    %f0_lane3_head = sv.reg : !hw.inout<i3> 
    %67 = sv.read_inout %f0_lane3_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_head, %823 : i3
    }
    %c0_i3_36 = hw.constant 0 : i3
    %68 = comb.mux %16, %c0_i3_36, %67 : i3
    %c-4_i3_37 = hw.constant -4 : i3
    %f0_lane3_tail = sv.reg : !hw.inout<i3> 
    %69 = sv.read_inout %f0_lane3_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_tail, %824 : i3
    }
    %70 = comb.mux %16, %45, %69 : i3
    %f0_lane3_can_donate = sv.reg : !hw.inout<i1> 
    %71 = sv.read_inout %f0_lane3_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_can_donate, %825 : i1
    }
    %c0_i4_38 = hw.constant 0 : i4
    %f0_lane3_donate_tid = sv.reg : !hw.inout<i4> 
    %72 = sv.read_inout %f0_lane3_donate_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_donate_tid, %826 : i4
    }
    %c0_i4_39 = hw.constant 0 : i4
    %f0_lane3_local_tid = sv.reg : !hw.inout<i4> 
    %73 = sv.read_inout %f0_lane3_local_tid : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane3_local_tid, %827 : i4
    }
    %c0_i4_40 = hw.constant 0 : i4
    %f0_w0_state = sv.reg : !hw.inout<i4> 
    %74 = sv.read_inout %f0_w0_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %828 : i4
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %75 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %829 : i1
    }
    %c0_i32_41 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %76 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %830 : i32
    }
    %77 = comb.mux %16, %c0_i32_41, %76 : i32
    %c0_i4_42 = hw.constant 0 : i4
    %78 = comb.icmp eq %74, %c0_i4_42 : i4
    %79 = comb.and %19, %78 : i1
    %80 = comb.icmp eq %46, %48 : i3
    %c1_i3 = hw.constant 1 : i3
    %81 = comb.icmp eq %80, %false : i1
    %82 = comb.and %79, %81 : i1
    %83 = comb.and %57, %true : i1
    %84 = comb.and %79, %80 : i1
    %85 = comb.and %84, %83 : i1
    %86 = comb.icmp eq %57, %false : i1
    %87 = comb.and %79, %80 : i1
    %88 = comb.and %87, %86 : i1
    %89 = comb.add %46, %c1_i3 : i3
    %90 = comb.mux %82, %89, %46 : i3
    %c0_i3_43 = hw.constant 0 : i3
    %91 = comb.mux %16, %c0_i3_43, %90 : i3
    %92 = comb.sub %55, %c1_i3 : i3
    %93 = comb.mux %85, %92, %55 : i3
    %94 = comb.mux %16, %45, %93 : i3
    %95 = comb.mux %85, %58, %52 : i4
    %96 = comb.or %82, %85 : i1
    %97 = comb.extract %95 from 0 : (i4) -> i2
    %98 = comb.icmp ult %95, %31 : i4
    %99 = comb.mux %98, %95, %31 : i4
    %c0_i28 = hw.constant 0 : i28
    %100 = comb.concat %c0_i28, %99 : i28, i4
    %101 = comb.extract %97 from 0 : (i2) -> i1
    %102 = comb.mux %101, %28, %c0_i32_14 : i32
    %103 = comb.mux %101, %36, %35 : i32
    %104 = comb.extract %97 from 1 : (i2) -> i1
    %105 = comb.mux %104, %103, %102 : i32
    %c0_i32_44 = hw.constant 0 : i32
    %106 = comb.extract %95 from 2 : (i4) -> i2
    %107 = comb.extract %106 from 0 : (i2) -> i1
    %108 = comb.mux %107, %34, %c0_i32_15 : i32
    %109 = comb.mux %107, %38, %37 : i32
    %110 = comb.extract %106 from 1 : (i2) -> i1
    %111 = comb.mux %110, %109, %108 : i32
    %112 = comb.add %25, %111 : i32
    %113 = comb.add %105, %100 : i32
    %114 = comb.add %112, %113 : i32
    %c0_i32_45 = hw.constant 0 : i32
    %c1_i32_46 = hw.constant 1 : i32
    %115 = comb.mux %98, %c1_i32_46, %c0_i32_45 : i32
    %116 = comb.add %28, %115 : i32
    %117 = comb.add %114, %116 : i32
    %c0_i32_47 = hw.constant 0 : i32
    %118 = comb.icmp ne %116, %c0_i32_47 : i32
    %119 = comb.and %96, %118 : i1
    %c1_i4 = hw.constant 1 : i4
    %120 = comb.mux %119, %c1_i4, %74 : i4
    %121 = comb.mux %88, %true, %75 : i1
    %122 = comb.mux %16, %false, %121 : i1
    %c0_i32_48 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %123 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %831 : i32
    }
    %c0_i32_49 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %124 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %832 : i32
    }
    %c0_i32_50 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %125 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %833 : i32
    }
    %c0_i32_51 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %126 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %834 : i32
    }
    %c0_i32_52 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %127 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %835 : i32
    }
    %c0_i32_53 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %128 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %836 : i32
    }
    %c0_i32_54 = hw.constant 0 : i32
    %f0_w0_sreg6 = sv.reg : !hw.inout<i32> 
    %129 = sv.read_inout %f0_w0_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg6, %837 : i32
    }
    %130 = comb.mux %119, %114, %124 : i32
    %131 = comb.mux %119, %117, %123 : i32
    %132 = comb.mux %119, %8, %125 : i32
    %133 = comb.mux %119, %9, %126 : i32
    %c0_i32_55 = hw.constant 0 : i32
    %c0_i32_56 = hw.constant 0 : i32
    %c1_i32_57 = hw.constant 1 : i32
    %c0_i32_58 = hw.constant 0 : i32
    %c1_i32_59 = hw.constant 1 : i32
    %134 = comb.icmp slt %127, %123 : i32
    %135 = comb.add %127, %c1_i32_57 : i32
    %136 = comb.icmp slt %129, %127 : i32
    %c0_i31 = hw.constant 0 : i31
    %137 = comb.concat %c0_i31, %136 : i31, i1
    %138 = comb.icmp ne %137, %c0_i32_58 : i32
    %139 = comb.add %129, %124 : i32
    %140 = comb.add %128, %139 : i32
    %141 = comb.add %129, %c1_i32_59 : i32
    %142 = comb.add %126, %128 : i32
    %c1_i4_60 = hw.constant 1 : i4
    %143 = comb.icmp eq %74, %c1_i4_60 : i4
    %144 = comb.and %0, %143 : i1
    %c2_i4 = hw.constant 2 : i4
    %145 = comb.mux %144, %c2_i4, %120 : i4
    %146 = comb.mux %144, %125, %130 : i32
    %147 = comb.mux %144, %126, %132 : i32
    %148 = comb.mux %144, %c0_i32_55, %133 : i32
    %149 = comb.mux %144, %124, %127 : i32
    %c2_i4_61 = hw.constant 2 : i4
    %150 = comb.icmp eq %74, %c2_i4_61 : i4
    %151 = comb.and %0, %150 : i1
    %152 = comb.and %151, %134 : i1
    %c3_i4 = hw.constant 3 : i4
    %153 = comb.mux %152, %c3_i4, %145 : i4
    %154 = comb.mux %152, %124, %146 : i32
    %155 = comb.mux %152, %125, %147 : i32
    %156 = comb.mux %152, %126, %148 : i32
    %157 = comb.mux %152, %127, %149 : i32
    %158 = comb.icmp eq %134, %false : i1
    %159 = comb.and %151, %158 : i1
    %c5_i4 = hw.constant 5 : i4
    %160 = comb.mux %159, %c5_i4, %153 : i4
    %161 = comb.mux %159, %124, %154 : i32
    %162 = comb.mux %159, %125, %155 : i32
    %163 = comb.mux %159, %126, %156 : i32
    %164 = comb.mux %159, %127, %157 : i32
    %c3_i4_62 = hw.constant 3 : i4
    %165 = comb.icmp eq %74, %c3_i4_62 : i4
    %166 = comb.and %0, %165 : i1
    %c6_i4 = hw.constant 6 : i4
    %167 = comb.mux %166, %c6_i4, %160 : i4
    %168 = comb.mux %166, %124, %161 : i32
    %169 = comb.mux %166, %125, %162 : i32
    %170 = comb.mux %166, %126, %163 : i32
    %171 = comb.mux %166, %127, %164 : i32
    %172 = comb.mux %166, %125, %128 : i32
    %173 = comb.mux %166, %c0_i32_56, %129 : i32
    %c4_i4 = hw.constant 4 : i4
    %174 = comb.icmp eq %74, %c4_i4 : i4
    %175 = comb.and %0, %174 : i1
    %c2_i4_63 = hw.constant 2 : i4
    %176 = comb.mux %175, %c2_i4_63, %167 : i4
    %177 = comb.mux %175, %124, %168 : i32
    %178 = comb.mux %175, %125, %169 : i32
    %179 = comb.mux %175, %126, %170 : i32
    %180 = comb.mux %175, %135, %171 : i32
    %c5_i4_64 = hw.constant 5 : i4
    %181 = comb.icmp eq %74, %c5_i4_64 : i4
    %182 = comb.and %0, %181 : i1
    %c0_i4_65 = hw.constant 0 : i4
    %183 = comb.mux %182, %c0_i4_65, %176 : i4
    %184 = comb.add %76, %126 : i32
    %185 = comb.mux %182, %184, %77 : i32
    %c6_i4_66 = hw.constant 6 : i4
    %186 = comb.icmp eq %74, %c6_i4_66 : i4
    %187 = comb.and %0, %186 : i1
    %188 = comb.and %187, %138 : i1
    %c7_i4 = hw.constant 7 : i4
    %189 = comb.mux %188, %c7_i4, %183 : i4
    %190 = comb.mux %188, %124, %177 : i32
    %191 = comb.mux %188, %125, %178 : i32
    %192 = comb.mux %188, %126, %179 : i32
    %193 = comb.mux %188, %127, %180 : i32
    %194 = comb.mux %188, %128, %172 : i32
    %195 = comb.mux %188, %129, %173 : i32
    %196 = comb.icmp eq %138, %false : i1
    %197 = comb.and %187, %196 : i1
    %c-7_i4 = hw.constant -7 : i4
    %198 = comb.mux %197, %c-7_i4, %189 : i4
    %199 = comb.mux %197, %124, %190 : i32
    %200 = comb.mux %197, %125, %191 : i32
    %201 = comb.mux %197, %126, %192 : i32
    %202 = comb.mux %197, %127, %193 : i32
    %203 = comb.mux %197, %128, %194 : i32
    %204 = comb.mux %197, %129, %195 : i32
    %c7_i4_67 = hw.constant 7 : i4
    %205 = comb.icmp eq %74, %c7_i4_67 : i4
    %206 = comb.and %0, %205 : i1
    %c-8_i4 = hw.constant -8 : i4
    %207 = comb.mux %206, %c-8_i4, %198 : i4
    %208 = comb.mux %206, %124, %199 : i32
    %209 = comb.mux %206, %125, %200 : i32
    %210 = comb.mux %206, %126, %201 : i32
    %211 = comb.mux %206, %127, %202 : i32
    %212 = comb.mux %206, %140, %203 : i32
    %213 = comb.mux %206, %129, %204 : i32
    %c-8_i4_68 = hw.constant -8 : i4
    %214 = comb.icmp eq %74, %c-8_i4_68 : i4
    %215 = comb.and %0, %214 : i1
    %c6_i4_69 = hw.constant 6 : i4
    %216 = comb.mux %215, %c6_i4_69, %207 : i4
    %217 = comb.mux %215, %124, %208 : i32
    %218 = comb.mux %215, %125, %209 : i32
    %219 = comb.mux %215, %126, %210 : i32
    %220 = comb.mux %215, %127, %211 : i32
    %221 = comb.mux %215, %128, %212 : i32
    %222 = comb.mux %215, %141, %213 : i32
    %c-7_i4_70 = hw.constant -7 : i4
    %223 = comb.icmp eq %74, %c-7_i4_70 : i4
    %224 = comb.and %0, %223 : i1
    %c4_i4_71 = hw.constant 4 : i4
    %225 = comb.mux %224, %c4_i4_71, %216 : i4
    %226 = comb.mux %224, %124, %217 : i32
    %227 = comb.mux %224, %125, %218 : i32
    %228 = comb.mux %224, %142, %219 : i32
    %229 = comb.mux %224, %127, %220 : i32
    %c0_i4_72 = hw.constant 0 : i4
    %f0_w1_state = sv.reg : !hw.inout<i4> 
    %230 = sv.read_inout %f0_w1_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %838 : i4
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %231 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %839 : i1
    }
    %c0_i32_73 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %232 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %840 : i32
    }
    %233 = comb.mux %16, %c0_i32_73, %232 : i32
    %c0_i4_74 = hw.constant 0 : i4
    %234 = comb.icmp eq %230, %c0_i4_74 : i4
    %235 = comb.and %19, %234 : i1
    %236 = comb.icmp eq %53, %55 : i3
    %c1_i3_75 = hw.constant 1 : i3
    %237 = comb.icmp eq %236, %false : i1
    %238 = comb.and %235, %237 : i1
    %239 = comb.and %64, %true : i1
    %240 = comb.and %235, %236 : i1
    %241 = comb.and %240, %239 : i1
    %242 = comb.icmp eq %64, %false : i1
    %243 = comb.and %235, %236 : i1
    %244 = comb.and %243, %242 : i1
    %245 = comb.add %53, %c1_i3_75 : i3
    %246 = comb.mux %238, %245, %53 : i3
    %c0_i3_76 = hw.constant 0 : i3
    %247 = comb.mux %16, %c0_i3_76, %246 : i3
    %248 = comb.sub %62, %c1_i3_75 : i3
    %249 = comb.mux %241, %248, %62 : i3
    %250 = comb.mux %16, %45, %249 : i3
    %251 = comb.mux %241, %65, %59 : i4
    %252 = comb.or %238, %241 : i1
    %253 = comb.extract %251 from 0 : (i4) -> i2
    %254 = comb.icmp ult %251, %31 : i4
    %255 = comb.mux %254, %251, %31 : i4
    %c0_i28_77 = hw.constant 0 : i28
    %256 = comb.concat %c0_i28_77, %255 : i28, i4
    %257 = comb.extract %253 from 0 : (i2) -> i1
    %258 = comb.mux %257, %28, %c0_i32_14 : i32
    %259 = comb.mux %257, %36, %35 : i32
    %260 = comb.extract %253 from 1 : (i2) -> i1
    %261 = comb.mux %260, %259, %258 : i32
    %c0_i32_78 = hw.constant 0 : i32
    %262 = comb.extract %251 from 2 : (i4) -> i2
    %263 = comb.extract %262 from 0 : (i2) -> i1
    %264 = comb.mux %263, %34, %c0_i32_15 : i32
    %265 = comb.mux %263, %38, %37 : i32
    %266 = comb.extract %262 from 1 : (i2) -> i1
    %267 = comb.mux %266, %265, %264 : i32
    %268 = comb.add %25, %267 : i32
    %269 = comb.add %261, %256 : i32
    %270 = comb.add %268, %269 : i32
    %c0_i32_79 = hw.constant 0 : i32
    %c1_i32_80 = hw.constant 1 : i32
    %271 = comb.mux %254, %c1_i32_80, %c0_i32_79 : i32
    %272 = comb.add %28, %271 : i32
    %273 = comb.add %270, %272 : i32
    %c0_i32_81 = hw.constant 0 : i32
    %274 = comb.icmp ne %272, %c0_i32_81 : i32
    %275 = comb.and %252, %274 : i1
    %c1_i4_82 = hw.constant 1 : i4
    %276 = comb.mux %275, %c1_i4_82, %230 : i4
    %277 = comb.mux %244, %true, %231 : i1
    %278 = comb.mux %16, %false, %277 : i1
    %c0_i32_83 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %279 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %841 : i32
    }
    %c0_i32_84 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %280 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %842 : i32
    }
    %c0_i32_85 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %281 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %843 : i32
    }
    %c0_i32_86 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %282 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %844 : i32
    }
    %c0_i32_87 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %283 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %845 : i32
    }
    %c0_i32_88 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %284 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %846 : i32
    }
    %c0_i32_89 = hw.constant 0 : i32
    %f0_w1_sreg6 = sv.reg : !hw.inout<i32> 
    %285 = sv.read_inout %f0_w1_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg6, %847 : i32
    }
    %286 = comb.mux %275, %270, %280 : i32
    %287 = comb.mux %275, %273, %279 : i32
    %288 = comb.mux %275, %8, %281 : i32
    %289 = comb.mux %275, %9, %282 : i32
    %c0_i32_90 = hw.constant 0 : i32
    %c0_i32_91 = hw.constant 0 : i32
    %c1_i32_92 = hw.constant 1 : i32
    %c0_i32_93 = hw.constant 0 : i32
    %c1_i32_94 = hw.constant 1 : i32
    %290 = comb.icmp slt %283, %279 : i32
    %291 = comb.add %283, %c1_i32_92 : i32
    %292 = comb.icmp slt %285, %283 : i32
    %c0_i31_95 = hw.constant 0 : i31
    %293 = comb.concat %c0_i31_95, %292 : i31, i1
    %294 = comb.icmp ne %293, %c0_i32_93 : i32
    %295 = comb.add %285, %280 : i32
    %296 = comb.add %284, %295 : i32
    %297 = comb.add %285, %c1_i32_94 : i32
    %298 = comb.add %282, %284 : i32
    %c1_i4_96 = hw.constant 1 : i4
    %299 = comb.icmp eq %230, %c1_i4_96 : i4
    %300 = comb.and %0, %299 : i1
    %c2_i4_97 = hw.constant 2 : i4
    %301 = comb.mux %300, %c2_i4_97, %276 : i4
    %302 = comb.mux %300, %281, %286 : i32
    %303 = comb.mux %300, %282, %288 : i32
    %304 = comb.mux %300, %c0_i32_90, %289 : i32
    %305 = comb.mux %300, %280, %283 : i32
    %c2_i4_98 = hw.constant 2 : i4
    %306 = comb.icmp eq %230, %c2_i4_98 : i4
    %307 = comb.and %0, %306 : i1
    %308 = comb.and %307, %290 : i1
    %c3_i4_99 = hw.constant 3 : i4
    %309 = comb.mux %308, %c3_i4_99, %301 : i4
    %310 = comb.mux %308, %280, %302 : i32
    %311 = comb.mux %308, %281, %303 : i32
    %312 = comb.mux %308, %282, %304 : i32
    %313 = comb.mux %308, %283, %305 : i32
    %314 = comb.icmp eq %290, %false : i1
    %315 = comb.and %307, %314 : i1
    %c5_i4_100 = hw.constant 5 : i4
    %316 = comb.mux %315, %c5_i4_100, %309 : i4
    %317 = comb.mux %315, %280, %310 : i32
    %318 = comb.mux %315, %281, %311 : i32
    %319 = comb.mux %315, %282, %312 : i32
    %320 = comb.mux %315, %283, %313 : i32
    %c3_i4_101 = hw.constant 3 : i4
    %321 = comb.icmp eq %230, %c3_i4_101 : i4
    %322 = comb.and %0, %321 : i1
    %c6_i4_102 = hw.constant 6 : i4
    %323 = comb.mux %322, %c6_i4_102, %316 : i4
    %324 = comb.mux %322, %280, %317 : i32
    %325 = comb.mux %322, %281, %318 : i32
    %326 = comb.mux %322, %282, %319 : i32
    %327 = comb.mux %322, %283, %320 : i32
    %328 = comb.mux %322, %281, %284 : i32
    %329 = comb.mux %322, %c0_i32_91, %285 : i32
    %c4_i4_103 = hw.constant 4 : i4
    %330 = comb.icmp eq %230, %c4_i4_103 : i4
    %331 = comb.and %0, %330 : i1
    %c2_i4_104 = hw.constant 2 : i4
    %332 = comb.mux %331, %c2_i4_104, %323 : i4
    %333 = comb.mux %331, %280, %324 : i32
    %334 = comb.mux %331, %281, %325 : i32
    %335 = comb.mux %331, %282, %326 : i32
    %336 = comb.mux %331, %291, %327 : i32
    %c5_i4_105 = hw.constant 5 : i4
    %337 = comb.icmp eq %230, %c5_i4_105 : i4
    %338 = comb.and %0, %337 : i1
    %c0_i4_106 = hw.constant 0 : i4
    %339 = comb.mux %338, %c0_i4_106, %332 : i4
    %340 = comb.add %232, %282 : i32
    %341 = comb.mux %338, %340, %233 : i32
    %c6_i4_107 = hw.constant 6 : i4
    %342 = comb.icmp eq %230, %c6_i4_107 : i4
    %343 = comb.and %0, %342 : i1
    %344 = comb.and %343, %294 : i1
    %c7_i4_108 = hw.constant 7 : i4
    %345 = comb.mux %344, %c7_i4_108, %339 : i4
    %346 = comb.mux %344, %280, %333 : i32
    %347 = comb.mux %344, %281, %334 : i32
    %348 = comb.mux %344, %282, %335 : i32
    %349 = comb.mux %344, %283, %336 : i32
    %350 = comb.mux %344, %284, %328 : i32
    %351 = comb.mux %344, %285, %329 : i32
    %352 = comb.icmp eq %294, %false : i1
    %353 = comb.and %343, %352 : i1
    %c-7_i4_109 = hw.constant -7 : i4
    %354 = comb.mux %353, %c-7_i4_109, %345 : i4
    %355 = comb.mux %353, %280, %346 : i32
    %356 = comb.mux %353, %281, %347 : i32
    %357 = comb.mux %353, %282, %348 : i32
    %358 = comb.mux %353, %283, %349 : i32
    %359 = comb.mux %353, %284, %350 : i32
    %360 = comb.mux %353, %285, %351 : i32
    %c7_i4_110 = hw.constant 7 : i4
    %361 = comb.icmp eq %230, %c7_i4_110 : i4
    %362 = comb.and %0, %361 : i1
    %c-8_i4_111 = hw.constant -8 : i4
    %363 = comb.mux %362, %c-8_i4_111, %354 : i4
    %364 = comb.mux %362, %280, %355 : i32
    %365 = comb.mux %362, %281, %356 : i32
    %366 = comb.mux %362, %282, %357 : i32
    %367 = comb.mux %362, %283, %358 : i32
    %368 = comb.mux %362, %296, %359 : i32
    %369 = comb.mux %362, %285, %360 : i32
    %c-8_i4_112 = hw.constant -8 : i4
    %370 = comb.icmp eq %230, %c-8_i4_112 : i4
    %371 = comb.and %0, %370 : i1
    %c6_i4_113 = hw.constant 6 : i4
    %372 = comb.mux %371, %c6_i4_113, %363 : i4
    %373 = comb.mux %371, %280, %364 : i32
    %374 = comb.mux %371, %281, %365 : i32
    %375 = comb.mux %371, %282, %366 : i32
    %376 = comb.mux %371, %283, %367 : i32
    %377 = comb.mux %371, %284, %368 : i32
    %378 = comb.mux %371, %297, %369 : i32
    %c-7_i4_114 = hw.constant -7 : i4
    %379 = comb.icmp eq %230, %c-7_i4_114 : i4
    %380 = comb.and %0, %379 : i1
    %c4_i4_115 = hw.constant 4 : i4
    %381 = comb.mux %380, %c4_i4_115, %372 : i4
    %382 = comb.mux %380, %280, %373 : i32
    %383 = comb.mux %380, %281, %374 : i32
    %384 = comb.mux %380, %298, %375 : i32
    %385 = comb.mux %380, %283, %376 : i32
    %c0_i4_116 = hw.constant 0 : i4
    %f0_w2_state = sv.reg : !hw.inout<i4> 
    %386 = sv.read_inout %f0_w2_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_state, %848 : i4
    }
    %f0_w2_done = sv.reg : !hw.inout<i1> 
    %387 = sv.read_inout %f0_w2_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_done, %849 : i1
    }
    %c0_i32_117 = hw.constant 0 : i32
    %f0_w2_res = sv.reg : !hw.inout<i32> 
    %388 = sv.read_inout %f0_w2_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_res, %850 : i32
    }
    %389 = comb.mux %16, %c0_i32_117, %388 : i32
    %c0_i4_118 = hw.constant 0 : i4
    %390 = comb.icmp eq %386, %c0_i4_118 : i4
    %391 = comb.and %19, %390 : i1
    %392 = comb.icmp eq %60, %62 : i3
    %c1_i3_119 = hw.constant 1 : i3
    %393 = comb.icmp eq %392, %false : i1
    %394 = comb.and %391, %393 : i1
    %395 = comb.and %71, %true : i1
    %396 = comb.and %391, %392 : i1
    %397 = comb.and %396, %395 : i1
    %398 = comb.icmp eq %71, %false : i1
    %399 = comb.and %391, %392 : i1
    %400 = comb.and %399, %398 : i1
    %401 = comb.add %60, %c1_i3_119 : i3
    %402 = comb.mux %394, %401, %60 : i3
    %c0_i3_120 = hw.constant 0 : i3
    %403 = comb.mux %16, %c0_i3_120, %402 : i3
    %404 = comb.sub %69, %c1_i3_119 : i3
    %405 = comb.mux %397, %404, %69 : i3
    %406 = comb.mux %16, %45, %405 : i3
    %407 = comb.mux %397, %72, %66 : i4
    %408 = comb.or %394, %397 : i1
    %409 = comb.extract %407 from 0 : (i4) -> i2
    %410 = comb.icmp ult %407, %31 : i4
    %411 = comb.mux %410, %407, %31 : i4
    %c0_i28_121 = hw.constant 0 : i28
    %412 = comb.concat %c0_i28_121, %411 : i28, i4
    %413 = comb.extract %409 from 0 : (i2) -> i1
    %414 = comb.mux %413, %28, %c0_i32_14 : i32
    %415 = comb.mux %413, %36, %35 : i32
    %416 = comb.extract %409 from 1 : (i2) -> i1
    %417 = comb.mux %416, %415, %414 : i32
    %c0_i32_122 = hw.constant 0 : i32
    %418 = comb.extract %407 from 2 : (i4) -> i2
    %419 = comb.extract %418 from 0 : (i2) -> i1
    %420 = comb.mux %419, %34, %c0_i32_15 : i32
    %421 = comb.mux %419, %38, %37 : i32
    %422 = comb.extract %418 from 1 : (i2) -> i1
    %423 = comb.mux %422, %421, %420 : i32
    %424 = comb.add %25, %423 : i32
    %425 = comb.add %417, %412 : i32
    %426 = comb.add %424, %425 : i32
    %c0_i32_123 = hw.constant 0 : i32
    %c1_i32_124 = hw.constant 1 : i32
    %427 = comb.mux %410, %c1_i32_124, %c0_i32_123 : i32
    %428 = comb.add %28, %427 : i32
    %429 = comb.add %426, %428 : i32
    %c0_i32_125 = hw.constant 0 : i32
    %430 = comb.icmp ne %428, %c0_i32_125 : i32
    %431 = comb.and %408, %430 : i1
    %c1_i4_126 = hw.constant 1 : i4
    %432 = comb.mux %431, %c1_i4_126, %386 : i4
    %433 = comb.mux %400, %true, %387 : i1
    %434 = comb.mux %16, %false, %433 : i1
    %c0_i32_127 = hw.constant 0 : i32
    %f0_w2_sreg0 = sv.reg : !hw.inout<i32> 
    %435 = sv.read_inout %f0_w2_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg0, %851 : i32
    }
    %c0_i32_128 = hw.constant 0 : i32
    %f0_w2_sreg1 = sv.reg : !hw.inout<i32> 
    %436 = sv.read_inout %f0_w2_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg1, %852 : i32
    }
    %c0_i32_129 = hw.constant 0 : i32
    %f0_w2_sreg2 = sv.reg : !hw.inout<i32> 
    %437 = sv.read_inout %f0_w2_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg2, %853 : i32
    }
    %c0_i32_130 = hw.constant 0 : i32
    %f0_w2_sreg3 = sv.reg : !hw.inout<i32> 
    %438 = sv.read_inout %f0_w2_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg3, %854 : i32
    }
    %c0_i32_131 = hw.constant 0 : i32
    %f0_w2_sreg4 = sv.reg : !hw.inout<i32> 
    %439 = sv.read_inout %f0_w2_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg4, %855 : i32
    }
    %c0_i32_132 = hw.constant 0 : i32
    %f0_w2_sreg5 = sv.reg : !hw.inout<i32> 
    %440 = sv.read_inout %f0_w2_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg5, %856 : i32
    }
    %c0_i32_133 = hw.constant 0 : i32
    %f0_w2_sreg6 = sv.reg : !hw.inout<i32> 
    %441 = sv.read_inout %f0_w2_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w2_sreg6, %857 : i32
    }
    %442 = comb.mux %431, %426, %436 : i32
    %443 = comb.mux %431, %429, %435 : i32
    %444 = comb.mux %431, %8, %437 : i32
    %445 = comb.mux %431, %9, %438 : i32
    %c0_i32_134 = hw.constant 0 : i32
    %c0_i32_135 = hw.constant 0 : i32
    %c1_i32_136 = hw.constant 1 : i32
    %c0_i32_137 = hw.constant 0 : i32
    %c1_i32_138 = hw.constant 1 : i32
    %446 = comb.icmp slt %439, %435 : i32
    %447 = comb.add %439, %c1_i32_136 : i32
    %448 = comb.icmp slt %441, %439 : i32
    %c0_i31_139 = hw.constant 0 : i31
    %449 = comb.concat %c0_i31_139, %448 : i31, i1
    %450 = comb.icmp ne %449, %c0_i32_137 : i32
    %451 = comb.add %441, %436 : i32
    %452 = comb.add %440, %451 : i32
    %453 = comb.add %441, %c1_i32_138 : i32
    %454 = comb.add %438, %440 : i32
    %c1_i4_140 = hw.constant 1 : i4
    %455 = comb.icmp eq %386, %c1_i4_140 : i4
    %456 = comb.and %0, %455 : i1
    %c2_i4_141 = hw.constant 2 : i4
    %457 = comb.mux %456, %c2_i4_141, %432 : i4
    %458 = comb.mux %456, %437, %442 : i32
    %459 = comb.mux %456, %438, %444 : i32
    %460 = comb.mux %456, %c0_i32_134, %445 : i32
    %461 = comb.mux %456, %436, %439 : i32
    %c2_i4_142 = hw.constant 2 : i4
    %462 = comb.icmp eq %386, %c2_i4_142 : i4
    %463 = comb.and %0, %462 : i1
    %464 = comb.and %463, %446 : i1
    %c3_i4_143 = hw.constant 3 : i4
    %465 = comb.mux %464, %c3_i4_143, %457 : i4
    %466 = comb.mux %464, %436, %458 : i32
    %467 = comb.mux %464, %437, %459 : i32
    %468 = comb.mux %464, %438, %460 : i32
    %469 = comb.mux %464, %439, %461 : i32
    %470 = comb.icmp eq %446, %false : i1
    %471 = comb.and %463, %470 : i1
    %c5_i4_144 = hw.constant 5 : i4
    %472 = comb.mux %471, %c5_i4_144, %465 : i4
    %473 = comb.mux %471, %436, %466 : i32
    %474 = comb.mux %471, %437, %467 : i32
    %475 = comb.mux %471, %438, %468 : i32
    %476 = comb.mux %471, %439, %469 : i32
    %c3_i4_145 = hw.constant 3 : i4
    %477 = comb.icmp eq %386, %c3_i4_145 : i4
    %478 = comb.and %0, %477 : i1
    %c6_i4_146 = hw.constant 6 : i4
    %479 = comb.mux %478, %c6_i4_146, %472 : i4
    %480 = comb.mux %478, %436, %473 : i32
    %481 = comb.mux %478, %437, %474 : i32
    %482 = comb.mux %478, %438, %475 : i32
    %483 = comb.mux %478, %439, %476 : i32
    %484 = comb.mux %478, %437, %440 : i32
    %485 = comb.mux %478, %c0_i32_135, %441 : i32
    %c4_i4_147 = hw.constant 4 : i4
    %486 = comb.icmp eq %386, %c4_i4_147 : i4
    %487 = comb.and %0, %486 : i1
    %c2_i4_148 = hw.constant 2 : i4
    %488 = comb.mux %487, %c2_i4_148, %479 : i4
    %489 = comb.mux %487, %436, %480 : i32
    %490 = comb.mux %487, %437, %481 : i32
    %491 = comb.mux %487, %438, %482 : i32
    %492 = comb.mux %487, %447, %483 : i32
    %c5_i4_149 = hw.constant 5 : i4
    %493 = comb.icmp eq %386, %c5_i4_149 : i4
    %494 = comb.and %0, %493 : i1
    %c0_i4_150 = hw.constant 0 : i4
    %495 = comb.mux %494, %c0_i4_150, %488 : i4
    %496 = comb.add %388, %438 : i32
    %497 = comb.mux %494, %496, %389 : i32
    %c6_i4_151 = hw.constant 6 : i4
    %498 = comb.icmp eq %386, %c6_i4_151 : i4
    %499 = comb.and %0, %498 : i1
    %500 = comb.and %499, %450 : i1
    %c7_i4_152 = hw.constant 7 : i4
    %501 = comb.mux %500, %c7_i4_152, %495 : i4
    %502 = comb.mux %500, %436, %489 : i32
    %503 = comb.mux %500, %437, %490 : i32
    %504 = comb.mux %500, %438, %491 : i32
    %505 = comb.mux %500, %439, %492 : i32
    %506 = comb.mux %500, %440, %484 : i32
    %507 = comb.mux %500, %441, %485 : i32
    %508 = comb.icmp eq %450, %false : i1
    %509 = comb.and %499, %508 : i1
    %c-7_i4_153 = hw.constant -7 : i4
    %510 = comb.mux %509, %c-7_i4_153, %501 : i4
    %511 = comb.mux %509, %436, %502 : i32
    %512 = comb.mux %509, %437, %503 : i32
    %513 = comb.mux %509, %438, %504 : i32
    %514 = comb.mux %509, %439, %505 : i32
    %515 = comb.mux %509, %440, %506 : i32
    %516 = comb.mux %509, %441, %507 : i32
    %c7_i4_154 = hw.constant 7 : i4
    %517 = comb.icmp eq %386, %c7_i4_154 : i4
    %518 = comb.and %0, %517 : i1
    %c-8_i4_155 = hw.constant -8 : i4
    %519 = comb.mux %518, %c-8_i4_155, %510 : i4
    %520 = comb.mux %518, %436, %511 : i32
    %521 = comb.mux %518, %437, %512 : i32
    %522 = comb.mux %518, %438, %513 : i32
    %523 = comb.mux %518, %439, %514 : i32
    %524 = comb.mux %518, %452, %515 : i32
    %525 = comb.mux %518, %441, %516 : i32
    %c-8_i4_156 = hw.constant -8 : i4
    %526 = comb.icmp eq %386, %c-8_i4_156 : i4
    %527 = comb.and %0, %526 : i1
    %c6_i4_157 = hw.constant 6 : i4
    %528 = comb.mux %527, %c6_i4_157, %519 : i4
    %529 = comb.mux %527, %436, %520 : i32
    %530 = comb.mux %527, %437, %521 : i32
    %531 = comb.mux %527, %438, %522 : i32
    %532 = comb.mux %527, %439, %523 : i32
    %533 = comb.mux %527, %440, %524 : i32
    %534 = comb.mux %527, %453, %525 : i32
    %c-7_i4_158 = hw.constant -7 : i4
    %535 = comb.icmp eq %386, %c-7_i4_158 : i4
    %536 = comb.and %0, %535 : i1
    %c4_i4_159 = hw.constant 4 : i4
    %537 = comb.mux %536, %c4_i4_159, %528 : i4
    %538 = comb.mux %536, %436, %529 : i32
    %539 = comb.mux %536, %437, %530 : i32
    %540 = comb.mux %536, %454, %531 : i32
    %541 = comb.mux %536, %439, %532 : i32
    %c0_i4_160 = hw.constant 0 : i4
    %f0_w3_state = sv.reg : !hw.inout<i4> 
    %542 = sv.read_inout %f0_w3_state : !hw.inout<i4>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_state, %858 : i4
    }
    %f0_w3_done = sv.reg : !hw.inout<i1> 
    %543 = sv.read_inout %f0_w3_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_done, %859 : i1
    }
    %c0_i32_161 = hw.constant 0 : i32
    %f0_w3_res = sv.reg : !hw.inout<i32> 
    %544 = sv.read_inout %f0_w3_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_res, %860 : i32
    }
    %545 = comb.mux %16, %c0_i32_161, %544 : i32
    %c0_i4_162 = hw.constant 0 : i4
    %546 = comb.icmp eq %542, %c0_i4_162 : i4
    %547 = comb.and %19, %546 : i1
    %548 = comb.icmp eq %67, %69 : i3
    %c1_i3_163 = hw.constant 1 : i3
    %549 = comb.icmp eq %548, %false : i1
    %550 = comb.and %547, %549 : i1
    %551 = comb.and %50, %true : i1
    %552 = comb.and %547, %548 : i1
    %553 = comb.and %552, %551 : i1
    %554 = comb.icmp eq %50, %false : i1
    %555 = comb.and %547, %548 : i1
    %556 = comb.and %555, %554 : i1
    %557 = comb.add %67, %c1_i3_163 : i3
    %558 = comb.mux %550, %557, %67 : i3
    %c0_i3_164 = hw.constant 0 : i3
    %559 = comb.mux %16, %c0_i3_164, %558 : i3
    %560 = comb.sub %48, %c1_i3_163 : i3
    %561 = comb.mux %553, %560, %48 : i3
    %562 = comb.mux %16, %45, %561 : i3
    %563 = comb.mux %553, %51, %73 : i4
    %564 = comb.or %550, %553 : i1
    %565 = comb.extract %563 from 0 : (i4) -> i2
    %566 = comb.icmp ult %563, %31 : i4
    %567 = comb.mux %566, %563, %31 : i4
    %c0_i28_165 = hw.constant 0 : i28
    %568 = comb.concat %c0_i28_165, %567 : i28, i4
    %569 = comb.extract %565 from 0 : (i2) -> i1
    %570 = comb.mux %569, %28, %c0_i32_14 : i32
    %571 = comb.mux %569, %36, %35 : i32
    %572 = comb.extract %565 from 1 : (i2) -> i1
    %573 = comb.mux %572, %571, %570 : i32
    %c0_i32_166 = hw.constant 0 : i32
    %574 = comb.extract %563 from 2 : (i4) -> i2
    %575 = comb.extract %574 from 0 : (i2) -> i1
    %576 = comb.mux %575, %34, %c0_i32_15 : i32
    %577 = comb.mux %575, %38, %37 : i32
    %578 = comb.extract %574 from 1 : (i2) -> i1
    %579 = comb.mux %578, %577, %576 : i32
    %580 = comb.add %25, %579 : i32
    %581 = comb.add %573, %568 : i32
    %582 = comb.add %580, %581 : i32
    %c0_i32_167 = hw.constant 0 : i32
    %c1_i32_168 = hw.constant 1 : i32
    %583 = comb.mux %566, %c1_i32_168, %c0_i32_167 : i32
    %584 = comb.add %28, %583 : i32
    %585 = comb.add %582, %584 : i32
    %c0_i32_169 = hw.constant 0 : i32
    %586 = comb.icmp ne %584, %c0_i32_169 : i32
    %587 = comb.and %564, %586 : i1
    %c1_i4_170 = hw.constant 1 : i4
    %588 = comb.mux %587, %c1_i4_170, %542 : i4
    %589 = comb.mux %556, %true, %543 : i1
    %590 = comb.mux %16, %false, %589 : i1
    %c0_i32_171 = hw.constant 0 : i32
    %f0_w3_sreg0 = sv.reg : !hw.inout<i32> 
    %591 = sv.read_inout %f0_w3_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg0, %861 : i32
    }
    %c0_i32_172 = hw.constant 0 : i32
    %f0_w3_sreg1 = sv.reg : !hw.inout<i32> 
    %592 = sv.read_inout %f0_w3_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg1, %862 : i32
    }
    %c0_i32_173 = hw.constant 0 : i32
    %f0_w3_sreg2 = sv.reg : !hw.inout<i32> 
    %593 = sv.read_inout %f0_w3_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg2, %863 : i32
    }
    %c0_i32_174 = hw.constant 0 : i32
    %f0_w3_sreg3 = sv.reg : !hw.inout<i32> 
    %594 = sv.read_inout %f0_w3_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg3, %864 : i32
    }
    %c0_i32_175 = hw.constant 0 : i32
    %f0_w3_sreg4 = sv.reg : !hw.inout<i32> 
    %595 = sv.read_inout %f0_w3_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg4, %865 : i32
    }
    %c0_i32_176 = hw.constant 0 : i32
    %f0_w3_sreg5 = sv.reg : !hw.inout<i32> 
    %596 = sv.read_inout %f0_w3_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg5, %866 : i32
    }
    %c0_i32_177 = hw.constant 0 : i32
    %f0_w3_sreg6 = sv.reg : !hw.inout<i32> 
    %597 = sv.read_inout %f0_w3_sreg6 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w3_sreg6, %867 : i32
    }
    %598 = comb.mux %587, %582, %592 : i32
    %599 = comb.mux %587, %585, %591 : i32
    %600 = comb.mux %587, %8, %593 : i32
    %601 = comb.mux %587, %9, %594 : i32
    %c0_i32_178 = hw.constant 0 : i32
    %c0_i32_179 = hw.constant 0 : i32
    %c1_i32_180 = hw.constant 1 : i32
    %c0_i32_181 = hw.constant 0 : i32
    %c1_i32_182 = hw.constant 1 : i32
    %602 = comb.icmp slt %595, %591 : i32
    %603 = comb.add %595, %c1_i32_180 : i32
    %604 = comb.icmp slt %597, %595 : i32
    %c0_i31_183 = hw.constant 0 : i31
    %605 = comb.concat %c0_i31_183, %604 : i31, i1
    %606 = comb.icmp ne %605, %c0_i32_181 : i32
    %607 = comb.add %597, %592 : i32
    %608 = comb.add %596, %607 : i32
    %609 = comb.add %597, %c1_i32_182 : i32
    %610 = comb.add %594, %596 : i32
    %c1_i4_184 = hw.constant 1 : i4
    %611 = comb.icmp eq %542, %c1_i4_184 : i4
    %612 = comb.and %0, %611 : i1
    %c2_i4_185 = hw.constant 2 : i4
    %613 = comb.mux %612, %c2_i4_185, %588 : i4
    %614 = comb.mux %612, %593, %598 : i32
    %615 = comb.mux %612, %594, %600 : i32
    %616 = comb.mux %612, %c0_i32_178, %601 : i32
    %617 = comb.mux %612, %592, %595 : i32
    %c2_i4_186 = hw.constant 2 : i4
    %618 = comb.icmp eq %542, %c2_i4_186 : i4
    %619 = comb.and %0, %618 : i1
    %620 = comb.and %619, %602 : i1
    %c3_i4_187 = hw.constant 3 : i4
    %621 = comb.mux %620, %c3_i4_187, %613 : i4
    %622 = comb.mux %620, %592, %614 : i32
    %623 = comb.mux %620, %593, %615 : i32
    %624 = comb.mux %620, %594, %616 : i32
    %625 = comb.mux %620, %595, %617 : i32
    %626 = comb.icmp eq %602, %false : i1
    %627 = comb.and %619, %626 : i1
    %c5_i4_188 = hw.constant 5 : i4
    %628 = comb.mux %627, %c5_i4_188, %621 : i4
    %629 = comb.mux %627, %592, %622 : i32
    %630 = comb.mux %627, %593, %623 : i32
    %631 = comb.mux %627, %594, %624 : i32
    %632 = comb.mux %627, %595, %625 : i32
    %c3_i4_189 = hw.constant 3 : i4
    %633 = comb.icmp eq %542, %c3_i4_189 : i4
    %634 = comb.and %0, %633 : i1
    %c6_i4_190 = hw.constant 6 : i4
    %635 = comb.mux %634, %c6_i4_190, %628 : i4
    %636 = comb.mux %634, %592, %629 : i32
    %637 = comb.mux %634, %593, %630 : i32
    %638 = comb.mux %634, %594, %631 : i32
    %639 = comb.mux %634, %595, %632 : i32
    %640 = comb.mux %634, %593, %596 : i32
    %641 = comb.mux %634, %c0_i32_179, %597 : i32
    %c4_i4_191 = hw.constant 4 : i4
    %642 = comb.icmp eq %542, %c4_i4_191 : i4
    %643 = comb.and %0, %642 : i1
    %c2_i4_192 = hw.constant 2 : i4
    %644 = comb.mux %643, %c2_i4_192, %635 : i4
    %645 = comb.mux %643, %592, %636 : i32
    %646 = comb.mux %643, %593, %637 : i32
    %647 = comb.mux %643, %594, %638 : i32
    %648 = comb.mux %643, %603, %639 : i32
    %c5_i4_193 = hw.constant 5 : i4
    %649 = comb.icmp eq %542, %c5_i4_193 : i4
    %650 = comb.and %0, %649 : i1
    %c0_i4_194 = hw.constant 0 : i4
    %651 = comb.mux %650, %c0_i4_194, %644 : i4
    %652 = comb.add %544, %594 : i32
    %653 = comb.mux %650, %652, %545 : i32
    %c6_i4_195 = hw.constant 6 : i4
    %654 = comb.icmp eq %542, %c6_i4_195 : i4
    %655 = comb.and %0, %654 : i1
    %656 = comb.and %655, %606 : i1
    %c7_i4_196 = hw.constant 7 : i4
    %657 = comb.mux %656, %c7_i4_196, %651 : i4
    %658 = comb.mux %656, %592, %645 : i32
    %659 = comb.mux %656, %593, %646 : i32
    %660 = comb.mux %656, %594, %647 : i32
    %661 = comb.mux %656, %595, %648 : i32
    %662 = comb.mux %656, %596, %640 : i32
    %663 = comb.mux %656, %597, %641 : i32
    %664 = comb.icmp eq %606, %false : i1
    %665 = comb.and %655, %664 : i1
    %c-7_i4_197 = hw.constant -7 : i4
    %666 = comb.mux %665, %c-7_i4_197, %657 : i4
    %667 = comb.mux %665, %592, %658 : i32
    %668 = comb.mux %665, %593, %659 : i32
    %669 = comb.mux %665, %594, %660 : i32
    %670 = comb.mux %665, %595, %661 : i32
    %671 = comb.mux %665, %596, %662 : i32
    %672 = comb.mux %665, %597, %663 : i32
    %c7_i4_198 = hw.constant 7 : i4
    %673 = comb.icmp eq %542, %c7_i4_198 : i4
    %674 = comb.and %0, %673 : i1
    %c-8_i4_199 = hw.constant -8 : i4
    %675 = comb.mux %674, %c-8_i4_199, %666 : i4
    %676 = comb.mux %674, %592, %667 : i32
    %677 = comb.mux %674, %593, %668 : i32
    %678 = comb.mux %674, %594, %669 : i32
    %679 = comb.mux %674, %595, %670 : i32
    %680 = comb.mux %674, %608, %671 : i32
    %681 = comb.mux %674, %597, %672 : i32
    %c-8_i4_200 = hw.constant -8 : i4
    %682 = comb.icmp eq %542, %c-8_i4_200 : i4
    %683 = comb.and %0, %682 : i1
    %c6_i4_201 = hw.constant 6 : i4
    %684 = comb.mux %683, %c6_i4_201, %675 : i4
    %685 = comb.mux %683, %592, %676 : i32
    %686 = comb.mux %683, %593, %677 : i32
    %687 = comb.mux %683, %594, %678 : i32
    %688 = comb.mux %683, %595, %679 : i32
    %689 = comb.mux %683, %596, %680 : i32
    %690 = comb.mux %683, %609, %681 : i32
    %c-7_i4_202 = hw.constant -7 : i4
    %691 = comb.icmp eq %542, %c-7_i4_202 : i4
    %692 = comb.and %0, %691 : i1
    %c4_i4_203 = hw.constant 4 : i4
    %693 = comb.mux %692, %c4_i4_203, %684 : i4
    %694 = comb.mux %692, %592, %685 : i32
    %695 = comb.mux %692, %593, %686 : i32
    %696 = comb.mux %692, %610, %687 : i32
    %697 = comb.mux %692, %595, %688 : i32
    %c1_i3_204 = hw.constant 1 : i3
    %698 = comb.icmp ugt %45, %c1_i3_204 : i3
    %699 = comb.sub %45, %c1_i3_204 : i3
    %700 = comb.sub %561, %90 : i3
    %701 = comb.icmp ugt %700, %c1_i3_204 : i3
    %702 = comb.mux %16, %698, %701 : i1
    %703 = comb.sub %561, %c1_i3_204 : i3
    %c1_i4_205 = hw.constant 1 : i4
    %c4_i4_206 = hw.constant 4 : i4
    %c-7_i4_207 = hw.constant -7 : i4
    %c-2_i4 = hw.constant -2 : i4
    %704 = comb.extract %703 from 0 : (i3) -> i1
    %705 = comb.mux %704, %c4_i4_206, %c1_i4_205 : i4
    %706 = comb.mux %704, %c-2_i4, %c-7_i4_207 : i4
    %707 = comb.extract %703 from 1 : (i3) -> i1
    %708 = comb.mux %707, %706, %705 : i4
    %c1_i4_208 = hw.constant 1 : i4
    %c4_i4_209 = hw.constant 4 : i4
    %c-7_i4_210 = hw.constant -7 : i4
    %c-2_i4_211 = hw.constant -2 : i4
    %709 = comb.extract %699 from 0 : (i3) -> i1
    %710 = comb.mux %709, %c4_i4_209, %c1_i4_208 : i4
    %711 = comb.mux %709, %c-2_i4_211, %c-7_i4_210 : i4
    %712 = comb.extract %699 from 1 : (i3) -> i1
    %713 = comb.mux %712, %711, %710 : i4
    %714 = comb.mux %16, %713, %708 : i4
    %c1_i4_212 = hw.constant 1 : i4
    %c4_i4_213 = hw.constant 4 : i4
    %c-7_i4_214 = hw.constant -7 : i4
    %c-2_i4_215 = hw.constant -2 : i4
    %715 = comb.extract %90 from 0 : (i3) -> i1
    %716 = comb.mux %715, %c4_i4_213, %c1_i4_212 : i4
    %717 = comb.mux %715, %c-2_i4_215, %c-7_i4_214 : i4
    %718 = comb.extract %90 from 1 : (i3) -> i1
    %719 = comb.mux %718, %717, %716 : i4
    %c1_i4_216 = hw.constant 1 : i4
    %720 = comb.mux %16, %c1_i4_216, %719 : i4
    %721 = comb.sub %93, %246 : i3
    %722 = comb.icmp ugt %721, %c1_i3_204 : i3
    %723 = comb.mux %16, %698, %722 : i1
    %724 = comb.sub %93, %c1_i3_204 : i3
    %c0_i4_217 = hw.constant 0 : i4
    %c5_i4_218 = hw.constant 5 : i4
    %c-8_i4_219 = hw.constant -8 : i4
    %c-1_i4 = hw.constant -1 : i4
    %725 = comb.extract %724 from 0 : (i3) -> i1
    %726 = comb.mux %725, %c5_i4_218, %c0_i4_217 : i4
    %727 = comb.mux %725, %c-1_i4, %c-8_i4_219 : i4
    %728 = comb.extract %724 from 1 : (i3) -> i1
    %729 = comb.mux %728, %727, %726 : i4
    %c0_i4_220 = hw.constant 0 : i4
    %c5_i4_221 = hw.constant 5 : i4
    %c-8_i4_222 = hw.constant -8 : i4
    %c-1_i4_223 = hw.constant -1 : i4
    %730 = comb.extract %699 from 0 : (i3) -> i1
    %731 = comb.mux %730, %c5_i4_221, %c0_i4_220 : i4
    %732 = comb.mux %730, %c-1_i4_223, %c-8_i4_222 : i4
    %733 = comb.extract %699 from 1 : (i3) -> i1
    %734 = comb.mux %733, %732, %731 : i4
    %735 = comb.mux %16, %734, %729 : i4
    %c0_i4_224 = hw.constant 0 : i4
    %c5_i4_225 = hw.constant 5 : i4
    %c-8_i4_226 = hw.constant -8 : i4
    %c-1_i4_227 = hw.constant -1 : i4
    %736 = comb.extract %246 from 0 : (i3) -> i1
    %737 = comb.mux %736, %c5_i4_225, %c0_i4_224 : i4
    %738 = comb.mux %736, %c-1_i4_227, %c-8_i4_226 : i4
    %739 = comb.extract %246 from 1 : (i3) -> i1
    %740 = comb.mux %739, %738, %737 : i4
    %c0_i4_228 = hw.constant 0 : i4
    %741 = comb.mux %16, %c0_i4_228, %740 : i4
    %742 = comb.sub %249, %402 : i3
    %743 = comb.icmp ugt %742, %c1_i3_204 : i3
    %744 = comb.mux %16, %698, %743 : i1
    %745 = comb.sub %249, %c1_i3_204 : i3
    %c3_i4_229 = hw.constant 3 : i4
    %c6_i4_230 = hw.constant 6 : i4
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %746 = comb.extract %745 from 0 : (i3) -> i1
    %747 = comb.mux %746, %c6_i4_230, %c3_i4_229 : i4
    %748 = comb.mux %746, %c-4_i4, %c-5_i4 : i4
    %749 = comb.extract %745 from 1 : (i3) -> i1
    %750 = comb.mux %749, %748, %747 : i4
    %c3_i4_231 = hw.constant 3 : i4
    %c6_i4_232 = hw.constant 6 : i4
    %c-5_i4_233 = hw.constant -5 : i4
    %c-4_i4_234 = hw.constant -4 : i4
    %751 = comb.extract %699 from 0 : (i3) -> i1
    %752 = comb.mux %751, %c6_i4_232, %c3_i4_231 : i4
    %753 = comb.mux %751, %c-4_i4_234, %c-5_i4_233 : i4
    %754 = comb.extract %699 from 1 : (i3) -> i1
    %755 = comb.mux %754, %753, %752 : i4
    %756 = comb.mux %16, %755, %750 : i4
    %c3_i4_235 = hw.constant 3 : i4
    %c6_i4_236 = hw.constant 6 : i4
    %c-5_i4_237 = hw.constant -5 : i4
    %c-4_i4_238 = hw.constant -4 : i4
    %757 = comb.extract %402 from 0 : (i3) -> i1
    %758 = comb.mux %757, %c6_i4_236, %c3_i4_235 : i4
    %759 = comb.mux %757, %c-4_i4_238, %c-5_i4_237 : i4
    %760 = comb.extract %402 from 1 : (i3) -> i1
    %761 = comb.mux %760, %759, %758 : i4
    %c3_i4_239 = hw.constant 3 : i4
    %762 = comb.mux %16, %c3_i4_239, %761 : i4
    %763 = comb.sub %405, %558 : i3
    %764 = comb.icmp ugt %763, %c1_i3_204 : i3
    %765 = comb.mux %16, %698, %764 : i1
    %766 = comb.sub %405, %c1_i3_204 : i3
    %c2_i4_240 = hw.constant 2 : i4
    %c7_i4_241 = hw.constant 7 : i4
    %c-6_i4 = hw.constant -6 : i4
    %c-3_i4 = hw.constant -3 : i4
    %767 = comb.extract %766 from 0 : (i3) -> i1
    %768 = comb.mux %767, %c7_i4_241, %c2_i4_240 : i4
    %769 = comb.mux %767, %c-3_i4, %c-6_i4 : i4
    %770 = comb.extract %766 from 1 : (i3) -> i1
    %771 = comb.mux %770, %769, %768 : i4
    %c2_i4_242 = hw.constant 2 : i4
    %c7_i4_243 = hw.constant 7 : i4
    %c-6_i4_244 = hw.constant -6 : i4
    %c-3_i4_245 = hw.constant -3 : i4
    %772 = comb.extract %699 from 0 : (i3) -> i1
    %773 = comb.mux %772, %c7_i4_243, %c2_i4_242 : i4
    %774 = comb.mux %772, %c-3_i4_245, %c-6_i4_244 : i4
    %775 = comb.extract %699 from 1 : (i3) -> i1
    %776 = comb.mux %775, %774, %773 : i4
    %777 = comb.mux %16, %776, %771 : i4
    %c2_i4_246 = hw.constant 2 : i4
    %c7_i4_247 = hw.constant 7 : i4
    %c-6_i4_248 = hw.constant -6 : i4
    %c-3_i4_249 = hw.constant -3 : i4
    %778 = comb.extract %558 from 0 : (i3) -> i1
    %779 = comb.mux %778, %c7_i4_247, %c2_i4_246 : i4
    %780 = comb.mux %778, %c-3_i4_249, %c-6_i4_248 : i4
    %781 = comb.extract %558 from 1 : (i3) -> i1
    %782 = comb.mux %781, %780, %779 : i4
    %c2_i4_250 = hw.constant 2 : i4
    %783 = comb.mux %16, %c2_i4_250, %782 : i4
    %784 = comb.and %75, %231 : i1
    %785 = comb.and %784, %387 : i1
    %786 = comb.and %785, %543 : i1
    %787 = comb.and %19, %786 : i1
    %788 = comb.add %76, %232 : i32
    %789 = comb.add %788, %388 : i32
    %790 = comb.add %789, %544 : i32
    %791 = comb.mux %787, %790, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %792 = comb.mux %787, %c-1_i2, %17 : i2
    %c-1_i2_251 = hw.constant -1 : i2
    %793 = comb.icmp eq %1, %c-1_i2_251 : i2
    %794 = comb.and %0, %793 : i1
    %c0_i2_252 = hw.constant 0 : i2
    %795 = comb.mux %794, %c0_i2_252, %792 : i2
    %796 = comb.mux %794, %14, %2 : i32
    %797 = comb.mux %794, %true, %false : i1
    %798 = comb.mux %rst, %c0_i2, %795 : i2
    %799 = comb.mux %rst, %c0_i32, %796 : i32
    %800 = comb.mux %rst, %false, %797 : i1
    %801 = comb.mux %rst, %c0_i32_1, %11 : i32
    %802 = comb.mux %rst, %c0_i32_2, %12 : i32
    %803 = comb.mux %rst, %c0_i32_3, %13 : i32
    %804 = comb.mux %rst, %c0_i32_4, %791 : i32
    %805 = comb.mux %rst, %c0_i32_10, %26 : i32
    %806 = comb.mux %rst, %c0_i32_11, %29 : i32
    %807 = comb.mux %rst, %c0_i4, %32 : i4
    %808 = comb.mux %rst, %c0_i3, %91 : i3
    %809 = comb.mux %rst, %c-4_i3_22, %562 : i3
    %810 = comb.mux %rst, %false, %702 : i1
    %811 = comb.mux %rst, %c0_i4_23, %714 : i4
    %812 = comb.mux %rst, %c0_i4_24, %720 : i4
    %813 = comb.mux %rst, %c0_i3_25, %247 : i3
    %814 = comb.mux %rst, %c-4_i3_27, %94 : i3
    %815 = comb.mux %rst, %false, %723 : i1
    %816 = comb.mux %rst, %c0_i4_28, %735 : i4
    %817 = comb.mux %rst, %c0_i4_29, %741 : i4
    %818 = comb.mux %rst, %c0_i3_30, %403 : i3
    %819 = comb.mux %rst, %c-4_i3_32, %250 : i3
    %820 = comb.mux %rst, %false, %744 : i1
    %821 = comb.mux %rst, %c0_i4_33, %756 : i4
    %822 = comb.mux %rst, %c0_i4_34, %762 : i4
    %823 = comb.mux %rst, %c0_i3_35, %559 : i3
    %824 = comb.mux %rst, %c-4_i3_37, %406 : i3
    %825 = comb.mux %rst, %false, %765 : i1
    %826 = comb.mux %rst, %c0_i4_38, %777 : i4
    %827 = comb.mux %rst, %c0_i4_39, %783 : i4
    %828 = comb.mux %rst, %c0_i4_40, %225 : i4
    %829 = comb.mux %rst, %false, %122 : i1
    %830 = comb.mux %rst, %c0_i32_41, %185 : i32
    %831 = comb.mux %rst, %c0_i32_48, %131 : i32
    %832 = comb.mux %rst, %c0_i32_49, %226 : i32
    %833 = comb.mux %rst, %c0_i32_50, %227 : i32
    %834 = comb.mux %rst, %c0_i32_51, %228 : i32
    %835 = comb.mux %rst, %c0_i32_52, %229 : i32
    %836 = comb.mux %rst, %c0_i32_53, %221 : i32
    %837 = comb.mux %rst, %c0_i32_54, %222 : i32
    %838 = comb.mux %rst, %c0_i4_72, %381 : i4
    %839 = comb.mux %rst, %false, %278 : i1
    %840 = comb.mux %rst, %c0_i32_73, %341 : i32
    %841 = comb.mux %rst, %c0_i32_83, %287 : i32
    %842 = comb.mux %rst, %c0_i32_84, %382 : i32
    %843 = comb.mux %rst, %c0_i32_85, %383 : i32
    %844 = comb.mux %rst, %c0_i32_86, %384 : i32
    %845 = comb.mux %rst, %c0_i32_87, %385 : i32
    %846 = comb.mux %rst, %c0_i32_88, %377 : i32
    %847 = comb.mux %rst, %c0_i32_89, %378 : i32
    %848 = comb.mux %rst, %c0_i4_116, %537 : i4
    %849 = comb.mux %rst, %false, %434 : i1
    %850 = comb.mux %rst, %c0_i32_117, %497 : i32
    %851 = comb.mux %rst, %c0_i32_127, %443 : i32
    %852 = comb.mux %rst, %c0_i32_128, %538 : i32
    %853 = comb.mux %rst, %c0_i32_129, %539 : i32
    %854 = comb.mux %rst, %c0_i32_130, %540 : i32
    %855 = comb.mux %rst, %c0_i32_131, %541 : i32
    %856 = comb.mux %rst, %c0_i32_132, %533 : i32
    %857 = comb.mux %rst, %c0_i32_133, %534 : i32
    %858 = comb.mux %rst, %c0_i4_160, %693 : i4
    %859 = comb.mux %rst, %false, %590 : i1
    %860 = comb.mux %rst, %c0_i32_161, %653 : i32
    %861 = comb.mux %rst, %c0_i32_171, %599 : i32
    %862 = comb.mux %rst, %c0_i32_172, %694 : i32
    %863 = comb.mux %rst, %c0_i32_173, %695 : i32
    %864 = comb.mux %rst, %c0_i32_174, %696 : i32
    %865 = comb.mux %rst, %c0_i32_175, %697 : i32
    %866 = comb.mux %rst, %c0_i32_176, %689 : i32
    %867 = comb.mux %rst, %c0_i32_177, %690 : i32
    %868 = comb.icmp eq %4, %false : i1
    hw.output %2, %868, %3 : i32, i1, i1
  }
}

