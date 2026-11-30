module attributes {hls.contract_version = 7 : i32} {
  hw.module @omp_nested_reduce(in %clk : i1, in %rst : i1, in %start : i1, in %arg0 : i32, in %arg1 : i32, in %arg2 : i32, out result : i32, out busy : i1, out done : i1) attributes {hls.partition_plans = [{fork = "f0_", lanes = [array<i32: 1, 2, 5, 6>, array<i32: 0, 3, 4, 7>], policy = "ring", steal_limit = 1 : i32, version = 1 : i32}, {fork = "f0_w0_c0_", lanes = [array<i32: 1, 2, 5, 6>, array<i32: 0, 3, 4, 7>], policy = "ring", steal_limit = 1 : i32, version = 1 : i32}, {fork = "f0_w1_c0_", lanes = [array<i32: 1, 2, 5, 6>, array<i32: 0, 3, 4, 7>], policy = "ring", steal_limit = 1 : i32, version = 1 : i32}]} {
    %false = hw.constant false
    %true = hw.constant true
    %0 = comb.icmp eq %rst, %false : i1
    %c0_i2 = hw.constant 0 : i2
    %state = sv.reg : !hw.inout<i2> 
    %1 = sv.read_inout %state : !hw.inout<i2>
    sv.alwaysff(posedge %clk) {
      sv.passign %state, %977 : i2
    }
    %c0_i32 = hw.constant 0 : i32
    %result_reg = sv.reg : !hw.inout<i32> 
    %2 = sv.read_inout %result_reg : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %result_reg, %978 : i32
    }
    %done_reg = sv.reg : !hw.inout<i1> 
    %3 = sv.read_inout %done_reg : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %done_reg, %979 : i1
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
      sv.passign %sreg0, %980 : i32
    }
    %c0_i32_2 = hw.constant 0 : i32
    %sreg1 = sv.reg : !hw.inout<i32> 
    %8 = sv.read_inout %sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg1, %981 : i32
    }
    %c0_i32_3 = hw.constant 0 : i32
    %sreg2 = sv.reg : !hw.inout<i32> 
    %9 = sv.read_inout %sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg2, %982 : i32
    }
    %c0_i32_4 = hw.constant 0 : i32
    %sreg3 = sv.reg : !hw.inout<i32> 
    %10 = sv.read_inout %sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %sreg3, %983 : i32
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
    %f0_task_base = sv.reg : !hw.inout<i32> 
    %25 = sv.read_inout %f0_task_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_base, %984 : i32
    }
    %26 = comb.mux %16, %c0_i32_6, %25 : i32
    %c3_i32 = hw.constant 3 : i32
    %27 = comb.shru %22, %c3_i32 : i32
    %c0_i32_12 = hw.constant 0 : i32
    %f0_task_width = sv.reg : !hw.inout<i32> 
    %28 = sv.read_inout %f0_task_width : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_width, %985 : i32
    }
    %29 = comb.mux %16, %27, %28 : i32
    %30 = comb.extract %22 from 0 : (i32) -> i3
    %c0_i3 = hw.constant 0 : i3
    %f0_task_rem = sv.reg : !hw.inout<i3> 
    %31 = sv.read_inout %f0_task_rem : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_task_rem, %986 : i3
    }
    %32 = comb.mux %16, %30, %31 : i3
    %c0_i32_13 = hw.constant 0 : i32
    %33 = comb.icmp eq %28, %c0_i32_13 : i32
    %c1_i32_14 = hw.constant 1 : i32
    %34 = comb.shl %28, %c1_i32_14 : i32
    %c0_i32_15 = hw.constant 0 : i32
    %c0_i32_16 = hw.constant 0 : i32
    %c1_i32_17 = hw.constant 1 : i32
    %35 = comb.shl %34, %c1_i32_17 : i32
    %36 = comb.add %35, %34 : i32
    %c3_i32_18 = hw.constant 3 : i32
    %37 = comb.shru %22, %c3_i32_18 : i32
    %c0_i32_19 = hw.constant 0 : i32
    %38 = comb.icmp eq %37, %c0_i32_19 : i32
    %c7_i32 = hw.constant 7 : i32
    %39 = comb.and %22, %c7_i32 : i32
    %c1_i32_20 = hw.constant 1 : i32
    %40 = comb.add %39, %c1_i32_20 : i32
    %c1_i32_21 = hw.constant 1 : i32
    %41 = comb.shru %40, %c1_i32_21 : i32
    %42 = comb.extract %41 from 0 : (i32) -> i3
    %c-4_i3 = hw.constant -4 : i3
    %43 = comb.mux %38, %42, %c-4_i3 : i3
    %c0_i3_22 = hw.constant 0 : i3
    %f0_lane0_head = sv.reg : !hw.inout<i3> 
    %44 = sv.read_inout %f0_lane0_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_head, %987 : i3
    }
    %c0_i3_23 = hw.constant 0 : i3
    %45 = comb.mux %16, %c0_i3_23, %44 : i3
    %c-4_i3_24 = hw.constant -4 : i3
    %f0_lane0_tail = sv.reg : !hw.inout<i3> 
    %46 = sv.read_inout %f0_lane0_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_tail, %988 : i3
    }
    %47 = comb.mux %16, %43, %46 : i3
    %f0_lane0_can_donate = sv.reg : !hw.inout<i1> 
    %48 = sv.read_inout %f0_lane0_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_can_donate, %989 : i1
    }
    %c0_i3_25 = hw.constant 0 : i3
    %f0_lane0_donate_tid = sv.reg : !hw.inout<i3> 
    %49 = sv.read_inout %f0_lane0_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_donate_tid, %990 : i3
    }
    %c0_i3_26 = hw.constant 0 : i3
    %f0_lane0_local_tid = sv.reg : !hw.inout<i3> 
    %50 = sv.read_inout %f0_lane0_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane0_local_tid, %991 : i3
    }
    %c0_i3_27 = hw.constant 0 : i3
    %f0_lane1_head = sv.reg : !hw.inout<i3> 
    %51 = sv.read_inout %f0_lane1_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_head, %992 : i3
    }
    %c0_i3_28 = hw.constant 0 : i3
    %52 = comb.mux %16, %c0_i3_28, %51 : i3
    %c-4_i3_29 = hw.constant -4 : i3
    %f0_lane1_tail = sv.reg : !hw.inout<i3> 
    %53 = sv.read_inout %f0_lane1_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_tail, %993 : i3
    }
    %54 = comb.mux %16, %43, %53 : i3
    %f0_lane1_can_donate = sv.reg : !hw.inout<i1> 
    %55 = sv.read_inout %f0_lane1_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_can_donate, %994 : i1
    }
    %c0_i3_30 = hw.constant 0 : i3
    %f0_lane1_donate_tid = sv.reg : !hw.inout<i3> 
    %56 = sv.read_inout %f0_lane1_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_donate_tid, %995 : i3
    }
    %c0_i3_31 = hw.constant 0 : i3
    %f0_lane1_local_tid = sv.reg : !hw.inout<i3> 
    %57 = sv.read_inout %f0_lane1_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_lane1_local_tid, %996 : i3
    }
    %c0_i3_32 = hw.constant 0 : i3
    %f0_w0_state = sv.reg : !hw.inout<i3> 
    %58 = sv.read_inout %f0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_state, %997 : i3
    }
    %f0_w0_done = sv.reg : !hw.inout<i1> 
    %59 = sv.read_inout %f0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_done, %998 : i1
    }
    %c0_i32_33 = hw.constant 0 : i32
    %f0_w0_res = sv.reg : !hw.inout<i32> 
    %60 = sv.read_inout %f0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_res, %999 : i32
    }
    %61 = comb.mux %16, %c0_i32_33, %60 : i32
    %c0_i3_34 = hw.constant 0 : i3
    %62 = comb.icmp eq %58, %c0_i3_34 : i3
    %63 = comb.and %19, %62 : i1
    %64 = comb.icmp eq %44, %46 : i3
    %c1_i3 = hw.constant 1 : i3
    %65 = comb.icmp eq %64, %false : i1
    %66 = comb.and %63, %65 : i1
    %67 = comb.and %55, %true : i1
    %68 = comb.and %63, %64 : i1
    %69 = comb.and %68, %67 : i1
    %70 = comb.icmp eq %55, %false : i1
    %71 = comb.and %63, %64 : i1
    %72 = comb.and %71, %70 : i1
    %73 = comb.add %44, %c1_i3 : i3
    %74 = comb.mux %66, %73, %44 : i3
    %c0_i3_35 = hw.constant 0 : i3
    %75 = comb.mux %16, %c0_i3_35, %74 : i3
    %76 = comb.sub %53, %c1_i3 : i3
    %77 = comb.mux %69, %76, %53 : i3
    %78 = comb.mux %16, %43, %77 : i3
    %79 = comb.mux %69, %56, %50 : i3
    %80 = comb.or %66, %69 : i1
    %81 = comb.extract %79 from 0 : (i3) -> i1
    %82 = comb.icmp ult %79, %31 : i3
    %83 = comb.mux %82, %79, %31 : i3
    %c0_i29 = hw.constant 0 : i29
    %84 = comb.concat %c0_i29, %83 : i29, i3
    %85 = comb.extract %81 from 0 : (i1) -> i1
    %86 = comb.mux %85, %28, %c0_i32_15 : i32
    %c0_i32_36 = hw.constant 0 : i32
    %87 = comb.extract %79 from 1 : (i3) -> i2
    %88 = comb.extract %87 from 0 : (i2) -> i1
    %89 = comb.mux %88, %34, %c0_i32_16 : i32
    %90 = comb.mux %88, %36, %35 : i32
    %91 = comb.extract %87 from 1 : (i2) -> i1
    %92 = comb.mux %91, %90, %89 : i32
    %93 = comb.add %25, %92 : i32
    %94 = comb.add %86, %84 : i32
    %95 = comb.add %93, %94 : i32
    %c0_i32_37 = hw.constant 0 : i32
    %c1_i32_38 = hw.constant 1 : i32
    %96 = comb.mux %82, %c1_i32_38, %c0_i32_37 : i32
    %97 = comb.add %28, %96 : i32
    %98 = comb.add %95, %97 : i32
    %c0_i32_39 = hw.constant 0 : i32
    %99 = comb.icmp ne %97, %c0_i32_39 : i32
    %100 = comb.and %80, %99 : i1
    %c1_i3_40 = hw.constant 1 : i3
    %101 = comb.mux %100, %c1_i3_40, %58 : i3
    %102 = comb.mux %72, %true, %59 : i1
    %103 = comb.mux %16, %false, %102 : i1
    %c0_i32_41 = hw.constant 0 : i32
    %f0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %104 = sv.read_inout %f0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg0, %1000 : i32
    }
    %c0_i32_42 = hw.constant 0 : i32
    %f0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %105 = sv.read_inout %f0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg1, %1001 : i32
    }
    %c0_i32_43 = hw.constant 0 : i32
    %f0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %106 = sv.read_inout %f0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg2, %1002 : i32
    }
    %c0_i32_44 = hw.constant 0 : i32
    %f0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %107 = sv.read_inout %f0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg3, %1003 : i32
    }
    %c0_i32_45 = hw.constant 0 : i32
    %f0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %108 = sv.read_inout %f0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg4, %1004 : i32
    }
    %c0_i32_46 = hw.constant 0 : i32
    %f0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %109 = sv.read_inout %f0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_sreg5, %1005 : i32
    }
    %110 = comb.mux %100, %95, %105 : i32
    %111 = comb.mux %100, %98, %104 : i32
    %112 = comb.mux %100, %8, %106 : i32
    %113 = comb.mux %100, %9, %107 : i32
    %c0_i32_47 = hw.constant 0 : i32
    %c0_i32_48 = hw.constant 0 : i32
    %c0_i32_49 = hw.constant 0 : i32
    %c1_i32_50 = hw.constant 1 : i32
    %114 = comb.icmp slt %108, %104 : i32
    %115 = comb.add %c0_i32_48, %109 : i32
    %116 = comb.add %107, %115 : i32
    %117 = comb.add %108, %c1_i32_50 : i32
    %c1_i3_51 = hw.constant 1 : i3
    %118 = comb.icmp eq %58, %c1_i3_51 : i3
    %119 = comb.and %0, %118 : i1
    %c2_i3 = hw.constant 2 : i3
    %120 = comb.mux %119, %c2_i3, %101 : i3
    %121 = comb.mux %119, %106, %110 : i32
    %122 = comb.mux %119, %107, %112 : i32
    %123 = comb.mux %119, %c0_i32_47, %113 : i32
    %124 = comb.mux %119, %105, %108 : i32
    %c2_i3_52 = hw.constant 2 : i3
    %125 = comb.icmp eq %58, %c2_i3_52 : i3
    %126 = comb.and %0, %125 : i1
    %127 = comb.and %126, %114 : i1
    %c3_i3 = hw.constant 3 : i3
    %128 = comb.mux %127, %c3_i3, %120 : i3
    %129 = comb.mux %127, %105, %121 : i32
    %130 = comb.mux %127, %106, %122 : i32
    %131 = comb.mux %127, %107, %123 : i32
    %132 = comb.mux %127, %108, %124 : i32
    %133 = comb.icmp eq %114, %false : i1
    %134 = comb.and %126, %133 : i1
    %c-1_i3 = hw.constant -1 : i3
    %135 = comb.mux %134, %c-1_i3, %128 : i3
    %136 = comb.mux %134, %105, %129 : i32
    %137 = comb.mux %134, %106, %130 : i32
    %138 = comb.mux %134, %107, %131 : i32
    %139 = comb.mux %134, %108, %132 : i32
    %c3_i3_53 = hw.constant 3 : i3
    %140 = comb.icmp eq %58, %c3_i3_53 : i3
    %141 = comb.and %0, %140 : i1
    %c-4_i3_54 = hw.constant -4 : i3
    %142 = comb.mux %141, %c-4_i3_54, %135 : i3
    %c-4_i3_55 = hw.constant -4 : i3
    %143 = comb.icmp eq %58, %c-4_i3_55 : i3
    %144 = comb.and %0, %143 : i1
    %145 = comb.icmp sgt %105, %c0_i32_49 : i32
    %146 = comb.sub %105, %c0_i32_49 : i32
    %c0_i32_56 = hw.constant 0 : i32
    %147 = comb.mux %145, %146, %c0_i32_56 : i32
    %c1_i32_57 = hw.constant 1 : i32
    %148 = comb.shru %147, %c1_i32_57 : i32
    %c1_i32_58 = hw.constant 1 : i32
    %149 = comb.and %147, %c1_i32_58 : i32
    %c0_i32_59 = hw.constant 0 : i32
    %f0_w0_c0_task_base = sv.reg : !hw.inout<i32> 
    %150 = sv.read_inout %f0_w0_c0_task_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_task_base, %1006 : i32
    }
    %151 = comb.mux %141, %c0_i32_49, %150 : i32
    %c3_i32_60 = hw.constant 3 : i32
    %152 = comb.shru %147, %c3_i32_60 : i32
    %c0_i32_61 = hw.constant 0 : i32
    %f0_w0_c0_task_width = sv.reg : !hw.inout<i32> 
    %153 = sv.read_inout %f0_w0_c0_task_width : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_task_width, %1007 : i32
    }
    %154 = comb.mux %141, %152, %153 : i32
    %155 = comb.extract %147 from 0 : (i32) -> i3
    %c0_i3_62 = hw.constant 0 : i3
    %f0_w0_c0_task_rem = sv.reg : !hw.inout<i3> 
    %156 = sv.read_inout %f0_w0_c0_task_rem : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_task_rem, %1008 : i3
    }
    %157 = comb.mux %141, %155, %156 : i3
    %c0_i32_63 = hw.constant 0 : i32
    %158 = comb.icmp eq %153, %c0_i32_63 : i32
    %c1_i32_64 = hw.constant 1 : i32
    %159 = comb.shl %153, %c1_i32_64 : i32
    %c0_i32_65 = hw.constant 0 : i32
    %c0_i32_66 = hw.constant 0 : i32
    %c1_i32_67 = hw.constant 1 : i32
    %160 = comb.shl %159, %c1_i32_67 : i32
    %161 = comb.add %160, %159 : i32
    %c3_i32_68 = hw.constant 3 : i32
    %162 = comb.shru %147, %c3_i32_68 : i32
    %c0_i32_69 = hw.constant 0 : i32
    %163 = comb.icmp eq %162, %c0_i32_69 : i32
    %c7_i32_70 = hw.constant 7 : i32
    %164 = comb.and %147, %c7_i32_70 : i32
    %c1_i32_71 = hw.constant 1 : i32
    %165 = comb.add %164, %c1_i32_71 : i32
    %c1_i32_72 = hw.constant 1 : i32
    %166 = comb.shru %165, %c1_i32_72 : i32
    %167 = comb.extract %166 from 0 : (i32) -> i3
    %c-4_i3_73 = hw.constant -4 : i3
    %168 = comb.mux %163, %167, %c-4_i3_73 : i3
    %c0_i3_74 = hw.constant 0 : i3
    %f0_w0_c0_lane0_head = sv.reg : !hw.inout<i3> 
    %169 = sv.read_inout %f0_w0_c0_lane0_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane0_head, %1009 : i3
    }
    %c0_i3_75 = hw.constant 0 : i3
    %170 = comb.mux %141, %c0_i3_75, %169 : i3
    %c-4_i3_76 = hw.constant -4 : i3
    %f0_w0_c0_lane0_tail = sv.reg : !hw.inout<i3> 
    %171 = sv.read_inout %f0_w0_c0_lane0_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane0_tail, %1010 : i3
    }
    %172 = comb.mux %141, %168, %171 : i3
    %f0_w0_c0_lane0_can_donate = sv.reg : !hw.inout<i1> 
    %173 = sv.read_inout %f0_w0_c0_lane0_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane0_can_donate, %1011 : i1
    }
    %c0_i3_77 = hw.constant 0 : i3
    %f0_w0_c0_lane0_donate_tid = sv.reg : !hw.inout<i3> 
    %174 = sv.read_inout %f0_w0_c0_lane0_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane0_donate_tid, %1012 : i3
    }
    %c0_i3_78 = hw.constant 0 : i3
    %f0_w0_c0_lane0_local_tid = sv.reg : !hw.inout<i3> 
    %175 = sv.read_inout %f0_w0_c0_lane0_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane0_local_tid, %1013 : i3
    }
    %c0_i3_79 = hw.constant 0 : i3
    %f0_w0_c0_lane1_head = sv.reg : !hw.inout<i3> 
    %176 = sv.read_inout %f0_w0_c0_lane1_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane1_head, %1014 : i3
    }
    %c0_i3_80 = hw.constant 0 : i3
    %177 = comb.mux %141, %c0_i3_80, %176 : i3
    %c-4_i3_81 = hw.constant -4 : i3
    %f0_w0_c0_lane1_tail = sv.reg : !hw.inout<i3> 
    %178 = sv.read_inout %f0_w0_c0_lane1_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane1_tail, %1015 : i3
    }
    %179 = comb.mux %141, %168, %178 : i3
    %f0_w0_c0_lane1_can_donate = sv.reg : !hw.inout<i1> 
    %180 = sv.read_inout %f0_w0_c0_lane1_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane1_can_donate, %1016 : i1
    }
    %c0_i3_82 = hw.constant 0 : i3
    %f0_w0_c0_lane1_donate_tid = sv.reg : !hw.inout<i3> 
    %181 = sv.read_inout %f0_w0_c0_lane1_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane1_donate_tid, %1017 : i3
    }
    %c0_i3_83 = hw.constant 0 : i3
    %f0_w0_c0_lane1_local_tid = sv.reg : !hw.inout<i3> 
    %182 = sv.read_inout %f0_w0_c0_lane1_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_lane1_local_tid, %1018 : i3
    }
    %c0_i3_84 = hw.constant 0 : i3
    %f0_w0_c0_w0_state = sv.reg : !hw.inout<i3> 
    %183 = sv.read_inout %f0_w0_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_state, %1019 : i3
    }
    %f0_w0_c0_w0_done = sv.reg : !hw.inout<i1> 
    %184 = sv.read_inout %f0_w0_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_done, %1020 : i1
    }
    %c0_i32_85 = hw.constant 0 : i32
    %f0_w0_c0_w0_res = sv.reg : !hw.inout<i32> 
    %185 = sv.read_inout %f0_w0_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_res, %1021 : i32
    }
    %186 = comb.mux %141, %c0_i32_85, %185 : i32
    %c0_i3_86 = hw.constant 0 : i3
    %187 = comb.icmp eq %183, %c0_i3_86 : i3
    %188 = comb.and %144, %187 : i1
    %189 = comb.icmp eq %169, %171 : i3
    %c1_i3_87 = hw.constant 1 : i3
    %190 = comb.icmp eq %189, %false : i1
    %191 = comb.and %188, %190 : i1
    %192 = comb.and %180, %true : i1
    %193 = comb.and %188, %189 : i1
    %194 = comb.and %193, %192 : i1
    %195 = comb.icmp eq %180, %false : i1
    %196 = comb.and %188, %189 : i1
    %197 = comb.and %196, %195 : i1
    %198 = comb.add %169, %c1_i3_87 : i3
    %199 = comb.mux %191, %198, %169 : i3
    %c0_i3_88 = hw.constant 0 : i3
    %200 = comb.mux %141, %c0_i3_88, %199 : i3
    %201 = comb.sub %178, %c1_i3_87 : i3
    %202 = comb.mux %194, %201, %178 : i3
    %203 = comb.mux %141, %168, %202 : i3
    %204 = comb.mux %194, %181, %175 : i3
    %205 = comb.or %191, %194 : i1
    %206 = comb.extract %204 from 0 : (i3) -> i1
    %207 = comb.icmp ult %204, %156 : i3
    %208 = comb.mux %207, %204, %156 : i3
    %c0_i29_89 = hw.constant 0 : i29
    %209 = comb.concat %c0_i29_89, %208 : i29, i3
    %210 = comb.extract %206 from 0 : (i1) -> i1
    %211 = comb.mux %210, %153, %c0_i32_65 : i32
    %c0_i32_90 = hw.constant 0 : i32
    %212 = comb.extract %204 from 1 : (i3) -> i2
    %213 = comb.extract %212 from 0 : (i2) -> i1
    %214 = comb.mux %213, %159, %c0_i32_66 : i32
    %215 = comb.mux %213, %161, %160 : i32
    %216 = comb.extract %212 from 1 : (i2) -> i1
    %217 = comb.mux %216, %215, %214 : i32
    %218 = comb.add %150, %217 : i32
    %219 = comb.add %211, %209 : i32
    %220 = comb.add %218, %219 : i32
    %c0_i32_91 = hw.constant 0 : i32
    %c1_i32_92 = hw.constant 1 : i32
    %221 = comb.mux %207, %c1_i32_92, %c0_i32_91 : i32
    %222 = comb.add %153, %221 : i32
    %223 = comb.add %220, %222 : i32
    %c0_i32_93 = hw.constant 0 : i32
    %224 = comb.icmp ne %222, %c0_i32_93 : i32
    %225 = comb.and %205, %224 : i1
    %c1_i3_94 = hw.constant 1 : i3
    %226 = comb.mux %225, %c1_i3_94, %183 : i3
    %227 = comb.mux %197, %true, %184 : i1
    %228 = comb.mux %141, %false, %227 : i1
    %c0_i32_95 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %229 = sv.read_inout %f0_w0_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg0, %1022 : i32
    }
    %c0_i32_96 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %230 = sv.read_inout %f0_w0_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg1, %1023 : i32
    }
    %c0_i32_97 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %231 = sv.read_inout %f0_w0_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg2, %1024 : i32
    }
    %c0_i32_98 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %232 = sv.read_inout %f0_w0_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg3, %1025 : i32
    }
    %c0_i32_99 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %233 = sv.read_inout %f0_w0_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg4, %1026 : i32
    }
    %c0_i32_100 = hw.constant 0 : i32
    %f0_w0_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %234 = sv.read_inout %f0_w0_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w0_sreg5, %1027 : i32
    }
    %235 = comb.mux %225, %220, %230 : i32
    %236 = comb.mux %225, %223, %229 : i32
    %237 = comb.mux %225, %106, %231 : i32
    %238 = comb.mux %225, %108, %232 : i32
    %c0_i32_101 = hw.constant 0 : i32
    %c1_i32_102 = hw.constant 1 : i32
    %c1_i32_103 = hw.constant 1 : i32
    %c1_i32_104 = hw.constant 1 : i32
    %239 = comb.icmp slt %233, %229 : i32
    %240 = comb.add %231, %c1_i32_102 : i32
    %241 = comb.add %233, %c1_i32_103 : i32
    %242 = comb.add %232, %234 : i32
    %243 = comb.add %233, %c1_i32_104 : i32
    %c1_i3_105 = hw.constant 1 : i3
    %244 = comb.icmp eq %183, %c1_i3_105 : i3
    %245 = comb.and %0, %244 : i1
    %c2_i3_106 = hw.constant 2 : i3
    %246 = comb.mux %245, %c2_i3_106, %226 : i3
    %247 = comb.mux %245, %231, %235 : i32
    %248 = comb.mux %245, %232, %237 : i32
    %249 = comb.mux %245, %c0_i32_101, %238 : i32
    %250 = comb.mux %245, %230, %233 : i32
    %c2_i3_107 = hw.constant 2 : i3
    %251 = comb.icmp eq %183, %c2_i3_107 : i3
    %252 = comb.and %0, %251 : i1
    %253 = comb.and %252, %239 : i1
    %c3_i3_108 = hw.constant 3 : i3
    %254 = comb.mux %253, %c3_i3_108, %246 : i3
    %255 = comb.mux %253, %230, %247 : i32
    %256 = comb.mux %253, %231, %248 : i32
    %257 = comb.mux %253, %232, %249 : i32
    %258 = comb.mux %253, %233, %250 : i32
    %259 = comb.icmp eq %239, %false : i1
    %260 = comb.and %252, %259 : i1
    %c-1_i3_109 = hw.constant -1 : i3
    %261 = comb.mux %260, %c-1_i3_109, %254 : i3
    %262 = comb.mux %260, %230, %255 : i32
    %263 = comb.mux %260, %231, %256 : i32
    %264 = comb.mux %260, %232, %257 : i32
    %265 = comb.mux %260, %233, %258 : i32
    %c3_i3_110 = hw.constant 3 : i3
    %266 = comb.icmp eq %183, %c3_i3_110 : i3
    %267 = comb.and %0, %266 : i1
    %268 = comb.and %267, %true : i1
    %269 = comb.icmp eq %267, %false : i1
    %270 = comb.and %true, %269 : i1
    %c-4_i3_111 = hw.constant -4 : i3
    %271 = comb.mux %268, %c-4_i3_111, %261 : i3
    %c-4_i3_112 = hw.constant -4 : i3
    %272 = comb.icmp eq %183, %c-4_i3_112 : i3
    %273 = comb.and %0, %272 : i1
    %274 = comb.and %273, %270 : i1
    %275 = comb.icmp eq %273, %false : i1
    %276 = comb.and %270, %275 : i1
    %277 = comb.mux %274, %234, %240 : i32
    %278 = comb.mux %274, %230, %241 : i32
    %c-3_i3 = hw.constant -3 : i3
    %279 = comb.mux %274, %c-3_i3, %271 : i3
    %c-3_i3_113 = hw.constant -3 : i3
    %280 = comb.icmp eq %183, %c-3_i3_113 : i3
    %281 = comb.and %0, %280 : i1
    %c-2_i3 = hw.constant -2 : i3
    %282 = comb.mux %281, %c-2_i3, %279 : i3
    %283 = comb.mux %281, %230, %262 : i32
    %284 = comb.mux %281, %231, %263 : i32
    %285 = comb.mux %281, %242, %264 : i32
    %286 = comb.mux %281, %233, %265 : i32
    %c-2_i3_114 = hw.constant -2 : i3
    %287 = comb.icmp eq %183, %c-2_i3_114 : i3
    %288 = comb.and %0, %287 : i1
    %c2_i3_115 = hw.constant 2 : i3
    %289 = comb.mux %288, %c2_i3_115, %282 : i3
    %290 = comb.mux %288, %230, %283 : i32
    %291 = comb.mux %288, %231, %284 : i32
    %292 = comb.mux %288, %232, %285 : i32
    %293 = comb.mux %288, %243, %286 : i32
    %c-1_i3_116 = hw.constant -1 : i3
    %294 = comb.icmp eq %183, %c-1_i3_116 : i3
    %295 = comb.and %0, %294 : i1
    %c0_i3_117 = hw.constant 0 : i3
    %296 = comb.mux %295, %c0_i3_117, %289 : i3
    %297 = comb.add %185, %232 : i32
    %298 = comb.mux %295, %297, %186 : i32
    %c0_i3_118 = hw.constant 0 : i3
    %f0_w0_c0_w1_state = sv.reg : !hw.inout<i3> 
    %299 = sv.read_inout %f0_w0_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_state, %1028 : i3
    }
    %f0_w0_c0_w1_done = sv.reg : !hw.inout<i1> 
    %300 = sv.read_inout %f0_w0_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_done, %1029 : i1
    }
    %c0_i32_119 = hw.constant 0 : i32
    %f0_w0_c0_w1_res = sv.reg : !hw.inout<i32> 
    %301 = sv.read_inout %f0_w0_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_res, %1030 : i32
    }
    %302 = comb.mux %141, %c0_i32_119, %301 : i32
    %c0_i3_120 = hw.constant 0 : i3
    %303 = comb.icmp eq %299, %c0_i3_120 : i3
    %304 = comb.and %144, %303 : i1
    %305 = comb.icmp eq %176, %178 : i3
    %c1_i3_121 = hw.constant 1 : i3
    %306 = comb.icmp eq %305, %false : i1
    %307 = comb.and %304, %306 : i1
    %308 = comb.and %173, %true : i1
    %309 = comb.and %304, %305 : i1
    %310 = comb.and %309, %308 : i1
    %311 = comb.icmp eq %173, %false : i1
    %312 = comb.and %304, %305 : i1
    %313 = comb.and %312, %311 : i1
    %314 = comb.add %176, %c1_i3_121 : i3
    %315 = comb.mux %307, %314, %176 : i3
    %c0_i3_122 = hw.constant 0 : i3
    %316 = comb.mux %141, %c0_i3_122, %315 : i3
    %317 = comb.sub %171, %c1_i3_121 : i3
    %318 = comb.mux %310, %317, %171 : i3
    %319 = comb.mux %141, %168, %318 : i3
    %320 = comb.mux %310, %174, %182 : i3
    %321 = comb.or %307, %310 : i1
    %322 = comb.extract %320 from 0 : (i3) -> i1
    %323 = comb.icmp ult %320, %156 : i3
    %324 = comb.mux %323, %320, %156 : i3
    %c0_i29_123 = hw.constant 0 : i29
    %325 = comb.concat %c0_i29_123, %324 : i29, i3
    %326 = comb.extract %322 from 0 : (i1) -> i1
    %327 = comb.mux %326, %153, %c0_i32_65 : i32
    %c0_i32_124 = hw.constant 0 : i32
    %328 = comb.extract %320 from 1 : (i3) -> i2
    %329 = comb.extract %328 from 0 : (i2) -> i1
    %330 = comb.mux %329, %159, %c0_i32_66 : i32
    %331 = comb.mux %329, %161, %160 : i32
    %332 = comb.extract %328 from 1 : (i2) -> i1
    %333 = comb.mux %332, %331, %330 : i32
    %334 = comb.add %150, %333 : i32
    %335 = comb.add %327, %325 : i32
    %336 = comb.add %334, %335 : i32
    %c0_i32_125 = hw.constant 0 : i32
    %c1_i32_126 = hw.constant 1 : i32
    %337 = comb.mux %323, %c1_i32_126, %c0_i32_125 : i32
    %338 = comb.add %153, %337 : i32
    %339 = comb.add %336, %338 : i32
    %c0_i32_127 = hw.constant 0 : i32
    %340 = comb.icmp ne %338, %c0_i32_127 : i32
    %341 = comb.and %321, %340 : i1
    %c1_i3_128 = hw.constant 1 : i3
    %342 = comb.mux %341, %c1_i3_128, %299 : i3
    %343 = comb.mux %313, %true, %300 : i1
    %344 = comb.mux %141, %false, %343 : i1
    %c0_i32_129 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %345 = sv.read_inout %f0_w0_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg0, %1031 : i32
    }
    %c0_i32_130 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %346 = sv.read_inout %f0_w0_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg1, %1032 : i32
    }
    %c0_i32_131 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %347 = sv.read_inout %f0_w0_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg2, %1033 : i32
    }
    %c0_i32_132 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %348 = sv.read_inout %f0_w0_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg3, %1034 : i32
    }
    %c0_i32_133 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %349 = sv.read_inout %f0_w0_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg4, %1035 : i32
    }
    %c0_i32_134 = hw.constant 0 : i32
    %f0_w0_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %350 = sv.read_inout %f0_w0_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w0_c0_w1_sreg5, %1036 : i32
    }
    %351 = comb.mux %341, %336, %346 : i32
    %352 = comb.mux %341, %339, %345 : i32
    %353 = comb.mux %341, %106, %347 : i32
    %354 = comb.mux %341, %108, %348 : i32
    %c0_i32_135 = hw.constant 0 : i32
    %c1_i32_136 = hw.constant 1 : i32
    %c1_i32_137 = hw.constant 1 : i32
    %c1_i32_138 = hw.constant 1 : i32
    %355 = comb.icmp slt %349, %345 : i32
    %356 = comb.add %347, %c1_i32_136 : i32
    %357 = comb.add %349, %c1_i32_137 : i32
    %358 = comb.add %348, %350 : i32
    %359 = comb.add %349, %c1_i32_138 : i32
    %c1_i3_139 = hw.constant 1 : i3
    %360 = comb.icmp eq %299, %c1_i3_139 : i3
    %361 = comb.and %0, %360 : i1
    %c2_i3_140 = hw.constant 2 : i3
    %362 = comb.mux %361, %c2_i3_140, %342 : i3
    %363 = comb.mux %361, %347, %351 : i32
    %364 = comb.mux %361, %348, %353 : i32
    %365 = comb.mux %361, %c0_i32_135, %354 : i32
    %366 = comb.mux %361, %346, %349 : i32
    %c2_i3_141 = hw.constant 2 : i3
    %367 = comb.icmp eq %299, %c2_i3_141 : i3
    %368 = comb.and %0, %367 : i1
    %369 = comb.and %368, %355 : i1
    %c3_i3_142 = hw.constant 3 : i3
    %370 = comb.mux %369, %c3_i3_142, %362 : i3
    %371 = comb.mux %369, %346, %363 : i32
    %372 = comb.mux %369, %347, %364 : i32
    %373 = comb.mux %369, %348, %365 : i32
    %374 = comb.mux %369, %349, %366 : i32
    %375 = comb.icmp eq %355, %false : i1
    %376 = comb.and %368, %375 : i1
    %c-1_i3_143 = hw.constant -1 : i3
    %377 = comb.mux %376, %c-1_i3_143, %370 : i3
    %378 = comb.mux %376, %346, %371 : i32
    %379 = comb.mux %376, %347, %372 : i32
    %380 = comb.mux %376, %348, %373 : i32
    %381 = comb.mux %376, %349, %374 : i32
    %c3_i3_144 = hw.constant 3 : i3
    %382 = comb.icmp eq %299, %c3_i3_144 : i3
    %383 = comb.and %0, %382 : i1
    %384 = comb.and %383, %276 : i1
    %385 = comb.icmp eq %383, %false : i1
    %386 = comb.and %276, %385 : i1
    %387 = comb.mux %384, %356, %277 : i32
    %388 = comb.mux %384, %357, %278 : i32
    %c-4_i3_145 = hw.constant -4 : i3
    %389 = comb.mux %384, %c-4_i3_145, %377 : i3
    %c-4_i3_146 = hw.constant -4 : i3
    %390 = comb.icmp eq %299, %c-4_i3_146 : i3
    %391 = comb.and %0, %390 : i1
    %392 = comb.and %391, %386 : i1
    %393 = comb.icmp eq %391, %false : i1
    %394 = comb.and %386, %393 : i1
    %395 = comb.mux %392, %350, %387 : i32
    %396 = comb.mux %392, %346, %388 : i32
    %c-3_i3_147 = hw.constant -3 : i3
    %397 = comb.mux %392, %c-3_i3_147, %389 : i3
    %c-3_i3_148 = hw.constant -3 : i3
    %398 = comb.icmp eq %299, %c-3_i3_148 : i3
    %399 = comb.and %0, %398 : i1
    %c-2_i3_149 = hw.constant -2 : i3
    %400 = comb.mux %399, %c-2_i3_149, %397 : i3
    %401 = comb.mux %399, %346, %378 : i32
    %402 = comb.mux %399, %347, %379 : i32
    %403 = comb.mux %399, %358, %380 : i32
    %404 = comb.mux %399, %349, %381 : i32
    %c-2_i3_150 = hw.constant -2 : i3
    %405 = comb.icmp eq %299, %c-2_i3_150 : i3
    %406 = comb.and %0, %405 : i1
    %c2_i3_151 = hw.constant 2 : i3
    %407 = comb.mux %406, %c2_i3_151, %400 : i3
    %408 = comb.mux %406, %346, %401 : i32
    %409 = comb.mux %406, %347, %402 : i32
    %410 = comb.mux %406, %348, %403 : i32
    %411 = comb.mux %406, %359, %404 : i32
    %c-1_i3_152 = hw.constant -1 : i3
    %412 = comb.icmp eq %299, %c-1_i3_152 : i3
    %413 = comb.and %0, %412 : i1
    %c0_i3_153 = hw.constant 0 : i3
    %414 = comb.mux %413, %c0_i3_153, %407 : i3
    %415 = comb.add %301, %348 : i32
    %416 = comb.mux %413, %415, %302 : i32
    %c1_i3_154 = hw.constant 1 : i3
    %417 = comb.icmp ugt %168, %c1_i3_154 : i3
    %418 = comb.sub %168, %c1_i3_154 : i3
    %419 = comb.sub %318, %199 : i3
    %420 = comb.icmp ugt %419, %c1_i3_154 : i3
    %421 = comb.mux %141, %417, %420 : i1
    %422 = comb.sub %318, %c1_i3_154 : i3
    %c1_i3_155 = hw.constant 1 : i3
    %c2_i3_156 = hw.constant 2 : i3
    %c-3_i3_157 = hw.constant -3 : i3
    %c-2_i3_158 = hw.constant -2 : i3
    %423 = comb.extract %422 from 0 : (i3) -> i1
    %424 = comb.mux %423, %c2_i3_156, %c1_i3_155 : i3
    %425 = comb.mux %423, %c-2_i3_158, %c-3_i3_157 : i3
    %426 = comb.extract %422 from 1 : (i3) -> i1
    %427 = comb.mux %426, %425, %424 : i3
    %c1_i3_159 = hw.constant 1 : i3
    %c2_i3_160 = hw.constant 2 : i3
    %c-3_i3_161 = hw.constant -3 : i3
    %c-2_i3_162 = hw.constant -2 : i3
    %428 = comb.extract %418 from 0 : (i3) -> i1
    %429 = comb.mux %428, %c2_i3_160, %c1_i3_159 : i3
    %430 = comb.mux %428, %c-2_i3_162, %c-3_i3_161 : i3
    %431 = comb.extract %418 from 1 : (i3) -> i1
    %432 = comb.mux %431, %430, %429 : i3
    %433 = comb.mux %141, %432, %427 : i3
    %c1_i3_163 = hw.constant 1 : i3
    %c2_i3_164 = hw.constant 2 : i3
    %c-3_i3_165 = hw.constant -3 : i3
    %c-2_i3_166 = hw.constant -2 : i3
    %434 = comb.extract %199 from 0 : (i3) -> i1
    %435 = comb.mux %434, %c2_i3_164, %c1_i3_163 : i3
    %436 = comb.mux %434, %c-2_i3_166, %c-3_i3_165 : i3
    %437 = comb.extract %199 from 1 : (i3) -> i1
    %438 = comb.mux %437, %436, %435 : i3
    %c1_i3_167 = hw.constant 1 : i3
    %439 = comb.mux %141, %c1_i3_167, %438 : i3
    %440 = comb.sub %202, %315 : i3
    %441 = comb.icmp ugt %440, %c1_i3_154 : i3
    %442 = comb.mux %141, %417, %441 : i1
    %443 = comb.sub %202, %c1_i3_154 : i3
    %c0_i3_168 = hw.constant 0 : i3
    %c3_i3_169 = hw.constant 3 : i3
    %c-4_i3_170 = hw.constant -4 : i3
    %c-1_i3_171 = hw.constant -1 : i3
    %444 = comb.extract %443 from 0 : (i3) -> i1
    %445 = comb.mux %444, %c3_i3_169, %c0_i3_168 : i3
    %446 = comb.mux %444, %c-1_i3_171, %c-4_i3_170 : i3
    %447 = comb.extract %443 from 1 : (i3) -> i1
    %448 = comb.mux %447, %446, %445 : i3
    %c0_i3_172 = hw.constant 0 : i3
    %c3_i3_173 = hw.constant 3 : i3
    %c-4_i3_174 = hw.constant -4 : i3
    %c-1_i3_175 = hw.constant -1 : i3
    %449 = comb.extract %418 from 0 : (i3) -> i1
    %450 = comb.mux %449, %c3_i3_173, %c0_i3_172 : i3
    %451 = comb.mux %449, %c-1_i3_175, %c-4_i3_174 : i3
    %452 = comb.extract %418 from 1 : (i3) -> i1
    %453 = comb.mux %452, %451, %450 : i3
    %454 = comb.mux %141, %453, %448 : i3
    %c0_i3_176 = hw.constant 0 : i3
    %c3_i3_177 = hw.constant 3 : i3
    %c-4_i3_178 = hw.constant -4 : i3
    %c-1_i3_179 = hw.constant -1 : i3
    %455 = comb.extract %315 from 0 : (i3) -> i1
    %456 = comb.mux %455, %c3_i3_177, %c0_i3_176 : i3
    %457 = comb.mux %455, %c-1_i3_179, %c-4_i3_178 : i3
    %458 = comb.extract %315 from 1 : (i3) -> i1
    %459 = comb.mux %458, %457, %456 : i3
    %c0_i3_180 = hw.constant 0 : i3
    %460 = comb.mux %141, %c0_i3_180, %459 : i3
    %461 = comb.and %184, %300 : i1
    %462 = comb.and %144, %461 : i1
    %463 = comb.add %185, %301 : i32
    %464 = comb.mux %462, %463, %109 : i32
    %c-3_i3_181 = hw.constant -3 : i3
    %465 = comb.mux %462, %c-3_i3_181, %142 : i3
    %c-3_i3_182 = hw.constant -3 : i3
    %466 = comb.icmp eq %58, %c-3_i3_182 : i3
    %467 = comb.and %0, %466 : i1
    %c-2_i3_183 = hw.constant -2 : i3
    %468 = comb.mux %467, %c-2_i3_183, %465 : i3
    %469 = comb.mux %467, %105, %136 : i32
    %470 = comb.mux %467, %106, %137 : i32
    %471 = comb.mux %467, %116, %138 : i32
    %472 = comb.mux %467, %108, %139 : i32
    %c-2_i3_184 = hw.constant -2 : i3
    %473 = comb.icmp eq %58, %c-2_i3_184 : i3
    %474 = comb.and %0, %473 : i1
    %c2_i3_185 = hw.constant 2 : i3
    %475 = comb.mux %474, %c2_i3_185, %468 : i3
    %476 = comb.mux %474, %105, %469 : i32
    %477 = comb.mux %474, %106, %470 : i32
    %478 = comb.mux %474, %107, %471 : i32
    %479 = comb.mux %474, %117, %472 : i32
    %c-1_i3_186 = hw.constant -1 : i3
    %480 = comb.icmp eq %58, %c-1_i3_186 : i3
    %481 = comb.and %0, %480 : i1
    %c0_i3_187 = hw.constant 0 : i3
    %482 = comb.mux %481, %c0_i3_187, %475 : i3
    %483 = comb.add %60, %107 : i32
    %484 = comb.mux %481, %483, %61 : i32
    %c0_i3_188 = hw.constant 0 : i3
    %f0_w1_state = sv.reg : !hw.inout<i3> 
    %485 = sv.read_inout %f0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_state, %1037 : i3
    }
    %f0_w1_done = sv.reg : !hw.inout<i1> 
    %486 = sv.read_inout %f0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_done, %1038 : i1
    }
    %c0_i32_189 = hw.constant 0 : i32
    %f0_w1_res = sv.reg : !hw.inout<i32> 
    %487 = sv.read_inout %f0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_res, %1039 : i32
    }
    %488 = comb.mux %16, %c0_i32_189, %487 : i32
    %c0_i3_190 = hw.constant 0 : i3
    %489 = comb.icmp eq %485, %c0_i3_190 : i3
    %490 = comb.and %19, %489 : i1
    %491 = comb.icmp eq %51, %53 : i3
    %c1_i3_191 = hw.constant 1 : i3
    %492 = comb.icmp eq %491, %false : i1
    %493 = comb.and %490, %492 : i1
    %494 = comb.and %48, %true : i1
    %495 = comb.and %490, %491 : i1
    %496 = comb.and %495, %494 : i1
    %497 = comb.icmp eq %48, %false : i1
    %498 = comb.and %490, %491 : i1
    %499 = comb.and %498, %497 : i1
    %500 = comb.add %51, %c1_i3_191 : i3
    %501 = comb.mux %493, %500, %51 : i3
    %c0_i3_192 = hw.constant 0 : i3
    %502 = comb.mux %16, %c0_i3_192, %501 : i3
    %503 = comb.sub %46, %c1_i3_191 : i3
    %504 = comb.mux %496, %503, %46 : i3
    %505 = comb.mux %16, %43, %504 : i3
    %506 = comb.mux %496, %49, %57 : i3
    %507 = comb.or %493, %496 : i1
    %508 = comb.extract %506 from 0 : (i3) -> i1
    %509 = comb.icmp ult %506, %31 : i3
    %510 = comb.mux %509, %506, %31 : i3
    %c0_i29_193 = hw.constant 0 : i29
    %511 = comb.concat %c0_i29_193, %510 : i29, i3
    %512 = comb.extract %508 from 0 : (i1) -> i1
    %513 = comb.mux %512, %28, %c0_i32_15 : i32
    %c0_i32_194 = hw.constant 0 : i32
    %514 = comb.extract %506 from 1 : (i3) -> i2
    %515 = comb.extract %514 from 0 : (i2) -> i1
    %516 = comb.mux %515, %34, %c0_i32_16 : i32
    %517 = comb.mux %515, %36, %35 : i32
    %518 = comb.extract %514 from 1 : (i2) -> i1
    %519 = comb.mux %518, %517, %516 : i32
    %520 = comb.add %25, %519 : i32
    %521 = comb.add %513, %511 : i32
    %522 = comb.add %520, %521 : i32
    %c0_i32_195 = hw.constant 0 : i32
    %c1_i32_196 = hw.constant 1 : i32
    %523 = comb.mux %509, %c1_i32_196, %c0_i32_195 : i32
    %524 = comb.add %28, %523 : i32
    %525 = comb.add %522, %524 : i32
    %c0_i32_197 = hw.constant 0 : i32
    %526 = comb.icmp ne %524, %c0_i32_197 : i32
    %527 = comb.and %507, %526 : i1
    %c1_i3_198 = hw.constant 1 : i3
    %528 = comb.mux %527, %c1_i3_198, %485 : i3
    %529 = comb.mux %499, %true, %486 : i1
    %530 = comb.mux %16, %false, %529 : i1
    %c0_i32_199 = hw.constant 0 : i32
    %f0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %531 = sv.read_inout %f0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg0, %1040 : i32
    }
    %c0_i32_200 = hw.constant 0 : i32
    %f0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %532 = sv.read_inout %f0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg1, %1041 : i32
    }
    %c0_i32_201 = hw.constant 0 : i32
    %f0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %533 = sv.read_inout %f0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg2, %1042 : i32
    }
    %c0_i32_202 = hw.constant 0 : i32
    %f0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %534 = sv.read_inout %f0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg3, %1043 : i32
    }
    %c0_i32_203 = hw.constant 0 : i32
    %f0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %535 = sv.read_inout %f0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg4, %1044 : i32
    }
    %c0_i32_204 = hw.constant 0 : i32
    %f0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %536 = sv.read_inout %f0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_sreg5, %1045 : i32
    }
    %537 = comb.mux %527, %522, %532 : i32
    %538 = comb.mux %527, %525, %531 : i32
    %539 = comb.mux %527, %8, %533 : i32
    %540 = comb.mux %527, %9, %534 : i32
    %c0_i32_205 = hw.constant 0 : i32
    %c0_i32_206 = hw.constant 0 : i32
    %c0_i32_207 = hw.constant 0 : i32
    %c1_i32_208 = hw.constant 1 : i32
    %541 = comb.icmp slt %535, %531 : i32
    %542 = comb.add %c0_i32_206, %536 : i32
    %543 = comb.add %534, %542 : i32
    %544 = comb.add %535, %c1_i32_208 : i32
    %c1_i3_209 = hw.constant 1 : i3
    %545 = comb.icmp eq %485, %c1_i3_209 : i3
    %546 = comb.and %0, %545 : i1
    %c2_i3_210 = hw.constant 2 : i3
    %547 = comb.mux %546, %c2_i3_210, %528 : i3
    %548 = comb.mux %546, %533, %537 : i32
    %549 = comb.mux %546, %534, %539 : i32
    %550 = comb.mux %546, %c0_i32_205, %540 : i32
    %551 = comb.mux %546, %532, %535 : i32
    %c2_i3_211 = hw.constant 2 : i3
    %552 = comb.icmp eq %485, %c2_i3_211 : i3
    %553 = comb.and %0, %552 : i1
    %554 = comb.and %553, %541 : i1
    %c3_i3_212 = hw.constant 3 : i3
    %555 = comb.mux %554, %c3_i3_212, %547 : i3
    %556 = comb.mux %554, %532, %548 : i32
    %557 = comb.mux %554, %533, %549 : i32
    %558 = comb.mux %554, %534, %550 : i32
    %559 = comb.mux %554, %535, %551 : i32
    %560 = comb.icmp eq %541, %false : i1
    %561 = comb.and %553, %560 : i1
    %c-1_i3_213 = hw.constant -1 : i3
    %562 = comb.mux %561, %c-1_i3_213, %555 : i3
    %563 = comb.mux %561, %532, %556 : i32
    %564 = comb.mux %561, %533, %557 : i32
    %565 = comb.mux %561, %534, %558 : i32
    %566 = comb.mux %561, %535, %559 : i32
    %c3_i3_214 = hw.constant 3 : i3
    %567 = comb.icmp eq %485, %c3_i3_214 : i3
    %568 = comb.and %0, %567 : i1
    %c-4_i3_215 = hw.constant -4 : i3
    %569 = comb.mux %568, %c-4_i3_215, %562 : i3
    %c-4_i3_216 = hw.constant -4 : i3
    %570 = comb.icmp eq %485, %c-4_i3_216 : i3
    %571 = comb.and %0, %570 : i1
    %572 = comb.icmp sgt %532, %c0_i32_207 : i32
    %573 = comb.sub %532, %c0_i32_207 : i32
    %c0_i32_217 = hw.constant 0 : i32
    %574 = comb.mux %572, %573, %c0_i32_217 : i32
    %c1_i32_218 = hw.constant 1 : i32
    %575 = comb.shru %574, %c1_i32_218 : i32
    %c1_i32_219 = hw.constant 1 : i32
    %576 = comb.and %574, %c1_i32_219 : i32
    %c0_i32_220 = hw.constant 0 : i32
    %f0_w1_c0_task_base = sv.reg : !hw.inout<i32> 
    %577 = sv.read_inout %f0_w1_c0_task_base : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_task_base, %1046 : i32
    }
    %578 = comb.mux %568, %c0_i32_207, %577 : i32
    %c3_i32_221 = hw.constant 3 : i32
    %579 = comb.shru %574, %c3_i32_221 : i32
    %c0_i32_222 = hw.constant 0 : i32
    %f0_w1_c0_task_width = sv.reg : !hw.inout<i32> 
    %580 = sv.read_inout %f0_w1_c0_task_width : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_task_width, %1047 : i32
    }
    %581 = comb.mux %568, %579, %580 : i32
    %582 = comb.extract %574 from 0 : (i32) -> i3
    %c0_i3_223 = hw.constant 0 : i3
    %f0_w1_c0_task_rem = sv.reg : !hw.inout<i3> 
    %583 = sv.read_inout %f0_w1_c0_task_rem : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_task_rem, %1048 : i3
    }
    %584 = comb.mux %568, %582, %583 : i3
    %c0_i32_224 = hw.constant 0 : i32
    %585 = comb.icmp eq %580, %c0_i32_224 : i32
    %c1_i32_225 = hw.constant 1 : i32
    %586 = comb.shl %580, %c1_i32_225 : i32
    %c0_i32_226 = hw.constant 0 : i32
    %c0_i32_227 = hw.constant 0 : i32
    %c1_i32_228 = hw.constant 1 : i32
    %587 = comb.shl %586, %c1_i32_228 : i32
    %588 = comb.add %587, %586 : i32
    %c3_i32_229 = hw.constant 3 : i32
    %589 = comb.shru %574, %c3_i32_229 : i32
    %c0_i32_230 = hw.constant 0 : i32
    %590 = comb.icmp eq %589, %c0_i32_230 : i32
    %c7_i32_231 = hw.constant 7 : i32
    %591 = comb.and %574, %c7_i32_231 : i32
    %c1_i32_232 = hw.constant 1 : i32
    %592 = comb.add %591, %c1_i32_232 : i32
    %c1_i32_233 = hw.constant 1 : i32
    %593 = comb.shru %592, %c1_i32_233 : i32
    %594 = comb.extract %593 from 0 : (i32) -> i3
    %c-4_i3_234 = hw.constant -4 : i3
    %595 = comb.mux %590, %594, %c-4_i3_234 : i3
    %c0_i3_235 = hw.constant 0 : i3
    %f0_w1_c0_lane0_head = sv.reg : !hw.inout<i3> 
    %596 = sv.read_inout %f0_w1_c0_lane0_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane0_head, %1049 : i3
    }
    %c0_i3_236 = hw.constant 0 : i3
    %597 = comb.mux %568, %c0_i3_236, %596 : i3
    %c-4_i3_237 = hw.constant -4 : i3
    %f0_w1_c0_lane0_tail = sv.reg : !hw.inout<i3> 
    %598 = sv.read_inout %f0_w1_c0_lane0_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane0_tail, %1050 : i3
    }
    %599 = comb.mux %568, %595, %598 : i3
    %f0_w1_c0_lane0_can_donate = sv.reg : !hw.inout<i1> 
    %600 = sv.read_inout %f0_w1_c0_lane0_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane0_can_donate, %1051 : i1
    }
    %c0_i3_238 = hw.constant 0 : i3
    %f0_w1_c0_lane0_donate_tid = sv.reg : !hw.inout<i3> 
    %601 = sv.read_inout %f0_w1_c0_lane0_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane0_donate_tid, %1052 : i3
    }
    %c0_i3_239 = hw.constant 0 : i3
    %f0_w1_c0_lane0_local_tid = sv.reg : !hw.inout<i3> 
    %602 = sv.read_inout %f0_w1_c0_lane0_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane0_local_tid, %1053 : i3
    }
    %c0_i3_240 = hw.constant 0 : i3
    %f0_w1_c0_lane1_head = sv.reg : !hw.inout<i3> 
    %603 = sv.read_inout %f0_w1_c0_lane1_head : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane1_head, %1054 : i3
    }
    %c0_i3_241 = hw.constant 0 : i3
    %604 = comb.mux %568, %c0_i3_241, %603 : i3
    %c-4_i3_242 = hw.constant -4 : i3
    %f0_w1_c0_lane1_tail = sv.reg : !hw.inout<i3> 
    %605 = sv.read_inout %f0_w1_c0_lane1_tail : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane1_tail, %1055 : i3
    }
    %606 = comb.mux %568, %595, %605 : i3
    %f0_w1_c0_lane1_can_donate = sv.reg : !hw.inout<i1> 
    %607 = sv.read_inout %f0_w1_c0_lane1_can_donate : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane1_can_donate, %1056 : i1
    }
    %c0_i3_243 = hw.constant 0 : i3
    %f0_w1_c0_lane1_donate_tid = sv.reg : !hw.inout<i3> 
    %608 = sv.read_inout %f0_w1_c0_lane1_donate_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane1_donate_tid, %1057 : i3
    }
    %c0_i3_244 = hw.constant 0 : i3
    %f0_w1_c0_lane1_local_tid = sv.reg : !hw.inout<i3> 
    %609 = sv.read_inout %f0_w1_c0_lane1_local_tid : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_lane1_local_tid, %1058 : i3
    }
    %c0_i3_245 = hw.constant 0 : i3
    %f0_w1_c0_w0_state = sv.reg : !hw.inout<i3> 
    %610 = sv.read_inout %f0_w1_c0_w0_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_state, %1059 : i3
    }
    %f0_w1_c0_w0_done = sv.reg : !hw.inout<i1> 
    %611 = sv.read_inout %f0_w1_c0_w0_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_done, %1060 : i1
    }
    %c0_i32_246 = hw.constant 0 : i32
    %f0_w1_c0_w0_res = sv.reg : !hw.inout<i32> 
    %612 = sv.read_inout %f0_w1_c0_w0_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_res, %1061 : i32
    }
    %613 = comb.mux %568, %c0_i32_246, %612 : i32
    %c0_i3_247 = hw.constant 0 : i3
    %614 = comb.icmp eq %610, %c0_i3_247 : i3
    %615 = comb.and %571, %614 : i1
    %616 = comb.icmp eq %596, %598 : i3
    %c1_i3_248 = hw.constant 1 : i3
    %617 = comb.icmp eq %616, %false : i1
    %618 = comb.and %615, %617 : i1
    %619 = comb.and %607, %true : i1
    %620 = comb.and %615, %616 : i1
    %621 = comb.and %620, %619 : i1
    %622 = comb.icmp eq %607, %false : i1
    %623 = comb.and %615, %616 : i1
    %624 = comb.and %623, %622 : i1
    %625 = comb.add %596, %c1_i3_248 : i3
    %626 = comb.mux %618, %625, %596 : i3
    %c0_i3_249 = hw.constant 0 : i3
    %627 = comb.mux %568, %c0_i3_249, %626 : i3
    %628 = comb.sub %605, %c1_i3_248 : i3
    %629 = comb.mux %621, %628, %605 : i3
    %630 = comb.mux %568, %595, %629 : i3
    %631 = comb.mux %621, %608, %602 : i3
    %632 = comb.or %618, %621 : i1
    %633 = comb.extract %631 from 0 : (i3) -> i1
    %634 = comb.icmp ult %631, %583 : i3
    %635 = comb.mux %634, %631, %583 : i3
    %c0_i29_250 = hw.constant 0 : i29
    %636 = comb.concat %c0_i29_250, %635 : i29, i3
    %637 = comb.extract %633 from 0 : (i1) -> i1
    %638 = comb.mux %637, %580, %c0_i32_226 : i32
    %c0_i32_251 = hw.constant 0 : i32
    %639 = comb.extract %631 from 1 : (i3) -> i2
    %640 = comb.extract %639 from 0 : (i2) -> i1
    %641 = comb.mux %640, %586, %c0_i32_227 : i32
    %642 = comb.mux %640, %588, %587 : i32
    %643 = comb.extract %639 from 1 : (i2) -> i1
    %644 = comb.mux %643, %642, %641 : i32
    %645 = comb.add %577, %644 : i32
    %646 = comb.add %638, %636 : i32
    %647 = comb.add %645, %646 : i32
    %c0_i32_252 = hw.constant 0 : i32
    %c1_i32_253 = hw.constant 1 : i32
    %648 = comb.mux %634, %c1_i32_253, %c0_i32_252 : i32
    %649 = comb.add %580, %648 : i32
    %650 = comb.add %647, %649 : i32
    %c0_i32_254 = hw.constant 0 : i32
    %651 = comb.icmp ne %649, %c0_i32_254 : i32
    %652 = comb.and %632, %651 : i1
    %c1_i3_255 = hw.constant 1 : i3
    %653 = comb.mux %652, %c1_i3_255, %610 : i3
    %654 = comb.mux %624, %true, %611 : i1
    %655 = comb.mux %568, %false, %654 : i1
    %c0_i32_256 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg0 = sv.reg : !hw.inout<i32> 
    %656 = sv.read_inout %f0_w1_c0_w0_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg0, %1062 : i32
    }
    %c0_i32_257 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg1 = sv.reg : !hw.inout<i32> 
    %657 = sv.read_inout %f0_w1_c0_w0_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg1, %1063 : i32
    }
    %c0_i32_258 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg2 = sv.reg : !hw.inout<i32> 
    %658 = sv.read_inout %f0_w1_c0_w0_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg2, %1064 : i32
    }
    %c0_i32_259 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg3 = sv.reg : !hw.inout<i32> 
    %659 = sv.read_inout %f0_w1_c0_w0_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg3, %1065 : i32
    }
    %c0_i32_260 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg4 = sv.reg : !hw.inout<i32> 
    %660 = sv.read_inout %f0_w1_c0_w0_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg4, %1066 : i32
    }
    %c0_i32_261 = hw.constant 0 : i32
    %f0_w1_c0_w0_sreg5 = sv.reg : !hw.inout<i32> 
    %661 = sv.read_inout %f0_w1_c0_w0_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w0_sreg5, %1067 : i32
    }
    %662 = comb.mux %652, %647, %657 : i32
    %663 = comb.mux %652, %650, %656 : i32
    %664 = comb.mux %652, %533, %658 : i32
    %665 = comb.mux %652, %535, %659 : i32
    %c0_i32_262 = hw.constant 0 : i32
    %c1_i32_263 = hw.constant 1 : i32
    %c1_i32_264 = hw.constant 1 : i32
    %c1_i32_265 = hw.constant 1 : i32
    %666 = comb.icmp slt %660, %656 : i32
    %667 = comb.add %658, %c1_i32_263 : i32
    %668 = comb.add %660, %c1_i32_264 : i32
    %669 = comb.add %659, %661 : i32
    %670 = comb.add %660, %c1_i32_265 : i32
    %c1_i3_266 = hw.constant 1 : i3
    %671 = comb.icmp eq %610, %c1_i3_266 : i3
    %672 = comb.and %0, %671 : i1
    %c2_i3_267 = hw.constant 2 : i3
    %673 = comb.mux %672, %c2_i3_267, %653 : i3
    %674 = comb.mux %672, %658, %662 : i32
    %675 = comb.mux %672, %659, %664 : i32
    %676 = comb.mux %672, %c0_i32_262, %665 : i32
    %677 = comb.mux %672, %657, %660 : i32
    %c2_i3_268 = hw.constant 2 : i3
    %678 = comb.icmp eq %610, %c2_i3_268 : i3
    %679 = comb.and %0, %678 : i1
    %680 = comb.and %679, %666 : i1
    %c3_i3_269 = hw.constant 3 : i3
    %681 = comb.mux %680, %c3_i3_269, %673 : i3
    %682 = comb.mux %680, %657, %674 : i32
    %683 = comb.mux %680, %658, %675 : i32
    %684 = comb.mux %680, %659, %676 : i32
    %685 = comb.mux %680, %660, %677 : i32
    %686 = comb.icmp eq %666, %false : i1
    %687 = comb.and %679, %686 : i1
    %c-1_i3_270 = hw.constant -1 : i3
    %688 = comb.mux %687, %c-1_i3_270, %681 : i3
    %689 = comb.mux %687, %657, %682 : i32
    %690 = comb.mux %687, %658, %683 : i32
    %691 = comb.mux %687, %659, %684 : i32
    %692 = comb.mux %687, %660, %685 : i32
    %c3_i3_271 = hw.constant 3 : i3
    %693 = comb.icmp eq %610, %c3_i3_271 : i3
    %694 = comb.and %0, %693 : i1
    %695 = comb.and %694, %394 : i1
    %696 = comb.icmp eq %694, %false : i1
    %697 = comb.and %394, %696 : i1
    %698 = comb.mux %695, %667, %395 : i32
    %699 = comb.mux %695, %668, %396 : i32
    %c-4_i3_272 = hw.constant -4 : i3
    %700 = comb.mux %695, %c-4_i3_272, %688 : i3
    %c-4_i3_273 = hw.constant -4 : i3
    %701 = comb.icmp eq %610, %c-4_i3_273 : i3
    %702 = comb.and %0, %701 : i1
    %703 = comb.and %702, %697 : i1
    %704 = comb.icmp eq %702, %false : i1
    %705 = comb.and %697, %704 : i1
    %706 = comb.mux %703, %661, %698 : i32
    %707 = comb.mux %703, %657, %699 : i32
    %c-3_i3_274 = hw.constant -3 : i3
    %708 = comb.mux %703, %c-3_i3_274, %700 : i3
    %c-3_i3_275 = hw.constant -3 : i3
    %709 = comb.icmp eq %610, %c-3_i3_275 : i3
    %710 = comb.and %0, %709 : i1
    %c-2_i3_276 = hw.constant -2 : i3
    %711 = comb.mux %710, %c-2_i3_276, %708 : i3
    %712 = comb.mux %710, %657, %689 : i32
    %713 = comb.mux %710, %658, %690 : i32
    %714 = comb.mux %710, %669, %691 : i32
    %715 = comb.mux %710, %660, %692 : i32
    %c-2_i3_277 = hw.constant -2 : i3
    %716 = comb.icmp eq %610, %c-2_i3_277 : i3
    %717 = comb.and %0, %716 : i1
    %c2_i3_278 = hw.constant 2 : i3
    %718 = comb.mux %717, %c2_i3_278, %711 : i3
    %719 = comb.mux %717, %657, %712 : i32
    %720 = comb.mux %717, %658, %713 : i32
    %721 = comb.mux %717, %659, %714 : i32
    %722 = comb.mux %717, %670, %715 : i32
    %c-1_i3_279 = hw.constant -1 : i3
    %723 = comb.icmp eq %610, %c-1_i3_279 : i3
    %724 = comb.and %0, %723 : i1
    %c0_i3_280 = hw.constant 0 : i3
    %725 = comb.mux %724, %c0_i3_280, %718 : i3
    %726 = comb.add %612, %659 : i32
    %727 = comb.mux %724, %726, %613 : i32
    %c0_i3_281 = hw.constant 0 : i3
    %f0_w1_c0_w1_state = sv.reg : !hw.inout<i3> 
    %728 = sv.read_inout %f0_w1_c0_w1_state : !hw.inout<i3>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_state, %1068 : i3
    }
    %f0_w1_c0_w1_done = sv.reg : !hw.inout<i1> 
    %729 = sv.read_inout %f0_w1_c0_w1_done : !hw.inout<i1>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_done, %1069 : i1
    }
    %c0_i32_282 = hw.constant 0 : i32
    %f0_w1_c0_w1_res = sv.reg : !hw.inout<i32> 
    %730 = sv.read_inout %f0_w1_c0_w1_res : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_res, %1070 : i32
    }
    %731 = comb.mux %568, %c0_i32_282, %730 : i32
    %c0_i3_283 = hw.constant 0 : i3
    %732 = comb.icmp eq %728, %c0_i3_283 : i3
    %733 = comb.and %571, %732 : i1
    %734 = comb.icmp eq %603, %605 : i3
    %c1_i3_284 = hw.constant 1 : i3
    %735 = comb.icmp eq %734, %false : i1
    %736 = comb.and %733, %735 : i1
    %737 = comb.and %600, %true : i1
    %738 = comb.and %733, %734 : i1
    %739 = comb.and %738, %737 : i1
    %740 = comb.icmp eq %600, %false : i1
    %741 = comb.and %733, %734 : i1
    %742 = comb.and %741, %740 : i1
    %743 = comb.add %603, %c1_i3_284 : i3
    %744 = comb.mux %736, %743, %603 : i3
    %c0_i3_285 = hw.constant 0 : i3
    %745 = comb.mux %568, %c0_i3_285, %744 : i3
    %746 = comb.sub %598, %c1_i3_284 : i3
    %747 = comb.mux %739, %746, %598 : i3
    %748 = comb.mux %568, %595, %747 : i3
    %749 = comb.mux %739, %601, %609 : i3
    %750 = comb.or %736, %739 : i1
    %751 = comb.extract %749 from 0 : (i3) -> i1
    %752 = comb.icmp ult %749, %583 : i3
    %753 = comb.mux %752, %749, %583 : i3
    %c0_i29_286 = hw.constant 0 : i29
    %754 = comb.concat %c0_i29_286, %753 : i29, i3
    %755 = comb.extract %751 from 0 : (i1) -> i1
    %756 = comb.mux %755, %580, %c0_i32_226 : i32
    %c0_i32_287 = hw.constant 0 : i32
    %757 = comb.extract %749 from 1 : (i3) -> i2
    %758 = comb.extract %757 from 0 : (i2) -> i1
    %759 = comb.mux %758, %586, %c0_i32_227 : i32
    %760 = comb.mux %758, %588, %587 : i32
    %761 = comb.extract %757 from 1 : (i2) -> i1
    %762 = comb.mux %761, %760, %759 : i32
    %763 = comb.add %577, %762 : i32
    %764 = comb.add %756, %754 : i32
    %765 = comb.add %763, %764 : i32
    %c0_i32_288 = hw.constant 0 : i32
    %c1_i32_289 = hw.constant 1 : i32
    %766 = comb.mux %752, %c1_i32_289, %c0_i32_288 : i32
    %767 = comb.add %580, %766 : i32
    %768 = comb.add %765, %767 : i32
    %c0_i32_290 = hw.constant 0 : i32
    %769 = comb.icmp ne %767, %c0_i32_290 : i32
    %770 = comb.and %750, %769 : i1
    %c1_i3_291 = hw.constant 1 : i3
    %771 = comb.mux %770, %c1_i3_291, %728 : i3
    %772 = comb.mux %742, %true, %729 : i1
    %773 = comb.mux %568, %false, %772 : i1
    %c0_i32_292 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg0 = sv.reg : !hw.inout<i32> 
    %774 = sv.read_inout %f0_w1_c0_w1_sreg0 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg0, %1071 : i32
    }
    %c0_i32_293 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg1 = sv.reg : !hw.inout<i32> 
    %775 = sv.read_inout %f0_w1_c0_w1_sreg1 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg1, %1072 : i32
    }
    %c0_i32_294 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg2 = sv.reg : !hw.inout<i32> 
    %776 = sv.read_inout %f0_w1_c0_w1_sreg2 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg2, %1073 : i32
    }
    %c0_i32_295 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg3 = sv.reg : !hw.inout<i32> 
    %777 = sv.read_inout %f0_w1_c0_w1_sreg3 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg3, %1074 : i32
    }
    %c0_i32_296 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg4 = sv.reg : !hw.inout<i32> 
    %778 = sv.read_inout %f0_w1_c0_w1_sreg4 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg4, %1075 : i32
    }
    %c0_i32_297 = hw.constant 0 : i32
    %f0_w1_c0_w1_sreg5 = sv.reg : !hw.inout<i32> 
    %779 = sv.read_inout %f0_w1_c0_w1_sreg5 : !hw.inout<i32>
    sv.alwaysff(posedge %clk) {
      sv.passign %f0_w1_c0_w1_sreg5, %1076 : i32
    }
    %780 = comb.mux %770, %765, %775 : i32
    %781 = comb.mux %770, %768, %774 : i32
    %782 = comb.mux %770, %533, %776 : i32
    %783 = comb.mux %770, %535, %777 : i32
    %c0_i32_298 = hw.constant 0 : i32
    %c1_i32_299 = hw.constant 1 : i32
    %c1_i32_300 = hw.constant 1 : i32
    %c1_i32_301 = hw.constant 1 : i32
    %784 = comb.icmp slt %778, %774 : i32
    %785 = comb.add %776, %c1_i32_299 : i32
    %786 = comb.add %778, %c1_i32_300 : i32
    %787 = comb.add %777, %779 : i32
    %788 = comb.add %778, %c1_i32_301 : i32
    %c1_i3_302 = hw.constant 1 : i3
    %789 = comb.icmp eq %728, %c1_i3_302 : i3
    %790 = comb.and %0, %789 : i1
    %c2_i3_303 = hw.constant 2 : i3
    %791 = comb.mux %790, %c2_i3_303, %771 : i3
    %792 = comb.mux %790, %776, %780 : i32
    %793 = comb.mux %790, %777, %782 : i32
    %794 = comb.mux %790, %c0_i32_298, %783 : i32
    %795 = comb.mux %790, %775, %778 : i32
    %c2_i3_304 = hw.constant 2 : i3
    %796 = comb.icmp eq %728, %c2_i3_304 : i3
    %797 = comb.and %0, %796 : i1
    %798 = comb.and %797, %784 : i1
    %c3_i3_305 = hw.constant 3 : i3
    %799 = comb.mux %798, %c3_i3_305, %791 : i3
    %800 = comb.mux %798, %775, %792 : i32
    %801 = comb.mux %798, %776, %793 : i32
    %802 = comb.mux %798, %777, %794 : i32
    %803 = comb.mux %798, %778, %795 : i32
    %804 = comb.icmp eq %784, %false : i1
    %805 = comb.and %797, %804 : i1
    %c-1_i3_306 = hw.constant -1 : i3
    %806 = comb.mux %805, %c-1_i3_306, %799 : i3
    %807 = comb.mux %805, %775, %800 : i32
    %808 = comb.mux %805, %776, %801 : i32
    %809 = comb.mux %805, %777, %802 : i32
    %810 = comb.mux %805, %778, %803 : i32
    %c3_i3_307 = hw.constant 3 : i3
    %811 = comb.icmp eq %728, %c3_i3_307 : i3
    %812 = comb.and %0, %811 : i1
    %813 = comb.and %812, %705 : i1
    %814 = comb.icmp eq %812, %false : i1
    %815 = comb.and %705, %814 : i1
    %816 = comb.mux %813, %785, %706 : i32
    %817 = comb.mux %813, %786, %707 : i32
    %c-4_i3_308 = hw.constant -4 : i3
    %818 = comb.mux %813, %c-4_i3_308, %806 : i3
    %c-4_i3_309 = hw.constant -4 : i3
    %819 = comb.icmp eq %728, %c-4_i3_309 : i3
    %820 = comb.and %0, %819 : i1
    %821 = comb.and %820, %815 : i1
    %822 = comb.icmp eq %820, %false : i1
    %823 = comb.and %815, %822 : i1
    %824 = comb.mux %821, %779, %816 : i32
    %825 = comb.mux %821, %775, %817 : i32
    %c-3_i3_310 = hw.constant -3 : i3
    %826 = comb.mux %821, %c-3_i3_310, %818 : i3
    %c-3_i3_311 = hw.constant -3 : i3
    %827 = comb.icmp eq %728, %c-3_i3_311 : i3
    %828 = comb.and %0, %827 : i1
    %c-2_i3_312 = hw.constant -2 : i3
    %829 = comb.mux %828, %c-2_i3_312, %826 : i3
    %830 = comb.mux %828, %775, %807 : i32
    %831 = comb.mux %828, %776, %808 : i32
    %832 = comb.mux %828, %787, %809 : i32
    %833 = comb.mux %828, %778, %810 : i32
    %c-2_i3_313 = hw.constant -2 : i3
    %834 = comb.icmp eq %728, %c-2_i3_313 : i3
    %835 = comb.and %0, %834 : i1
    %c2_i3_314 = hw.constant 2 : i3
    %836 = comb.mux %835, %c2_i3_314, %829 : i3
    %837 = comb.mux %835, %775, %830 : i32
    %838 = comb.mux %835, %776, %831 : i32
    %839 = comb.mux %835, %777, %832 : i32
    %840 = comb.mux %835, %788, %833 : i32
    %c-1_i3_315 = hw.constant -1 : i3
    %841 = comb.icmp eq %728, %c-1_i3_315 : i3
    %842 = comb.and %0, %841 : i1
    %c0_i3_316 = hw.constant 0 : i3
    %843 = comb.mux %842, %c0_i3_316, %836 : i3
    %844 = comb.add %730, %777 : i32
    %845 = comb.mux %842, %844, %731 : i32
    %c1_i3_317 = hw.constant 1 : i3
    %846 = comb.icmp ugt %595, %c1_i3_317 : i3
    %847 = comb.sub %595, %c1_i3_317 : i3
    %848 = comb.sub %747, %626 : i3
    %849 = comb.icmp ugt %848, %c1_i3_317 : i3
    %850 = comb.mux %568, %846, %849 : i1
    %851 = comb.sub %747, %c1_i3_317 : i3
    %c1_i3_318 = hw.constant 1 : i3
    %c2_i3_319 = hw.constant 2 : i3
    %c-3_i3_320 = hw.constant -3 : i3
    %c-2_i3_321 = hw.constant -2 : i3
    %852 = comb.extract %851 from 0 : (i3) -> i1
    %853 = comb.mux %852, %c2_i3_319, %c1_i3_318 : i3
    %854 = comb.mux %852, %c-2_i3_321, %c-3_i3_320 : i3
    %855 = comb.extract %851 from 1 : (i3) -> i1
    %856 = comb.mux %855, %854, %853 : i3
    %c1_i3_322 = hw.constant 1 : i3
    %c2_i3_323 = hw.constant 2 : i3
    %c-3_i3_324 = hw.constant -3 : i3
    %c-2_i3_325 = hw.constant -2 : i3
    %857 = comb.extract %847 from 0 : (i3) -> i1
    %858 = comb.mux %857, %c2_i3_323, %c1_i3_322 : i3
    %859 = comb.mux %857, %c-2_i3_325, %c-3_i3_324 : i3
    %860 = comb.extract %847 from 1 : (i3) -> i1
    %861 = comb.mux %860, %859, %858 : i3
    %862 = comb.mux %568, %861, %856 : i3
    %c1_i3_326 = hw.constant 1 : i3
    %c2_i3_327 = hw.constant 2 : i3
    %c-3_i3_328 = hw.constant -3 : i3
    %c-2_i3_329 = hw.constant -2 : i3
    %863 = comb.extract %626 from 0 : (i3) -> i1
    %864 = comb.mux %863, %c2_i3_327, %c1_i3_326 : i3
    %865 = comb.mux %863, %c-2_i3_329, %c-3_i3_328 : i3
    %866 = comb.extract %626 from 1 : (i3) -> i1
    %867 = comb.mux %866, %865, %864 : i3
    %c1_i3_330 = hw.constant 1 : i3
    %868 = comb.mux %568, %c1_i3_330, %867 : i3
    %869 = comb.sub %629, %744 : i3
    %870 = comb.icmp ugt %869, %c1_i3_317 : i3
    %871 = comb.mux %568, %846, %870 : i1
    %872 = comb.sub %629, %c1_i3_317 : i3
    %c0_i3_331 = hw.constant 0 : i3
    %c3_i3_332 = hw.constant 3 : i3
    %c-4_i3_333 = hw.constant -4 : i3
    %c-1_i3_334 = hw.constant -1 : i3
    %873 = comb.extract %872 from 0 : (i3) -> i1
    %874 = comb.mux %873, %c3_i3_332, %c0_i3_331 : i3
    %875 = comb.mux %873, %c-1_i3_334, %c-4_i3_333 : i3
    %876 = comb.extract %872 from 1 : (i3) -> i1
    %877 = comb.mux %876, %875, %874 : i3
    %c0_i3_335 = hw.constant 0 : i3
    %c3_i3_336 = hw.constant 3 : i3
    %c-4_i3_337 = hw.constant -4 : i3
    %c-1_i3_338 = hw.constant -1 : i3
    %878 = comb.extract %847 from 0 : (i3) -> i1
    %879 = comb.mux %878, %c3_i3_336, %c0_i3_335 : i3
    %880 = comb.mux %878, %c-1_i3_338, %c-4_i3_337 : i3
    %881 = comb.extract %847 from 1 : (i3) -> i1
    %882 = comb.mux %881, %880, %879 : i3
    %883 = comb.mux %568, %882, %877 : i3
    %c0_i3_339 = hw.constant 0 : i3
    %c3_i3_340 = hw.constant 3 : i3
    %c-4_i3_341 = hw.constant -4 : i3
    %c-1_i3_342 = hw.constant -1 : i3
    %884 = comb.extract %744 from 0 : (i3) -> i1
    %885 = comb.mux %884, %c3_i3_340, %c0_i3_339 : i3
    %886 = comb.mux %884, %c-1_i3_342, %c-4_i3_341 : i3
    %887 = comb.extract %744 from 1 : (i3) -> i1
    %888 = comb.mux %887, %886, %885 : i3
    %c0_i3_343 = hw.constant 0 : i3
    %889 = comb.mux %568, %c0_i3_343, %888 : i3
    %890 = comb.and %611, %729 : i1
    %891 = comb.and %571, %890 : i1
    %892 = comb.add %612, %730 : i32
    %893 = comb.mux %891, %892, %536 : i32
    %c-3_i3_344 = hw.constant -3 : i3
    %894 = comb.mux %891, %c-3_i3_344, %569 : i3
    %c-3_i3_345 = hw.constant -3 : i3
    %895 = comb.icmp eq %485, %c-3_i3_345 : i3
    %896 = comb.and %0, %895 : i1
    %c-2_i3_346 = hw.constant -2 : i3
    %897 = comb.mux %896, %c-2_i3_346, %894 : i3
    %898 = comb.mux %896, %532, %563 : i32
    %899 = comb.mux %896, %533, %564 : i32
    %900 = comb.mux %896, %543, %565 : i32
    %901 = comb.mux %896, %535, %566 : i32
    %c-2_i3_347 = hw.constant -2 : i3
    %902 = comb.icmp eq %485, %c-2_i3_347 : i3
    %903 = comb.and %0, %902 : i1
    %c2_i3_348 = hw.constant 2 : i3
    %904 = comb.mux %903, %c2_i3_348, %897 : i3
    %905 = comb.mux %903, %532, %898 : i32
    %906 = comb.mux %903, %533, %899 : i32
    %907 = comb.mux %903, %534, %900 : i32
    %908 = comb.mux %903, %544, %901 : i32
    %c-1_i3_349 = hw.constant -1 : i3
    %909 = comb.icmp eq %485, %c-1_i3_349 : i3
    %910 = comb.and %0, %909 : i1
    %c0_i3_350 = hw.constant 0 : i3
    %911 = comb.mux %910, %c0_i3_350, %904 : i3
    %912 = comb.add %487, %534 : i32
    %913 = comb.mux %910, %912, %488 : i32
    %c1_i3_351 = hw.constant 1 : i3
    %914 = comb.icmp ugt %43, %c1_i3_351 : i3
    %915 = comb.sub %43, %c1_i3_351 : i3
    %916 = comb.sub %504, %74 : i3
    %917 = comb.icmp ugt %916, %c1_i3_351 : i3
    %918 = comb.mux %16, %914, %917 : i1
    %919 = comb.sub %504, %c1_i3_351 : i3
    %c1_i3_352 = hw.constant 1 : i3
    %c2_i3_353 = hw.constant 2 : i3
    %c-3_i3_354 = hw.constant -3 : i3
    %c-2_i3_355 = hw.constant -2 : i3
    %920 = comb.extract %919 from 0 : (i3) -> i1
    %921 = comb.mux %920, %c2_i3_353, %c1_i3_352 : i3
    %922 = comb.mux %920, %c-2_i3_355, %c-3_i3_354 : i3
    %923 = comb.extract %919 from 1 : (i3) -> i1
    %924 = comb.mux %923, %922, %921 : i3
    %c1_i3_356 = hw.constant 1 : i3
    %c2_i3_357 = hw.constant 2 : i3
    %c-3_i3_358 = hw.constant -3 : i3
    %c-2_i3_359 = hw.constant -2 : i3
    %925 = comb.extract %915 from 0 : (i3) -> i1
    %926 = comb.mux %925, %c2_i3_357, %c1_i3_356 : i3
    %927 = comb.mux %925, %c-2_i3_359, %c-3_i3_358 : i3
    %928 = comb.extract %915 from 1 : (i3) -> i1
    %929 = comb.mux %928, %927, %926 : i3
    %930 = comb.mux %16, %929, %924 : i3
    %c1_i3_360 = hw.constant 1 : i3
    %c2_i3_361 = hw.constant 2 : i3
    %c-3_i3_362 = hw.constant -3 : i3
    %c-2_i3_363 = hw.constant -2 : i3
    %931 = comb.extract %74 from 0 : (i3) -> i1
    %932 = comb.mux %931, %c2_i3_361, %c1_i3_360 : i3
    %933 = comb.mux %931, %c-2_i3_363, %c-3_i3_362 : i3
    %934 = comb.extract %74 from 1 : (i3) -> i1
    %935 = comb.mux %934, %933, %932 : i3
    %c1_i3_364 = hw.constant 1 : i3
    %936 = comb.mux %16, %c1_i3_364, %935 : i3
    %937 = comb.sub %77, %501 : i3
    %938 = comb.icmp ugt %937, %c1_i3_351 : i3
    %939 = comb.mux %16, %914, %938 : i1
    %940 = comb.sub %77, %c1_i3_351 : i3
    %c0_i3_365 = hw.constant 0 : i3
    %c3_i3_366 = hw.constant 3 : i3
    %c-4_i3_367 = hw.constant -4 : i3
    %c-1_i3_368 = hw.constant -1 : i3
    %941 = comb.extract %940 from 0 : (i3) -> i1
    %942 = comb.mux %941, %c3_i3_366, %c0_i3_365 : i3
    %943 = comb.mux %941, %c-1_i3_368, %c-4_i3_367 : i3
    %944 = comb.extract %940 from 1 : (i3) -> i1
    %945 = comb.mux %944, %943, %942 : i3
    %c0_i3_369 = hw.constant 0 : i3
    %c3_i3_370 = hw.constant 3 : i3
    %c-4_i3_371 = hw.constant -4 : i3
    %c-1_i3_372 = hw.constant -1 : i3
    %946 = comb.extract %915 from 0 : (i3) -> i1
    %947 = comb.mux %946, %c3_i3_370, %c0_i3_369 : i3
    %948 = comb.mux %946, %c-1_i3_372, %c-4_i3_371 : i3
    %949 = comb.extract %915 from 1 : (i3) -> i1
    %950 = comb.mux %949, %948, %947 : i3
    %951 = comb.mux %16, %950, %945 : i3
    %c0_i3_373 = hw.constant 0 : i3
    %c3_i3_374 = hw.constant 3 : i3
    %c-4_i3_375 = hw.constant -4 : i3
    %c-1_i3_376 = hw.constant -1 : i3
    %952 = comb.extract %501 from 0 : (i3) -> i1
    %953 = comb.mux %952, %c3_i3_374, %c0_i3_373 : i3
    %954 = comb.mux %952, %c-1_i3_376, %c-4_i3_375 : i3
    %955 = comb.extract %501 from 1 : (i3) -> i1
    %956 = comb.mux %955, %954, %953 : i3
    %c0_i3_377 = hw.constant 0 : i3
    %957 = comb.mux %16, %c0_i3_377, %956 : i3
    %958 = comb.and %59, %486 : i1
    %959 = comb.and %19, %958 : i1
    %960 = comb.add %60, %487 : i32
    %961 = comb.mux %959, %960, %10 : i32
    %c-1_i2 = hw.constant -1 : i2
    %962 = comb.mux %959, %c-1_i2, %17 : i2
    %c-1_i2_378 = hw.constant -1 : i2
    %963 = comb.icmp eq %1, %c-1_i2_378 : i2
    %964 = comb.and %0, %963 : i1
    %c0_i2_379 = hw.constant 0 : i2
    %965 = comb.mux %964, %c0_i2_379, %962 : i2
    %966 = comb.mux %964, %14, %2 : i32
    %967 = comb.mux %964, %true, %false : i1
    %968 = comb.mul %824, %825 : i32
    %969 = comb.mux %268, %968, %234 : i32
    %970 = comb.mux %274, %968, %969 : i32
    %971 = comb.mux %384, %968, %350 : i32
    %972 = comb.mux %392, %968, %971 : i32
    %973 = comb.mux %695, %968, %661 : i32
    %974 = comb.mux %703, %968, %973 : i32
    %975 = comb.mux %813, %968, %779 : i32
    %976 = comb.mux %821, %968, %975 : i32
    %977 = comb.mux %rst, %c0_i2, %965 : i2
    %978 = comb.mux %rst, %c0_i32, %966 : i32
    %979 = comb.mux %rst, %false, %967 : i1
    %980 = comb.mux %rst, %c0_i32_1, %11 : i32
    %981 = comb.mux %rst, %c0_i32_2, %12 : i32
    %982 = comb.mux %rst, %c0_i32_3, %13 : i32
    %983 = comb.mux %rst, %c0_i32_4, %961 : i32
    %984 = comb.mux %rst, %c0_i32_11, %26 : i32
    %985 = comb.mux %rst, %c0_i32_12, %29 : i32
    %986 = comb.mux %rst, %c0_i3, %32 : i3
    %987 = comb.mux %rst, %c0_i3_22, %75 : i3
    %988 = comb.mux %rst, %c-4_i3_24, %505 : i3
    %989 = comb.mux %rst, %false, %918 : i1
    %990 = comb.mux %rst, %c0_i3_25, %930 : i3
    %991 = comb.mux %rst, %c0_i3_26, %936 : i3
    %992 = comb.mux %rst, %c0_i3_27, %502 : i3
    %993 = comb.mux %rst, %c-4_i3_29, %78 : i3
    %994 = comb.mux %rst, %false, %939 : i1
    %995 = comb.mux %rst, %c0_i3_30, %951 : i3
    %996 = comb.mux %rst, %c0_i3_31, %957 : i3
    %997 = comb.mux %rst, %c0_i3_32, %482 : i3
    %998 = comb.mux %rst, %false, %103 : i1
    %999 = comb.mux %rst, %c0_i32_33, %484 : i32
    %1000 = comb.mux %rst, %c0_i32_41, %111 : i32
    %1001 = comb.mux %rst, %c0_i32_42, %476 : i32
    %1002 = comb.mux %rst, %c0_i32_43, %477 : i32
    %1003 = comb.mux %rst, %c0_i32_44, %478 : i32
    %1004 = comb.mux %rst, %c0_i32_45, %479 : i32
    %1005 = comb.mux %rst, %c0_i32_46, %464 : i32
    %1006 = comb.mux %rst, %c0_i32_59, %151 : i32
    %1007 = comb.mux %rst, %c0_i32_61, %154 : i32
    %1008 = comb.mux %rst, %c0_i3_62, %157 : i3
    %1009 = comb.mux %rst, %c0_i3_74, %200 : i3
    %1010 = comb.mux %rst, %c-4_i3_76, %319 : i3
    %1011 = comb.mux %rst, %false, %421 : i1
    %1012 = comb.mux %rst, %c0_i3_77, %433 : i3
    %1013 = comb.mux %rst, %c0_i3_78, %439 : i3
    %1014 = comb.mux %rst, %c0_i3_79, %316 : i3
    %1015 = comb.mux %rst, %c-4_i3_81, %203 : i3
    %1016 = comb.mux %rst, %false, %442 : i1
    %1017 = comb.mux %rst, %c0_i3_82, %454 : i3
    %1018 = comb.mux %rst, %c0_i3_83, %460 : i3
    %1019 = comb.mux %rst, %c0_i3_84, %296 : i3
    %1020 = comb.mux %rst, %false, %228 : i1
    %1021 = comb.mux %rst, %c0_i32_85, %298 : i32
    %1022 = comb.mux %rst, %c0_i32_95, %236 : i32
    %1023 = comb.mux %rst, %c0_i32_96, %290 : i32
    %1024 = comb.mux %rst, %c0_i32_97, %291 : i32
    %1025 = comb.mux %rst, %c0_i32_98, %292 : i32
    %1026 = comb.mux %rst, %c0_i32_99, %293 : i32
    %1027 = comb.mux %rst, %c0_i32_100, %970 : i32
    %1028 = comb.mux %rst, %c0_i3_118, %414 : i3
    %1029 = comb.mux %rst, %false, %344 : i1
    %1030 = comb.mux %rst, %c0_i32_119, %416 : i32
    %1031 = comb.mux %rst, %c0_i32_129, %352 : i32
    %1032 = comb.mux %rst, %c0_i32_130, %408 : i32
    %1033 = comb.mux %rst, %c0_i32_131, %409 : i32
    %1034 = comb.mux %rst, %c0_i32_132, %410 : i32
    %1035 = comb.mux %rst, %c0_i32_133, %411 : i32
    %1036 = comb.mux %rst, %c0_i32_134, %972 : i32
    %1037 = comb.mux %rst, %c0_i3_188, %911 : i3
    %1038 = comb.mux %rst, %false, %530 : i1
    %1039 = comb.mux %rst, %c0_i32_189, %913 : i32
    %1040 = comb.mux %rst, %c0_i32_199, %538 : i32
    %1041 = comb.mux %rst, %c0_i32_200, %905 : i32
    %1042 = comb.mux %rst, %c0_i32_201, %906 : i32
    %1043 = comb.mux %rst, %c0_i32_202, %907 : i32
    %1044 = comb.mux %rst, %c0_i32_203, %908 : i32
    %1045 = comb.mux %rst, %c0_i32_204, %893 : i32
    %1046 = comb.mux %rst, %c0_i32_220, %578 : i32
    %1047 = comb.mux %rst, %c0_i32_222, %581 : i32
    %1048 = comb.mux %rst, %c0_i3_223, %584 : i3
    %1049 = comb.mux %rst, %c0_i3_235, %627 : i3
    %1050 = comb.mux %rst, %c-4_i3_237, %748 : i3
    %1051 = comb.mux %rst, %false, %850 : i1
    %1052 = comb.mux %rst, %c0_i3_238, %862 : i3
    %1053 = comb.mux %rst, %c0_i3_239, %868 : i3
    %1054 = comb.mux %rst, %c0_i3_240, %745 : i3
    %1055 = comb.mux %rst, %c-4_i3_242, %630 : i3
    %1056 = comb.mux %rst, %false, %871 : i1
    %1057 = comb.mux %rst, %c0_i3_243, %883 : i3
    %1058 = comb.mux %rst, %c0_i3_244, %889 : i3
    %1059 = comb.mux %rst, %c0_i3_245, %725 : i3
    %1060 = comb.mux %rst, %false, %655 : i1
    %1061 = comb.mux %rst, %c0_i32_246, %727 : i32
    %1062 = comb.mux %rst, %c0_i32_256, %663 : i32
    %1063 = comb.mux %rst, %c0_i32_257, %719 : i32
    %1064 = comb.mux %rst, %c0_i32_258, %720 : i32
    %1065 = comb.mux %rst, %c0_i32_259, %721 : i32
    %1066 = comb.mux %rst, %c0_i32_260, %722 : i32
    %1067 = comb.mux %rst, %c0_i32_261, %974 : i32
    %1068 = comb.mux %rst, %c0_i3_281, %843 : i3
    %1069 = comb.mux %rst, %false, %773 : i1
    %1070 = comb.mux %rst, %c0_i32_282, %845 : i32
    %1071 = comb.mux %rst, %c0_i32_292, %781 : i32
    %1072 = comb.mux %rst, %c0_i32_293, %837 : i32
    %1073 = comb.mux %rst, %c0_i32_294, %838 : i32
    %1074 = comb.mux %rst, %c0_i32_295, %839 : i32
    %1075 = comb.mux %rst, %c0_i32_296, %840 : i32
    %1076 = comb.mux %rst, %c0_i32_297, %976 : i32
    %1077 = comb.icmp eq %4, %false : i1
    hw.output %2, %1077, %3 : i32, i1, i1
  }
}

