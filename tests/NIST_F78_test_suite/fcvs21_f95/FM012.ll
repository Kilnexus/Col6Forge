; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM012.f"
@fmt_fm012_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm012_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm012_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm012_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm012_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm012_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm012_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm012_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm012_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm012_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm012_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm012_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm012_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm012_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm012_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm012_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm012_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM012\0A\00", align 1
define void @fm012_() {
entry:
  %t0 = alloca i32
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = alloca i32
  %t5 = alloca i32
  %t6 = alloca i32
  %t7 = alloca i32
  %t8 = alloca i32
  %t9 = alloca i32
  %t10 = alloca i32
  %t11 = alloca i32
  %t12 = alloca i32
  %t13 = alloca i32
  %t14 = alloca i32
  %t15 = alloca i32
  %t16 = alloca i32
  %t17 = alloca i32
  %t18 = alloca i32
  %t19 = alloca i32
  %t20 = alloca i32
  br label %bb0
bb0:
  store i32 5, ptr %t0
  store i32 6, ptr %t1
  store i32 0, ptr %t2
  store i32 0, ptr %t3
  store i32 0, ptr %t4
  store i32 0, ptr %t5
  %t21 = load i32, ptr %t1
  %t22 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t21, ptr %t22, ptr null, ptr null, i32 0, i32 0)
  br label %bb7
bb7:
  %t23 = load i32, ptr %t1
  %t24 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t23, ptr %t24, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t25 = load i32, ptr %t1
  %t26 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t25, ptr %t26, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t27 = load i32, ptr %t1
  %t28 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t27, ptr %t28, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t29 = load i32, ptr %t1
  %t30 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t29, ptr %t30, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t31 = load i32, ptr %t1
  %t32 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t31, ptr %t32, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t33 = load i32, ptr %t1
  %t34 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t33, ptr %t34, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t35 = load i32, ptr %t1
  %t36 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t35, ptr %t36, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t37 = load i32, ptr %t1
  %t38 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t37, ptr %t38, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t39 = load i32, ptr %t1
  %t40 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t39, ptr %t40, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t41 = load i32, ptr %t1
  %t42 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t41, ptr %t42, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t43 = load i32, ptr %t1
  %t44 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t43, ptr %t44, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t45 = load i32, ptr %t1
  %t46 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t45, ptr %t46, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t47 = load i32, ptr %t1
  %t48 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t47, ptr %t48, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  store i32 110, ptr %t6
  %t49 = load i32, ptr %t5
  %t50 = icmp slt i32 %t49, 0
  br i1 %t50, label %L31100, label %arith_if_zero0
arith_if_zero0:
  %t51 = icmp eq i32 %t49, 0
  br i1 %t51, label %L1100, label %L31100
L1100:
  br label %bb23
bb23:
  store i32 0, ptr %t7
  br label %do_prelude1
do_prelude1:
  store i32 1, ptr %t8
  %t52 = icmp sle i32 1, 10
  %t53 = icmp ne i32 1, 0
  br i1 %t53, label %do_trip_range4, label %do_trip_zero_step5
do_trip_zero_step5:
  %t54 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t54, i32 104, i32 7)
  %t55 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t55)
  call void @llvm.trap()
  unreachable
do_trip_range4:
  br i1 %t52, label %do_trip_calc2, label %do_trip_empty3
do_trip_calc2:
  %t56 = sub i32 10, 1
  %t57 = add i32 %t56, 1
  %t58 = sdiv i32 %t57, 1
  %t59 = sext i32 %t58 to i64
  br label %do_trip_done6
do_trip_empty3:
  br label %do_trip_done6
do_trip_done6:
  %t60 = phi i64 [ %t59, %do_trip_calc2 ], [ 0, %do_trip_empty3 ]
  br label %do_test7
do_test7:
  %t61 = phi i64 [ 0, %do_trip_done6 ], [ %t62, %do_inc8 ]
  %t63 = icmp slt i64 %t61, %t60
  br i1 %t63, label %bb25, label %bb27
bb25:
  %t64 = load i32, ptr %t7
  %t65 = add i32 %t64, 1
  store i32 %t65, ptr %t7
  br label %L1102
L1102:
  br label %do_inc8
do_inc8:
  %t66 = load i32, ptr %t8
  %t67 = add i32 %t66, 1
  store i32 %t67, ptr %t8
  %t62 = add i64 %t61, 1
  br label %do_test7
bb27:
  br label %L41100
L31100:
  %t68 = load i32, ptr %t4
  %t69 = add i32 %t68, 1
  store i32 %t69, ptr %t4
  br label %bb29
bb29:
  %t70 = load i32, ptr %t1
  %t71 = load i32, ptr %t6
  %t72 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t73 = alloca i32, i32 1
  %t74 = getelementptr i32, ptr %t73, i32 0
  store i32 %t71, ptr %t74
  %t75 = alloca ptr, i32 1
  %t76 = getelementptr ptr, ptr %t75, i32 0
  store ptr %t74, ptr %t76
  %t77 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t70, ptr %t72, ptr %t75, ptr %t77, i32 1, i32 0)
  br label %bb30
bb30:
  %t78 = load i32, ptr %t5
  %t79 = icmp slt i32 %t78, 0
  br i1 %t79, label %L41100, label %arith_if_zero9
arith_if_zero9:
  %t80 = icmp eq i32 %t78, 0
  br i1 %t80, label %L1111, label %L41100
L41100:
  %t81 = load i32, ptr %t7
  %t82 = sub i32 %t81, 10
  %t83 = icmp slt i32 %t82, 0
  br i1 %t83, label %L21100, label %arith_if_zero10
arith_if_zero10:
  %t84 = icmp eq i32 %t82, 0
  br i1 %t84, label %L11100, label %L21100
L11100:
  %t85 = load i32, ptr %t2
  %t86 = add i32 %t85, 1
  store i32 %t86, ptr %t2
  br label %bb33
bb33:
  %t87 = load i32, ptr %t1
  %t88 = load i32, ptr %t6
  %t89 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t90 = alloca i32, i32 1
  %t91 = getelementptr i32, ptr %t90, i32 0
  store i32 %t88, ptr %t91
  %t92 = alloca ptr, i32 1
  %t93 = getelementptr ptr, ptr %t92, i32 0
  store ptr %t91, ptr %t93
  %t94 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t87, ptr %t89, ptr %t92, ptr %t94, i32 1, i32 0)
  br label %bb34
bb34:
  br label %L1111
L21100:
  %t95 = load i32, ptr %t3
  %t96 = add i32 %t95, 1
  store i32 %t96, ptr %t3
  br label %bb36
bb36:
  %t97 = load i32, ptr %t7
  store i32 %t97, ptr %t9
  store i32 10, ptr %t10
  %t98 = load i32, ptr %t1
  %t99 = load i32, ptr %t6
  %t100 = load i32, ptr %t9
  %t101 = load i32, ptr %t10
  %t102 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t103 = alloca i32, i32 3
  %t104 = getelementptr i32, ptr %t103, i32 0
  store i32 %t99, ptr %t104
  %t105 = getelementptr i32, ptr %t103, i32 1
  store i32 %t100, ptr %t105
  %t106 = getelementptr i32, ptr %t103, i32 2
  store i32 %t101, ptr %t106
  %t107 = alloca ptr, i32 3
  %t108 = getelementptr ptr, ptr %t107, i32 0
  store ptr %t104, ptr %t108
  %t109 = getelementptr ptr, ptr %t107, i32 1
  store ptr %t105, ptr %t109
  %t110 = getelementptr ptr, ptr %t107, i32 2
  store ptr %t106, ptr %t110
  %t111 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t98, ptr %t102, ptr %t107, ptr %t111, i32 3, i32 0)
  br label %L1111
L1111:
  br label %bb40
bb40:
  store i32 111, ptr %t6
  %t112 = load i32, ptr %t5
  %t113 = icmp slt i32 %t112, 0
  br i1 %t113, label %L31110, label %arith_if_zero11
arith_if_zero11:
  %t114 = icmp eq i32 %t112, 0
  br i1 %t114, label %L1110, label %L31110
L1110:
  br label %bb43
bb43:
  store i32 0, ptr %t7
  br label %do_prelude12
do_prelude12:
  store i32 1, ptr %t11
  %t115 = icmp sle i32 1, 10
  %t116 = icmp ne i32 1, 0
  br i1 %t116, label %do_trip_range15, label %do_trip_zero_step16
do_trip_zero_step16:
  %t117 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t117, i32 130, i32 7)
  %t118 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t118)
  call void @llvm.trap()
  unreachable
do_trip_range15:
  br i1 %t115, label %do_trip_calc13, label %do_trip_empty14
do_trip_calc13:
  %t119 = sub i32 10, 1
  %t120 = add i32 %t119, 1
  %t121 = sdiv i32 %t120, 1
  %t122 = sext i32 %t121 to i64
  br label %do_trip_done17
do_trip_empty14:
  br label %do_trip_done17
do_trip_done17:
  %t123 = phi i64 [ %t122, %do_trip_calc13 ], [ 0, %do_trip_empty14 ]
  br label %do_test18
do_test18:
  %t124 = phi i64 [ 0, %do_trip_done17 ], [ %t125, %do_inc19 ]
  %t126 = icmp slt i64 %t124, %t123
  br i1 %t126, label %bb45, label %bb47
bb45:
  %t127 = load i32, ptr %t7
  %t128 = add i32 %t127, 1
  store i32 %t128, ptr %t7
  br label %L1112
L1112:
  br label %do_inc19
do_inc19:
  %t129 = load i32, ptr %t11
  %t130 = add i32 %t129, 1
  store i32 %t130, ptr %t11
  %t125 = add i64 %t124, 1
  br label %do_test18
bb47:
  br label %L41110
L31110:
  %t131 = load i32, ptr %t4
  %t132 = add i32 %t131, 1
  store i32 %t132, ptr %t4
  br label %bb49
bb49:
  %t133 = load i32, ptr %t1
  %t134 = load i32, ptr %t6
  %t135 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t136 = alloca i32, i32 1
  %t137 = getelementptr i32, ptr %t136, i32 0
  store i32 %t134, ptr %t137
  %t138 = alloca ptr, i32 1
  %t139 = getelementptr ptr, ptr %t138, i32 0
  store ptr %t137, ptr %t139
  %t140 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t133, ptr %t135, ptr %t138, ptr %t140, i32 1, i32 0)
  br label %bb50
bb50:
  %t141 = load i32, ptr %t5
  %t142 = icmp slt i32 %t141, 0
  br i1 %t142, label %L41110, label %arith_if_zero20
arith_if_zero20:
  %t143 = icmp eq i32 %t141, 0
  br i1 %t143, label %L1121, label %L41110
L41110:
  %t144 = load i32, ptr %t7
  %t145 = sub i32 %t144, 10
  %t146 = icmp slt i32 %t145, 0
  br i1 %t146, label %L21110, label %arith_if_zero21
arith_if_zero21:
  %t147 = icmp eq i32 %t145, 0
  br i1 %t147, label %L11110, label %L21110
L11110:
  %t148 = load i32, ptr %t2
  %t149 = add i32 %t148, 1
  store i32 %t149, ptr %t2
  br label %bb53
bb53:
  %t150 = load i32, ptr %t1
  %t151 = load i32, ptr %t6
  %t152 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t153 = alloca i32, i32 1
  %t154 = getelementptr i32, ptr %t153, i32 0
  store i32 %t151, ptr %t154
  %t155 = alloca ptr, i32 1
  %t156 = getelementptr ptr, ptr %t155, i32 0
  store ptr %t154, ptr %t156
  %t157 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t150, ptr %t152, ptr %t155, ptr %t157, i32 1, i32 0)
  br label %bb54
bb54:
  br label %L1121
L21110:
  %t158 = load i32, ptr %t3
  %t159 = add i32 %t158, 1
  store i32 %t159, ptr %t3
  br label %bb56
bb56:
  %t160 = load i32, ptr %t7
  store i32 %t160, ptr %t9
  store i32 10, ptr %t10
  %t161 = load i32, ptr %t1
  %t162 = load i32, ptr %t6
  %t163 = load i32, ptr %t9
  %t164 = load i32, ptr %t10
  %t165 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t166 = alloca i32, i32 3
  %t167 = getelementptr i32, ptr %t166, i32 0
  store i32 %t162, ptr %t167
  %t168 = getelementptr i32, ptr %t166, i32 1
  store i32 %t163, ptr %t168
  %t169 = getelementptr i32, ptr %t166, i32 2
  store i32 %t164, ptr %t169
  %t170 = alloca ptr, i32 3
  %t171 = getelementptr ptr, ptr %t170, i32 0
  store ptr %t167, ptr %t171
  %t172 = getelementptr ptr, ptr %t170, i32 1
  store ptr %t168, ptr %t172
  %t173 = getelementptr ptr, ptr %t170, i32 2
  store ptr %t169, ptr %t173
  %t174 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t161, ptr %t165, ptr %t170, ptr %t174, i32 3, i32 0)
  br label %L1121
L1121:
  br label %bb60
bb60:
  store i32 112, ptr %t6
  %t175 = load i32, ptr %t5
  %t176 = icmp slt i32 %t175, 0
  br i1 %t176, label %L31120, label %arith_if_zero22
arith_if_zero22:
  %t177 = icmp eq i32 %t175, 0
  br i1 %t177, label %L1120, label %L31120
L1120:
  br label %bb63
bb63:
  store i32 0, ptr %t7
  br label %do_prelude23
do_prelude23:
  store i32 1, ptr %t12
  %t178 = icmp sle i32 1, 10
  %t179 = icmp ne i32 2, 0
  br i1 %t179, label %do_trip_range26, label %do_trip_zero_step27
do_trip_zero_step27:
  %t180 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t180, i32 157, i32 7)
  %t181 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t181)
  call void @llvm.trap()
  unreachable
do_trip_range26:
  br i1 %t178, label %do_trip_calc24, label %do_trip_empty25
do_trip_calc24:
  %t182 = sub i32 10, 1
  %t183 = add i32 %t182, 2
  %t184 = sdiv i32 %t183, 2
  %t185 = sext i32 %t184 to i64
  br label %do_trip_done28
do_trip_empty25:
  br label %do_trip_done28
do_trip_done28:
  %t186 = phi i64 [ %t185, %do_trip_calc24 ], [ 0, %do_trip_empty25 ]
  br label %do_test29
do_test29:
  %t187 = phi i64 [ 0, %do_trip_done28 ], [ %t188, %do_inc30 ]
  %t189 = icmp slt i64 %t187, %t186
  br i1 %t189, label %bb65, label %bb67
bb65:
  %t190 = load i32, ptr %t7
  %t191 = add i32 %t190, 1
  store i32 %t191, ptr %t7
  br label %L1122
L1122:
  br label %do_inc30
do_inc30:
  %t192 = load i32, ptr %t12
  %t193 = add i32 %t192, 2
  store i32 %t193, ptr %t12
  %t188 = add i64 %t187, 1
  br label %do_test29
bb67:
  br label %L41120
L31120:
  %t194 = load i32, ptr %t4
  %t195 = add i32 %t194, 1
  store i32 %t195, ptr %t4
  br label %bb69
bb69:
  %t196 = load i32, ptr %t1
  %t197 = load i32, ptr %t6
  %t198 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t199 = alloca i32, i32 1
  %t200 = getelementptr i32, ptr %t199, i32 0
  store i32 %t197, ptr %t200
  %t201 = alloca ptr, i32 1
  %t202 = getelementptr ptr, ptr %t201, i32 0
  store ptr %t200, ptr %t202
  %t203 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t196, ptr %t198, ptr %t201, ptr %t203, i32 1, i32 0)
  br label %bb70
bb70:
  %t204 = load i32, ptr %t5
  %t205 = icmp slt i32 %t204, 0
  br i1 %t205, label %L41120, label %arith_if_zero31
arith_if_zero31:
  %t206 = icmp eq i32 %t204, 0
  br i1 %t206, label %L1131, label %L41120
L41120:
  %t207 = load i32, ptr %t7
  %t208 = sub i32 %t207, 5
  %t209 = icmp slt i32 %t208, 0
  br i1 %t209, label %L21120, label %arith_if_zero32
arith_if_zero32:
  %t210 = icmp eq i32 %t208, 0
  br i1 %t210, label %L11120, label %L21120
L11120:
  %t211 = load i32, ptr %t2
  %t212 = add i32 %t211, 1
  store i32 %t212, ptr %t2
  br label %bb73
bb73:
  %t213 = load i32, ptr %t1
  %t214 = load i32, ptr %t6
  %t215 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t216 = alloca i32, i32 1
  %t217 = getelementptr i32, ptr %t216, i32 0
  store i32 %t214, ptr %t217
  %t218 = alloca ptr, i32 1
  %t219 = getelementptr ptr, ptr %t218, i32 0
  store ptr %t217, ptr %t219
  %t220 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t213, ptr %t215, ptr %t218, ptr %t220, i32 1, i32 0)
  br label %bb74
bb74:
  br label %L1131
L21120:
  %t221 = load i32, ptr %t3
  %t222 = add i32 %t221, 1
  store i32 %t222, ptr %t3
  br label %bb76
bb76:
  %t223 = load i32, ptr %t7
  store i32 %t223, ptr %t9
  store i32 5, ptr %t10
  %t224 = load i32, ptr %t1
  %t225 = load i32, ptr %t6
  %t226 = load i32, ptr %t9
  %t227 = load i32, ptr %t10
  %t228 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t229 = alloca i32, i32 3
  %t230 = getelementptr i32, ptr %t229, i32 0
  store i32 %t225, ptr %t230
  %t231 = getelementptr i32, ptr %t229, i32 1
  store i32 %t226, ptr %t231
  %t232 = getelementptr i32, ptr %t229, i32 2
  store i32 %t227, ptr %t232
  %t233 = alloca ptr, i32 3
  %t234 = getelementptr ptr, ptr %t233, i32 0
  store ptr %t230, ptr %t234
  %t235 = getelementptr ptr, ptr %t233, i32 1
  store ptr %t231, ptr %t235
  %t236 = getelementptr ptr, ptr %t233, i32 2
  store ptr %t232, ptr %t236
  %t237 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t224, ptr %t228, ptr %t233, ptr %t237, i32 3, i32 0)
  br label %L1131
L1131:
  br label %bb80
bb80:
  store i32 113, ptr %t6
  %t238 = load i32, ptr %t5
  %t239 = icmp slt i32 %t238, 0
  br i1 %t239, label %L31130, label %arith_if_zero33
arith_if_zero33:
  %t240 = icmp eq i32 %t238, 0
  br i1 %t240, label %L1130, label %L31130
L1130:
  br label %bb83
bb83:
  store i32 0, ptr %t7
  br label %do_prelude34
do_prelude34:
  store i32 2, ptr %t13
  %t241 = icmp sle i32 2, 2
  %t242 = icmp ne i32 1, 0
  br i1 %t242, label %do_trip_range37, label %do_trip_zero_step38
do_trip_zero_step38:
  %t243 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t243, i32 183, i32 7)
  %t244 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t244)
  call void @llvm.trap()
  unreachable
do_trip_range37:
  br i1 %t241, label %do_trip_calc35, label %do_trip_empty36
do_trip_calc35:
  %t245 = sub i32 2, 2
  %t246 = add i32 %t245, 1
  %t247 = sdiv i32 %t246, 1
  %t248 = sext i32 %t247 to i64
  br label %do_trip_done39
do_trip_empty36:
  br label %do_trip_done39
do_trip_done39:
  %t249 = phi i64 [ %t248, %do_trip_calc35 ], [ 0, %do_trip_empty36 ]
  br label %do_test40
do_test40:
  %t250 = phi i64 [ 0, %do_trip_done39 ], [ %t251, %do_inc41 ]
  %t252 = icmp slt i64 %t250, %t249
  br i1 %t252, label %bb85, label %bb87
bb85:
  %t253 = load i32, ptr %t7
  %t254 = add i32 %t253, 1
  store i32 %t254, ptr %t7
  br label %L1132
L1132:
  br label %do_inc41
do_inc41:
  %t255 = load i32, ptr %t13
  %t256 = add i32 %t255, 1
  store i32 %t256, ptr %t13
  %t251 = add i64 %t250, 1
  br label %do_test40
bb87:
  br label %L41130
L31130:
  %t257 = load i32, ptr %t4
  %t258 = add i32 %t257, 1
  store i32 %t258, ptr %t4
  br label %bb89
bb89:
  %t259 = load i32, ptr %t1
  %t260 = load i32, ptr %t6
  %t261 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t262 = alloca i32, i32 1
  %t263 = getelementptr i32, ptr %t262, i32 0
  store i32 %t260, ptr %t263
  %t264 = alloca ptr, i32 1
  %t265 = getelementptr ptr, ptr %t264, i32 0
  store ptr %t263, ptr %t265
  %t266 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t259, ptr %t261, ptr %t264, ptr %t266, i32 1, i32 0)
  br label %bb90
bb90:
  %t267 = load i32, ptr %t5
  %t268 = icmp slt i32 %t267, 0
  br i1 %t268, label %L41130, label %arith_if_zero42
arith_if_zero42:
  %t269 = icmp eq i32 %t267, 0
  br i1 %t269, label %L1141, label %L41130
L41130:
  %t270 = load i32, ptr %t7
  %t271 = sub i32 %t270, 1
  %t272 = icmp slt i32 %t271, 0
  br i1 %t272, label %L21130, label %arith_if_zero43
arith_if_zero43:
  %t273 = icmp eq i32 %t271, 0
  br i1 %t273, label %L11130, label %L21130
L11130:
  %t274 = load i32, ptr %t2
  %t275 = add i32 %t274, 1
  store i32 %t275, ptr %t2
  br label %bb93
bb93:
  %t276 = load i32, ptr %t1
  %t277 = load i32, ptr %t6
  %t278 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t279 = alloca i32, i32 1
  %t280 = getelementptr i32, ptr %t279, i32 0
  store i32 %t277, ptr %t280
  %t281 = alloca ptr, i32 1
  %t282 = getelementptr ptr, ptr %t281, i32 0
  store ptr %t280, ptr %t282
  %t283 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t276, ptr %t278, ptr %t281, ptr %t283, i32 1, i32 0)
  br label %bb94
bb94:
  br label %L1141
L21130:
  %t284 = load i32, ptr %t3
  %t285 = add i32 %t284, 1
  store i32 %t285, ptr %t3
  br label %bb96
bb96:
  %t286 = load i32, ptr %t7
  store i32 %t286, ptr %t9
  store i32 1, ptr %t10
  %t287 = load i32, ptr %t1
  %t288 = load i32, ptr %t6
  %t289 = load i32, ptr %t9
  %t290 = load i32, ptr %t10
  %t291 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t292 = alloca i32, i32 3
  %t293 = getelementptr i32, ptr %t292, i32 0
  store i32 %t288, ptr %t293
  %t294 = getelementptr i32, ptr %t292, i32 1
  store i32 %t289, ptr %t294
  %t295 = getelementptr i32, ptr %t292, i32 2
  store i32 %t290, ptr %t295
  %t296 = alloca ptr, i32 3
  %t297 = getelementptr ptr, ptr %t296, i32 0
  store ptr %t293, ptr %t297
  %t298 = getelementptr ptr, ptr %t296, i32 1
  store ptr %t294, ptr %t298
  %t299 = getelementptr ptr, ptr %t296, i32 2
  store ptr %t295, ptr %t299
  %t300 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t287, ptr %t291, ptr %t296, ptr %t300, i32 3, i32 0)
  br label %L1141
L1141:
  br label %bb100
bb100:
  store i32 114, ptr %t6
  %t301 = load i32, ptr %t5
  %t302 = icmp slt i32 %t301, 0
  br i1 %t302, label %L31140, label %arith_if_zero44
arith_if_zero44:
  %t303 = icmp eq i32 %t301, 0
  br i1 %t303, label %L1140, label %L31140
L1140:
  br label %bb103
bb103:
  br label %do_prelude45
do_prelude45:
  store i32 1, ptr %t14
  %t304 = icmp sle i32 1, 10
  %t305 = icmp ne i32 1, 0
  br i1 %t305, label %do_trip_range48, label %do_trip_zero_step49
do_trip_zero_step49:
  %t306 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t306, i32 212, i32 7)
  %t307 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t307)
  call void @llvm.trap()
  unreachable
do_trip_range48:
  br i1 %t304, label %do_trip_calc46, label %do_trip_empty47
do_trip_calc46:
  %t308 = sub i32 10, 1
  %t309 = add i32 %t308, 1
  %t310 = sdiv i32 %t309, 1
  %t311 = sext i32 %t310 to i64
  br label %do_trip_done50
do_trip_empty47:
  br label %do_trip_done50
do_trip_done50:
  %t312 = phi i64 [ %t311, %do_trip_calc46 ], [ 0, %do_trip_empty47 ]
  br label %do_test51
do_test51:
  %t313 = phi i64 [ 0, %do_trip_done50 ], [ %t314, %do_inc52 ]
  %t315 = icmp slt i64 %t313, %t312
  br i1 %t315, label %bb104, label %L1143
bb104:
  br label %L1143
L1142:
  br label %do_inc52
do_inc52:
  %t316 = load i32, ptr %t14
  %t317 = add i32 %t316, 1
  store i32 %t317, ptr %t14
  %t314 = add i64 %t313, 1
  br label %do_test51
L1143:
  br label %bb107
bb107:
  br label %L41140
L31140:
  %t318 = load i32, ptr %t4
  %t319 = add i32 %t318, 1
  store i32 %t319, ptr %t4
  br label %bb109
bb109:
  %t320 = load i32, ptr %t1
  %t321 = load i32, ptr %t6
  %t322 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t323 = alloca i32, i32 1
  %t324 = getelementptr i32, ptr %t323, i32 0
  store i32 %t321, ptr %t324
  %t325 = alloca ptr, i32 1
  %t326 = getelementptr ptr, ptr %t325, i32 0
  store ptr %t324, ptr %t326
  %t327 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t320, ptr %t322, ptr %t325, ptr %t327, i32 1, i32 0)
  br label %bb110
bb110:
  %t328 = load i32, ptr %t5
  %t329 = icmp slt i32 %t328, 0
  br i1 %t329, label %L41140, label %arith_if_zero53
arith_if_zero53:
  %t330 = icmp eq i32 %t328, 0
  br i1 %t330, label %L1151, label %L41140
L41140:
  %t331 = load i32, ptr %t14
  %t332 = sub i32 %t331, 1
  %t333 = icmp slt i32 %t332, 0
  br i1 %t333, label %L21140, label %arith_if_zero54
arith_if_zero54:
  %t334 = icmp eq i32 %t332, 0
  br i1 %t334, label %L11140, label %L21140
L11140:
  %t335 = load i32, ptr %t2
  %t336 = add i32 %t335, 1
  store i32 %t336, ptr %t2
  br label %bb113
bb113:
  %t337 = load i32, ptr %t1
  %t338 = load i32, ptr %t6
  %t339 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t340 = alloca i32, i32 1
  %t341 = getelementptr i32, ptr %t340, i32 0
  store i32 %t338, ptr %t341
  %t342 = alloca ptr, i32 1
  %t343 = getelementptr ptr, ptr %t342, i32 0
  store ptr %t341, ptr %t343
  %t344 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t337, ptr %t339, ptr %t342, ptr %t344, i32 1, i32 0)
  br label %bb114
bb114:
  br label %L1151
L21140:
  %t345 = load i32, ptr %t3
  %t346 = add i32 %t345, 1
  store i32 %t346, ptr %t3
  br label %bb116
bb116:
  %t347 = load i32, ptr %t14
  store i32 %t347, ptr %t9
  store i32 1, ptr %t10
  %t348 = load i32, ptr %t1
  %t349 = load i32, ptr %t6
  %t350 = load i32, ptr %t9
  %t351 = load i32, ptr %t10
  %t352 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t353 = alloca i32, i32 3
  %t354 = getelementptr i32, ptr %t353, i32 0
  store i32 %t349, ptr %t354
  %t355 = getelementptr i32, ptr %t353, i32 1
  store i32 %t350, ptr %t355
  %t356 = getelementptr i32, ptr %t353, i32 2
  store i32 %t351, ptr %t356
  %t357 = alloca ptr, i32 3
  %t358 = getelementptr ptr, ptr %t357, i32 0
  store ptr %t354, ptr %t358
  %t359 = getelementptr ptr, ptr %t357, i32 1
  store ptr %t355, ptr %t359
  %t360 = getelementptr ptr, ptr %t357, i32 2
  store ptr %t356, ptr %t360
  %t361 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t348, ptr %t352, ptr %t357, ptr %t361, i32 3, i32 0)
  br label %L1151
L1151:
  br label %bb120
bb120:
  store i32 115, ptr %t6
  %t362 = load i32, ptr %t5
  %t363 = icmp slt i32 %t362, 0
  br i1 %t363, label %L31150, label %arith_if_zero55
arith_if_zero55:
  %t364 = icmp eq i32 %t362, 0
  br i1 %t364, label %L1150, label %L31150
L1150:
  br label %bb123
bb123:
  br label %do_prelude56
do_prelude56:
  store i32 1, ptr %t15
  %t365 = icmp sle i32 1, 10
  %t366 = icmp ne i32 1, 0
  br i1 %t366, label %do_trip_range59, label %do_trip_zero_step60
do_trip_zero_step60:
  %t367 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t367, i32 240, i32 7)
  %t368 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t368)
  call void @llvm.trap()
  unreachable
do_trip_range59:
  br i1 %t365, label %do_trip_calc57, label %do_trip_empty58
do_trip_calc57:
  %t369 = sub i32 10, 1
  %t370 = add i32 %t369, 1
  %t371 = sdiv i32 %t370, 1
  %t372 = sext i32 %t371 to i64
  br label %do_trip_done61
do_trip_empty58:
  br label %do_trip_done61
do_trip_done61:
  %t373 = phi i64 [ %t372, %do_trip_calc57 ], [ 0, %do_trip_empty58 ]
  br label %do_test62
do_test62:
  %t374 = phi i64 [ 0, %do_trip_done61 ], [ %t375, %do_inc63 ]
  %t376 = icmp slt i64 %t374, %t373
  br i1 %t376, label %bb124, label %L1153
bb124:
  %t377 = load i32, ptr %t15
  %t378 = sub i32 %t377, 1
  %t379 = icmp slt i32 %t378, 0
  br i1 %t379, label %L1152, label %arith_if_zero64
arith_if_zero64:
  %t380 = icmp eq i32 %t378, 0
  br i1 %t380, label %L1153, label %L1152
L1152:
  br label %do_inc63
do_inc63:
  %t381 = load i32, ptr %t15
  %t382 = add i32 %t381, 1
  store i32 %t382, ptr %t15
  %t375 = add i64 %t374, 1
  br label %do_test62
L1153:
  br label %bb127
bb127:
  br label %L41150
L31150:
  %t383 = load i32, ptr %t4
  %t384 = add i32 %t383, 1
  store i32 %t384, ptr %t4
  br label %bb129
bb129:
  %t385 = load i32, ptr %t1
  %t386 = load i32, ptr %t6
  %t387 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t388 = alloca i32, i32 1
  %t389 = getelementptr i32, ptr %t388, i32 0
  store i32 %t386, ptr %t389
  %t390 = alloca ptr, i32 1
  %t391 = getelementptr ptr, ptr %t390, i32 0
  store ptr %t389, ptr %t391
  %t392 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t385, ptr %t387, ptr %t390, ptr %t392, i32 1, i32 0)
  br label %bb130
bb130:
  %t393 = load i32, ptr %t5
  %t394 = icmp slt i32 %t393, 0
  br i1 %t394, label %L41150, label %arith_if_zero65
arith_if_zero65:
  %t395 = icmp eq i32 %t393, 0
  br i1 %t395, label %L1161, label %L41150
L41150:
  %t396 = load i32, ptr %t15
  %t397 = sub i32 %t396, 1
  %t398 = icmp slt i32 %t397, 0
  br i1 %t398, label %L21150, label %arith_if_zero66
arith_if_zero66:
  %t399 = icmp eq i32 %t397, 0
  br i1 %t399, label %L11150, label %L21150
L11150:
  %t400 = load i32, ptr %t2
  %t401 = add i32 %t400, 1
  store i32 %t401, ptr %t2
  br label %bb133
bb133:
  %t402 = load i32, ptr %t1
  %t403 = load i32, ptr %t6
  %t404 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t405 = alloca i32, i32 1
  %t406 = getelementptr i32, ptr %t405, i32 0
  store i32 %t403, ptr %t406
  %t407 = alloca ptr, i32 1
  %t408 = getelementptr ptr, ptr %t407, i32 0
  store ptr %t406, ptr %t408
  %t409 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t402, ptr %t404, ptr %t407, ptr %t409, i32 1, i32 0)
  br label %bb134
bb134:
  br label %L1161
L21150:
  %t410 = load i32, ptr %t3
  %t411 = add i32 %t410, 1
  store i32 %t411, ptr %t3
  br label %bb136
bb136:
  %t412 = load i32, ptr %t15
  store i32 %t412, ptr %t9
  store i32 1, ptr %t10
  %t413 = load i32, ptr %t1
  %t414 = load i32, ptr %t6
  %t415 = load i32, ptr %t9
  %t416 = load i32, ptr %t10
  %t417 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t418 = alloca i32, i32 3
  %t419 = getelementptr i32, ptr %t418, i32 0
  store i32 %t414, ptr %t419
  %t420 = getelementptr i32, ptr %t418, i32 1
  store i32 %t415, ptr %t420
  %t421 = getelementptr i32, ptr %t418, i32 2
  store i32 %t416, ptr %t421
  %t422 = alloca ptr, i32 3
  %t423 = getelementptr ptr, ptr %t422, i32 0
  store ptr %t419, ptr %t423
  %t424 = getelementptr ptr, ptr %t422, i32 1
  store ptr %t420, ptr %t424
  %t425 = getelementptr ptr, ptr %t422, i32 2
  store ptr %t421, ptr %t425
  %t426 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t413, ptr %t417, ptr %t422, ptr %t426, i32 3, i32 0)
  br label %L1161
L1161:
  br label %bb140
bb140:
  store i32 116, ptr %t6
  %t427 = load i32, ptr %t5
  %t428 = icmp slt i32 %t427, 0
  br i1 %t428, label %L31160, label %arith_if_zero67
arith_if_zero67:
  %t429 = icmp eq i32 %t427, 0
  br i1 %t429, label %L1160, label %L31160
L1160:
  br label %bb143
bb143:
  store i32 0, ptr %t7
  br label %do_prelude68
do_prelude68:
  store i32 1, ptr %t8
  %t430 = icmp sle i32 1, 10
  %t431 = icmp ne i32 1, 0
  br i1 %t431, label %do_trip_range71, label %do_trip_zero_step72
do_trip_zero_step72:
  %t432 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t432, i32 272, i32 7)
  %t433 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t433)
  call void @llvm.trap()
  unreachable
do_trip_range71:
  br i1 %t430, label %do_trip_calc69, label %do_trip_empty70
do_trip_calc69:
  %t434 = sub i32 10, 1
  %t435 = add i32 %t434, 1
  %t436 = sdiv i32 %t435, 1
  %t437 = sext i32 %t436 to i64
  br label %do_trip_done73
do_trip_empty70:
  br label %do_trip_done73
do_trip_done73:
  %t438 = phi i64 [ %t437, %do_trip_calc69 ], [ 0, %do_trip_empty70 ]
  br label %do_test74
do_test74:
  %t439 = phi i64 [ 0, %do_trip_done73 ], [ %t440, %do_inc75 ]
  %t441 = icmp slt i64 %t439, %t438
  br i1 %t441, label %bb145, label %bb149
bb145:
  br label %do_prelude76
do_prelude76:
  store i32 1, ptr %t11
  %t442 = icmp sle i32 1, 2
  %t443 = icmp ne i32 1, 0
  br i1 %t443, label %do_trip_range79, label %do_trip_zero_step80
do_trip_zero_step80:
  %t444 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t444, i32 273, i32 7)
  %t445 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t445)
  call void @llvm.trap()
  unreachable
do_trip_range79:
  br i1 %t442, label %do_trip_calc77, label %do_trip_empty78
do_trip_calc77:
  %t446 = sub i32 2, 1
  %t447 = add i32 %t446, 1
  %t448 = sdiv i32 %t447, 1
  %t449 = sext i32 %t448 to i64
  br label %do_trip_done81
do_trip_empty78:
  br label %do_trip_done81
do_trip_done81:
  %t450 = phi i64 [ %t449, %do_trip_calc77 ], [ 0, %do_trip_empty78 ]
  br label %do_test82
do_test82:
  %t451 = phi i64 [ 0, %do_trip_done81 ], [ %t452, %do_inc83 ]
  %t453 = icmp slt i64 %t451, %t450
  br i1 %t453, label %bb146, label %L1163
bb146:
  %t454 = load i32, ptr %t7
  %t455 = add i32 %t454, 1
  store i32 %t455, ptr %t7
  br label %L1162
L1162:
  br label %do_inc83
do_inc83:
  %t456 = load i32, ptr %t11
  %t457 = add i32 %t456, 1
  store i32 %t457, ptr %t11
  %t452 = add i64 %t451, 1
  br label %do_test82
L1163:
  br label %do_inc75
do_inc75:
  %t458 = load i32, ptr %t8
  %t459 = add i32 %t458, 1
  store i32 %t459, ptr %t8
  %t440 = add i64 %t439, 1
  br label %do_test74
bb149:
  br label %L41160
L31160:
  %t460 = load i32, ptr %t4
  %t461 = add i32 %t460, 1
  store i32 %t461, ptr %t4
  br label %bb151
bb151:
  %t462 = load i32, ptr %t1
  %t463 = load i32, ptr %t6
  %t464 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t465 = alloca i32, i32 1
  %t466 = getelementptr i32, ptr %t465, i32 0
  store i32 %t463, ptr %t466
  %t467 = alloca ptr, i32 1
  %t468 = getelementptr ptr, ptr %t467, i32 0
  store ptr %t466, ptr %t468
  %t469 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t462, ptr %t464, ptr %t467, ptr %t469, i32 1, i32 0)
  br label %bb152
bb152:
  %t470 = load i32, ptr %t5
  %t471 = icmp slt i32 %t470, 0
  br i1 %t471, label %L41160, label %arith_if_zero84
arith_if_zero84:
  %t472 = icmp eq i32 %t470, 0
  br i1 %t472, label %L1171, label %L41160
L41160:
  %t473 = load i32, ptr %t7
  %t474 = sub i32 %t473, 20
  %t475 = icmp slt i32 %t474, 0
  br i1 %t475, label %L21160, label %arith_if_zero85
arith_if_zero85:
  %t476 = icmp eq i32 %t474, 0
  br i1 %t476, label %L11160, label %L21160
L11160:
  %t477 = load i32, ptr %t2
  %t478 = add i32 %t477, 1
  store i32 %t478, ptr %t2
  br label %bb155
bb155:
  %t479 = load i32, ptr %t1
  %t480 = load i32, ptr %t6
  %t481 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t482 = alloca i32, i32 1
  %t483 = getelementptr i32, ptr %t482, i32 0
  store i32 %t480, ptr %t483
  %t484 = alloca ptr, i32 1
  %t485 = getelementptr ptr, ptr %t484, i32 0
  store ptr %t483, ptr %t485
  %t486 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t479, ptr %t481, ptr %t484, ptr %t486, i32 1, i32 0)
  br label %bb156
bb156:
  br label %L1171
L21160:
  %t487 = load i32, ptr %t3
  %t488 = add i32 %t487, 1
  store i32 %t488, ptr %t3
  br label %bb158
bb158:
  %t489 = load i32, ptr %t7
  store i32 %t489, ptr %t9
  store i32 20, ptr %t10
  %t490 = load i32, ptr %t1
  %t491 = load i32, ptr %t6
  %t492 = load i32, ptr %t9
  %t493 = load i32, ptr %t10
  %t494 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t495 = alloca i32, i32 3
  %t496 = getelementptr i32, ptr %t495, i32 0
  store i32 %t491, ptr %t496
  %t497 = getelementptr i32, ptr %t495, i32 1
  store i32 %t492, ptr %t497
  %t498 = getelementptr i32, ptr %t495, i32 2
  store i32 %t493, ptr %t498
  %t499 = alloca ptr, i32 3
  %t500 = getelementptr ptr, ptr %t499, i32 0
  store ptr %t496, ptr %t500
  %t501 = getelementptr ptr, ptr %t499, i32 1
  store ptr %t497, ptr %t501
  %t502 = getelementptr ptr, ptr %t499, i32 2
  store ptr %t498, ptr %t502
  %t503 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t490, ptr %t494, ptr %t499, ptr %t503, i32 3, i32 0)
  br label %L1171
L1171:
  br label %bb162
bb162:
  store i32 117, ptr %t6
  %t504 = load i32, ptr %t5
  %t505 = icmp slt i32 %t504, 0
  br i1 %t505, label %L31170, label %arith_if_zero86
arith_if_zero86:
  %t506 = icmp eq i32 %t504, 0
  br i1 %t506, label %L1170, label %L31170
L1170:
  br label %bb165
bb165:
  store i32 0, ptr %t7
  br label %do_prelude87
do_prelude87:
  store i32 1, ptr %t12
  %t507 = icmp sle i32 1, 10
  %t508 = icmp ne i32 1, 0
  br i1 %t508, label %do_trip_range90, label %do_trip_zero_step91
do_trip_zero_step91:
  %t509 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t509, i32 301, i32 7)
  %t510 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t510)
  call void @llvm.trap()
  unreachable
do_trip_range90:
  br i1 %t507, label %do_trip_calc88, label %do_trip_empty89
do_trip_calc88:
  %t511 = sub i32 10, 1
  %t512 = add i32 %t511, 1
  %t513 = sdiv i32 %t512, 1
  %t514 = sext i32 %t513 to i64
  br label %do_trip_done92
do_trip_empty89:
  br label %do_trip_done92
do_trip_done92:
  %t515 = phi i64 [ %t514, %do_trip_calc88 ], [ 0, %do_trip_empty89 ]
  br label %do_test93
do_test93:
  %t516 = phi i64 [ 0, %do_trip_done92 ], [ %t517, %do_inc94 ]
  %t518 = icmp slt i64 %t516, %t515
  br i1 %t518, label %bb167, label %bb170
bb167:
  br label %do_prelude95
do_prelude95:
  store i32 1, ptr %t13
  %t519 = icmp sle i32 1, 2
  %t520 = icmp ne i32 1, 0
  br i1 %t520, label %do_trip_range98, label %do_trip_zero_step99
do_trip_zero_step99:
  %t521 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t521, i32 302, i32 7)
  %t522 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t522)
  call void @llvm.trap()
  unreachable
do_trip_range98:
  br i1 %t519, label %do_trip_calc96, label %do_trip_empty97
do_trip_calc96:
  %t523 = sub i32 2, 1
  %t524 = add i32 %t523, 1
  %t525 = sdiv i32 %t524, 1
  %t526 = sext i32 %t525 to i64
  br label %do_trip_done100
do_trip_empty97:
  br label %do_trip_done100
do_trip_done100:
  %t527 = phi i64 [ %t526, %do_trip_calc96 ], [ 0, %do_trip_empty97 ]
  br label %do_test101
do_test101:
  %t528 = phi i64 [ 0, %do_trip_done100 ], [ %t529, %do_inc102 ]
  %t530 = icmp slt i64 %t528, %t527
  br i1 %t530, label %bb168, label %do_inc94
bb168:
  %t531 = load i32, ptr %t7
  %t532 = add i32 %t531, 1
  store i32 %t532, ptr %t7
  br label %L1172
L1172:
  br label %do_inc102
do_inc102:
  %t533 = load i32, ptr %t13
  %t534 = add i32 %t533, 1
  store i32 %t534, ptr %t13
  %t529 = add i64 %t528, 1
  br label %do_test101
do_inc94:
  %t535 = load i32, ptr %t12
  %t536 = add i32 %t535, 1
  store i32 %t536, ptr %t12
  %t517 = add i64 %t516, 1
  br label %do_test93
bb170:
  br label %L41170
L31170:
  %t537 = load i32, ptr %t4
  %t538 = add i32 %t537, 1
  store i32 %t538, ptr %t4
  br label %bb172
bb172:
  %t539 = load i32, ptr %t1
  %t540 = load i32, ptr %t6
  %t541 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t542 = alloca i32, i32 1
  %t543 = getelementptr i32, ptr %t542, i32 0
  store i32 %t540, ptr %t543
  %t544 = alloca ptr, i32 1
  %t545 = getelementptr ptr, ptr %t544, i32 0
  store ptr %t543, ptr %t545
  %t546 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t539, ptr %t541, ptr %t544, ptr %t546, i32 1, i32 0)
  br label %bb173
bb173:
  %t547 = load i32, ptr %t5
  %t548 = icmp slt i32 %t547, 0
  br i1 %t548, label %L41170, label %arith_if_zero103
arith_if_zero103:
  %t549 = icmp eq i32 %t547, 0
  br i1 %t549, label %L1181, label %L41170
L41170:
  %t550 = load i32, ptr %t7
  %t551 = sub i32 %t550, 20
  %t552 = icmp slt i32 %t551, 0
  br i1 %t552, label %L21170, label %arith_if_zero104
arith_if_zero104:
  %t553 = icmp eq i32 %t551, 0
  br i1 %t553, label %L11170, label %L21170
L11170:
  %t554 = load i32, ptr %t2
  %t555 = add i32 %t554, 1
  store i32 %t555, ptr %t2
  br label %bb176
bb176:
  %t556 = load i32, ptr %t1
  %t557 = load i32, ptr %t6
  %t558 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t559 = alloca i32, i32 1
  %t560 = getelementptr i32, ptr %t559, i32 0
  store i32 %t557, ptr %t560
  %t561 = alloca ptr, i32 1
  %t562 = getelementptr ptr, ptr %t561, i32 0
  store ptr %t560, ptr %t562
  %t563 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t556, ptr %t558, ptr %t561, ptr %t563, i32 1, i32 0)
  br label %bb177
bb177:
  br label %L1181
L21170:
  %t564 = load i32, ptr %t3
  %t565 = add i32 %t564, 1
  store i32 %t565, ptr %t3
  br label %bb179
bb179:
  %t566 = load i32, ptr %t7
  store i32 %t566, ptr %t9
  store i32 20, ptr %t10
  %t567 = load i32, ptr %t1
  %t568 = load i32, ptr %t6
  %t569 = load i32, ptr %t9
  %t570 = load i32, ptr %t10
  %t571 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t572 = alloca i32, i32 3
  %t573 = getelementptr i32, ptr %t572, i32 0
  store i32 %t568, ptr %t573
  %t574 = getelementptr i32, ptr %t572, i32 1
  store i32 %t569, ptr %t574
  %t575 = getelementptr i32, ptr %t572, i32 2
  store i32 %t570, ptr %t575
  %t576 = alloca ptr, i32 3
  %t577 = getelementptr ptr, ptr %t576, i32 0
  store ptr %t573, ptr %t577
  %t578 = getelementptr ptr, ptr %t576, i32 1
  store ptr %t574, ptr %t578
  %t579 = getelementptr ptr, ptr %t576, i32 2
  store ptr %t575, ptr %t579
  %t580 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t567, ptr %t571, ptr %t576, ptr %t580, i32 3, i32 0)
  br label %L1181
L1181:
  br label %bb183
bb183:
  store i32 118, ptr %t6
  %t581 = load i32, ptr %t5
  %t582 = icmp slt i32 %t581, 0
  br i1 %t582, label %L31180, label %arith_if_zero105
arith_if_zero105:
  %t583 = icmp eq i32 %t581, 0
  br i1 %t583, label %L1180, label %L31180
L1180:
  br label %bb186
bb186:
  store i32 0, ptr %t7
  br label %do_prelude106
do_prelude106:
  store i32 1, ptr %t14
  %t584 = icmp sle i32 1, 2
  %t585 = icmp ne i32 1, 0
  br i1 %t585, label %do_trip_range109, label %do_trip_zero_step110
do_trip_zero_step110:
  %t586 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t586, i32 331, i32 7)
  %t587 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t587)
  call void @llvm.trap()
  unreachable
do_trip_range109:
  br i1 %t584, label %do_trip_calc107, label %do_trip_empty108
do_trip_calc107:
  %t588 = sub i32 2, 1
  %t589 = add i32 %t588, 1
  %t590 = sdiv i32 %t589, 1
  %t591 = sext i32 %t590 to i64
  br label %do_trip_done111
do_trip_empty108:
  br label %do_trip_done111
do_trip_done111:
  %t592 = phi i64 [ %t591, %do_trip_calc107 ], [ 0, %do_trip_empty108 ]
  br label %do_test112
do_test112:
  %t593 = phi i64 [ 0, %do_trip_done111 ], [ %t594, %do_inc113 ]
  %t595 = icmp slt i64 %t593, %t592
  br i1 %t595, label %bb188, label %bb190
bb188:
  br label %do_prelude114
do_prelude114:
  store i32 1, ptr %t15
  %t596 = icmp sle i32 1, 10
  %t597 = icmp ne i32 1, 0
  br i1 %t597, label %do_trip_range117, label %do_trip_zero_step118
do_trip_zero_step118:
  %t598 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t598, i32 332, i32 7)
  %t599 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t599)
  call void @llvm.trap()
  unreachable
do_trip_range117:
  br i1 %t596, label %do_trip_calc115, label %do_trip_empty116
do_trip_calc115:
  %t600 = sub i32 10, 1
  %t601 = add i32 %t600, 1
  %t602 = sdiv i32 %t601, 1
  %t603 = sext i32 %t602 to i64
  br label %do_trip_done119
do_trip_empty116:
  br label %do_trip_done119
do_trip_done119:
  %t604 = phi i64 [ %t603, %do_trip_calc115 ], [ 0, %do_trip_empty116 ]
  br label %do_test120
do_test120:
  %t605 = phi i64 [ 0, %do_trip_done119 ], [ %t606, %do_inc121 ]
  %t607 = icmp slt i64 %t605, %t604
  br i1 %t607, label %L1182, label %do_inc113
L1182:
  %t608 = load i32, ptr %t7
  %t609 = add i32 %t608, 1
  store i32 %t609, ptr %t7
  br label %do_inc121
do_inc121:
  %t610 = load i32, ptr %t15
  %t611 = add i32 %t610, 1
  store i32 %t611, ptr %t15
  %t606 = add i64 %t605, 1
  br label %do_test120
do_inc113:
  %t612 = load i32, ptr %t14
  %t613 = add i32 %t612, 1
  store i32 %t613, ptr %t14
  %t594 = add i64 %t593, 1
  br label %do_test112
bb190:
  br label %L41180
L31180:
  %t614 = load i32, ptr %t4
  %t615 = add i32 %t614, 1
  store i32 %t615, ptr %t4
  br label %bb192
bb192:
  %t616 = load i32, ptr %t1
  %t617 = load i32, ptr %t6
  %t618 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t619 = alloca i32, i32 1
  %t620 = getelementptr i32, ptr %t619, i32 0
  store i32 %t617, ptr %t620
  %t621 = alloca ptr, i32 1
  %t622 = getelementptr ptr, ptr %t621, i32 0
  store ptr %t620, ptr %t622
  %t623 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t616, ptr %t618, ptr %t621, ptr %t623, i32 1, i32 0)
  br label %bb193
bb193:
  %t624 = load i32, ptr %t5
  %t625 = icmp slt i32 %t624, 0
  br i1 %t625, label %L41180, label %arith_if_zero122
arith_if_zero122:
  %t626 = icmp eq i32 %t624, 0
  br i1 %t626, label %L1191, label %L41180
L41180:
  %t627 = load i32, ptr %t7
  %t628 = sub i32 %t627, 20
  %t629 = icmp slt i32 %t628, 0
  br i1 %t629, label %L21180, label %arith_if_zero123
arith_if_zero123:
  %t630 = icmp eq i32 %t628, 0
  br i1 %t630, label %L11180, label %L21180
L11180:
  %t631 = load i32, ptr %t2
  %t632 = add i32 %t631, 1
  store i32 %t632, ptr %t2
  br label %bb196
bb196:
  %t633 = load i32, ptr %t1
  %t634 = load i32, ptr %t6
  %t635 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t636 = alloca i32, i32 1
  %t637 = getelementptr i32, ptr %t636, i32 0
  store i32 %t634, ptr %t637
  %t638 = alloca ptr, i32 1
  %t639 = getelementptr ptr, ptr %t638, i32 0
  store ptr %t637, ptr %t639
  %t640 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t633, ptr %t635, ptr %t638, ptr %t640, i32 1, i32 0)
  br label %bb197
bb197:
  br label %L1191
L21180:
  %t641 = load i32, ptr %t3
  %t642 = add i32 %t641, 1
  store i32 %t642, ptr %t3
  br label %bb199
bb199:
  %t643 = load i32, ptr %t7
  store i32 %t643, ptr %t9
  store i32 20, ptr %t10
  %t644 = load i32, ptr %t1
  %t645 = load i32, ptr %t6
  %t646 = load i32, ptr %t9
  %t647 = load i32, ptr %t10
  %t648 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t649 = alloca i32, i32 3
  %t650 = getelementptr i32, ptr %t649, i32 0
  store i32 %t645, ptr %t650
  %t651 = getelementptr i32, ptr %t649, i32 1
  store i32 %t646, ptr %t651
  %t652 = getelementptr i32, ptr %t649, i32 2
  store i32 %t647, ptr %t652
  %t653 = alloca ptr, i32 3
  %t654 = getelementptr ptr, ptr %t653, i32 0
  store ptr %t650, ptr %t654
  %t655 = getelementptr ptr, ptr %t653, i32 1
  store ptr %t651, ptr %t655
  %t656 = getelementptr ptr, ptr %t653, i32 2
  store ptr %t652, ptr %t656
  %t657 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t644, ptr %t648, ptr %t653, ptr %t657, i32 3, i32 0)
  br label %L1191
L1191:
  br label %bb203
bb203:
  store i32 119, ptr %t6
  %t658 = load i32, ptr %t5
  %t659 = icmp slt i32 %t658, 0
  br i1 %t659, label %L31190, label %arith_if_zero124
arith_if_zero124:
  %t660 = icmp eq i32 %t658, 0
  br i1 %t660, label %L1190, label %L31190
L1190:
  br label %bb206
bb206:
  store i32 0, ptr %t7
  br label %do_prelude125
do_prelude125:
  store i32 1, ptr %t8
  %t661 = icmp sle i32 1, 10
  %t662 = icmp ne i32 1, 0
  br i1 %t662, label %do_trip_range128, label %do_trip_zero_step129
do_trip_zero_step129:
  %t663 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t663, i32 358, i32 7)
  %t664 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t664)
  call void @llvm.trap()
  unreachable
do_trip_range128:
  br i1 %t661, label %do_trip_calc126, label %do_trip_empty127
do_trip_calc126:
  %t665 = sub i32 10, 1
  %t666 = add i32 %t665, 1
  %t667 = sdiv i32 %t666, 1
  %t668 = sext i32 %t667 to i64
  br label %do_trip_done130
do_trip_empty127:
  br label %do_trip_done130
do_trip_done130:
  %t669 = phi i64 [ %t668, %do_trip_calc126 ], [ 0, %do_trip_empty127 ]
  br label %do_test131
do_test131:
  %t670 = phi i64 [ 0, %do_trip_done130 ], [ %t671, %do_inc132 ]
  %t672 = icmp slt i64 %t670, %t669
  br i1 %t672, label %bb208, label %bb213
bb208:
  br label %do_prelude133
do_prelude133:
  store i32 1, ptr %t11
  %t673 = icmp sle i32 1, 2
  %t674 = icmp ne i32 1, 0
  br i1 %t674, label %do_trip_range136, label %do_trip_zero_step137
do_trip_zero_step137:
  %t675 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t675, i32 359, i32 7)
  %t676 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t676)
  call void @llvm.trap()
  unreachable
do_trip_range136:
  br i1 %t673, label %do_trip_calc134, label %do_trip_empty135
do_trip_calc134:
  %t677 = sub i32 2, 1
  %t678 = add i32 %t677, 1
  %t679 = sdiv i32 %t678, 1
  %t680 = sext i32 %t679 to i64
  br label %do_trip_done138
do_trip_empty135:
  br label %do_trip_done138
do_trip_done138:
  %t681 = phi i64 [ %t680, %do_trip_calc134 ], [ 0, %do_trip_empty135 ]
  br label %do_test139
do_test139:
  %t682 = phi i64 [ 0, %do_trip_done138 ], [ %t683, %do_inc140 ]
  %t684 = icmp slt i64 %t682, %t681
  br i1 %t684, label %bb209, label %L1194
bb209:
  %t685 = load i32, ptr %t5
  %t686 = icmp slt i32 %t685, 0
  br i1 %t686, label %L1193, label %arith_if_zero141
arith_if_zero141:
  %t687 = icmp eq i32 %t685, 0
  br i1 %t687, label %L1192, label %L1193
L1192:
  br label %L1194
L1193:
  %t688 = load i32, ptr %t7
  %t689 = add i32 %t688, 1
  store i32 %t689, ptr %t7
  br label %do_inc140
do_inc140:
  %t690 = load i32, ptr %t11
  %t691 = add i32 %t690, 1
  store i32 %t691, ptr %t11
  %t683 = add i64 %t682, 1
  br label %do_test139
L1194:
  %t692 = load i32, ptr %t7
  %t693 = add i32 %t692, 1
  store i32 %t693, ptr %t7
  br label %do_inc132
do_inc132:
  %t694 = load i32, ptr %t8
  %t695 = add i32 %t694, 1
  store i32 %t695, ptr %t8
  %t671 = add i64 %t670, 1
  br label %do_test131
bb213:
  br label %L41190
L31190:
  %t696 = load i32, ptr %t4
  %t697 = add i32 %t696, 1
  store i32 %t697, ptr %t4
  br label %bb215
bb215:
  %t698 = load i32, ptr %t1
  %t699 = load i32, ptr %t6
  %t700 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t701 = alloca i32, i32 1
  %t702 = getelementptr i32, ptr %t701, i32 0
  store i32 %t699, ptr %t702
  %t703 = alloca ptr, i32 1
  %t704 = getelementptr ptr, ptr %t703, i32 0
  store ptr %t702, ptr %t704
  %t705 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t698, ptr %t700, ptr %t703, ptr %t705, i32 1, i32 0)
  br label %bb216
bb216:
  %t706 = load i32, ptr %t5
  %t707 = icmp slt i32 %t706, 0
  br i1 %t707, label %L41190, label %arith_if_zero142
arith_if_zero142:
  %t708 = icmp eq i32 %t706, 0
  br i1 %t708, label %L1201, label %L41190
L41190:
  %t709 = load i32, ptr %t7
  %t710 = sub i32 %t709, 10
  %t711 = icmp slt i32 %t710, 0
  br i1 %t711, label %L21190, label %arith_if_zero143
arith_if_zero143:
  %t712 = icmp eq i32 %t710, 0
  br i1 %t712, label %L11190, label %L21190
L11190:
  %t713 = load i32, ptr %t2
  %t714 = add i32 %t713, 1
  store i32 %t714, ptr %t2
  br label %bb219
bb219:
  %t715 = load i32, ptr %t1
  %t716 = load i32, ptr %t6
  %t717 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t718 = alloca i32, i32 1
  %t719 = getelementptr i32, ptr %t718, i32 0
  store i32 %t716, ptr %t719
  %t720 = alloca ptr, i32 1
  %t721 = getelementptr ptr, ptr %t720, i32 0
  store ptr %t719, ptr %t721
  %t722 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t715, ptr %t717, ptr %t720, ptr %t722, i32 1, i32 0)
  br label %bb220
bb220:
  br label %L1201
L21190:
  %t723 = load i32, ptr %t3
  %t724 = add i32 %t723, 1
  store i32 %t724, ptr %t3
  br label %bb222
bb222:
  %t725 = load i32, ptr %t7
  store i32 %t725, ptr %t9
  store i32 10, ptr %t10
  %t726 = load i32, ptr %t1
  %t727 = load i32, ptr %t6
  %t728 = load i32, ptr %t9
  %t729 = load i32, ptr %t10
  %t730 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t731 = alloca i32, i32 3
  %t732 = getelementptr i32, ptr %t731, i32 0
  store i32 %t727, ptr %t732
  %t733 = getelementptr i32, ptr %t731, i32 1
  store i32 %t728, ptr %t733
  %t734 = getelementptr i32, ptr %t731, i32 2
  store i32 %t729, ptr %t734
  %t735 = alloca ptr, i32 3
  %t736 = getelementptr ptr, ptr %t735, i32 0
  store ptr %t732, ptr %t736
  %t737 = getelementptr ptr, ptr %t735, i32 1
  store ptr %t733, ptr %t737
  %t738 = getelementptr ptr, ptr %t735, i32 2
  store ptr %t734, ptr %t738
  %t739 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t726, ptr %t730, ptr %t735, ptr %t739, i32 3, i32 0)
  br label %L1201
L1201:
  br label %bb226
bb226:
  store i32 120, ptr %t6
  %t740 = load i32, ptr %t5
  %t741 = icmp slt i32 %t740, 0
  br i1 %t741, label %L31200, label %arith_if_zero144
arith_if_zero144:
  %t742 = icmp eq i32 %t740, 0
  br i1 %t742, label %L1200, label %L31200
L1200:
  br label %bb229
bb229:
  store i32 0, ptr %t7
  br label %do_prelude145
do_prelude145:
  store i32 1, ptr %t8
  %t743 = icmp sle i32 1, 10
  %t744 = icmp ne i32 1, 0
  br i1 %t744, label %do_trip_range148, label %do_trip_zero_step149
do_trip_zero_step149:
  %t745 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t745, i32 393, i32 7)
  %t746 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t746)
  call void @llvm.trap()
  unreachable
do_trip_range148:
  br i1 %t743, label %do_trip_calc146, label %do_trip_empty147
do_trip_calc146:
  %t747 = sub i32 10, 1
  %t748 = add i32 %t747, 1
  %t749 = sdiv i32 %t748, 1
  %t750 = sext i32 %t749 to i64
  br label %do_trip_done150
do_trip_empty147:
  br label %do_trip_done150
do_trip_done150:
  %t751 = phi i64 [ %t750, %do_trip_calc146 ], [ 0, %do_trip_empty147 ]
  br label %do_test151
do_test151:
  %t752 = phi i64 [ 0, %do_trip_done150 ], [ %t753, %do_inc152 ]
  %t754 = icmp slt i64 %t752, %t751
  br i1 %t754, label %bb231, label %bb235
bb231:
  br label %do_prelude153
do_prelude153:
  store i32 1, ptr %t11
  %t755 = icmp sle i32 1, 2
  %t756 = icmp ne i32 1, 0
  br i1 %t756, label %do_trip_range156, label %do_trip_zero_step157
do_trip_zero_step157:
  %t757 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t757, i32 394, i32 7)
  %t758 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t758)
  call void @llvm.trap()
  unreachable
do_trip_range156:
  br i1 %t755, label %do_trip_calc154, label %do_trip_empty155
do_trip_calc154:
  %t759 = sub i32 2, 1
  %t760 = add i32 %t759, 1
  %t761 = sdiv i32 %t760, 1
  %t762 = sext i32 %t761 to i64
  br label %do_trip_done158
do_trip_empty155:
  br label %do_trip_done158
do_trip_done158:
  %t763 = phi i64 [ %t762, %do_trip_calc154 ], [ 0, %do_trip_empty155 ]
  br label %do_test159
do_test159:
  %t764 = phi i64 [ 0, %do_trip_done158 ], [ %t765, %do_inc160 ]
  %t766 = icmp slt i64 %t764, %t763
  br i1 %t766, label %bb232, label %L1203
bb232:
  %t767 = load i32, ptr %t11
  %t768 = sub i32 %t767, 1
  %t769 = icmp slt i32 %t768, 0
  br i1 %t769, label %L1203, label %arith_if_zero161
arith_if_zero161:
  %t770 = icmp eq i32 %t768, 0
  br i1 %t770, label %L1203, label %L1202
L1202:
  %t771 = load i32, ptr %t7
  %t772 = add i32 %t771, 1
  store i32 %t772, ptr %t7
  br label %do_inc160
do_inc160:
  %t773 = load i32, ptr %t11
  %t774 = add i32 %t773, 1
  store i32 %t774, ptr %t11
  %t765 = add i64 %t764, 1
  br label %do_test159
L1203:
  %t775 = load i32, ptr %t7
  %t776 = add i32 %t775, 1
  store i32 %t776, ptr %t7
  br label %do_inc152
do_inc152:
  %t777 = load i32, ptr %t8
  %t778 = add i32 %t777, 1
  store i32 %t778, ptr %t8
  %t753 = add i64 %t752, 1
  br label %do_test151
bb235:
  br label %L41200
L31200:
  %t779 = load i32, ptr %t4
  %t780 = add i32 %t779, 1
  store i32 %t780, ptr %t4
  br label %bb237
bb237:
  %t781 = load i32, ptr %t1
  %t782 = load i32, ptr %t6
  %t783 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t784 = alloca i32, i32 1
  %t785 = getelementptr i32, ptr %t784, i32 0
  store i32 %t782, ptr %t785
  %t786 = alloca ptr, i32 1
  %t787 = getelementptr ptr, ptr %t786, i32 0
  store ptr %t785, ptr %t787
  %t788 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t781, ptr %t783, ptr %t786, ptr %t788, i32 1, i32 0)
  br label %bb238
bb238:
  %t789 = load i32, ptr %t5
  %t790 = icmp slt i32 %t789, 0
  br i1 %t790, label %L41200, label %arith_if_zero162
arith_if_zero162:
  %t791 = icmp eq i32 %t789, 0
  br i1 %t791, label %L1211, label %L41200
L41200:
  %t792 = load i32, ptr %t7
  %t793 = sub i32 %t792, 10
  %t794 = icmp slt i32 %t793, 0
  br i1 %t794, label %L21200, label %arith_if_zero163
arith_if_zero163:
  %t795 = icmp eq i32 %t793, 0
  br i1 %t795, label %L11200, label %L21200
L11200:
  %t796 = load i32, ptr %t2
  %t797 = add i32 %t796, 1
  store i32 %t797, ptr %t2
  br label %bb241
bb241:
  %t798 = load i32, ptr %t1
  %t799 = load i32, ptr %t6
  %t800 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t801 = alloca i32, i32 1
  %t802 = getelementptr i32, ptr %t801, i32 0
  store i32 %t799, ptr %t802
  %t803 = alloca ptr, i32 1
  %t804 = getelementptr ptr, ptr %t803, i32 0
  store ptr %t802, ptr %t804
  %t805 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t798, ptr %t800, ptr %t803, ptr %t805, i32 1, i32 0)
  br label %bb242
bb242:
  br label %L1211
L21200:
  %t806 = load i32, ptr %t3
  %t807 = add i32 %t806, 1
  store i32 %t807, ptr %t3
  br label %bb244
bb244:
  %t808 = load i32, ptr %t7
  store i32 %t808, ptr %t9
  store i32 10, ptr %t10
  %t809 = load i32, ptr %t1
  %t810 = load i32, ptr %t6
  %t811 = load i32, ptr %t9
  %t812 = load i32, ptr %t10
  %t813 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t814 = alloca i32, i32 3
  %t815 = getelementptr i32, ptr %t814, i32 0
  store i32 %t810, ptr %t815
  %t816 = getelementptr i32, ptr %t814, i32 1
  store i32 %t811, ptr %t816
  %t817 = getelementptr i32, ptr %t814, i32 2
  store i32 %t812, ptr %t817
  %t818 = alloca ptr, i32 3
  %t819 = getelementptr ptr, ptr %t818, i32 0
  store ptr %t815, ptr %t819
  %t820 = getelementptr ptr, ptr %t818, i32 1
  store ptr %t816, ptr %t820
  %t821 = getelementptr ptr, ptr %t818, i32 2
  store ptr %t817, ptr %t821
  %t822 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t809, ptr %t813, ptr %t818, ptr %t822, i32 3, i32 0)
  br label %L1211
L1211:
  br label %bb248
bb248:
  store i32 121, ptr %t6
  %t823 = load i32, ptr %t5
  %t824 = icmp slt i32 %t823, 0
  br i1 %t824, label %L31210, label %arith_if_zero164
arith_if_zero164:
  %t825 = icmp eq i32 %t823, 0
  br i1 %t825, label %L1210, label %L31210
L1210:
  br label %bb251
bb251:
  store i32 0, ptr %t7
  br label %do_prelude165
do_prelude165:
  store i32 1, ptr %t16
  %t826 = icmp sle i32 1, 2
  %t827 = icmp ne i32 1, 0
  br i1 %t827, label %do_trip_range168, label %do_trip_zero_step169
do_trip_zero_step169:
  %t828 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t828, i32 420, i32 7)
  %t829 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t829)
  call void @llvm.trap()
  unreachable
do_trip_range168:
  br i1 %t826, label %do_trip_calc166, label %do_trip_empty167
do_trip_calc166:
  %t830 = sub i32 2, 1
  %t831 = add i32 %t830, 1
  %t832 = sdiv i32 %t831, 1
  %t833 = sext i32 %t832 to i64
  br label %do_trip_done170
do_trip_empty167:
  br label %do_trip_done170
do_trip_done170:
  %t834 = phi i64 [ %t833, %do_trip_calc166 ], [ 0, %do_trip_empty167 ]
  br label %do_test171
do_test171:
  %t835 = phi i64 [ 0, %do_trip_done170 ], [ %t836, %do_inc172 ]
  %t837 = icmp slt i64 %t835, %t834
  br i1 %t837, label %bb253, label %bb264
bb253:
  br label %do_prelude173
do_prelude173:
  store i32 1, ptr %t17
  %t838 = icmp sle i32 1, 3
  %t839 = icmp ne i32 1, 0
  br i1 %t839, label %do_trip_range176, label %do_trip_zero_step177
do_trip_zero_step177:
  %t840 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t840, i32 421, i32 7)
  %t841 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t841)
  call void @llvm.trap()
  unreachable
do_trip_range176:
  br i1 %t838, label %do_trip_calc174, label %do_trip_empty175
do_trip_calc174:
  %t842 = sub i32 3, 1
  %t843 = add i32 %t842, 1
  %t844 = sdiv i32 %t843, 1
  %t845 = sext i32 %t844 to i64
  br label %do_trip_done178
do_trip_empty175:
  br label %do_trip_done178
do_trip_done178:
  %t846 = phi i64 [ %t845, %do_trip_calc174 ], [ 0, %do_trip_empty175 ]
  br label %do_test179
do_test179:
  %t847 = phi i64 [ 0, %do_trip_done178 ], [ %t848, %do_inc180 ]
  %t849 = icmp slt i64 %t847, %t846
  br i1 %t849, label %bb254, label %bb258
bb254:
  br label %do_prelude181
do_prelude181:
  store i32 1, ptr %t18
  %t850 = icmp sle i32 1, 4
  %t851 = icmp ne i32 1, 0
  br i1 %t851, label %do_trip_range184, label %do_trip_zero_step185
do_trip_zero_step185:
  %t852 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t852, i32 422, i32 7)
  %t853 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t853)
  call void @llvm.trap()
  unreachable
do_trip_range184:
  br i1 %t850, label %do_trip_calc182, label %do_trip_empty183
do_trip_calc182:
  %t854 = sub i32 4, 1
  %t855 = add i32 %t854, 1
  %t856 = sdiv i32 %t855, 1
  %t857 = sext i32 %t856 to i64
  br label %do_trip_done186
do_trip_empty183:
  br label %do_trip_done186
do_trip_done186:
  %t858 = phi i64 [ %t857, %do_trip_calc182 ], [ 0, %do_trip_empty183 ]
  br label %do_test187
do_test187:
  %t859 = phi i64 [ 0, %do_trip_done186 ], [ %t860, %do_inc188 ]
  %t861 = icmp slt i64 %t859, %t858
  br i1 %t861, label %bb255, label %L1213
bb255:
  %t862 = load i32, ptr %t7
  %t863 = add i32 %t862, 1
  store i32 %t863, ptr %t7
  br label %L1212
L1212:
  br label %do_inc188
do_inc188:
  %t864 = load i32, ptr %t18
  %t865 = add i32 %t864, 1
  store i32 %t865, ptr %t18
  %t860 = add i64 %t859, 1
  br label %do_test187
L1213:
  br label %do_inc180
do_inc180:
  %t866 = load i32, ptr %t17
  %t867 = add i32 %t866, 1
  store i32 %t867, ptr %t17
  %t848 = add i64 %t847, 1
  br label %do_test179
bb258:
  br label %do_prelude189
do_prelude189:
  store i32 1, ptr %t19
  %t868 = icmp sle i32 1, 5
  %t869 = icmp ne i32 1, 0
  br i1 %t869, label %do_trip_range192, label %do_trip_zero_step193
do_trip_zero_step193:
  %t870 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t870, i32 426, i32 7)
  %t871 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t871)
  call void @llvm.trap()
  unreachable
do_trip_range192:
  br i1 %t868, label %do_trip_calc190, label %do_trip_empty191
do_trip_calc190:
  %t872 = sub i32 5, 1
  %t873 = add i32 %t872, 1
  %t874 = sdiv i32 %t873, 1
  %t875 = sext i32 %t874 to i64
  br label %do_trip_done194
do_trip_empty191:
  br label %do_trip_done194
do_trip_done194:
  %t876 = phi i64 [ %t875, %do_trip_calc190 ], [ 0, %do_trip_empty191 ]
  br label %do_test195
do_test195:
  %t877 = phi i64 [ 0, %do_trip_done194 ], [ %t878, %do_inc196 ]
  %t879 = icmp slt i64 %t877, %t876
  br i1 %t879, label %bb259, label %L1216
bb259:
  br label %do_prelude197
do_prelude197:
  store i32 1, ptr %t20
  %t880 = icmp sle i32 1, 6
  %t881 = icmp ne i32 1, 0
  br i1 %t881, label %do_trip_range200, label %do_trip_zero_step201
do_trip_zero_step201:
  %t882 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t882, i32 427, i32 7)
  %t883 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t883)
  call void @llvm.trap()
  unreachable
do_trip_range200:
  br i1 %t880, label %do_trip_calc198, label %do_trip_empty199
do_trip_calc198:
  %t884 = sub i32 6, 1
  %t885 = add i32 %t884, 1
  %t886 = sdiv i32 %t885, 1
  %t887 = sext i32 %t886 to i64
  br label %do_trip_done202
do_trip_empty199:
  br label %do_trip_done202
do_trip_done202:
  %t888 = phi i64 [ %t887, %do_trip_calc198 ], [ 0, %do_trip_empty199 ]
  br label %do_test203
do_test203:
  %t889 = phi i64 [ 0, %do_trip_done202 ], [ %t890, %do_inc204 ]
  %t891 = icmp slt i64 %t889, %t888
  br i1 %t891, label %bb260, label %L1215
bb260:
  %t892 = load i32, ptr %t7
  %t893 = add i32 %t892, 1
  store i32 %t893, ptr %t7
  br label %L1214
L1214:
  br label %do_inc204
do_inc204:
  %t894 = load i32, ptr %t20
  %t895 = add i32 %t894, 1
  store i32 %t895, ptr %t20
  %t890 = add i64 %t889, 1
  br label %do_test203
L1215:
  br label %do_inc196
do_inc196:
  %t896 = load i32, ptr %t19
  %t897 = add i32 %t896, 1
  store i32 %t897, ptr %t19
  %t878 = add i64 %t877, 1
  br label %do_test195
L1216:
  br label %do_inc172
do_inc172:
  %t898 = load i32, ptr %t16
  %t899 = add i32 %t898, 1
  store i32 %t899, ptr %t16
  %t836 = add i64 %t835, 1
  br label %do_test171
bb264:
  br label %L41210
L31210:
  %t900 = load i32, ptr %t4
  %t901 = add i32 %t900, 1
  store i32 %t901, ptr %t4
  br label %bb266
bb266:
  %t902 = load i32, ptr %t1
  %t903 = load i32, ptr %t6
  %t904 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t905 = alloca i32, i32 1
  %t906 = getelementptr i32, ptr %t905, i32 0
  store i32 %t903, ptr %t906
  %t907 = alloca ptr, i32 1
  %t908 = getelementptr ptr, ptr %t907, i32 0
  store ptr %t906, ptr %t908
  %t909 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t902, ptr %t904, ptr %t907, ptr %t909, i32 1, i32 0)
  br label %bb267
bb267:
  %t910 = load i32, ptr %t5
  %t911 = icmp slt i32 %t910, 0
  br i1 %t911, label %L41210, label %arith_if_zero205
arith_if_zero205:
  %t912 = icmp eq i32 %t910, 0
  br i1 %t912, label %L1221, label %L41210
L41210:
  %t913 = load i32, ptr %t7
  %t914 = sub i32 %t913, 84
  %t915 = icmp slt i32 %t914, 0
  br i1 %t915, label %L21210, label %arith_if_zero206
arith_if_zero206:
  %t916 = icmp eq i32 %t914, 0
  br i1 %t916, label %L11210, label %L21210
L11210:
  %t917 = load i32, ptr %t2
  %t918 = add i32 %t917, 1
  store i32 %t918, ptr %t2
  br label %bb270
bb270:
  %t919 = load i32, ptr %t1
  %t920 = load i32, ptr %t6
  %t921 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t922 = alloca i32, i32 1
  %t923 = getelementptr i32, ptr %t922, i32 0
  store i32 %t920, ptr %t923
  %t924 = alloca ptr, i32 1
  %t925 = getelementptr ptr, ptr %t924, i32 0
  store ptr %t923, ptr %t925
  %t926 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t919, ptr %t921, ptr %t924, ptr %t926, i32 1, i32 0)
  br label %bb271
bb271:
  br label %L1221
L21210:
  %t927 = load i32, ptr %t3
  %t928 = add i32 %t927, 1
  store i32 %t928, ptr %t3
  br label %bb273
bb273:
  %t929 = load i32, ptr %t7
  store i32 %t929, ptr %t9
  store i32 84, ptr %t10
  %t930 = load i32, ptr %t1
  %t931 = load i32, ptr %t6
  %t932 = load i32, ptr %t9
  %t933 = load i32, ptr %t10
  %t934 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t935 = alloca i32, i32 3
  %t936 = getelementptr i32, ptr %t935, i32 0
  store i32 %t931, ptr %t936
  %t937 = getelementptr i32, ptr %t935, i32 1
  store i32 %t932, ptr %t937
  %t938 = getelementptr i32, ptr %t935, i32 2
  store i32 %t933, ptr %t938
  %t939 = alloca ptr, i32 3
  %t940 = getelementptr ptr, ptr %t939, i32 0
  store ptr %t936, ptr %t940
  %t941 = getelementptr ptr, ptr %t939, i32 1
  store ptr %t937, ptr %t941
  %t942 = getelementptr ptr, ptr %t939, i32 2
  store ptr %t938, ptr %t942
  %t943 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t930, ptr %t934, ptr %t939, ptr %t943, i32 3, i32 0)
  br label %L1221
L1221:
  br label %bb277
bb277:
  store i32 122, ptr %t6
  %t944 = load i32, ptr %t5
  %t945 = icmp slt i32 %t944, 0
  br i1 %t945, label %L31220, label %arith_if_zero207
arith_if_zero207:
  %t946 = icmp eq i32 %t944, 0
  br i1 %t946, label %L1220, label %L31220
L1220:
  br label %bb280
bb280:
  store i32 0, ptr %t7
  br label %do_prelude208
do_prelude208:
  store i32 1, ptr %t16
  %t947 = icmp sle i32 1, 3
  %t948 = icmp ne i32 1, 0
  br i1 %t948, label %do_trip_range211, label %do_trip_zero_step212
do_trip_zero_step212:
  %t949 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t949, i32 455, i32 7)
  %t950 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t950)
  call void @llvm.trap()
  unreachable
do_trip_range211:
  br i1 %t947, label %do_trip_calc209, label %do_trip_empty210
do_trip_calc209:
  %t951 = sub i32 3, 1
  %t952 = add i32 %t951, 1
  %t953 = sdiv i32 %t952, 1
  %t954 = sext i32 %t953 to i64
  br label %do_trip_done213
do_trip_empty210:
  br label %do_trip_done213
do_trip_done213:
  %t955 = phi i64 [ %t954, %do_trip_calc209 ], [ 0, %do_trip_empty210 ]
  br label %do_test214
do_test214:
  %t956 = phi i64 [ 0, %do_trip_done213 ], [ %t957, %do_inc215 ]
  %t958 = icmp slt i64 %t956, %t955
  br i1 %t958, label %bb282, label %bb292
bb282:
  br label %do_prelude216
do_prelude216:
  store i32 1, ptr %t17
  %t959 = icmp sle i32 1, 4
  %t960 = icmp ne i32 1, 0
  br i1 %t960, label %do_trip_range219, label %do_trip_zero_step220
do_trip_zero_step220:
  %t961 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t961, i32 456, i32 7)
  %t962 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t962)
  call void @llvm.trap()
  unreachable
do_trip_range219:
  br i1 %t959, label %do_trip_calc217, label %do_trip_empty218
do_trip_calc217:
  %t963 = sub i32 4, 1
  %t964 = add i32 %t963, 1
  %t965 = sdiv i32 %t964, 1
  %t966 = sext i32 %t965 to i64
  br label %do_trip_done221
do_trip_empty218:
  br label %do_trip_done221
do_trip_done221:
  %t967 = phi i64 [ %t966, %do_trip_calc217 ], [ 0, %do_trip_empty218 ]
  br label %do_test222
do_test222:
  %t968 = phi i64 [ 0, %do_trip_done221 ], [ %t969, %do_inc223 ]
  %t970 = icmp slt i64 %t968, %t967
  br i1 %t970, label %bb283, label %L1224
bb283:
  %t971 = load i32, ptr %t17
  %t972 = sub i32 %t971, 3
  %t973 = icmp slt i32 %t972, 0
  br i1 %t973, label %L1222, label %arith_if_zero224
arith_if_zero224:
  %t974 = icmp eq i32 %t972, 0
  br i1 %t974, label %L1224, label %L1224
L1222:
  %t975 = load i32, ptr %t7
  %t976 = add i32 %t975, 1
  store i32 %t976, ptr %t7
  br label %L1223
L1223:
  br label %do_inc223
do_inc223:
  %t977 = load i32, ptr %t17
  %t978 = add i32 %t977, 1
  store i32 %t978, ptr %t17
  %t969 = add i64 %t968, 1
  br label %do_test222
L1224:
  br label %do_prelude225
do_prelude225:
  store i32 1, ptr %t18
  %t979 = icmp sle i32 1, 5
  %t980 = icmp ne i32 1, 0
  br i1 %t980, label %do_trip_range228, label %do_trip_zero_step229
do_trip_zero_step229:
  %t981 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t981, i32 460, i32 7)
  %t982 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t982)
  call void @llvm.trap()
  unreachable
do_trip_range228:
  br i1 %t979, label %do_trip_calc226, label %do_trip_empty227
do_trip_calc226:
  %t983 = sub i32 5, 1
  %t984 = add i32 %t983, 1
  %t985 = sdiv i32 %t984, 1
  %t986 = sext i32 %t985 to i64
  br label %do_trip_done230
do_trip_empty227:
  br label %do_trip_done230
do_trip_done230:
  %t987 = phi i64 [ %t986, %do_trip_calc226 ], [ 0, %do_trip_empty227 ]
  br label %do_test231
do_test231:
  %t988 = phi i64 [ 0, %do_trip_done230 ], [ %t989, %do_inc232 ]
  %t990 = icmp slt i64 %t988, %t987
  br i1 %t990, label %bb287, label %L1227
bb287:
  %t991 = load i32, ptr %t18
  %t992 = sub i32 %t991, 3
  %t993 = icmp slt i32 %t992, 0
  br i1 %t993, label %L1225, label %arith_if_zero233
arith_if_zero233:
  %t994 = icmp eq i32 %t992, 0
  br i1 %t994, label %L1225, label %L1227
L1225:
  %t995 = load i32, ptr %t7
  %t996 = add i32 %t995, 1
  store i32 %t996, ptr %t7
  br label %L1226
L1226:
  br label %do_inc232
do_inc232:
  %t997 = load i32, ptr %t18
  %t998 = add i32 %t997, 1
  store i32 %t998, ptr %t18
  %t989 = add i64 %t988, 1
  br label %do_test231
L1227:
  br label %L1228
L1228:
  br label %do_inc215
do_inc215:
  %t999 = load i32, ptr %t16
  %t1000 = add i32 %t999, 1
  store i32 %t1000, ptr %t16
  %t957 = add i64 %t956, 1
  br label %do_test214
bb292:
  br label %L41220
L31220:
  %t1001 = load i32, ptr %t4
  %t1002 = add i32 %t1001, 1
  store i32 %t1002, ptr %t4
  br label %bb294
bb294:
  %t1003 = load i32, ptr %t1
  %t1004 = load i32, ptr %t6
  %t1005 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t1006 = alloca i32, i32 1
  %t1007 = getelementptr i32, ptr %t1006, i32 0
  store i32 %t1004, ptr %t1007
  %t1008 = alloca ptr, i32 1
  %t1009 = getelementptr ptr, ptr %t1008, i32 0
  store ptr %t1007, ptr %t1009
  %t1010 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1003, ptr %t1005, ptr %t1008, ptr %t1010, i32 1, i32 0)
  br label %bb295
bb295:
  %t1011 = load i32, ptr %t5
  %t1012 = icmp slt i32 %t1011, 0
  br i1 %t1012, label %L41220, label %arith_if_zero234
arith_if_zero234:
  %t1013 = icmp eq i32 %t1011, 0
  br i1 %t1013, label %L1231, label %L41220
L41220:
  %t1014 = load i32, ptr %t7
  %t1015 = sub i32 %t1014, 15
  %t1016 = icmp slt i32 %t1015, 0
  br i1 %t1016, label %L21220, label %arith_if_zero235
arith_if_zero235:
  %t1017 = icmp eq i32 %t1015, 0
  br i1 %t1017, label %L11220, label %L21220
L11220:
  %t1018 = load i32, ptr %t2
  %t1019 = add i32 %t1018, 1
  store i32 %t1019, ptr %t2
  br label %bb298
bb298:
  %t1020 = load i32, ptr %t1
  %t1021 = load i32, ptr %t6
  %t1022 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1023 = alloca i32, i32 1
  %t1024 = getelementptr i32, ptr %t1023, i32 0
  store i32 %t1021, ptr %t1024
  %t1025 = alloca ptr, i32 1
  %t1026 = getelementptr ptr, ptr %t1025, i32 0
  store ptr %t1024, ptr %t1026
  %t1027 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1020, ptr %t1022, ptr %t1025, ptr %t1027, i32 1, i32 0)
  br label %bb299
bb299:
  br label %L1231
L21220:
  %t1028 = load i32, ptr %t3
  %t1029 = add i32 %t1028, 1
  store i32 %t1029, ptr %t3
  br label %bb301
bb301:
  %t1030 = load i32, ptr %t7
  store i32 %t1030, ptr %t9
  store i32 15, ptr %t10
  %t1031 = load i32, ptr %t1
  %t1032 = load i32, ptr %t6
  %t1033 = load i32, ptr %t9
  %t1034 = load i32, ptr %t10
  %t1035 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1036 = alloca i32, i32 3
  %t1037 = getelementptr i32, ptr %t1036, i32 0
  store i32 %t1032, ptr %t1037
  %t1038 = getelementptr i32, ptr %t1036, i32 1
  store i32 %t1033, ptr %t1038
  %t1039 = getelementptr i32, ptr %t1036, i32 2
  store i32 %t1034, ptr %t1039
  %t1040 = alloca ptr, i32 3
  %t1041 = getelementptr ptr, ptr %t1040, i32 0
  store ptr %t1037, ptr %t1041
  %t1042 = getelementptr ptr, ptr %t1040, i32 1
  store ptr %t1038, ptr %t1042
  %t1043 = getelementptr ptr, ptr %t1040, i32 2
  store ptr %t1039, ptr %t1043
  %t1044 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1031, ptr %t1035, ptr %t1040, ptr %t1044, i32 3, i32 0)
  br label %L1231
L1231:
  br label %bb305
bb305:
  store i32 124, ptr %t6
  %t1045 = load i32, ptr %t5
  %t1046 = icmp slt i32 %t1045, 0
  br i1 %t1046, label %L31240, label %arith_if_zero236
arith_if_zero236:
  %t1047 = icmp eq i32 %t1045, 0
  br i1 %t1047, label %L1240, label %L31240
L1240:
  br label %bb308
bb308:
  store i32 0, ptr %t7
  br label %do_prelude237
do_prelude237:
  store i32 1, ptr %t17
  %t1048 = icmp sle i32 1, 5
  %t1049 = icmp ne i32 1, 0
  br i1 %t1049, label %do_trip_range240, label %do_trip_zero_step241
do_trip_zero_step241:
  %t1050 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1050, i32 491, i32 7)
  %t1051 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1051)
  call void @llvm.trap()
  unreachable
do_trip_range240:
  br i1 %t1048, label %do_trip_calc238, label %do_trip_empty239
do_trip_calc238:
  %t1052 = sub i32 5, 1
  %t1053 = add i32 %t1052, 1
  %t1054 = sdiv i32 %t1053, 1
  %t1055 = sext i32 %t1054 to i64
  br label %do_trip_done242
do_trip_empty239:
  br label %do_trip_done242
do_trip_done242:
  %t1056 = phi i64 [ %t1055, %do_trip_calc238 ], [ 0, %do_trip_empty239 ]
  br label %do_test243
do_test243:
  %t1057 = phi i64 [ 0, %do_trip_done242 ], [ %t1058, %do_inc244 ]
  %t1059 = icmp slt i64 %t1057, %t1056
  br i1 %t1059, label %bb310, label %bb315
bb310:
  br label %do_prelude245
do_prelude245:
  store i32 2, ptr %t18
  %t1060 = icmp sle i32 2, 8
  %t1061 = icmp ne i32 1, 0
  br i1 %t1061, label %do_trip_range248, label %do_trip_zero_step249
do_trip_zero_step249:
  %t1062 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1062, i32 492, i32 7)
  %t1063 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1063)
  call void @llvm.trap()
  unreachable
do_trip_range248:
  br i1 %t1060, label %do_trip_calc246, label %do_trip_empty247
do_trip_calc246:
  %t1064 = sub i32 8, 2
  %t1065 = add i32 %t1064, 1
  %t1066 = sdiv i32 %t1065, 1
  %t1067 = sext i32 %t1066 to i64
  br label %do_trip_done250
do_trip_empty247:
  br label %do_trip_done250
do_trip_done250:
  %t1068 = phi i64 [ %t1067, %do_trip_calc246 ], [ 0, %do_trip_empty247 ]
  br label %do_test251
do_test251:
  %t1069 = phi i64 [ 0, %do_trip_done250 ], [ %t1070, %do_inc252 ]
  %t1071 = icmp slt i64 %t1069, %t1068
  br i1 %t1071, label %bb311, label %do_inc244
bb311:
  br label %do_prelude253
do_prelude253:
  store i32 1, ptr %t16
  %t1072 = icmp sle i32 1, 4
  %t1073 = icmp ne i32 1, 0
  br i1 %t1073, label %do_trip_range256, label %do_trip_zero_step257
do_trip_zero_step257:
  %t1074 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1074, i32 493, i32 7)
  %t1075 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1075)
  call void @llvm.trap()
  unreachable
do_trip_range256:
  br i1 %t1072, label %do_trip_calc254, label %do_trip_empty255
do_trip_calc254:
  %t1076 = sub i32 4, 1
  %t1077 = add i32 %t1076, 1
  %t1078 = sdiv i32 %t1077, 1
  %t1079 = sext i32 %t1078 to i64
  br label %do_trip_done258
do_trip_empty255:
  br label %do_trip_done258
do_trip_done258:
  %t1080 = phi i64 [ %t1079, %do_trip_calc254 ], [ 0, %do_trip_empty255 ]
  br label %do_test259
do_test259:
  %t1081 = phi i64 [ 0, %do_trip_done258 ], [ %t1082, %do_inc260 ]
  %t1083 = icmp slt i64 %t1081, %t1080
  br i1 %t1083, label %bb312, label %do_inc252
bb312:
  %t1084 = load i32, ptr %t7
  %t1085 = add i32 %t1084, 1
  store i32 %t1085, ptr %t7
  br label %L1242
L1242:
  br label %do_inc260
do_inc260:
  %t1086 = load i32, ptr %t16
  %t1087 = add i32 %t1086, 1
  store i32 %t1087, ptr %t16
  %t1082 = add i64 %t1081, 1
  br label %do_test259
do_inc252:
  %t1088 = load i32, ptr %t18
  %t1089 = add i32 %t1088, 1
  store i32 %t1089, ptr %t18
  %t1070 = add i64 %t1069, 1
  br label %do_test251
do_inc244:
  %t1090 = load i32, ptr %t17
  %t1091 = add i32 %t1090, 1
  store i32 %t1091, ptr %t17
  %t1058 = add i64 %t1057, 1
  br label %do_test243
bb315:
  br label %L41240
L31240:
  %t1092 = load i32, ptr %t4
  %t1093 = add i32 %t1092, 1
  store i32 %t1093, ptr %t4
  br label %bb317
bb317:
  %t1094 = load i32, ptr %t1
  %t1095 = load i32, ptr %t6
  %t1096 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t1097 = alloca i32, i32 1
  %t1098 = getelementptr i32, ptr %t1097, i32 0
  store i32 %t1095, ptr %t1098
  %t1099 = alloca ptr, i32 1
  %t1100 = getelementptr ptr, ptr %t1099, i32 0
  store ptr %t1098, ptr %t1100
  %t1101 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1094, ptr %t1096, ptr %t1099, ptr %t1101, i32 1, i32 0)
  br label %bb318
bb318:
  %t1102 = load i32, ptr %t5
  %t1103 = icmp slt i32 %t1102, 0
  br i1 %t1103, label %L41240, label %arith_if_zero261
arith_if_zero261:
  %t1104 = icmp eq i32 %t1102, 0
  br i1 %t1104, label %L1251, label %L41240
L41240:
  %t1105 = load i32, ptr %t7
  %t1106 = sub i32 %t1105, 140
  %t1107 = icmp slt i32 %t1106, 0
  br i1 %t1107, label %L21240, label %arith_if_zero262
arith_if_zero262:
  %t1108 = icmp eq i32 %t1106, 0
  br i1 %t1108, label %L11240, label %L21240
L11240:
  %t1109 = load i32, ptr %t2
  %t1110 = add i32 %t1109, 1
  store i32 %t1110, ptr %t2
  br label %bb321
bb321:
  %t1111 = load i32, ptr %t1
  %t1112 = load i32, ptr %t6
  %t1113 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1114 = alloca i32, i32 1
  %t1115 = getelementptr i32, ptr %t1114, i32 0
  store i32 %t1112, ptr %t1115
  %t1116 = alloca ptr, i32 1
  %t1117 = getelementptr ptr, ptr %t1116, i32 0
  store ptr %t1115, ptr %t1117
  %t1118 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1111, ptr %t1113, ptr %t1116, ptr %t1118, i32 1, i32 0)
  br label %bb322
bb322:
  br label %L1251
L21240:
  %t1119 = load i32, ptr %t3
  %t1120 = add i32 %t1119, 1
  store i32 %t1120, ptr %t3
  br label %bb324
bb324:
  %t1121 = load i32, ptr %t7
  store i32 %t1121, ptr %t9
  store i32 140, ptr %t10
  %t1122 = load i32, ptr %t1
  %t1123 = load i32, ptr %t6
  %t1124 = load i32, ptr %t9
  %t1125 = load i32, ptr %t10
  %t1126 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1127 = alloca i32, i32 3
  %t1128 = getelementptr i32, ptr %t1127, i32 0
  store i32 %t1123, ptr %t1128
  %t1129 = getelementptr i32, ptr %t1127, i32 1
  store i32 %t1124, ptr %t1129
  %t1130 = getelementptr i32, ptr %t1127, i32 2
  store i32 %t1125, ptr %t1130
  %t1131 = alloca ptr, i32 3
  %t1132 = getelementptr ptr, ptr %t1131, i32 0
  store ptr %t1128, ptr %t1132
  %t1133 = getelementptr ptr, ptr %t1131, i32 1
  store ptr %t1129, ptr %t1133
  %t1134 = getelementptr ptr, ptr %t1131, i32 2
  store ptr %t1130, ptr %t1134
  %t1135 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1122, ptr %t1126, ptr %t1131, ptr %t1135, i32 3, i32 0)
  br label %L1251
L1251:
  br label %bb328
bb328:
  store i32 125, ptr %t6
  %t1136 = load i32, ptr %t5
  %t1137 = icmp slt i32 %t1136, 0
  br i1 %t1137, label %L31250, label %arith_if_zero263
arith_if_zero263:
  %t1138 = icmp eq i32 %t1136, 0
  br i1 %t1138, label %L1250, label %L31250
L1250:
  br label %bb331
bb331:
  store i32 0, ptr %t7
  br label %do_prelude264
do_prelude264:
  store i32 1, ptr %t16
  %t1139 = icmp sle i32 1, 4
  %t1140 = icmp ne i32 1, 0
  br i1 %t1140, label %do_trip_range267, label %do_trip_zero_step268
do_trip_zero_step268:
  %t1141 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1141, i32 523, i32 7)
  %t1142 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1142)
  call void @llvm.trap()
  unreachable
do_trip_range267:
  br i1 %t1139, label %do_trip_calc265, label %do_trip_empty266
do_trip_calc265:
  %t1143 = sub i32 4, 1
  %t1144 = add i32 %t1143, 1
  %t1145 = sdiv i32 %t1144, 1
  %t1146 = sext i32 %t1145 to i64
  br label %do_trip_done269
do_trip_empty266:
  br label %do_trip_done269
do_trip_done269:
  %t1147 = phi i64 [ %t1146, %do_trip_calc265 ], [ 0, %do_trip_empty266 ]
  br label %do_test270
do_test270:
  %t1148 = phi i64 [ 0, %do_trip_done269 ], [ %t1149, %do_inc271 ]
  %t1150 = icmp slt i64 %t1148, %t1147
  br i1 %t1150, label %bb333, label %L1253
bb333:
  br label %do_prelude272
do_prelude272:
  store i32 1, ptr %t17
  %t1151 = icmp sle i32 1, 5
  %t1152 = icmp ne i32 1, 0
  br i1 %t1152, label %do_trip_range275, label %do_trip_zero_step276
do_trip_zero_step276:
  %t1153 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1153, i32 524, i32 7)
  %t1154 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1154)
  call void @llvm.trap()
  unreachable
do_trip_range275:
  br i1 %t1151, label %do_trip_calc273, label %do_trip_empty274
do_trip_calc273:
  %t1155 = sub i32 5, 1
  %t1156 = add i32 %t1155, 1
  %t1157 = sdiv i32 %t1156, 1
  %t1158 = sext i32 %t1157 to i64
  br label %do_trip_done277
do_trip_empty274:
  br label %do_trip_done277
do_trip_done277:
  %t1159 = phi i64 [ %t1158, %do_trip_calc273 ], [ 0, %do_trip_empty274 ]
  br label %do_test278
do_test278:
  %t1160 = phi i64 [ 0, %do_trip_done277 ], [ %t1161, %do_inc279 ]
  %t1162 = icmp slt i64 %t1160, %t1159
  br i1 %t1162, label %bb334, label %do_inc271
bb334:
  br label %do_prelude280
do_prelude280:
  store i32 2, ptr %t18
  %t1163 = icmp sle i32 2, 8
  %t1164 = icmp ne i32 1, 0
  br i1 %t1164, label %do_trip_range283, label %do_trip_zero_step284
do_trip_zero_step284:
  %t1165 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1165, i32 525, i32 7)
  %t1166 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1166)
  call void @llvm.trap()
  unreachable
do_trip_range283:
  br i1 %t1163, label %do_trip_calc281, label %do_trip_empty282
do_trip_calc281:
  %t1167 = sub i32 8, 2
  %t1168 = add i32 %t1167, 1
  %t1169 = sdiv i32 %t1168, 1
  %t1170 = sext i32 %t1169 to i64
  br label %do_trip_done285
do_trip_empty282:
  br label %do_trip_done285
do_trip_done285:
  %t1171 = phi i64 [ %t1170, %do_trip_calc281 ], [ 0, %do_trip_empty282 ]
  br label %do_test286
do_test286:
  %t1172 = phi i64 [ 0, %do_trip_done285 ], [ %t1173, %do_inc287 ]
  %t1174 = icmp slt i64 %t1172, %t1171
  br i1 %t1174, label %bb335, label %do_inc279
bb335:
  %t1175 = load i32, ptr %t7
  %t1176 = add i32 %t1175, 1
  store i32 %t1176, ptr %t7
  %t1177 = load i32, ptr %t18
  %t1178 = sub i32 %t1177, 9
  %t1179 = icmp slt i32 %t1178, 0
  br i1 %t1179, label %L1252, label %arith_if_zero288
arith_if_zero288:
  %t1180 = icmp eq i32 %t1178, 0
  br i1 %t1180, label %L1252, label %L1253
L1252:
  br label %do_inc287
do_inc287:
  %t1181 = load i32, ptr %t18
  %t1182 = add i32 %t1181, 1
  store i32 %t1182, ptr %t18
  %t1173 = add i64 %t1172, 1
  br label %do_test286
do_inc279:
  %t1183 = load i32, ptr %t17
  %t1184 = add i32 %t1183, 1
  store i32 %t1184, ptr %t17
  %t1161 = add i64 %t1160, 1
  br label %do_test278
do_inc271:
  %t1185 = load i32, ptr %t16
  %t1186 = add i32 %t1185, 1
  store i32 %t1186, ptr %t16
  %t1149 = add i64 %t1148, 1
  br label %do_test270
L1253:
  br label %bb339
bb339:
  br label %L41250
L31250:
  %t1187 = load i32, ptr %t4
  %t1188 = add i32 %t1187, 1
  store i32 %t1188, ptr %t4
  br label %bb341
bb341:
  %t1189 = load i32, ptr %t1
  %t1190 = load i32, ptr %t6
  %t1191 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t1192 = alloca i32, i32 1
  %t1193 = getelementptr i32, ptr %t1192, i32 0
  store i32 %t1190, ptr %t1193
  %t1194 = alloca ptr, i32 1
  %t1195 = getelementptr ptr, ptr %t1194, i32 0
  store ptr %t1193, ptr %t1195
  %t1196 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1189, ptr %t1191, ptr %t1194, ptr %t1196, i32 1, i32 0)
  br label %bb342
bb342:
  %t1197 = load i32, ptr %t5
  %t1198 = icmp slt i32 %t1197, 0
  br i1 %t1198, label %L41250, label %arith_if_zero289
arith_if_zero289:
  %t1199 = icmp eq i32 %t1197, 0
  br i1 %t1199, label %L1261, label %L41250
L41250:
  %t1200 = load i32, ptr %t7
  %t1201 = sub i32 %t1200, 140
  %t1202 = icmp slt i32 %t1201, 0
  br i1 %t1202, label %L21250, label %arith_if_zero290
arith_if_zero290:
  %t1203 = icmp eq i32 %t1201, 0
  br i1 %t1203, label %L11250, label %L21250
L11250:
  %t1204 = load i32, ptr %t2
  %t1205 = add i32 %t1204, 1
  store i32 %t1205, ptr %t2
  br label %bb345
bb345:
  %t1206 = load i32, ptr %t1
  %t1207 = load i32, ptr %t6
  %t1208 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1209 = alloca i32, i32 1
  %t1210 = getelementptr i32, ptr %t1209, i32 0
  store i32 %t1207, ptr %t1210
  %t1211 = alloca ptr, i32 1
  %t1212 = getelementptr ptr, ptr %t1211, i32 0
  store ptr %t1210, ptr %t1212
  %t1213 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1206, ptr %t1208, ptr %t1211, ptr %t1213, i32 1, i32 0)
  br label %bb346
bb346:
  br label %L1261
L21250:
  %t1214 = load i32, ptr %t3
  %t1215 = add i32 %t1214, 1
  store i32 %t1215, ptr %t3
  br label %bb348
bb348:
  %t1216 = load i32, ptr %t7
  store i32 %t1216, ptr %t9
  store i32 140, ptr %t10
  %t1217 = load i32, ptr %t1
  %t1218 = load i32, ptr %t6
  %t1219 = load i32, ptr %t9
  %t1220 = load i32, ptr %t10
  %t1221 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1222 = alloca i32, i32 3
  %t1223 = getelementptr i32, ptr %t1222, i32 0
  store i32 %t1218, ptr %t1223
  %t1224 = getelementptr i32, ptr %t1222, i32 1
  store i32 %t1219, ptr %t1224
  %t1225 = getelementptr i32, ptr %t1222, i32 2
  store i32 %t1220, ptr %t1225
  %t1226 = alloca ptr, i32 3
  %t1227 = getelementptr ptr, ptr %t1226, i32 0
  store ptr %t1223, ptr %t1227
  %t1228 = getelementptr ptr, ptr %t1226, i32 1
  store ptr %t1224, ptr %t1228
  %t1229 = getelementptr ptr, ptr %t1226, i32 2
  store ptr %t1225, ptr %t1229
  %t1230 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1217, ptr %t1221, ptr %t1226, ptr %t1230, i32 3, i32 0)
  br label %L1261
L1261:
  br label %L99999
L99999:
  br label %bb353
bb353:
  %t1231 = load i32, ptr %t1
  %t1232 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1231, ptr %t1232, ptr null, ptr null, i32 0, i32 0)
  br label %bb354
bb354:
  %t1233 = load i32, ptr %t1
  %t1234 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1233, ptr %t1234, ptr null, ptr null, i32 0, i32 0)
  br label %bb355
bb355:
  %t1235 = load i32, ptr %t1
  %t1236 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1235, ptr %t1236, ptr null, ptr null, i32 0, i32 0)
  br label %bb356
bb356:
  %t1237 = load i32, ptr %t1
  %t1238 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1237, ptr %t1238, ptr null, ptr null, i32 0, i32 0)
  br label %bb357
bb357:
  %t1239 = load i32, ptr %t1
  %t1240 = getelementptr [43 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1239, ptr %t1240, ptr null, ptr null, i32 0, i32 0)
  br label %bb358
bb358:
  %t1241 = load i32, ptr %t1
  %t1242 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1241, ptr %t1242, ptr null, ptr null, i32 0, i32 0)
  br label %bb359
bb359:
  %t1243 = load i32, ptr %t1
  %t1244 = load i32, ptr %t3
  %t1245 = getelementptr [40 x i8], ptr @str16, i32 0, i32 0
  %t1246 = alloca i32, i32 1
  %t1247 = getelementptr i32, ptr %t1246, i32 0
  store i32 %t1244, ptr %t1247
  %t1248 = alloca ptr, i32 1
  %t1249 = getelementptr ptr, ptr %t1248, i32 0
  store ptr %t1247, ptr %t1249
  %t1250 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1243, ptr %t1245, ptr %t1248, ptr %t1250, i32 1, i32 0)
  br label %bb360
bb360:
  %t1251 = load i32, ptr %t1
  %t1252 = load i32, ptr %t2
  %t1253 = getelementptr [34 x i8], ptr @str17, i32 0, i32 0
  %t1254 = alloca i32, i32 1
  %t1255 = getelementptr i32, ptr %t1254, i32 0
  store i32 %t1252, ptr %t1255
  %t1256 = alloca ptr, i32 1
  %t1257 = getelementptr ptr, ptr %t1256, i32 0
  store ptr %t1255, ptr %t1257
  %t1258 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1251, ptr %t1253, ptr %t1256, ptr %t1258, i32 1, i32 0)
  br label %bb361
bb361:
  %t1259 = load i32, ptr %t1
  %t1260 = load i32, ptr %t4
  %t1261 = getelementptr [35 x i8], ptr @str18, i32 0, i32 0
  %t1262 = alloca i32, i32 1
  %t1263 = getelementptr i32, ptr %t1262, i32 0
  store i32 %t1260, ptr %t1263
  %t1264 = alloca ptr, i32 1
  %t1265 = getelementptr ptr, ptr %t1264, i32 0
  store ptr %t1263, ptr %t1265
  %t1266 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1259, ptr %t1261, ptr %t1264, ptr %t1266, i32 1, i32 0)
  br label %bb362
bb362:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90000:
  br label %L90002
L90002:
  br label %L90001
L90001:
  br label %L90003
L90003:
  br label %L90004
L90004:
  br label %L90005
L90005:
  br label %L90006
L90006:
  br label %L90011
L90011:
  br label %L90008
L90008:
  br label %L90009
L90009:
  br label %L90010
L90010:
  br label %L80001
L80001:
  br label %L80002
L80002:
  br label %L80003
L80003:
  br label %L80004
L80004:
  br label %L80005
L80005:
  br label %L90007
L90007:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str3 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str4 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM012.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str11 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str12 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str13 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str15 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM012\0A\00", align 1
@str16 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str17 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str18 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm012_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @llvm.trap()
declare void @col6forge_stop_report(i32, i32, ptr, i32)
